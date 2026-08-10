# Mock Interview — Simulated 45-Minute DB Round

Do this seated, timed, single-take, out loud. Then grade yourself with the rubric.

## The round

**Interviewer:** "Thanks for coming in. Let's start with a warm-up: write me a query. Given a table of employees (id, name, dept_id, salary, hire_date) and departments (id, dept_name), find the highest-paid employee per department. If two tie for the top salary, return all of them."

**You (write on a whiteboard/imagine):**

```sql
SELECT d.dept_name, e.name, e.salary
FROM (
  SELECT e.dept_id, e.name, e.salary,
         RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS r
  FROM employees e
) e
JOIN departments d ON d.id = e.dept_id
WHERE e.r = 1;
```
(Use `RANK`, not `ROW_NUMBER`, because "if tied, return all" → that gives you all top rows.)

## Questions leaked (answer out loud, in order, before reading the model answers)

1. Would an index on (dept_id, salary DESC) help this query? What would the plan look like?
2. Explain the difference between `RANK`, `DENSE_RANK`, `ROW_NUMBER` in one sentence each.
3. A user session opens a transaction that inserts into employees, then calls a third-party API, then commits. What is the failure mode?
4. You add a `NOT NULL DEFAULT now()` column to a 50M-row table in PG 11. Does it lock writes? PG 18 the same? What about a volatile default?
5. Design, quickly: an events table receiving 10K writes/s with a hot metadata filter `WHERE store_id=:x` used for dashboard. Pick index strategy + retention + explain your join for a "per-store daily revenue" report.
6. What does `EXPLAIN (ANALYZE, BUFFERS)` add over plain `EXPLAIN`?
7. Your analytics store is a Postgres replica that is 10 minutes behind the primary. What changed? (hint: is it a `replay` issue or a `receiving` issue? check `pg_stat_replication`. What is a "replication slot"?)
8. How do you make a 3-layer app (Postgres → cache → analytics) consistent, given the single writer?

## Model answers (repeat each line before moving on)

1. Yes — the window only touches the `employees` rows for each dept in index order; plan = `WindowAgg` over an `Index Scan (Backward)` with no Sort; join is a single `Nested Loop`. (If you instead did a `GROUP BY` + `ARRAY_AGG(name)` you'd need the extra sort — the index wins.)
2. `RANK` = gaps (1,1,3), `DENSE_RANK` = dense (1,1,2), `ROW_NUMBER` = arbitrary tiebreak (1,2,3).
3. **Idle-in-transaction**: locks held the whole network call, autovacuum blocked, possible deadlock; if the API fails you hold the lock until retry/timeout. Keep transactions short; never network inside.
4. PG 11+: constant-default `ADD COLUMN` is metadata-only (fast, no rewrite lock). PG 18 same; a **volatile** default (`clock_timestamp()`-ish or a function) rewrites/locks. Always prefer the constant + backfill.
5. Composite `(store_id, ts DESC)` + partial/dated partitions; retention via `DROP PARTITION`; the report joins the aggregate table precomputed nightly (or keyset per store). Never `SELECT *` into the dashboard.
6. `EXPLAIN` = planner's estimate; `(ANALYZE)` = actually run, real rows/cost; `(BUFFERS)` = shared-buffer hits/misses; `(VERBOSE)` = full expressions + join columns (useful for casts).
7. Replication lag: check `pg_stat_replication` (`sent_lsn`/`write_lsn`/`flush_lsn`), not just wallclock. Lag usually from a replica running heavy queries (WalSender limit) or `wal_keep_size` / a stale replication slot. Fix: add capacity, throttle queries, cap slots.
8. Single writer pattern: the DB is the single **fact**; changes propagate via **outbox+CDC** (see `04-cdc-data-pipelines`), the cache/service layer is *derived* and idempotently rebuilt — never dual-write.

## Rubric (grade 0–3 each)

| Dimension | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| **SQL correctness** | wrong join/result | correct on happy path | correct + ties handled | correct + explains window clause |
| **Index/plan intuition** | no plan awareness | knows index helps | names the Index Scan node | predicts Sort/window + buffers |
| **Transaction/ops** | no risk sense | mentions idle-in-txn | names lock-block-and-commit | answers with a fix (pool, lock_timeout) |
| **Design tradeoff** | picks a technology blindly | 1-2 tradeoffs | rate/retention/join considered | defends with numbers + fallback |
| **Communication** | rambling | structured | explicit answer–reason–tradeoff | anticipates follow-ups |

> Score ≥ 13 in one take: you are ready for a DB round. Score < 10: revisit `04-transactions`, `05-storage-indexing`, `06-nosql`, `04-cdc-data-pipelines`, then re-take. Re-run the mock with `sql/05-leetcode-solved.sql` open and the `EXPLAIN` walkthrough as your study partner.