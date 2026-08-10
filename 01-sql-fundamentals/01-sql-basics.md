# SQL Basics

> Everything a DBMS interview expects from "SQL basics" — from SELECT syntax to the exact semantics every candidate is expected to nail.

## 1. Categories of SQL Commands

| Category | Purpose | Commands | Example |
|---|---|---|---|
| **DDL** | Define schema / structure | CREATE, ALTER, DROP, TRUNCATE, RENAME | `CREATE TABLE ...` |
| **DML** | Manipulate data | SELECT, INSERT, UPDATE, DELETE | `SELECT * FROM t;` |
| **DCL** | Control access | GRANT, REVOKE | `GRANT SELECT ON t TO u;` |
| **TCL** | Manage transactions | COMMIT, ROLLBACK, SAVEPOINT | `SAVEPOINT sp1;` |

> **Classic trap:** `TRUNCATE` is DDL (auto-commits, cannot be rolled back in MySQL, resets identity/AUTO_INCREMENT by default in many engines). `DELETE` is DML (row-by-row, fires triggers, can be rolled back).

## 2. SELECT Execution Order (vs. Writing Order)

Students memorize "FROM → WHERE → GROUP BY..." — interviewers love asking this.

### Written order
```
SELECT   ...
FROM     ...
WHERE    ...
GROUP BY ...
HAVING   ...
ORDER BY ...
LIMIT / OFFSET ...
```

### **Logical execution order**
```
1. FROM / JOIN           → build the working set (cross product, apply join conditions)
2. WHERE                 → filter rows
3. GROUP BY              → group rows
4. HAVING                → filter groups (aggregate conditions live here)
5. SELECT                → compute projected expressions / aliases
6. DISTINCT              → dedupe
7. ORDER BY              → sort
8. LIMIT / OFFSET        → paginate
```

**Implications that interviewers probe:**
- You can't use a `SELECT` alias in `WHERE` (evaluated earlier) but you CAN in `ORDER BY` and `HAVING`.
- `HAVING` can reference aggregate functions; `WHERE` cannot.
- `WHERE` filters rows *before* grouping, so filter cheap things in `WHERE` to shrink the group set.

## 3. WHERE — operators

```sql
= , != , <>, >, <, >=, <=
BETWEEN a AND b        -- inclusive on both ends
IN (list)              -- = ANY(list)
LIKE 'A%'              -- % any seq, _ single char
IS NULL / IS NOT NULL  -- never use = NULL !!
AND / OR / NOT
```

**Critical gotcha:** `NULL = NULL` evaluates to `UNKNOWN`, never `TRUE`. Comparisons with `NULL` yield `UNKNOWN`; rows with `UNKNOWN` in a `WHERE` are filtered out. That's why you need `IS NULL`. In `IN`, a `NULL` in the list still excludes unknown matches.

## 4. Aggregates

```sql
COUNT(*), COUNT(col)   -- COUNT(*) counts NULL rows; COUNT(col) doesn't
SUM, AVG, MIN, MAX
DISTINCT inside: COUNT(DISTINCT col)
```

- Aggregates ignore `NULL` except `COUNT(*)`.
- A query with an aggregate but **no GROUP BY** produces exactly one group → one row (even on an empty table: `COUNT`→0, `SUM`→NULL).

## 5. GROUP BY & HAVING

- Every non-aggregated column in `SELECT` must appear in `GROUP BY` (or the DB dedupes arbitrary — PostgreSQL rejects, MySQL 5.7 allows by default with only_full_group_by off, 8.0 defaults ON).
- `HAVING` filters groups AFTER aggregation: `HAVING COUNT(*) > 1` for duplicates.
- `WHERE` runs before grouping; a condition on an aggregate **must** go in `HAVING`.

```sql
SELECT dept_id, COUNT(*) AS emp_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*) > 5
ORDER BY emp_count DESC;
```

## 6. ORDER BY & LIMIT

```sql
ORDER BY col ASC | DESC, other_col ASC
LIMIT n OFFSET m      -- pg/mysql; SQL Server: TOP n / OFFSET FETCH; Oracle: ROWNUM/ FETCH FIRST
```

ORDER BY can sort by aggregate or alias (runs after SELECT).

## 7. INSERT / UPDATE / DELETE / UPSERT

```sql
-- INSERT: order of values must match columns
INSERT INTO t (a, b) VALUES (1, 2), (3, 4);
INSERT INTO t (a, b) SELECT x, y FROM s;      -- INSERT ... SELECT

-- UPDATE with join (differing syntax)
UPDATE employees e
SET salary = salary * 1.1
WHERE dept_id = 10;

-- PostgreSQL UPSERT
INSERT INTO t (id, name) VALUES (1, 'x')
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- MySQL UPSERT
INSERT ... VALUES ... ON DUPLICATE KEY UPDATE name = VALUES(name);

-- DELETE all vs TRUNCATE
DELETE FROM t;    -- logs every row, triggers run
TRUNCATE t;       -- DDL, fast, no per-row log, resets identity
```

## 8. SELECT * vs explicit columns

- Never `SELECT *` in production: unnecessary I/O, breaks when schema changes, can't use covering index-only scans properly.

## 9. Common quick-fire questions

**Q: Difference between HAVING and WHERE?**
WHERE filters rows pre-grouping (cannot use aggregates); HAVING filters post-grouping (can use aggregates). WHERE → GROUP BY → HAVING order.

**Q: Can you use an alias defined in SELECT inside WHERE?**
No — WHERE is evaluated before SELECT. Use HAVING for aggregated aliases or repeat the expression / subquery.

**Q: What does `SELECT COUNT(*)` return on an empty table?**
`0`. `SELECT COUNT(col)` also `0`. `SELECT SUM(col)` returns `NULL`.

**Q: NULL-safe equality in MySQL?** `<=>` in MySQL/`IS NOT DISTINCT FROM` in PostgreSQL.

**Q: How to fetch 2nd highest salary?**
```sql
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
-- or dense_rank() window approach (see advanced docs)
```

## Exercises

1. WRITE the logical evaluation order of a query with JOIN, WHERE, GROUP BY, HAVING, SELECT, ORDER BY, LIMIT.
2. Write a query that finds departments having more than 5 employees, sorted by count descending.
3. Verify with your local DB what an aggregate-only query returns on an empty table.