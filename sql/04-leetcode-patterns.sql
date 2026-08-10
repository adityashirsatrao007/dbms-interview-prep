-- =====================================================================
-- LEETCODE-STYLE PATTERNS — each shape used in real interview problems.
-- Run against 00-setup.sql. See 01-sql-fundamentals/06 for explanations.
-- =====================================================================

-- P1. Consecutive values (salary appearing 3+ consecutive emp rows)
WITH ranked AS (
  SELECT emp_id, salary,
         LAG(salary)  OVER (ORDER BY emp_id) p1,
         LAG(salary,2) OVER (ORDER BY emp_id) p2
  FROM employees
)
SELECT DISTINCT salary FROM ranked WHERE salary = p1 AND salary = p2;
-- >>> (empty on seed data — add dup rows to see it fire)

-- P2. Gaps and islands (contiguous hire-date ranges per city)
WITH t AS (
  SELECT city, hire_date,
         hire_date - (ROW_NUMBER() OVER (PARTITION BY city ORDER BY hire_date))::int AS grp
  FROM employees
)
SELECT city, MIN(hire_date) island_start, MAX(hire_date) island_end, COUNT(*) n
FROM t GROUP BY city, grp ORDER BY city, island_start;

-- P3. MoM-style delta with LAG over month buckets
WITH m AS (
  SELECT to_char(date_trunc('month', hire_date), 'YYYY-MM') mnth, COUNT(*) hires
  FROM employees GROUP BY 1
)
SELECT mnth, hires,
       LAG(hires) OVER (ORDER BY mnth) prev_hires,
       hires - LAG(hires) OVER (ORDER BY mnth) AS delta
FROM m ORDER BY mnth;

-- P4. Third-purchase pattern: flag the nth event per key
WITH t AS (
  SELECT emp_id,
         ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY hire_date) ord
  FROM employees
)
SELECT * FROM t WHERE ord = 3;   -- 3rd hire in each department

-- P5. Latest row per key (CDC-style): simulate with hire_date as version
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY hire_date DESC) rn
  FROM employees) t WHERE rn = 1;

-- P6. Division: departments that contain employees at EVERY salary bucket
--     (nested NOT EXISTS skeleton; adapt buckets to a real dimension table)
SELECT d.dept_id
FROM departments d
WHERE NOT EXISTS (
  SELECT 1 FROM employees e
  WHERE e.dept_id = d.dept_id AND e.salary < (SELECT AVG(salary) FROM employees)
);

-- P7. Median via percentile (see practice set Q20)

-- P8. Pivot with dynamic-ish CASE (static columns)
SELECT
  SUM(CASE WHEN city = 'Bangalore' THEN 1 ELSE 0 END) bangalore,
  SUM(CASE WHEN city = 'Mumbai'    THEN 1 ELSE 0 END) mumbai,
  SUM(CASE WHEN city = 'Delhi'     THEN 1 ELSE 0 END) delhi,
  SUM(CASE WHEN city = 'Pune'      THEN 1 ELSE 0 END) pune
FROM employees;
-- >>> 3 | 3 | 2 | 2