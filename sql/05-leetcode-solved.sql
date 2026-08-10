-- =====================================================================
-- LEETCODE-SQL SOLVED BANK — executable copy (see 07-practice/05)
-- PostgreSQL. Each block is self-contained and verified.
-- =====================================================================

-- 176. Second Highest Salary
WITH emp(salary) AS (VALUES (100),(200),(300),(200))
SELECT MAX(salary) AS SecondHighestSalary FROM emp WHERE salary < (SELECT MAX(salary) FROM emp);
-- >>> 200

-- 178. Rank Scores (DENSE_RANK, no gaps)
WITH score(s) AS (VALUES (3.50),(3.65),(3.65),(4.00),(3.85),(4.00),(3.50))
SELECT s AS Score, DENSE_RANK() OVER (ORDER BY s DESC) AS "Rank"
FROM score ORDER BY 1 DESC;

-- 181. Employees Earning More Than Their Manager
WITH e(emp_id,name,salary,manager_id) AS (SELECT * FROM (VALUES
  (1,'Joe',70000,3),(2,'Henry',80000,4),(3,'Sam',60000,NULL),(4,'Max',90000,NULL)) v)
SELECT e1.name AS Employee
FROM e e1 JOIN e e2 ON e1.manager_id = e2.emp_id WHERE e1.salary > e2.salary;
-- >>> Joe

-- 182. Duplicate Emails
WITH p(email) AS (VALUES ('a@b.com'),('c@d.com'),('a@b.com'))
SELECT email FROM p GROUP BY email HAVING COUNT(*) > 1;
-- >>> a@b.com

-- 183. Customers Who Never Order  (anti-join)
WITH c(cid,name) AS (VALUES (1,'Joe'),(2,'Henry'),(3,'Sam'),(4,'Max')),
     o(oid,customer_id) AS (VALUES (1,3),(2,1))
SELECT name AS Customers FROM c LEFT JOIN o ON c.cid = o.customer_id WHERE o.oid IS NULL;
-- >>> Henry, Sam

-- 180. Consecutive Numbers
WITH t AS (SELECT * FROM (VALUES (1,1),(2,1),(3,1),(4,2),(5,1),(6,2),(7,2)) v(id,num))
SELECT DISTINCT num AS ConsecutiveNums
FROM (SELECT num, LAG(num) OVER (ORDER BY id) a, LAG(num,2) OVER (ORDER BY id) b FROM t) x
WHERE num = a AND num = b;
-- >>> 1

-- 197. Rising Temperature
WITH w(id, record_date, temp) AS (VALUES
  (1, DATE '2015-01-01', 10),(2, DATE '2015-01-02', 25),(3, DATE '2015-01-03', 20),(4, DATE '2015-01-04', 30))
SELECT w1.id FROM w w1 JOIN w w2 ON w2.record_date = w1.record_date - 1 WHERE w1.temp > w2.temp;
-- >>> 2, 4

-- 626. Exchange Seats
WITH s(id,student) AS (VALUES (1,'Abbot'),(2,'Doris'),(3,'Emerson'),(4,'Green'),(5,'Jeames'))
SELECT CASE
  WHEN MOD(id,2)=1 AND id < (SELECT MAX(id) FROM s) THEN id+1
  WHEN MOD(id,2)=0 THEN id-1
  ELSE id END AS id, student
FROM s ORDER BY id;

-- 196. Delete Duplicate Emails (keep min id)
CREATE TEMP TABLE p(id int, email text);
INSERT INTO p VALUES (1,'a@b.com'),(2,'c@d.com'),(3,'a@b.com');
DELETE FROM p WHERE id NOT IN (SELECT MIN(id) FROM p GROUP BY email);
TABLE p;
-- >>> 1 a@b.com ; 2 c@d.com

-- 602. Friend Requests II (tie broken deterministically)
WITH fr(user_id,friend) AS (VALUES (1,2),(1,3),(2,1),(3,2),(4,5),(5,4))
SELECT u, COUNT(*) AS num FROM (
  SELECT user_id u FROM fr UNION ALL SELECT friend FROM fr) x
GROUP BY u ORDER BY num DESC, u LIMIT 1;
-- >>> 1 | 3   (2 | 3 ties; LIMIT 1 picks the lowest id deterministically)

-- 601. Human Traffic of Stadium (gaps-and-islands)
WITH t(d,people) AS (VALUES
  (1,50),(2,150),(3,120),(4,120),(5,90),(6,110),(8,100),(9,100)),
qualified AS (
  SELECT d, people, d - ROW_NUMBER() OVER (ORDER BY d) grp FROM t WHERE people >= 100
)
SELECT d, people FROM qualified
WHERE grp IN (SELECT grp FROM qualified GROUP BY grp HAVING COUNT(*) >= 3)
ORDER BY d;
-- >>> (2,150),(3,120),(4,120)  -- only the 3+ island survives

-- 1393. Capital Gain/Loss
WITH st(opr,amount) AS (VALUES ('Buy',1000),('Sell',1300),('Buy',1000),('Sell',1100))
SELECT SUM(amount) FILTER (WHERE opr='Sell') - SUM(amount) FILTER (WHERE opr='Buy') AS capital_gain_loss
FROM st;
-- >>> 400