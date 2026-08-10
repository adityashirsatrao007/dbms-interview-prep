# EXPLAIN Walkthrough — real plans, read like an expert

Every plan in this doc is **real output from PostgreSQL** against the seeded `sql/00-setup.sql` data (10 employees, 4 departments). Learning to read plans bottom-up, spot where the estimate lies, and explain why the optimizer chose what it chose — that's the entire performance interview.

## 1. The tool

```sql
EXPLAIN (ANALYZE, BUFFERS) SELECT ...;
```
- `EXPLAIN` — shows the **estimated** plan (cost/rows).
- `EXPLAIN ANALYZE` — also **executes** the query and prints `actual time/rows`.
- `BUFFERS` — cache stats (`shared hit` = read from buffer pool, `read` = from disk).
- Read bottom-up: leaves first (scans), then join/aggregation parents, root = output.

## 2. Real plan A — join + group (Hash Join → HashAggregate → Sort)

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT d.dept_name, COUNT(*) FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name ORDER BY 2 DESC;
```

```
 Sort  (cost=39.93..40.43 rows=200 width=126) (actual time=0.081..0.083 rows=4.00 loops=1)
   Sort Key: (count(*)) DESC
   Sort Method: quicksort  Memory: 25kB
   Buffers: shared hit=5
   ->  HashAggregate  (cost=30.29..32.29 rows=200 width=126) (actual time=0.061..0.064 rows=4.00 loops=1)
         Group Key: d.dept_name
         ->  Hash Join  (cost=16.75..29.29 rows=200 width=118) (actual time=0.046..0.052 rows=10.00 loops=1)
               Hash Cond: (e.dept_id = d.dept_id)
               ->  Seq Scan on employees e  (cost=0.00..12.00 rows=200 width=4) ...
               ->  Hash  ... rows=4.00 loops=1  ->  Seq Scan on departments d ...
```

Read it out loud:
1. "PostgreSQL chose a **Hash Join**: build a hash on the 4-row `departments`, probe with the 10 `employees` rows (small build side = good). Then **HashAggregate** groups by `dept_name`, then a **Sort** orders the 4 groups."
2. "Notable: `actual rows=200` estimate vs `10.00` actual — the planner over-estimates because there's no histogram yet; row estimates (`rows=200`) are guesses from default statistics until `ANALYZE` runs."
3. "`Buffers: shared hit=X` — all pages served from the buffer pool, nothing from disk."

## 3. Real plan B — an index EXISTS but the optimizer ignores it (the favorite quiz)

```sql
CREATE INDEX idx_emp_salary ON employees(salary);
EXPLAIN (ANALYZE, BUFFERS) SELECT name, salary FROM employees WHERE salary > 100000;
```

```
 Seq Scan on employees  (cost=0.00..1.12 rows=3 width=234) (actual time=0.006..0.008 rows=3.00 loops=1)
   Filter: (salary > '100000'::numeric)
   Rows Removed by Filter: 7
   Buffers: shared hit=1
```

**The exact answer interviewers want:** "The index exists but the **table is tiny** (10 rows fit in one 8KB block) — an index scan would cost an extra page read plus random seek for nothing. The cost model says one sequential page read + filter wins. This is *low table size*, not an index bug — same query on a 10M-row table uses the index."

## 4. Real plan C — force an Index Scan to see its anatomy

```sql
SET enable_seqscan = off;   -- force the index (educational only)
EXPLAIN (ANALYZE, BUFFERS) SELECT name, salary FROM employees WHERE salary > 100000;
```

```
 Index Scan using idx_emp_salary on employees  (cost=0.14..8.19 rows=3 width=234)
   (actual time=0.043..0.044 rows=3.00 loops=1)
   Index Cond: (salary > '100000'::numeric)
   Index Searches: 1
   Buffers: shared hit=1 read=1
```
Read: "Index tree descend for `salary > 100000`, jump to each matching heap row (`name`/`salary` not fully in the index), `index searches=1`. Cost went 1.12 → 8.19 — the planner was right to prefer a scan."

## 5. Real plan D — Index-Only Scan (the covering-win visible)

```sql
CREATE INDEX idx_emp_dept_sal ON employees(dept_id, salary);
EXPLAIN (ANALYZE, BUFFERS) SELECT dept_id, salary FROM employees WHERE dept_id = 1;
```

```
 Index Only Scan using idx_emp_dept_sal on employees
   (cost=0.14..8.15 rows=1 width=20) (actual time=0.074..0.076 rows=3.00 loops=1)
   Index Cond: (dept_id = 1)
   Heap Fetches: 3        -- PG still visits heap to confirm row visibility!
```

Even "index-only" does **Heap Fetches** unless the table is all-visible — that's the MVCC visibility-boolean detail. Mention `VACUUM` makes index-only scans truly heap-free.

## 6. The five questions they will ask about a plan

**Q1. Why is the estimate wrong (`rows=200` vs `10`)?** Statistics — planner guesses from `pg_class`/`pg_statistic`; running `ANALYZE` (or just letting autovacuum) corrects the histogram. Big mismatch = stale stats or skew.

**Q2. What is `loops=1`?** The node ran once; with `Nested Loop` the *inner* node shows `loops=N` (N executions) — the "why is nested-loop inner scanned N times" tell.

**Q3. Why is there a Sort node?** Because `GROUP BY dept_name` output then needs ordering (`ORDER BY 2 DESC`) — you can kill it with a pre-sorted access path or accept it for small groups.

**Q4. `Batches: 1` in HashAggregate — what's a batch?** When a hash aggregate spills to disk, it processes data in batches; `Batches>1` means it exceeded `work_mem` — a memory-pressure signal in real workloads.

**Q5. seq scan despite an index — always bad?** No — at low row counts and low selectivity the scan is cheaper (plans B above). The "index considered but not used" line is normal optimizer behavior, not a mistake.

## 7. The tuning loop (apply to every slow query)

```
1. EXPLAIN (ANALYZE, BUFFERS) the query.
2. Find the node with the biggest actual-time / highest loops / a filter at a leaf.
3. Check if that leaf has an appropriate index (equality col → range col, covering payload).
4. Add it, re-run EXPLAIN, confirm node type changes to Index Scan / Bitmap Heap Scan.
5. If estimates are off: ANALYZE; if memory blows: tune work_mem; if bloat: VACUUM;
   if nothing works: restructure the query (rewrite/CTE bumps, LATERAL, anti-join.)
```

## 8. Why Bitmap scans exist (one-liner)

For an index with a big result set, PG may use `Bitmap Index Scan + Bitmap Heap Scan`: bitmap first marks pages, then reads heap pages *sorted* — cheaper than per-row random I/O. Recognizing it on a plan = instant credibility.

## Exercises

1. Run the four real plans above yourself against `sql/00-setup.sql` and annotate each node's role.
2. Add an index for `WHERE dept_id = 1 AND salary > 90000`, EXPLAIN it, and read the plan bottom-up.
3. Take a nested-loop case (self-join) and interpret why the inner node shows `loops=10`.