# Indexing Deep-Dive — clustered, covering, and "why is it slow?"

The make-or-break performance topic. Understand the *shapes*, then the *costs*.

## 1. Why indexing speeds queries

An index is a **sorted structure on (key, pointer)** — it turns a table scan (read every page) into a **seek** (log n node hops for B+tree) or a **hash hit** (O(1)), fetching only the needed page(s).

```mermaid
flowchart LR
    Q["Query: WHERE dept_id = 2"] --> O{Optimizer}
    O -->|No index| SCAN["seq scan: read all pages"]
    O -->|Has index| IDX["idx_emp_dept: B+tree seek"] --> ROW["fetch matching heap pages"]
```

## 2. The four index facts to recite

| Fact | Meaning |
|---|---|
| An index speeds **reads** up | reads jump from O(n) to O(log n) or O(1) |
| It slows **writes** | every INSERT/UPDATE/DELETE must maintain each index |
| More indexes ≠ better | each has a maintenance cost; keep only what queries use |
| Optimizer decides | an index existing doesn't mean it's *used* |

## 3. Clustered vs non-clustered

| | Clustered | Non-clustered |
|---|---|---|
| Row data location | rows stored IN index leaves (physical order = index order) | index stores `(key → row pointer)` to heap rows |
| Max per table | **1** | many |
| PK automatic | InnoDB primary key IS the clustered index | Postgres: PK is a normal unique index on heap |
| Range scan | fast (rows adjacent) | needs a lookup per row (pointer chase) |
| Secondary index | stores **clustered key** as the row pointer (double-lookup) | pointer to heap row |

**Consequences people botch:**
- In InnoDB, secondary index lookups point to the **PK**, so a query needing columns not in the secondary index does 2 index lookups (the "index scan + lookup" pattern).
- In Postgres, updating secondary-indexed columns in a heap does NOT move rows (heap has stable ctid) — but H,OTHERTABLE the row can still move on VACUUM/HOT.

## 4. When the optimizer does NOT use the index (top answers)

1. **Selectivity too low** — you're asking for >5–10% of rows; a seq scan wins (why "index on gender" is useless).
2. **Query not index-sargable** — function on the column: `WHERE salary + 100 > 500` or `WHERE extract(year from hire_date) = 2020` → unindexed expression (Postgres *function/expression indexes* can fix).
3. **Leading-column mismatch** — composite `(a, b, c)` covers `a`, `(a,b)`, `(a,b,c)` but not `b` alone.
4. **Wildcard-leading LIKE** — `LIKE '%smith%'` can't use a normal B-tree; prefix `'smith%'` can.
5. **Frequent UPDATE of indexed cols** → index-maintenance cost makes optimizer pick scan for small tables.
6. **Small tables** — the index itself costs a read; optimizer may skip (very small pages fits one block).

## 5. Covered (covering) indexes & index-only scans

If **all** columns a query needs are **inside the index itself**, no table fetch needed:

```sql
CREATE INDEX idx_emp_sal ON employees (dept_id, salary);
SELECT dept_id, salary FROM employees WHERE dept_id = 1;  -- reads only the index → index-only scan
```
- PostgreSQL: add `INCLUDE (col)` for non-key payload columns.
- MySQL: `covering index` = `(a, b)` for query selecting `a, b`.
- It's a deliberate **denormalization**: trade write cost + index size for fast reads.

## 6. Composite index order matters

For `CREATE INDEX i ON t (a, b, c)`:
- Equality filters on `a` + range on `b` work great; range on `b` + equal `c` does NOT (range breaks the prefix).
- Rule: **equality columns first, range column last**. Given `WHERE a=1 AND b>5`, `(a,b)` beats `(b,a)`.

## 7. Partial indexes (the power tool)

```sql
CREATE INDEX idx_active_orders ON orders (created_at) WHERE status = 'ACTIVE';
```
Most queries touch a small hot subset → index is tiny → hot path fast. Postgres strength; MySQL doesn't have partial (use generated columns).

## 8. Unusual index types per engine

- **GIN** (Postgres): inverted index — arrays, JSONB `@>` containment, FTS tsvectors.
- **GiST:** geometric/range types.
- **BRIN:** block-range summaries for huge append-only tables (timeseries).
- **MySQL:** FULLTEXT for text; no GIN/GiST equivalents (JSON indexes via virtual columns).
- Hash indexes: point lookups only, mostly legacy except in-memory systems.

## 9. The 60-second tuning conversation

```
"Slow query? 
1) EXPLAIN (ANALYZE, BUFFERS) it. 
2) Check plan node for seq-scan on a big table. 
3) Add the RIGHT index: equality cols → range col, covering payload if hot. 
4) Re-test EXPLAIN to confirm index-only/index scan. 
5) If still slow: statistics (`ANALYZE`), vacuum bloat, partitioning the hot table."
```

## 10. Interview Q&A

**Q: Difference between index scan, index-only scan, and seq scan?**
- seq scan: read heap pages in order, filter.
- index scan: use index to find row pointers, then fetch heap pages (random I/O per match).
- index-only scan: all needed columns inside index → no heap fetch at all.

**Q: Is PK always an index?** Yes (unique index). In InnoDB it's the *clustered* key; in PG it's a secondary-style unique index over heap.

**Q: What's a "covering" index?** One whose *keys + includes* satisfy the query output — index-only scans.

## Exercises

1. For `WHERE gender='M' AND last_login > 2024-01-01`, design the optimal composite index (equality then range).
2. Explain why an index on `status` (2 values) is usually pointless.
3. `EXPLAIN` walk: run one of your own tables, screenshot the plan, name the node types.