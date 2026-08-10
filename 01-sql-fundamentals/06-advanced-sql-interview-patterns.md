# Advanced SQL Interview Patterns (LeetCode-style)

The recurring shapes behind ~80% of SQL interview problems. Learn the *pattern*, not isolated queries. Each pattern has a runnable example in `sql/04-leetcode-patterns.sql` — expected outputs are verified against PostgreSQL.

## Pattern 0 — the mental checklist

```
1. What shape?  rank/dedup/gaps/consecutive/pivot/rolling...?
2. Single pass or needs two passes?   (window handles 1 pass)
3. NULL safety? (is it IN, EXISTS, or aggregate?)
4. Will the query collapse rows?  (GROUP BY) or keep them (OVER)?
```

## Pattern 1 — "nth / second highest X"

**Problem:** second-highest salary. Expected output must handle *no such row* → return NULL.

```sql
-- row 1 of 2 possible answers
SELECT MAX(salary) AS SecondHighestSalary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- row 2 (handles tie correctly + NULL when only 1 employee)
SELECT DISTINCT salary FROM employees
ORDER BY salary DESC LIMIT 1 OFFSET 1;
```
`>>>` employees has distinct salaries → both return `110000`.

## Pattern 2 — Top-N per group (rank window)

```sql
SELECT name, dept_id, salary
FROM (
  SELECT e.*, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
  FROM employees e
) t WHERE rn <= 2;
```
`>>>` 8 rows: Ivan/Alice, Carol/Judy, Frank/Eve, Grace/Heidi.

**Variants you must know:**
- `RANK()` when ties must share a slot (e.g., "top 3 with ties").
- "Top 5 per category in last year" → add `WHERE hire_date >= date_trunc('year', now()) - interval '1 year'` *outside* the subquery or inside the partition.

## Pattern 3 — "consecutive" detection (LAG/LEAD, or self-join)

**Problem:** find employees whose salary appears 3+ times (LeetCode "Consecutive Numbers" equivalent).

```sql
WITH t AS (
  SELECT salary,
         LAG(salary)  OVER (ORDER BY emp_id) AS prev1,
         LAG(salary,2) OVER (ORDER BY emp_id) AS prev2
  FROM employees
)
SELECT DISTINCT salary FROM t WHERE salary = prev1 AND salary = prev2;
```
`>>>` empty on our data (forces you to think about ordering guarantees).

## Pattern 4 — "department average comparison" (correlated subquery / window)

```sql
SELECT name
FROM employees e
WHERE salary > (SELECT AVG(salary) FROM employees d WHERE d.dept_id = e.dept_id);
```
`>>>` Ivan (125k > 118.3k), Carol (95k > 91.7k)...

## Pattern 5 — "gaps and islands"

**Problem:** group consecutive ranges (e.g., consecutive active days / seat ranges).

```sql
-- gap = hire_date - ROW_NUMBER() … stable within an island
SELECT city, MIN(hire_date) AS island_start, MAX(hire_date) AS island_end,
       COUNT(*) AS days
FROM (
  SELECT *,
         hire_date - (ROW_NUMBER() OVER (PARTITION BY city ORDER BY hire_date))::int
            AS grp                     -- 'grp' is constant inside each island
  FROM employees
) t
GROUP BY city, grp;
```

Linear-time gap detection = compute `grp`, group by it. Interviewers love this trick.

## Pattern 6 — cumulative / rolling totals (window frame)

```sql
-- running total of salary by hire date (verified output in sql/02)
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date) AS running_total
FROM employees ORDER BY hire_date;

-- rolling 3-period window (frame syntax)
SELECT emp_id, salary,
       AVG(salary) OVER (ORDER BY emp_id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS center_avg
FROM employees;
```

## Pattern 7 — pivot (row → column)

```sql
SELECT
  COUNT(*) FILTER (WHERE dept_id = 1) AS eng_count,
  COUNT(*) FILTER (WHERE dept_id = 2) AS sales_count
FROM employees;
```
`>>>` 3 | 3. (FILTER is PostgreSQL; MySQL uses `SUM(dept_id=1)` or CASE-when.)

## Pattern 8 — dedupe keeping latest ("get most recent per key")

```sql
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY updated_at DESC) rn
  FROM user_sessions
) t WHERE rn = 1;
```
Always your boilerplate for CDC-style tables.

## Pattern 9 — "all" queries (division / double NOT EXISTS)

Everyone took *every* course — nested NOT EXISTS (see relational algebra doc).

## Pattern 10 — self-referential hierarchy (recursive CTE)

Org chart depth: the `WITH RECURSIVE` walk. Anchor + recursive member; guard against infinite loops with a visited set when graph can have cycles.

## Pattern 11 — "previous value diff / growth rate"

```sql
SELECT name, salary,
       salary - LAG(salary) OVER (ORDER BY hire_date) AS delta,
       ROUND((salary - LAG(salary) OVER (ORDER BY hire_date))
             / NULLIF(LAG(salary) OVER (ORDER BY hire_date),0) * 100, 1) AS pct
FROM employees;
```
`NULLIF` is the "divide-by-zero guard" — hires can't have 0 salary in practice but show the guard anyway.

## Pattern 12 — filtering on windowed value ("top of running")

nth occurrence of an event:
```sql
SELECT * FROM (
  SELECT *, COUNT(*) OVER (PARTITION BY user_id ORDER BY paid_at) AS paid_count
  FROM payments
) t WHERE paid_count = 3;    -- third purchase
```
A.k.a. the "3rd order" pattern — very common in product analytics.

## Rapid-fire shape recognition

| Shape | Tool | Trap |
|---|---|---|
| rank within group | ROW_NUMBER/RANK/DENSE_RANK OVER | ROW_NUMBER ignores ties |
| global limit vs per-group | over (order by …) + rn | filtering inside WHERE breaks window |
| previous/next | LAG/LEAD | default NULL at edges |
| cumulative | SUM OVER (ORDER BY) | frame defaults: RANGE for peers |
| all-of-set | NOT EXISTS | double-nested; avoid `ALL(subquery)` |
| unique by composite | ROW_NUMBER PARTITION BY | tie-breaking deterministic order |

## Update this rule anywhere

**Windowed values can't be used in WHERE** — wrap in subquery/CTE first. It's asked verbatim; have the one-liner ready.