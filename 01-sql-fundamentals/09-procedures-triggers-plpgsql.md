# Stored Procedures, Functions, Triggers & PL/pgSQL

The "can you actually write server-side code" gate. Every block below is valid PostgreSQL — syntax differences for MySQL noted.

## 1. SQL functions vs PL/pgSQL functions vs procedures

| Kind | Returns | Can run SQL only? | Transaction control |
|---|---|---|---|
| `CREATE FUNCTION` (SQL) | a value/table | yes | no COMMIT/ROLLBACK |
| `CREATE FUNCTION` (plpgsql) | value/table, variables, loops | no — imperative | no COMMIT/ROLLBACK inside |
| `CREATE PROCEDURE` | nothing | n/a | **yes** — may COMMIT/ROLLBACK |

Procedures exist (PG 11+) for things that must manage transactions (batch jobs); functions compose into queries (`SELECT fn()`).

## 2. PL/pgSQL — anatomy of a function

```sql
CREATE OR REPLACE FUNCTION raise_salary(emp int, how_much NUMERIC)
RETURNS NUMERIC
LANGUAGE plpgsql AS $$
DECLARE
  new_sal NUMERIC;
BEGIN
  UPDATE employees SET salary = salary + how_much WHERE emp_id = emp
  RETURNING salary INTO new_sal;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'employee % not found', emp;
  END IF;
  RETURN new_sal;
END $$;
```
- `$$` dollar-quoting (avoids quote-escaping).
- `RETURNING ... INTO` captures the updated value.
- `RAISE EXCEPTION` → abort + rollback for this statement's effect already visible? For the *whole* caller's transaction, yes unless caught.
- `NOT FOUND` is a special variable telling whether the last `UPDATE/SELECT INTO` matched.

MySQL `DELIMITER` analog for the same idea (procedures/triggers):
```sql
DELIMITER //
CREATE PROCEDURE raise_salary(p_emp INT, p_amt DECIMAL)
BEGIN
  UPDATE employees SET salary = salary + p_amt WHERE emp_id = p_emp;
  SELECT salary FROM employees WHERE emp_id = p_emp;
END//
DELIMITER ;
```

## 3. Table-valued / set-returning functions (`RETURNS TABLE`)

```sql
CREATE OR REPLACE FUNCTION dept_roster(d int)
RETURNS TABLE(name text, salary NUMERIC)
LANGUAGE SQL AS $$
  SELECT e.name, e.salary FROM employees e WHERE e.dept_id = d ORDER BY salary DESC;
$$;
SELECT * FROM dept_roster(1);
-- >>> Ivan 125000 / Alice 120000 / Bob 110000
```
Used as a virtual table in `FROM` — the standard "reusable query" answer.

## 4. Triggers — fire on data changes

Structure: a trigger function returns `trigger`, then the trigger is bound to an event.

```sql
CREATE OR REPLACE FUNCTION audit_employee_salary()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (TG_OP = 'UPDATE' AND OLD.salary IS DISTINCT FROM NEW.salary) THEN
    INSERT INTO salary_audit(emp_id, old_sal, new_sal, changed_at)
    VALUES (NEW.emp_id, OLD.salary, NEW.salary, now());
  END IF;
  RETURN NEW;           -- PG requires this (NEW/OLD variables)
END $$;

CREATE TRIGGER trg_salary_audit
AFTER UPDATE OF salary ON employees
FOR EACH ROW EXECUTE FUNCTION audit_employee_salary();
```

```sql
CREATE TABLE salary_audit(emp_id int, old_sal NUMERIC, new_sal NUMERIC, changed_at timestamptz);

UPDATE employees SET salary = 99999 WHERE emp_id = 1;
SELECT old_sal, new_sal FROM salary_audit;
-- >>> 120000 -> 99999 (verify via audit table)
```

**Trigger timing table (recite):**

| Clause | Meaning |
|---|---|
| `BEFORE` | run before insert/update/delete — can veto/rewrite the row |
| `AFTER` | run after — audit, no row veto |
| `INSTEAD OF` | on **views** — supply the write logic (updatable-views gap) |
| `FOR EACH ROW` vs `FOR EACH STATEMENT` | per-row vs once per statement (statement-level sees whole batch) |

Key fact: **`BEFORE DELETE` returning NULL aborts the delete** for that row; `AFTER` cannot.

## 5. PL/pgSQL control flow you'll be asked to sketch

```sql
CREATE OR REPLACE FUNCTION even_emp_ids()
RETURNS TABLE(emp_id int) LANGUAGE plpgsql AS $$
BEGIN
  FOR e IN SELECT e.emp_id FROM employees e ORDER BY e.emp_id LOOP
    IF MOD(e, 2) = 0 THEN
      RETURN NEXT e;            -- appends a row to the result
    END IF;
  END LOOP;
  RETURN;
END $$;
```

## 6. Pros/cons & interview verdict

| Argument | Say |
|---|---|
| Pros | logic near data; atomic (one round trip); less app↔DB chatter; uniform enforcement across clients |
| Cons | hard to version/test alongside app code; skills lock-in; debugging pain; scaling = code on the DB tier |
| Verdict line | "Use the DB for **integrity enforced in-DB** (constraints, triggers that guarantee invariants, RLS); keep business orchestration in the app; use a function when a complex query must be reused atomically or a trigger is the only correct guard." |

## 7. Quick-fire

**Q: Trigger vs CHECK constraint for salary >= 0?** CHECK is declarative + indexable-friendly and cheaper; a trigger only when logic needs cross-row/cross-table checks (but a constraint/trigger on the same invariant — prefer constraints, use triggers for auditing).

**Q: Can a trigger call another trigger?** Yes (cascading triggers) — beware infinite loops and statement recursion limits; a flag/`session_replication_role` typically guards.

**Q: `NEW` vs `OLD`?** `NEW` = post-change row (INSERT/UPDATE), `OLD` = pre-change (UPDATE/DELETE); trigger types that don't supply a variable give NULL.

## Exercises

1. Write a `BEFORE INSERT` validation trigger that rejects tax < 0 and sets a default; test the rejection.
2. Create a function that returns the second-highest salary per department and query it with `SELECT`.
3. Convert a 10-row report query into a `RETURNS TABLE` function and call it inside a larger JOIN to show composability.