-- =====================================================================
-- LIVE CONCURRENCY LABS — run against the seeded schema.
-- Requires TWO psql sessions (terminal A + B) to experience the
-- anomalies PostgreSQL prevents/allows. Read each LAB, then check.
-- =====================================================================

-- ------------------------------------------------------------------
-- LAB 1: READ COMMITTED — two txns, you see COMMITTED-only data.
-- SESSION A:
BEGIN;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 1;
-- (wait; do NOT commit yet)

-- SESSION B (second terminal):
BEGIN;
SELECT salary FROM employees WHERE emp_id = 1;   -- still 120000 (A uncommitted)
-- If you tried READ COMMITTED semantics: no dirty read ever in PG.

-- SESSION A:
COMMIT;

-- SESSION B:
SELECT salary FROM employees WHERE emp_id = 1;   -- 121000 (new snapshot per statement)
ROLLBACK;
-- Takeaway: at READ COMMITTED, each statement gets a fresh snapshot,
-- so a non-repeatable read is possible across two SELECTs.
-- ------------------------------------------------------------------

-- ------------------------------------------------------------------
-- LAB 2: REPEATABLE READ — same read twice = same snapshot.
-- SESSION A:
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT salary FROM employees WHERE emp_id = 2;   -- 110000

-- SESSION B:
UPDATE employees SET salary = 115000 WHERE emp_id = 2; COMMIT;   -- succeeds

-- SESSION A:
SELECT salary FROM employees WHERE emp_id = 2;   -- STILL 110000 (snapshot!)
ROLLBACK;
-- Takeaway: snapshot per transaction -> repeatable.
-- ------------------------------------------------------------------

-- ------------------------------------------------------------------
-- LAB 3: Lost update at REPEATABLE READ — read-modify-write collision.
-- SESSION A:
BEGIN ISOLATION LEVEL REPEATABLE READ;
SELECT balance_text IS NULL FROM employees WHERE emp_id=3;  -- just a touch
-- SESSION B:  (do the below instead; two off-by-one users)
BEGIN ISOLATION LEVEL REPEATABLE READ;
SELECT salary FROM employees WHERE emp_id = 3;              -- 95000
-- SESSION A:
SELECT salary FROM employees WHERE emp_id = 3;              -- 95000
-- Now both compute "new = 95000 + 500".
-- SESSION A: UPDATE employees SET salary = 95500 WHERE emp_id = 3; COMMIT;
-- SESSION B: UPDATE employees SET salary = 95500 WHERE emp_id = 3;
--          -> ERROR: could not serialize access due to concurrent update
ROLLBACK;   -- B aborts instead of silently overwriting A = the MVCC guard
-- ------------------------------------------------------------------

-- ------------------------------------------------------------------
-- LAB 4: FOR UPDATE — pessimistic lock kills the race deterministically.
-- SESSION A:
BEGIN;
SELECT emp_id, salary FROM employees WHERE emp_id = 4 FOR UPDATE;   -- x-lock row
-- SESSION B:
BEGIN;
SELECT emp_id, salary FROM employees WHERE emp_id = 4 FOR UPDATE;   -- BLOCKS here
-- SESSION A:  UPDATE employees SET salary = 89000 WHERE emp_id = 4; COMMIT;
-- SESSION B: unlock happens at A's COMMIT; B now sees the new value.
ROLLBACK;
-- ------------------------------------------------------------------

-- ------------------------------------------------------------------
-- LAB 5: DEADLOCK — two waiters on each other's locks.
-- SESSION A:
BEGIN;
UPDATE employees SET salary = salary + 100 WHERE emp_id = 5;
-- SESSION B:
BEGIN;
UPDATE employees SET salary = salary + 100 WHERE emp_id = 6;
-- SESSION A: UPDATE employees SET salary = salary + 100 WHERE emp_id = 6;  (BLOCKS)
-- SESSION B: UPDATE employees SET salary = salary + 100 WHERE emp_id = 5;
--          -> FATAL: deadlock detected; ERROR: deadlock detected (one side aborted)
-- One txn is auto-rolled-back; the survivor commits. 
-- SESSION A: ROLLBACK;   (or COMMIT if you survived)
-- ------------------------------------------------------------------

-- ------------------------------------------------------------------
-- LAB 6: SERIALIZABLE + SSI — write-skew trapped.
-- Setup: two rows of the same CHECK-guarded invariant (on_call = 1 must stay).
-- SESSION A:
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT COUNT(*) FROM employees;      -- establishes predicate
-- SESSION B:
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT COUNT(*) FROM employees;
-- SESSION A: UPDATE employees SET salary=99000 WHERE emp_id=3; COMMIT;
-- SESSION B: UPDATE employees SET salary=89000 WHERE emp_id=4; COMMIT;
--          -> serializing B may abort (ERROR: could not serialize access)
-- In SSI, that abort is the correct behavior for a lost-serialization story.
-- ------------------------------------------------------------------

-- =====================================================================
-- VALIDATION NOTES
-- =====================================================================
-- After any lab, reset to seed values:
-- UPDATE employees SET salary = CASE emp_id WHEN 1 THEN 120000 WHEN 2 THEN 110000
--   WHEN 3 THEN 95000 WHEN 4 THEN 88000 WHEN 5 THEN 78000 WHEN 6 THEN 82000
--   WHEN 7 THEN 70000 WHEN 8 THEN 65000 WHEN 9 THEN 125000 WHEN 10 THEN 92000 END;