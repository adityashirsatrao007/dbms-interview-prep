# Subqueries, CTEs, and Set Operations

## 1. Subquery — placement

A subquery (inner query) can appear in `SELECT`, `FROM`, `WHERE`, `HAVING`, and even `JOIN ON`.

```sql
-- Scalar subquery (returns one value) in SELECT
SELECT name, (SELECT MAX(salary) FROM employees) AS max_sal
FROM employees;

-- Row subquery in WHERE
SELECT * FROM employees
WHERE (dept_id, salary) = (SELECT dept_id, MAX(salary) FROM employees WHERE dept_id = 10 GROUP BY dept_id);

-- Table subquery in FROM (derived table)
SELECT dept_id, cnt
FROM (SELECT dept_id, COUNT(*) cnt FROM employees GROUP BY dept_id) t
WHERE cnt > 3;
```

## 2. Correlated vs. Non-correlated

| | Non-correlated | Correlated |
|---|---|---|
| Runs once | Yes (result materialized once) | No, re-evaluated **per outer row** |
| Independent | Yes | References outer query columns |
| Performance | Fast | O(N×M) worst case — can be slow |

```sql
-- Correlated: per outer employee, check salary vs dept avg
SELECT e.name
FROM employees e
WHERE e.salary > (
  SELECT AVG(salary) FROM employees d WHERE d.dept_id = e.dept_id
);
```

> Interviewers will ask: *"Why is a correlated subquery slower?"* → it executes once per candidate row of the outer query.

## 3. EXISTS / NOT EXISTS

- `EXISTS` stops at the **first** matching row (short-circuit). No `NULL` pitfalls.
- Frequently rewritten by the optimizer into a semi-join.
- Prefer over `IN` when the list can contain NULLs or is huge.

```sql
SELECT d.dept_name
FROM departments d
WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id);
```

## 4. Set operations

```sql
UNION        -- dedupe, sorted commonly
UNION ALL    -- keep duplicates, faster
INTERSECT    -- rows in both (distinct)
EXCEPT       -- rows in A not in B  (MINUS in Oracle)
```

**Rules:**
- Same number & compatible types of columns.
- `UNION` does a DISTINCT pass (extra sort) — use `UNION ALL` unless dedupe needed.

```sql
-- Employees who are also customers
SELECT email FROM employees
INTERSECT
SELECT email FROM customers;

-- Products never ordered
SELECT product_id FROM products
EXCEPT
SELECT product_id FROM order_items;
```

## 5. Common Table Expressions (CTEs)

```sql
WITH dept_stats AS (
  SELECT dept_id, AVG(salary) avg_sal, COUNT(*) cnt
  FROM employees
  GROUP BY dept_id
),
top_depts AS (
  SELECT dept_id FROM dept_stats WHERE cnt > 5
)
SELECT e.name, e.salary
FROM employees e
JOIN top_depts t ON e.dept_id = t.dept_id;

-- Recursive CTE (hierarchies): self-referencing with base + recursive member
WITH RECURSIVE mgr_tree AS (
  SELECT emp_id, name, manager_id, 1 AS lvl
  FROM employees WHERE manager_id IS NULL       -- anchor
  UNION ALL
  SELECT e.emp_id, e.name, e.manager_id, mt.lvl + 1
  FROM employees e JOIN mgr_tree mt ON e.manager_id = mt.emp_id  -- recursive step
)
SELECT * FROM mgr_tree;
```

### CTE vs subquery
- CTE is reusable in the same query, readable, and `RECURSIVE` enables trees.
- CTEs can be **materialized** (PostgreSQL pre-12) or inlined (PG 12+ optimizer decision) — so a CTE is **not** a guaranteed performance win; measure.
- `WITH cte AS MATERIALIZED`/{vs} focus on your optimizer version.

## 6. Common interview problems solved in one line

- **Second highest salary**: `SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);`
- **Department max salary per dept**: correlated subquery or window `RANK()`.
- **Nth highest**: `LIMIT 1 OFFSET n-1` with `ORDER BY`.
- **Consecutive rows** (LeetCode "consecutive numbers"): self-joins or `LAG()` window.

## Exercises

1. Rewrite `NOT IN (SELECT ...)` as `NOT EXISTS` and as a LEFT-JOIN anti-join; note NULL behavior differences.
2. Build a recursive CTE for an org chart given `(emp_id, manager_id)`.
3. Explain when the optimizer can push a correlated subquery to a semijoin.