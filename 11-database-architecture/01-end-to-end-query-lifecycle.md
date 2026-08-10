# End-to-End Query Lifecycle

The question that separates people who memorized topics from people who understand a database:
**"Walk me through everything that happens when you run a SELECT."**

This doc traces one query from the application down to the disk page, tying together topics from every other folder.

## 1. Client hits the wire

1. Client opens a TCP connection to the server (Postgres: port 5432).
2. Server authenticates (SCRAM-SHA-256 in PG 14+, legacy MD5, cert, GSSAPI/LDAP).
3. In the **extended query protocol**, the query is sent in stages:
   - **Parse** — client sends SQL text; server produces a prepared statement.
   - **Bind** — client sends parameter values (`$1`, `$2`); server builds a *portal* (final ready-to-run plan).
   - **Execute** — server runs the portal and streams rows back in batches, not one blob.

**Prepared statements** (`PREPARE`, `$` parameters, driver `prepare()`): parse + plan are cached, so repeated queries reuse the plan. That is both a **performance** and a **security** win — parameterized input cannot inject SQL.

## 2. Connection pooling (before the DB sees it)

A backend process is expensive (fork + context). PgBouncer keeps a small pool of idle backend connections:

| Mode | When connection is released | Allowed in transaction pooling |
|---|---|---|
| Session | at session end | session state (`SET`, temp tables) |
| Transaction | at each COMMIT/ROLLBACK | no session-local state |

> Interview angle: "500 app pods each want a connection — what happens without a pool?" — The DB wakes 500 backends. A pool sized to the `max_connections` budget (default 100) lets all 500 apps share ~50 actual connections.

## 3. Parser

SQL text becomes a parse tree: tokenizer splits into keywords/identifiers/literals; grammar builds the tree and rejects bad syntax, e.g. `SELECT * FORM employees;` → "syntax error at or near FORM".

## 4. Analyzer / Rewriter

- Resolves identifiers to catalog objects (table `employees`, column `name`); catches unknown names.
- Checks permissions (table/column GRANTs).
- Expands views and `*` into their defining queries.

## 5. Planner / Optimizer — the interesting part

1. Generates **alternative plans**: nested-loop / hash / merge join; seq vs index vs bitmap-heap scan.
2. **Estimates rows**: `estimated rows = total rows x selectivity(predicate)`, using `pg_class.reltuples/relpages` and `pg_stats` histograms + most-common-values. Stats come from `ANALYZE` — an un-analyzed table makes the optimizer guess wrong.
3. Assigns **costs**: seq page read ~1.0, index page ~4.0, plus `cpu_tuple_cost` / `cpu_operator_cost` per row. Cheapest plan wins.

The plan tree reads bottom-up; verified real plans are in `05-storage-indexing/05-explain-walkthrough.md`.

## 6. Executor

Walks the plan tree in a pull-based (Volcano) model:
- **Scan nodes** pull tuples (Seq / Index / Index-Only / Bitmap Heap).
- **Join nodes** (Nested Loop, Hash, Merge) combine children.
- **Aggregate / Sort / Limit** post-process.
- Stops pulling as soon as `LIMIT` is satisfied — a `LIMIT 10` on an indexed column often never reads more than 10 index entries.

## 7. Storage engine + buffer pool

- Every read goes through the **shared buffer pool** (`shared_buffers`, default 128 MB); a cached page avoids disk I/O. Dirty pages are written back later (possibly by background writer / checkpoint).
- **Slotted pages**: a page (8 KB) holds an array of item pointers + tuple data.
- **Row visibility** is decided via the MVCC snapshot (see `04-transactions-concurrency`): the executor only sees tuples whose `xmin/xmax` are valid for the transaction snapshot. This is why an aggressive cache can lag after `COMMIT` — visibility, not just the buffer pool.

## 8. Returning the result

Rows are encoded (Postgres: binary or text) and streamed to the client; the driver parses them into language objects. `COMMIT` happens in the client connection: the server writes the WAL record, marks the transaction end, and returns `COMMIT` to the client.

## Interview wiring

Question: **"A slow query — how do you debug it?"** Answer using this whole chain:
1. Is it the connection or the query? (check `pg_stat_activity` for idle-in-transaction / long-running.)
2. `EXPLAIN (ANALYZE, BUFFERS)` the query — where do the rows/cost go?
3. Are stats fresh? (`ANALYZE`; a changing local `WHERE col = $1` with `$1` scanned anyway often means a cast is blocking the index — see 03.)
4. Fix at the right layer: index, query rewrite (sargable predicate, better join), schema (avoid bloat), or workload (connection pooling, prepared statements).