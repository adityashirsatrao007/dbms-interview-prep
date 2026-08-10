-- =====================================================================
-- JOINS — runnable against 00-setup.sql, with expected output shown.
-- =====================================================================

-- 1. INNER JOIN — only rows with matches on both sides (6 rows: emp 2,9,1 in Eng... wait 3 eng)
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.emp_id;
-- >>> OUTPUT (10 rows — every employee has a valid dept):
--    Alice     | Engineering
--    Bob       | Engineering
--    Carol     | Sales
--    Dave      | Sales
--    Eve       | Marketing
--    Frank     | Marketing
--    Grace     | HR
--    Heidi     | HR
--    Ivan      | Engineering
--    Judy      | Sales

-- 2. LEFT JOIN — all left rows; departmental-less employees still appear
INSERT INTO employees (emp_id, name, dept_id, manager_id, salary, hire_date, city)
VALUES (11, 'NoDept', NULL, NULL, 50000, '2024-06-01', 'Pune');

SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.emp_id;
-- >>> OUTPUT (11 rows; NoDept's dept_name is NULL):
--    NoDept | (null)

-- 3. ANTI-JOIN — employees with NO department (= LEFT JOIN + IS NULL)
SELECT e.name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
-- >>> OUTPUT:
--    NoDept

-- 4. SELF JOIN — employee + manager names
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id
ORDER BY e.emp_id;
-- >>> OUTPUT:
--    Alice  | (null)
--    Bob    | Alice
--    Carol  | Alice
--    Dave   | Carol
--    Eve    | Alice
--    Frank  | Eve
--    Grace  | Alice
--    Heidi  | Grace
--    Ivan   | Bob
--    Judy   | Carol
--    NoDept | (null)

-- 5. CROSS JOIN (engineers × departments) — 3 engineers × 4 depts = 12 rows
SELECT e.name, d.dept_name
FROM employees e CROSS JOIN departments d
WHERE e.dept_id = 1;

-- 6. The classic LEFT-JOIN bug: filtering a b-table column in WHERE
--    demotes the LEFT JOIN to an INNER JOIN.
SELECT e.name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
WHERE d.location IS NOT NULL;          -- NoDept excluded -> acts like INNER
-- >>> OUTPUT:
--    (10 rows; NoDept missing despite LEFT JOIN)

DELETE FROM employees WHERE emp_id = 11;  -- cleanup test row