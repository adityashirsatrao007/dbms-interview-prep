-- =====================================================================
-- PRACTICE SET — run after 00-setup.sql. Expected output noted below each.
-- Answers: see 07-practice/02-sql-practice-questions.md
-- =====================================================================

-- 1. Employees earning more than their department average
SELECT e.name, e.salary, d.avg_sal
FROM employees e
JOIN (SELECT dept_id, AVG(salary) avg_sal FROM employees GROUP BY dept_id) d
  ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_sal
ORDER BY e.name;
-- >>> Alice, Carol, Frank, Grace, Ivan, Judy
--     (every above-average earner; avg computed incl. the earner themselves)

-- 2. Departments by headcount
SELECT d.dept_name, COUNT(*) cnt
FROM employees e JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name ORDER BY cnt DESC;
-- >>> Engineering 3, Sales 3, Marketing 2, HR 2

-- 3. Second highest salary (NULL-safe on tiny tables)
SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);

-- 4. Top-2 salaries per department
SELECT name, dept_id, salary, rn FROM (
  SELECT name, dept_id, salary,
         ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
  FROM employees) t WHERE rn <= 2 ORDER BY dept_id, rn;

-- 5. Employees at their dept max (window version, no subquery)
SELECT name, dept_id, salary FROM (
  SELECT name, dept_id, salary,
         MAX(salary) OVER (PARTITION BY dept_id) dept_max
  FROM employees) t WHERE salary = dept_max ORDER BY dept_id;

-- 6. Running total by hire date
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date) running_total
FROM employees ORDER BY hire_date;

-- 7. New hires per month
SELECT to_char(date_trunc('month', hire_date), 'YYYY-MM') month, COUNT(*) hires
FROM employees GROUP BY 1 ORDER BY 1;

-- 10. Cities with more than 1 employee
SELECT city, COUNT(*) cnt FROM employees
GROUP BY city HAVING COUNT(*) > 1 ORDER BY cnt DESC;
-- >>> Bangalore 3, Mumbai 3, Delhi 2, Pune 2

-- 11. Salary spread per department
SELECT dept_id, MIN(salary)::NUMERIC(10,0) min_sal, MAX(salary)::NUMERIC(10,0) max_sal,
       STDDEV(salary)::NUMERIC(6,1) sd
FROM employees GROUP BY dept_id ORDER BY dept_id;

-- 15. Pivot (one row per attribute)
SELECT
  COUNT(*) FILTER (WHERE dept_id = 1) eng,
  COUNT(*) FILTER (WHERE dept_id = 2) sales,
  COUNT(*) FILTER (WHERE dept_id = 3) mkt,
  COUNT(*) FILTER (WHERE dept_id = 4) hr
FROM employees;
-- >>> 3 | 3 | 2 | 2

-- 18. Cities where everyone earns above 70k
SELECT city FROM employees GROUP BY city HAVING MIN(salary) > 70000;

-- 19. Salary gaps to next-higher earner
SELECT name, salary,
       LEAD(salary) OVER (ORDER BY salary DESC) next_higher,
       salary - LEAD(salary) OVER (ORDER BY salary DESC) AS diff
FROM employees ORDER BY salary DESC;

-- 20. Median salary per department
SELECT dept_id, PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary)::NUMERIC(10,0) median
FROM employees GROUP BY dept_id ORDER BY dept_id;