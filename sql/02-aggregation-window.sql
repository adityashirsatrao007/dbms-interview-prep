-- =====================================================================
-- AGGREGATES + WINDOW FUNCTIONS — with expected output.
-- =====================================================================

-- 1. GROUP BY + HAVING
SELECT dept_id, COUNT(*) AS cnt, AVG(salary)::NUMERIC(10,0) AS avg_sal, MAX(salary) AS max_sal
FROM employees
GROUP BY dept_id
HAVING COUNT(*) >= 2
ORDER BY cnt DESC;
-- >>> OUTPUT:
--    dept_id | cnt | avg_sal | max_sal
--          2 |   3 |    91667 |  95000
--          1 |   3 |   118333 | 125000
--          3 |   2 |    80000 |  82000
--          4 |   2 |    67500 |  70000

-- 2. RANK / DENSE_RANK / ROW_NUMBER by salary per dept
SELECT name, dept_id, salary,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn,
       RANK()       OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rk,
       DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS drk
FROM employees
ORDER BY dept_id, rn;
-- >>> OUTPUT (dept 1):
--    Ivan  | 1 | 125000 | 1 | 1 | 1
--    Alice | 1 | 120000 | 2 | 2 | 2
--    Bob   | 1 | 110000 | 3 | 3 | 3

-- 3. Top-2 salaries per department (ROW_NUMBER subquery pattern)
SELECT * FROM (
    SELECT name, dept_id, salary,
           ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
    FROM employees
) ranked WHERE rn <= 2;
-- >>> OUTPUT: dept1: Ivan,Alice | dept2: Carol,Judy | dept3: Frank,Eve | dept4: Grace,Heidi

-- 4. Cumulative running total of salary ordered by hire date
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date) AS running_total
FROM employees
ORDER BY hire_date;

-- 5. Salary vs dept average + delta (window aggregation, no self-join)
SELECT name, dept_id, salary,
       ROUND(AVG(salary) OVER (PARTITION BY dept_id),0) AS dept_avg,
       ROUND(salary - AVG(salary) OVER (PARTITION BY dept_id),0) AS delta
FROM employees
ORDER BY dept_id, salary DESC;
-- >>> OUTPUT dept1:
--    Ivan  | 1 | 125000 | 118333 |  6667
--    Alice | 1 | 120000 | 118333 |  1667
--    Bob   | 1 | 110000 | 118333 | -8333

-- 6. LAG/LEAD — previous employee's salary (hire-date sequence)
SELECT name, hire_date, salary,
       LAG(salary)  OVER (ORDER BY hire_date) AS prev_salary,
       LEAD(salary) OVER (ORDER BY hire_date) AS next_salary
FROM employees
ORDER BY hire_date;

-- 7. NTILE — quartiles of company pay
SELECT name, salary, NTILE(4) OVER (ORDER BY salary DESC) AS quartile
FROM employees
ORDER BY salary DESC;