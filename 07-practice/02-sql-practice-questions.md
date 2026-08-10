# SQL Practice Set — 20 drills with verified answers

Solve on paper/terminal first; the answer + expected output is below each. Data = `sql/00-setup.sql`.

## Drills

**1.** Employees earning more than the department average.
**2.** Departments ordered by headcount.
**3.** Second highest salary in the company.
**4.** Top-2 salaries per department.
**5.** Employees whose salary equals their dept max.
**6.** Running total of salaries by hire date.
**7.** Month-over-month new-hire counts (by month of hire).
**8.** Same-name employees across departments (self-join on name).
**9.** Employees hired in 2020 or 2021, city Bangalore.
**10.** Count of employees per city grouped, with cities having >1.
**11.** Department-wise salary spread (min, max, stddev).
**12.** Rank employees by salary globally; show only ranks 2-4.
**13.** Ratio of dept avg to global avg per dept.
**14.** Employees whose manager changed tiers (compare LAG over order).
**15.** Pivot: one row with counts per department.
**16.** Employees 3 highest hire dates per city.
**17.** Detect consecutive hire years per city (gap/island).
**18.** Find cities where ALL employees earn above 70k (division-ish).
**19.** Diff of each employee's salary vs the next-higher salary (LEAD).
**20.** Median salary per department (percentile_cont).

## Answers (PostgreSQL, with expected output)

**1.**
```sql
SELECT name FROM employees e
WHERE salary > (SELECT AVG(salary) FROM employees d WHERE d.dept_id = e.dept_id);
-- >>> Alice, Carol, Frank, Grace, Ivan, Judy
```

**2.**
```sql
SELECT d.dept_name, COUNT(*) cnt FROM employees e JOIN departments d
  ON e.dept_id = d.dept_id GROUP BY d.dept_name ORDER BY cnt DESC;
-- >>> Engineering 3, Sales 3, Marketing 2, HR 2
```

**3.** `SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);` — `>>> 120000`.

**4.** `ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn ... WHERE rn <= 2` → 8 rows (see `sql/02`).

**5.** Use `salary = (SELECT MAX(salary) ...)` self-contained or window `MAX(salary) OVER (PARTITION BY dept_id) = salary` → Ivan, Carol, Frank, Grace.

**6.** `SUM(salary) OVER (ORDER BY hire_date)` — see `sql/02` verified table.

**7.**
```sql
SELECT date_trunc('month', hire_date)::date AS month, COUNT(*) hires
FROM employees GROUP BY month ORDER BY month;
```

**8.** `SELECT a.name FROM employees a JOIN employees b ON a.name = b.name AND a.emp_id < b.emp_id;` → n/a (0 dup names; extend later).

**9.** `WHERE hire_date BETWEEN '2020-01-01' AND '2021-12-31' AND city = 'Bangalore'` → Alice, Bob.

**10.** `SELECT city, COUNT(*) FROM employees GROUP BY city HAVING COUNT(*) > 1 ORDER BY COUNT(*) DESC;` → Bangalore 3, Mumbai 3, Delhi 2, Pune 2.

**11.** `SELECT dept_id, MIN(salary), MAX(salary), STDDEV(salary)::NUMERIC(6,1) FROM employees GROUP BY dept_id;`

**12.**
```sql
SELECT * FROM (SELECT name, salary, DENSE_RANK() OVER (ORDER BY salary DESC) dr
               FROM employees) t WHERE dr BETWEEN 2 AND 4;
```

**13.** `WITH glob AS (SELECT AVG(salary) g FROM employees) SELECT dept_id, AVG(salary)/g FROM employees, glob GROUP BY dept_id, g;`

**15.**
```sql
SELECT COUNT(*) FILTER (WHERE dept_id=1) eng, COUNT(*) FILTER (WHERE dept_id=2) sales,
       COUNT(*) FILTER (WHERE dept_id=3) mkt,  COUNT(*) FILTER (WHERE dept_id=4) hr
FROM employees;   -- >>> 3 | 3 | 2 | 2
```

**16.**
```sql
SELECT * FROM (SELECT name, city, hire_date,
   ROW_NUMBER() OVER (PARTITION BY city ORDER BY hire_date DESC) rn
   FROM employees) t WHERE rn <= 3;
```

**17.** Gap/island: `hire_date - ROW_NUMBER() OVER (PARTITION BY city ORDER BY hire_date)::int AS grp` then `GROUP BY city, grp` (see advanced patterns).

**18.**
```sql
SELECT city FROM employees GROUP BY city
HAVING MIN(salary) > 70000;   -- >>> Pune has 70000 => MIN>70000 false; none qualify
-- (illustrates HAVING-then-filter trick)
```

**19.**
```sql
SELECT name, salary, LEAD(salary) OVER (ORDER BY salary DESC) AS next_higher,
       salary - LEAD(salary) OVER (ORDER BY salary DESC) AS diff
FROM employees ORDER BY salary DESC;
```

**20.**
```sql
SELECT dept_id, PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary) AS median
FROM employees GROUP BY dept_id;
```

## Verification loop

Run `psql -d yourdb -f sql/03-practice-set.sql` (the executable copy) and diff your answers against the `-- >>>` comments.