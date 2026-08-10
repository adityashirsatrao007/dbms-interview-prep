# Window Functions — The Interview Favorite

Window functions are the single highest-yield SQL advanced topic for interviews. Master the **four clauses** of a window frame and everything else follows.

## 1. Anatomy

```sql
<window_function>([args]) OVER (
    [PARTITION BY col1, col2]   -- group (like GROUP BY but keeps rows)
    [ORDER BY col]              -- ordering within partition (required for ranking)
    [ROWS | RANGE BETWEEN ... AND ...]  -- the frame
)
```

Unlike `GROUP BY`, window functions **do not collapse rows** — each input row contributes one output row, and the function sees a moving **window** over the partition.

## 2. Function families

### Ranking
```sql
ROW_NUMBER()      -- 1,2,3,... unique within partition (ties broken arbitrarily)
RANK()            -- ties share rank, then GAP: 1,1,3
DENSE_RANK()      -- ties share rank, NO gap:     1,1,2
NTILE(n)          -- bucket rows into n tiles
```

**Interview classic:** difference between RANK and DENSE_RANK — RANK leaves gaps after ties, DENSE_RANK doesn't.

```sql
SELECT name, dept_id, salary,
       RANK()       OVER (PARTITION BY dept_id ORDER BY salary DESC) rk,
       DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) drk,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
FROM employees;
```

### Value access (frame-aware)
```sql
LAG(col, offset, default) OVER (ORDER BY ...)   -- previous row's value
LEAD(col, offset, default) OVER (ORDER BY ...)  -- next row's value
FIRST_VALUE(col) / LAST_VALUE(col) / NTH_VALUE(col, n)
```

Used for: MoM/YoY comparisons, "previous day's closing price", detecting consecutive sequences.

### Aggregate-as-window
```sql
SUM(salary) OVER (PARTITION BY dept_id)            -- running/cumulative totals
AVG(...) OVER (...), COUNT(*) OVER (...), MIN/MAX
```

## 3. The frame (`ROWS/RANGE BETWEEN`)

Default frame = `RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` when `ORDER BY` exists.

```sql
SUM(amount) OVER (ORDER BY day
  ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)   -- rolling 3-day sum
```

- `ROWS` = physical rows. `RANGE` = rows with equal ORDER BY values (peers).
- `UNBOUNDED PRECEDING/FOLLOWING`, `CURRENT ROW`, `n PRECEDING/FOLLOWING`.

## 4. Filtering & dedupe with window functions

Subquery the windowed query — you can't use window functions in WHERE/GROUP BY.

```sql
-- Top 2 salaries per department (classic!)
SELECT * FROM (
  SELECT e.*, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
  FROM employees e
) t WHERE rn <= 2;
```

```sql
-- Deduplicate keeping the most recent row per key
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY updated_at DESC) rn
  FROM user_sessions
) t WHERE rn = 1;
```

## 5. Window function vs GROUP BY vs aggregate

| | GROUP BY | Window fn |
|---|---|---|
| Row count | collapses | preserves |
| Access to detail rows | no | yes (frame/LAG/LEAD) |
| Use | bulk aggregates | running totals, rankings, deltas |

## 6. Rapid-fire answers they probe

**Q: Can a window function reference another window function?**
Not directly in same SELECT — nest in subquery/CTE.

**Q: Why is an aggregate-only SUM with a frame different from GROUP BY SUM?**
Window SUM is cumulative over the frame per row; GROUP BY gives one total per group.

**Q: Where can't you put a window function?** WHERE, GROUP BY, HAVING (evaluation order) — put it in SELECT, then filter outside.

## Exercises

1. Compute a 7-day rolling average of sales per region.
2. Get the 5 most-recent purchases per customer.
3. Return `sales - LAG(sales)` as the daily delta, ordering by date.
4. Find top-3 per group with DENSE_RANK vs ROW_NUMBER and explain row-count difference.