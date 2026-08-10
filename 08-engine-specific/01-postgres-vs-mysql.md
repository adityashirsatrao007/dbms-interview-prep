# PostgreSQL vs MySQL — engine-specific interview answers

When an interviewer says "you wrote Postgres/MySQL — what happens inside?" they want **engine internals**, not "it's a database." This doc gives you the exact per-engine mechanisms, side by side, with runnable proof where possible.

## 1. The one-paragraph positioning (memorize)

**PostgreSQL** is a feature-rich, standards-heavy relational database with one unified storage engine (heap + MVCC via XID/tuple versions), a mature cost-based optimizer, extensibility (JSONB, GIN/GiST, table partitioning, custom types, extensions), and the closest thing to a research-grade `EXPLAIN` available in production. **MySQL (InnoDB)** is an economy-of-scale workhorse: index-organized tables (clustered by PK), MVCC with undo-log + gap locks for REPEATABLE READ, and a plugin engine architecture (InnoDB default; MyISAM memory; MEMORY; etc.) tuned for web-scale read-write mixes under LAMP/cloud stacks.

## 2. Big-picture differences table

| Dimension | PostgreSQL | MySQL (InnoDB) |
|---|---|---|
| Storage engine | one engine; heap tables + indexes | pluggable; InnoDB default (clustered, transactional) |
| Default isolation | READ COMMITTED (statement snapshot) | REPEATABLE READ (txn snapshot + gap locks) |
| MVCC mechanism | tuple versions (old rows kept inline; VACUUM) | rollback segment/undo log + purge |
| Tables | heap (data separate from indexes) | **index-organized**: data rows live in PK's B+tree leaves |
| Secondary indexes | point to heap `ctid` | point to **PK value** (double lookup) |
| Transactions in DDL | **DDL is transactional** (CREATE/ALTER roll back) | DDL **implicitly commits** |
| Full-text search | `tsvector`/`tsquery`, GIN, ranking | FULLTEXT with match(), boolean mode |
| JSON | `jsonb` binary + GIN + `@>` operators | `JSON` (text) / `JSONB` via variants on 5.7+ / 8.0 (`->`, `->>`) |
| Recursive CTEs | supported & well-optimized | supported (8.0+) but joiner patterns still win |
| `SELECT ... FOR UPDATE SKIP LOCKED` | supported | supported |
| Explain | **the** gold standard; `ANALYZE, BUFFERS` | EXPLAIN ANALYZE exists, weaker stats |
| Limits | `LIMIT n OFFSET m` | same; legacy `SQL_CALC_FOUND_ROWS` |
| Case-folding identifiers | unquoted → lowercase | collation-dependent; commonly case-insensitive |
| Extension marketplace | huge (timescaledb, postgis, pgvector) | limited |
| Auto-increment | `BIGSERIAL` / identity | `AUTO_INCREMENT` (per-table counter) |
| Merging syntax | `INSERT ... ON CONFLICT` | `INSERT ... ON DUPLICATE KEY UPDATE` |

## 3. MVCC spelled out per engine (the "deep" answer)

### PostgreSQL
- Every row carries hidden columns: **`xmin`** (creating txn), **`xmax`** (deleting/locking txn), **`ctid`** (physical pointer).
- An UPDATE = insert a **new tuple version** + mark old one dead (`xmax` set). A txn reads the version visible per its snapshot (`xmin/xmax` vs snapshot's xid).
- Old versions are physical copies — this is why bloat happens and why **VACUUM** reclaims them; "dead" tuples remain until vacuumed/purged.
- Snapshot visibility: `SELECT * FROM pg_stat_activity; pg_stat_progress_vacuum` show live state; check `age(datfrozenxid)`.

### MySQL InnoDB
- MVCC via **undo log**: committed versions of rows are reconstructed by UNDO records, not by inline copies.
- The clustered index keeps the *current* row; older versions are materialized from undo when a snapshot needs them.
- Purge thread removes undo beyond active snapshots (GC analog).
- `innodb_buffer_pool_size` is the big cache knob; `innodb_rollback_segments` govern concurrency.

### Interview contrast
"Postgres stores old row versions **in the table** (dead tuples → bloat → vacuum); InnoDB stores old versions **in the undo log** and purges them. Both give readers a snapshot without blocking writers. The visible difference is Postgres tables can bloat from churn and need VACUUM; InnoDB is more compact under churn but undo build-up can grow the undo tablespace."

## 4. Locking contrast InnoDB vs PG

**InnoDB lock granules (the gap-lock answer):**

| Lock | Meaning |
|---|---|
| Record lock | locks one index record |
| Gap lock | locks gap *between* records — prevents inserts into the range |
| Next-key lock | record + gap (default under REPEATABLE READ) → **blocks phantoms** |
| Insert intention lock | signals intent to insert into a gap |

InnoDB RR blocks phantoms *structurally* with next-key locks. Postgres RR (MVCC snapshot) *prevents you from seeing* new rows (phantom in the "new row appears in re-query" sense) but allows **write-skew** (two txns update different rows based on a stale snapshot).

Ask this as a contrast and you win: "Phantoms in MySQL are blocked by next-key locks at RR; in Postgres the snapshot hides them at RR, but Postgres RR does not achieve serializability — write-skew is possible — so you go SERIALIZABLE/SSI."

## 5. UPDATE/INSERT differences you'll be tested on

```sql
-- PostgreSQL UPSERT
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Ops', 'Chennai')
ON CONFLICT (dept_id) DO UPDATE SET dept_name = EXCLUDED.dept_name;

-- MySQL UPSERT
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Ops', 'Chennai')
ON DUPLICATE KEY UPDATE dept_name = VALUES(dept_name);
```

```sql
-- PG: auto-increment
CREATE TABLE t (id BIGSERIAL PRIMARY KEY, v text);
CREATE TABLE t2 (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY);

-- MySQL
CREATE TABLE t (id INT AUTO_INCREMENT PRIMARY KEY, v TEXT);
```

```sql
-- PG: RETURNING is native
INSERT INTO departments (dept_name) VALUES ('Ops') RETURNING dept_id, dept_name;
-- >>> dept_id | dept_name
--        5    | Ops

-- MySQL added RETURNING-ish DELETE in 8.0.19 (no INSERT..RETURNING)
DELETE FROM departments WHERE dept_id=5 RETURNING dept_id;
```

## 6. JSONB vs JSON — the actual engineering answer

- JSON (both) = accepted text; you reparse on every access.
- **`jsonb`** (PG, MySQL's `JSON` is actually stored as binary too in 5.7+/8.0) = parsed, indexed:
  ```sql
  CREATE TABLE events (id int, payload jsonb);
  CREATE INDEX ON events USING GIN (payload);
  SELECT * FROM events WHERE payload @> '{"status":"ok"}';
  SELECT payload->>'name' AS name FROM events;        -- text
  SELECT payload->'meta'->>'version' FROM events;      -- nested
  ```
  Operators: `->` (JSON), `->>` (text), `@>` (contains), `?` (key exists), `#>` path.
- `jsonb` preserve **no key order / no duplicate keys**; `json` preserves text exactly.
- Indexing: GIN `@>` contains, `jsonb_path_ops` smaller; B-tree on `(payload->>'email')` for equality.
- MySQL alternative: generated/stored columns + virtual index per JSON path.

## 7. Full-text search contrast

```sql
-- PG: tsvector/tsquery + GIN + rank
CREATE MATERIALIZED VIEW IF NOT EXISTS ... SELECT to_tsvector('english', body) ...
SELECT *, ts_rank(tsv, websearch_to_tsquery('english', 'database indexing'))
FROM posts WHERE tsv @@ websearch_to_tsquery('english', 'database indexing')
ORDER BY ts_rank DESC;
-- MySQL:
SELECT * FROM posts WHERE MATCH(title, body) AGAINST('database indexing' IN NATURAL LANGUAGE MODE);
```

## 8. EXPLAIN sample (short PG vs shorter MySQL)

```sql
EXPLAIN (ANALYZE, BUFFERS, TIMING OFF)
SELECT d.dept_name, COUNT(*) FROM employees e JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;
```
Generate your own and read bottom-up. PG shows `rows` estimate, `actual rows`, `Buffers`. MySQL: `EXPLAIN ANALYZE SELECT ...` similar operator tree. Both lean on `rows examined` (MySQL) / estimate accuracy (PG).

## 9. When to choose which (the final-round answer)

- **Pick PostgreSQL when** you need rich types (JSONB, arrays, ranges), FTS, custom data types, advanced partitioning, extensions, window-heavy analytical queries, or research-grade EXPLAIN for tuning; also when you want transactional DDL and multi-version correctness debates with SSI.
- **Pick MySQL when** the org's operational stack (LAMP, managed RDS tuning, replication topology, enormous read replica fleets, mature tooling) is MySQL-centric, or when InnoDB's clustered layout + compact undo MVCC gives predictable point-lookup latency at web scale, and you value simplicity/ops maturity over feature surface.
- Say the honest line: "Both are excellent; the decision is about the workload patterns and existing ops, not raw capability."

## Exercises

1. Explain why InnoDB secondary-index lookups need a PK fetch but PG secondary lookups jump to the heap `ctid`.
2. Take an UPDATE-heavy table: argue whether it bloats in PG's heap-MVCC or InnoDB's undo approach, and what maintenance fixes it.
3. Write the same "last order per customer" top-N in both dialects and identify the syntax differences (RETURNING, ON CONFLICT vs ON DUPLICATE, `::` cast vs CAST).