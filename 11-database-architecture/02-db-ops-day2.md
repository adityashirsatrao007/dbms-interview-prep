# Database Day-2 Ops — Monitoring, Pooling, Migrations, Bloat, Stats

Topic that decides database-engineer / SDE-DB interviews: what you do **after** the app is shipped. All SQL verified against PostgreSQL 18.

## 1. Monitoring — what to run when something is slow

```sql
-- Who is connected and what are they doing? (run this first)
SELECT pid, state, wait_event_type, wait_event,
       now() - query_start AS age, left(query, 120) AS query
FROM pg_stat_activity
ORDER BY age DESC NULLS LAST;
```
- `state = 'idle in transaction'` — a transaction opened and never closed (locks held, vacuum blocked). Usually an app bug.
- `state = 'active'` with a big `age` — a long-running query.

**Wait events** tell you the cause:
- `wait_event_type = 'IO'` (e.g. `DataFileRead`) — disk waits, needs caching / better index.
- `Lock` / `Transaction` / `LWLock` — lock contention, different fix.
- `Client` — waiting to send to a slow client; not the DB's fault.

**Kill a query (or the whole session):**
```sql
SELECT pg_cancel_backend(1234);   -- cancel just the query
SELECT pg_terminate_backend(1234);-- kill the connection
-- 1234 is a real pid from pg_stat_activity
```

## 2. Locks — who is blocking whom

```sql
SELECT a.pid, b.pid AS blocker, a.locktype, a.mode,
       left(a.query, 60) AS waiting_query
FROM pg_locks a
JOIN pg_locks b ON a.pid <> b.pid AND (
      a.locktype = 'relation' AND b.locktype = 'relation'
      AND a.mode IS DISTINCT FROM b.mode AND a.granted AND NOT b.granted)
WHERE NOT a.granted;
```
A granted lock's holder blocks a queued one. Verify live in **two psql terminals**:

Terminal A (holds the lock):
```sql
CREATE TABLE IF NOT EXISTS lock_demo(id int primary key);
BEGIN;
INSERT INTO lock_demo VALUES (1);
-- LEFT RUNNING — do not commit yet
```
Terminal B (blocks):
```sql
UPDATE lock_demo SET id = 2 WHERE id = 1;
-- HANGS until terminal A commits/rolls back
```
Fix: `pg_cancel_backend` can kill an idle-in-transaction holder; `pg_terminate_backend` as the last resort. There is no way to acquire the lock, and `lock_timeout` lets you give up gracefully (recommend setting it in app connections).

## 3. Autovacuum and bloat

Postgres does **not** overwrite rows; MVCC leaves dead tuples until VACUUM reclaims them. `VACUUM` (with autovacuum launcher on by default) frees space; **`VACUUM FULL` rewrites the table** and locks it — not for production during traffic.

Check bloat / vacuum stats:
```sql
SELECT schemaname, relname, n_live_tup, n_dead_tup,
       last_autovacuum, last_autoanalyze
FROM pg_stat_user_tables
ORDER BY n_dead_tup DESC;
```
- Many dead tuples → autovacuum falling behind → check `autovacuum_vacuum_scale_factor`, or a heavy `UPDATE`/`DELETE` workload (that workload **inflates the index and table** — see `05-storage-indexing`).
- **Big gotcha:** an HOT (heap-only-tuple) update reuse doesn't need an index update; but updating any *indexed* column creates index bloat and dead index entries.

Cost-based vacuum throttling means a large table may take a long time. Triggers example: an ETL that `UPDATE`s every row every night → index+table balloon → point your checklist to `pg_stat_user_tables` and schedule a maintenance `VACUUM` after the job.

## 4. Index and query stats — find the hot queries

```sql
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;  -- needs shared_preload_libraries
-- Top queries by total time:
SELECT calls, round(total_exec_time/1000)::int AS total_ms,
       round(mean_exec_time::numeric,2) AS mean_ms, rows,
       left(query,80) AS query
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```
This is the answer to "which query should I tune first?" — not your guess, the data.

## 5. FOR SHARE — read locks for row-level race safety

`SELECT ... FOR SHARE` takes a **shared lock**: other readers may read, but a concurrent `FOR UPDATE` / `FOR SHARE`/`DELETE`/`UPDATE` on the same rows **blocks**. Use it when you read a row and want it to not be updated between read and commit:

Terminal A:
```sql
BEGIN;
SELECT id FROM lock_demo WHERE id = 1 FOR SHARE;  -- shared lock held
```
Terminal B:
```sql
UPDATE lock_demo SET id = 3 WHERE id = 1;          -- HANGS
-- only proceeds when A ends its transaction
```
Distinction vs `FOR UPDATE`: `FOR SHARE` allows other shared-lock takers (both are readers); `FOR UPDATE` blocks even those. Anti-pattern: locking more than you need → contention; always acquire in a consistent order (prevents deadlock cycles).

## 6. CTE materialization — `MATERIALIZED` vs `INLINE`

Modern PG 12+ **inlines** non-recursive CTEs by default (a CTE referenced once is like a subquery — the optimizer can reorder it). Force a one-time materialization when you must snapshot rows or when the CTE is expensive and referenced multiple times:

```sql
WITH m AS MATERIALIZED (SELECT * FROM employees WHERE dept_id = 3)
SELECT count(*) FROM m UNION ALL SELECT count(*) FROM m;  -- m computed once
```
- `MATERIALIZED`: always a one-time visible snapshot; each reference re-scans it; can't push predicates into it.
- `NOT MATERIALIZED` (default for non-recursive): inlined, predicates can be pushed down.
- Interview line: "a referenced-once CTE has no perf meaning vs a subquery in PG; only repetitive/recursive references care."

## 7. Migrations — zero-downtime schema changes

Squash the classic failure: **`ALTER TABLE ... ADD COLUMN NOT NULL DEFAULT`** locks writes on a big table in PG < 11 (a full rewrite). In PG 11+ adding a column with a *constant* default is metadata-only + fast. But a **DEFAULT using a volatile function** still rewrites.

The expand-contract pattern for big tables:
1. **Expand:** add the new column nullable, backfill in batches
   ```sql
   ALTER TABLE orders ADD COLUMN region text;
   UPDATE orders SET region = ... WHERE id BETWEEN :lo AND :hi;  -- batch, then a short lock
   ```
2. **Migrate:** deploy the app code that writes/reads the new column.
3. **Contract:** `ALTER TABLE orders DROP COLUMN legacy_col;`

Tooling: Flyway / Liquibase version scripts that run exactly once (checksummed), `CREATE INDEX CONCURRENTLY` (non-blocking, cannot run in a transaction), `ALTER TABLE ... ADD CONSTRAINT` can be `NOT VALID` + `VALIDATE CONSTRAINT` to avoid locking scans.