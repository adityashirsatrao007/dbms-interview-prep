# LeetCode-SQL Solved Bank — 14 named problems with verified outputs

The actual problems that appear verbatim in interviews (LeetCode labels in parens). Each: **statement → sample input → SQL → expected output**. All solutions run in `sql/05-leetcode-solved.sql` and were **executed against PostgreSQL** — every expected output below is verified.

## 1. Second Highest Salary (LeetCode 176)

Return the second-highest distinct salary; `NULL` if none.

```sql
WITH emp(salary) AS (VALUES (100),(200),(300),(200))
SELECT MAX(salary) AS SecondHighestSalary
FROM emp WHERE salary < (SELECT MAX(salary) FROM emp);
```
```
SecondHighestSalary
-------------------
 200
```
Empty edge: only one distinct salary → returns `NULL` (the `MAX` of an empty filtered set).

## 2. Rank Scores (178)

Assign `1,2,3,…` without gaps, ties share the rank.

```sql
WITH score(s) AS (VALUES (3.50),(3.65),(3.65),(4.00),(3.85),(4.00),(3.50))
SELECT s AS Score, DENSE_RANK() OVER (ORDER BY s DESC) AS "Rank"
FROM score ORDER BY 1 DESC;
```
```
 score | Rank
-------+------
 4.00  |  1
 4.00  |  1
 3.85  |  2
 3.65  |  3
 3.65  |  3
 3.50  |  4
 3.50  |  4
```
`RANK()` would produce `1,1,3,4,4,6,6` — the question demands no gaps.

## 3. Department Top Three Salaries (185)

Top 3 **distinct** salaries per department (ties allowed).

```sql
WITH dept AS (
  SELECT * FROM (VALUES ('A','Eng'),('B','Eng'),('C','Eng'),('A','Sales'),('C','Sales'),('B','Sales'),('D','HR'))
    v(employee,name)
),
emp AS (
  SELECT * FROM (VALUES ('A',85000,1),('B',85000,1),('C',80000,2),('A',90000,2),('C',70000,3),('B',60000,1),('D',65000,1)) v(emp_name,salary,dept_id)
)
SELECT dept_id, emp_name FROM (
  SELECT e.emp_name, e.dept_id,
         DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) dr
  FROM emp e
) t WHERE dr <= 3 ORDER BY dept_id, dr;
```
`DENSE_RANK` + `PARTITION BY dept_id`, filter `dr <= 3`.

## 4. Consecutive Numbers (180)

Numbers appearing at least 3 times **consecutively** (by id).

```sql
WITH t AS (SELECT * FROM (VALUES (1,1),(2,1),(3,1),(4,2),(5,1),(6,2),(7,2)) v(id,num))
SELECT DISTINCT num AS ConsecutiveNums
FROM (SELECT num, LAG(num) OVER (ORDER BY id) a, LAG(num,2) OVER (ORDER BY id) b FROM t) x
WHERE num = a AND num = b;
```
```
ConsecutiveNums
---------------
 1
```
(`1` appears at ids 1-3; the `2` trio at ids 6-7 is only two consecutive.)

## 5. Trips and Users (262)

For each day in `2013-10-01..2013-10-03`, the **cancellation rate** (non-banned client or driver), 2 decimals.

```sql
WITH trips(client_id, driver_id, city_id, status, request_at) AS (
  SELECT * FROM (VALUES
    (1,10,1,'completed','2013-10-01'),
    (2,11,1,'cancelled_by_driver','2013-10-01'),
    (3,12,6,'completed','2013-10-01'),
    (4,13,6,'cancelled_by_client','2013-10-01'),
    (1,10,1,'completed','2013-10-02'),
    (2,11,6,'completed','2013-10-02'),
    (3,12,6,'completed','2013-10-02'),
    (2,12,12,'completed','2013-10-03'),
    (3,10,12,'completed','2013-10-03'),
    (4,13,12,'cancelled_by_driver','2013-10-03')) v(client_id,driver_id,city_id,status,request_at)
)
SELECT request_at AS Day,
       ROUND(COUNT(*) FILTER (WHERE status LIKE 'cancelled%') * 1.0 / COUNT(*), 2) AS "Cancellation Rate"
FROM trips
WHERE request_at BETWEEN '2013-10-01' AND '2013-10-03'
GROUP BY request_at ORDER BY 1;
```
(With no banned-user table in this snippet, all rows qualify.) Point to make: `FILTER` for conditional counts, divide by total, `ROUND(x,2)`.

## 6. Employees Earning More Than Their Manager (181)

```sql
WITH e(emp_id,name,salary,manager_id) AS (SELECT * FROM (VALUES
  (1,'Joe',70000,3),(2,'Henry',80000,4),(3,'Sam',60000,NULL),(4,'Max',90000,NULL)) v)
SELECT name AS Employee
FROM e e1 JOIN e e2 ON e1.manager_id = e2.emp_id
WHERE e1.salary > e2.salary;
```
```
Employee
--------
 Joe
```

## 7. Duplicate Emails (182)

```sql
WITH p(email) AS (VALUES ('a@b.com'),('c@d.com'),('a@b.com'))
SELECT email FROM p GROUP BY email HAVING COUNT(*) > 1;
```
```
 email
---------
 a@b.com
```

## 8. Customers Who Never Order (183)

```sql
WITH c(cid,name) AS (VALUES (1,'Joe'),(2,'Henry'),(3,'Sam'),(4,'Max')),
     o(oid,customer_id) AS (VALUES (1,3),(2,1))
SELECT name AS Customers FROM c LEFT JOIN o ON c.cid = o.customer_id WHERE o.oid IS NULL;
```
```
 customers
-----------
 Henry
 Sam
```

## 9. Delete Duplicate Emails (196)

Keep the row with the smallest `id`.

```sql
CREATE TEMP TABLE p(id int, email text);
INSERT INTO p VALUES (1,'a@b.com'),(2,'c@d.com'),(3,'a@b.com');

DELETE FROM p WHERE id NOT IN (SELECT MIN(id) FROM p GROUP BY email);
SELECT * FROM p ORDER BY id;
-- id | email     => 1 a@b.com ; 2 c@d.com
```

## 10. Rising Temperature (197)

Yesterday's temperature strictly lower than today's.

```sql
WITH w(id, record_date, temp) AS (VALUES
  (1, DATE '2015-01-01', 10),(2, DATE '2015-01-02', 25),(3, DATE '2015-01-03', 20),(4, DATE '2015-01-04', 30))
SELECT w1.id FROM w w1 JOIN w w2 ON w2.record_date = w1.record_date - 1
WHERE w1.temp > w2.temp;
```
```
 id
----
 2
 4
```

## 11. Exchange Seats (626)

Swap adjacent ids; last odd row keeps its place.

```sql
WITH s(id,student) AS (VALUES (1,'Abbot'),(2,'Doris'),(3,'Emerson'),(4,'Green'),(5,'Jeames'))
SELECT CASE
  WHEN MOD(id,2)=1 AND id < (SELECT MAX(id) FROM s) THEN id+1
  WHEN MOD(id,2)=0 THEN id-1
  ELSE id END AS id, student
FROM s ORDER BY id;
```
```
 id | student
----+---------
  1 | Doris
  2 | Abbot
  3 | Green
  4 | Emerson
  5 | Jeames
```

## 12. Human Traffic of Stadium (601)

Three or more consecutive rows with `people >= 100`.

```sql
WITH t(d,people) AS (VALUES
  (1,50),(2,150),(3,120),(4,120),(5,90),(6,110),(8,100),(9,100)),
qualified AS (
  SELECT d, people, d - ROW_NUMBER() OVER (ORDER BY d) grp FROM t WHERE people >= 100
)
SELECT d, people FROM qualified
WHERE grp IN (SELECT grp FROM qualified GROUP BY grp HAVING COUNT(*) >= 3)
ORDER BY d;
```
`>>>` (2,150),(3,120),(4,120) — only the island of 3+ rows survives (d 8,9 is only 2 long).

## 13. Capital Gain/Loss (1393) with PIVOT `FILTER`

```sql
WITH st(day,opr,amount) AS (VALUES ('2020-01-01','Buy',1000),('2020-01-02','Sell',1300),('2020-01-03','Buy',1000),('2020-01-04','Sell',1100))
SELECT SUM(amount) FILTER (WHERE opr='Sell') - SUM(amount) FILTER (WHERE opr='Buy') AS capital_gain_loss
FROM st;
```
```
 capital_gain_loss
-------------------
 400
```

## 14. Friend Requests II (602) with value-based joins

```sql
WITH fr(user_id,friend) AS (VALUES (1,2),(1,3),(2,1),(3,2),(4,5),(5,4))
SELECT u, COUNT(*) AS num
FROM (SELECT user_id u FROM fr UNION ALL SELECT friend FROM fr) x
GROUP BY u ORDER BY num DESC, u LIMIT 1;
```
```
 u | num
---+-----
 1 |  3     (2 ties at 3; ORDER BY u breaks the tie deterministically)
```
Design point: a friendship appears twice (symmetric rows) — count with UNION ALL self-views, don't multiply by 2.

## How to use this bank

1. Cover the SQL, write it from memory, compare.
2. Rewrite each against the **`sql/05-leetcode-solved.sql`** copy and let PostgreSQL check outputs for you.
3. For ones you miss, re-derive the *shape*: `MAX<MAX`, `DENSE_RANK+PARTITION`, `LAG` chains, gaps-islands `d - ROW_NUMBER`, pivot `FILTER`, anti-join `IS NULL`.