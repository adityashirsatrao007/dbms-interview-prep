# SQL Joins — The Complete Guide

> One of the most-tested areas. Know each join's **set semantics**, its **diagram**, and the **NULL behavior**.

## 1. The sample tables (used throughout)

```sql
employees (emp_id, name, dept_id)
departments (dept_id, dept_name)
```

## 2. INNER JOIN

Only matching rows from both sides.

```sql
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;
```

- Missing match on either side → row excluded.
- This is the default: `JOIN` == `INNER JOIN`.

## 3. LEFT / RIGHT / FULL OUTER JOIN

```sql
LEFT  JOIN  -- all left rows + matches; unmatched right cols become NULL
RIGHT JOIN  -- all right rows + matches; unmatched left cols become NULL
FULL  JOIN  -- all rows both sides; unmatched side NULL
```

**Key interview fact:** for `LEFT JOIN`, the right side columns are `NULL` for unmatched left rows — that's the standard trick for "records present in A but not in B" via `WHERE b.id IS NULL`.

### Anti-join pattern (A - B)

```sql
SELECT e.*
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;     -- employees with no department
```

Better equivalent: `WHERE e.dept_id NOT IN (SELECT dept_id FROM departments)` or `NOT EXISTS` (safe with NULLs).

## 4. CROSS JOIN (Cartesian product)

```sql
SELECT * FROM a CROSS JOIN b;   -- |A| × |B| rows
SELECT * FROM a, b;             -- old-style comma cross join
```

Used for generating combinations (e.g., all product × week pairs in reporting).

## 5. SELF JOIN

Join a table to itself — needed for hierarchical/relational data in one table:

```sql
SELECT e.name AS emp, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;
```

Always **alias** the table twice. LEFT JOIN to keep employees without managers (CEO).

## 6. NATURAL JOIN

Join on all same-named columns automatically.

```sql
SELECT * FROM employees NATURAL JOIN departments;
```

**Do not use in interviews/code** — implicit join keys, silently dangerous; an accidental common column breaks the query. Name it in a "what's wrong here?" stance.

## 7. The three-way / multi-table join

```sql
SELECT o.order_id, c.name, p.product_name
FROM orders o
JOIN customers c  ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p   ON oi.product_id = p.product_id;
```

Joins are binary operators; you chain them left-to-right, the optimizer picks the join order.

## 8. Equivalence & optimizer notes

- `INNER JOIN` and `LEFT JOIN` on the SAME condition → different results (LEFT keeps non-matches).
- A `WHERE` filter on a LEFT-joined right table's column effectively converts it to INNER JOIN — **classic bug**:
  ```sql
  SELECT * FROM a LEFT JOIN b ON a.id=b.a_id WHERE b.x IS NOT NULL  -- becomes inner join
  ```
  Put filtering on the preserved side in the `ON` clause or in a subquery, not `WHERE`.

## 9. Join vs. subquery

| | JOIN | Subquery |
|---|---|---|
| Readability | better for multi-column / multi-table | better for scalar checks |
| Performance | usually similar; optimizer flattens EXISTS/IN | correlated subqueries can be slower |
| Use case | need columns from both tables | only need existence/match check (`EXISTS`) |

Prefer `EXISTS`/`NOT EXISTS` over `IN`/`NOT IN` when `NULL`-safety matters and lists are large.

## 10. Questions they ask

**Q: Difference between INNER and LEFT JOIN?** (set semantics above)

**Q: What's a self join used for?** manager-employee, adjacency lists, row-to-column comparisons.

**Q: Why does LEFT JOIN sometimes return more rows than the left table?** Because a matching right row can match **multiple** left rows (1:N). Dedupe with `SELECT DISTINCT` or aggregate.

**Q: How do you find employees whose salary is above their department average?**
```sql
SELECT e.name, e.salary, d.avg_sal
FROM employees e
JOIN (SELECT dept_id, AVG(salary) avg_sal FROM employees GROUP BY dept_id) d
  ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_sal;
```

**Q: Rows in A not in B — 4 ways?**
1. `LEFT JOIN ... WHERE b.id IS NULL`
2. `NOT IN (subquery)` (careful: NULLs in subquery result → empty set)
3. `NOT EXISTS (subquery)`
4. `EXCEPT` (set op) — `SELECT ... FROM a EXCEPT SELECT ... FROM b`

## Exercises

1. Write "customers with no orders" using 3 different techniques.
2. Write a self join for a `categories` table with `parent_id`.
3. Explain why moving a right-table filter from `ON` to `WHERE` changes a LEFT JOIN's cardinality.