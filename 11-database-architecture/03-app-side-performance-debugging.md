# App-Side Performance Debugging — From a Slow API to the Fix

The interview that echoes your full-stack profile: "a REST endpoint suddenly got slow — walk me through it." Answers here integrate application + database layers.

## The 7 classic anti-patterns

### 1. N+1 queries
```sql
-- Antipattern: fetch 100 orders, then run 1 extra query PER order for the customer.
-- That is 1 + 100 queries with 100 round-trips.
```
Application-side fix: **join** (or `JOIN FETCH` in ORM) the data you display; if you only need some rows, join with `LEFT JOIN` and de-dup in the app.
Interview detect: `COUNT(*)` of statements logged jumps linearly with the page size. ORM hint: verify the ORM actually emits ONE query (log it).

### 2. SELECT * with a wide table
Ban in production SQL: shipping 40 columns when 3 are displayed wastes I/O + transfer + revalidation. Use explicit column lists.

### 3. Implicit casts killing an index
```sql
-- index on created_at::date, but a query with created_at = '2024-01-01' does:
--   WHERE created_at >= '2024-01-01' AND created_at < '2024-01-02'
-- The ::date cast on the LHS bags the index (non-sargable), so the planner seq-scans.
```
Even worse: `WHERE id_column = 'abc'` (text literal vs integer column) forces a per-row cast. Fix: bind the **parameter**, not cast the column. Watch for `EXPLAIN` showing "Seq Scan on ... Filter: col = colx::type" — the Filter explains it.

### 4. Deep OFFSET pagination
```sql
-- OFFSET 500000 LIMIT 20: PostgreSQL scans and discards 500k matching rows to fetch page 25,000.
```
Fix: **keyset / seek pagination**:
```sql
WHERE id > :last_seen_id ORDER BY id LIMIT 20;
```
(Index-friendly; no OFFSET; stable under concurrent writes if you order by a unique key.)

### 5. OR / LIKE conditions that defeat an index
- `LIKE '%foo%'` can't use a B-tree index (need full-text/pg_trgm/custom).
- `OR a = x OR b = y` is often better handled as `IN`, `UNION ALL` of two indexed branches, or the `OR` rewrite with the same index leading both sides. Check the plan: if BOTH branches would index-scan, `OR` is fine; if one side is unindexed, the planner falls back to seq scan.

### 6. COUNT(*) over the whole table
`SELECT count(*) FROM orders` **never** uses an index meaningfully — it scans every row (or version). For a summary, use `pg_class` (approximate), a maintained counter table, or a materialized view.

### 7. Lock contention from overly long transactions
App code holding a transaction open while calling remote APIs — see `02-db-ops-day2`; the "idle in transaction" row is the signature. Keep transactions short; hold exactly what the transaction needs.

## A realistic debug walkthrough (your local PG)

Create the reproduction:
```sql
CREATE TABLE IF NOT EXISTS orders (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id bigint NOT NULL,
  status      text NOT NULL,
  amount      numeric(10,2),
  created_at  timestamptz NOT NULL DEFAULT now()
);
INSERT INTO orders (customer_id, status, amount, created_at)
SELECT g, 'shipped', (g % 1000)::numeric/100,
       now() - (g % 365) * interval '1 day'
FROM generate_series(1, 100000) g
ON CONFLICT DO NOTHING;
ANALYZE orders;
```

Step 1 — find the slow query (see `pg_stat_statements` in 02-ops).
Step 2 — plan it before tuning:
```sql
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 42;
-- 100,000 rows scanned: Seq Scan cost ~ high (measured, not guessed)
```
Step 3 — index + re-plan:
```sql
CREATE INDEX idx_orders_customer ON orders(customer_id);
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 42;
-- Bitmap Heap Scan + Bitmap Index Scan: rows=1, cost collapses (single dept fetch)
-- (verified on PG 18; a heavier filter may collapse further to a plain Index Scan)
```
Step 4 — verify the *whole* feature line: re-run the endpoint, log query count (N+1 done?), atomic enough (cursor-based pagination), and the request's serial plan.

Guardrailing: a tiny test table or *not re-running ANALYZE* sends you to the wrong conclusion — probe real row counts and re-check `EXPLAIN` after each change.

## Anti-pattern summary table

| Symptom | Likely cause | Fix |
|---|---|---|
| query count explodes on big pages | N+1 | join, or batching (`WHERE id IN` in chunks) |
| slow even though index exists | implicit cast / non-sargable predicate | parameterize, drop the LHS cast |
| page N pagination is O(N) | deep OFFSET | keyset pagination |
| seq scan on big table with index | un-analyzed stats, OR/LIKE, cast | ANALYZE, rewrite predicate, add supporting index |
| TRANSACTION open during external calls | long transaction | keep txn short, release locks early |
| heavy UPDATE/DELETE workload | bloat | see autovacuum in day-2 ops |
| `SELECT count(*)` always slow | full scan | maintained counter / matview |