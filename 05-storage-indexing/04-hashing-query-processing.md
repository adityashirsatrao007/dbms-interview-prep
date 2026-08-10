# Hashing, Query Processing & Cost Models (+ EXPLAIN)

Where theory meets executor. Know hash indexing, then the three join algorithms with their **cost formulas** — the exact numbers interviewers check.

## 1. Hash indexing — static & dynamic

- **Static hashing:** `bucket = h(key) mod M`. Overflow when a bucket fills → **overflow chaining**. Deletions underflow → **overflow chains**, poor space utilization.
- **Extendible hashing (dynamic):** directory of pointers + header table; doubles directory on overflow; each bucket with *global depth vs local depth*. Keeps O(1) lookups without table-wide rebuild.
- **Linear hashing:** grows buckets one-at-a-time by splitting on a rotating pointer — no directory, split cost amortized.

Hash index facts for interviews: point lookups are the only win; **no range scans, no ORDER BY support**; used in-memory (Redis) and as auxiliary (PG hash index rarely chosen by optimizer).

## 2. The query pipeline

```
SQL → parser → rewrite → optimizer (cost-based) → plan (tree of operators) → executor
```

```mermaid
flowchart LR
    SQL["SQL"] --> P["parser"] --> B["rewrite/bind"] --> O["optimizer (cost model)"] --> E["executor"]
    E --> OPS["operators: scan/join/sort/agg"]
```

Optimizer stats: number of rows, pages per relation, histograms (PG `pg_statistic`), **ANALYZE** freshness. Plan = lowest-cost left-deep tree.

## 3. Cost model vocabulary (recite cleanly)

Costs counted in **disk blocks** (random vs sequential) plus CPU:

```
C = C_seq_scan + C_index_seek + C_cpu_per_tuple
```

Fundamental D&D constants used in textbooks:
- `B(r)` = blocks to hold relation r, `T(r)` = tuples, `P(r)` = tuples/block.
- Random I/O ~ on the order of 100x more expensive than sequential per block (SSD narrows, HDD wide).

## 4. Join algorithms — full table

### Nested-loop join (NLJ)
```
for each R tuple:  for each S tuple:  check join cond
cost = T(R) × B(S)   [block-wise; or T(R)*T(S) naive]
```
- Simple, no assumptions. With **block nested loop** (buffered inner in memory): cost ≈ B(R) + B(R)/M × B(S).
- **Optimization:** put the *smaller* relation outside (fewer outer passes). Ask about "which table on outer loop and why."

### Sort-merge join (SMJ)
```
sort R by key, sort S by key, then merge pointers
cost = sort(R) + sort(S) + B(R) + B(S)
sort(R) ≈ 2·B(R)·(1 + log_{M-1}(B(R)/M))   # external sort passes
```
- Best when **both inputs already sorted** (index returns sorted) or the join `=` producing ranges. Also for `<>` / `>` joins that NLJ can't do on index alone efficiently.
- External merge sort is 2-pass: run creation + merge passes, I/O = 2B·(1+⌈log_{M-1}(B/M)⌉).

### Hash join (HJ)
```
build hash table on smaller S, probe with R
cost = B(R) + B(S)   (single pass each, if fits)
```
- Requires equality predicate. Winner for equi-joins on big unindexed tables. **Grace hash join** partitions both by h then builds/probes per partition (handles overflow, spill to disk with recursive partitioning).
- PostgreSQL prefers hash join for equi on unpkeyed absent indexes; sets `enable_hashjoin`.

## 5. The comparison table to memorize

| Algorithm | Cost (disk blocks) | Needs | When |
|---|---|---|---|
| NLJ (block) | B(R) + (B(R)/M)·B(S) | nothing | small inputs / non-equi |
| SMJ | sort(R)+sort(S)+B(R)+B(S) | equi OR ranges; sorted inputs cheap | sorted inputs |
| Hash join | B(R)+B(S) (+spill) | equi only | big unindexed equi-joins |

## 6. EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) decoding

Example from our seed data:
```
Aggregate  (cost=... rows=4)
  Group Key: dept_id
  ->  Seq Scan on employees  (cost=0.00..1.12 rows=10 width=...)
```
Nodes (bottom-up): Seq Scan (reads pages), Index Scan (index + heap), Index-Only Scan (no heap), Nested Loop / Merge Join / Hash Join, Sort, Aggregate / GroupAggregate / HashAggregate.

What to mention when asked "walk me through this plan":
1. Left-to-right, leaf nodes are scans, parent nodes transform.
2. `rows` is the optimizer's *estimate* — mismatch with actual rows = stale stats.
3. `Buffers: shared hit` vs `shared read` = cache vs disk.

## 7. Query rewriting / optimizations you can name

- Predicate pushdown (filter early).
- Projection pushdown (drop columns).
- Join order selection (reorder so joins shrink inputs fastest).
- Convert `IN/EXISTS` to **semi-join**, `NOT IN` to **anti-join**.
- **Materialize** small tables on the inner side of NLJ.
- `UNION ALL` vs `UNION` — optimizer can't dedupe away.
- Parallel seq scan/aggregation on multi-core (PG parallel workers).

## 8. Interview Q&A

**Q: Which join algorithm is fastest for equi on two unindexed 1M-row tables?** Hash join (B(R)+B(S)); NLJ would be catastrophic; SMJ less good unless sort is free.

**Q: When is SMJ preferable to hash join?** Non-equi predicates (`<`, `>`), already-sorted streams from indexes, or small memory (no hash spill).

**Q: What makes EXPLAIN's rows-estimate wrong?** Outdated stats (forgot ANALYZE), skewed distributions, correlated columns not captured by per-column histograms.

## Exercises

1. Compute cost of SMJ vs HJ for R=10k blocks, S=2k blocks, M=100 memory units.
2. Inspect EXPLAIN of the seed queries and name node types + buffer stats.
3. Sketch the query tree before/after pushing down a predicate.