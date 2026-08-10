# DDL, DML, Constraints, Views, Indexes

## 1. DDL — CREATE / ALTER / DROP / TRUNCATE / RENAME

```sql
CREATE TABLE employees (
  emp_id     INT PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  dept_id    INT REFERENCES departments(dept_id),
  salary     DECIMAL(10,2) DEFAULT 0,
  hire_date  DATE,
  CHECK (salary >= 0)
);

ALTER TABLE employees ADD COLUMN email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12,2);
ALTER TABLE employees RENAME COLUMN name TO full_name;

DROP TABLE employees;              -- removes structure + data
TRUNCATE TABLE employees;          -- removes all rows, keeps structure
```

- `DROP` vs `TRUNCATE` vs `DELETE` — the classic triad (see basics doc).
- `CREATE INDEX`, `CREATE VIEW`, `CREATE SEQUENCE` (identity/generator) are also DDL.

## 2. DML — INSERT / UPDATE / DELETE / MERGE

```sql
MERGE INTO target t
USING source s
ON t.id = s.id
WHEN MATCHED THEN UPDATE SET t.name = s.name
WHEN NOT MATCHED THEN INSERT (id, name) VALUES (s.id, s.name);
```
PostgreSQL 15+ has `MERGE` too.

## 3. Constraints — the integrity toolbox

| Constraint | Purpose |
|---|---|
| `PRIMARY KEY` | unique + NOT NULL; one per table; backs clustered index (commonly) |
| `FOREIGN KEY` | referential integrity; values must exist in referenced PK/unique |
| `UNIQUE` | no duplicates (multiple allowed; NULLs allowed once/multiple by engine) |
| `NOT NULL` | column can't be NULL |
| `CHECK` | domain/business rule per row |
| `DEFAULT` | value when not supplied |

**FK actions:** `ON DELETE CASCADE` (delete children), `ON DELETE SET NULL`, `ON DELETE RESTRICT/NO ACTION` (default: block), `ON UPDATE CASCADE`.

**Debate the interviewer loves:** CASCADE vs RESTRICT — RESTRICT preserves data integrity by failing loudly; CASCADE can silently wipe children. Real systems often prefer RESTRICT + explicit cleanup jobs.

## 4. Views

```sql
CREATE VIEW dept_summary AS
SELECT dept_id, COUNT(*) cnt, AVG(salary) avg_sal
FROM employees GROUP BY dept_id;

CREATE MATERIALIZED VIEW dept_summary_mv AS ... WITH DATA;  -- PG: physically stored, refreshable
```

| | View | Materialized View |
|---|---|---|
| Storage | just the query | physically stores result |
| Freshness | always current | stale until `REFRESH` |
| Performance | recomputes | fast reads |
| Use | security abstraction, API-ish shape | reporting, aggregation, caching |

**Updatable views:** a view is updatable if it's a simple single-table filter/projection (no DISTINCT/agg/join). Otherwise use `INSTEAD OF` triggers.

**Why use views:** row/column-level security (expose only needed cols), simplify complex queries, stability as schema evolves, materialized for OLAP speed.

## 5. Indexes (DDL but design-relevant)

```sql
CREATE INDEX idx_emp_dept ON employees (dept_id);
CREATE UNIQUE INDEX idx_emp_email ON employees (email);
CREATE INDEX idx_emp_dept_sal ON employees (dept_id, salary DESC);   -- composite
```

Covered in depth in `05-storage-indexing/`.

## 6. DCL & TCL quick pass

```sql
GRANT SELECT, INSERT ON employees TO analyst;
REVOKE INSERT ON employees FROM analyst;

BEGIN;                -- explicit txn
  SAVEPOINT sp;
  UPDATE ...
ROLLBACK TO sp;
COMMIT;
```

## 7. Common interview questions

**Q: Difference between DROP, TRUNCATE, DELETE?**
DROP removes the whole structure; TRUNCATE removes all rows quickly (DDL, no trigger, minimal logging, may reset identity); DELETE removes rows one-by-one (DML, triggerable, rollbackable, can be WHERE-filtered).

**Q: Can you add a NOT NULL column to a table with existing rows?**
Yes — provide a DEFAULT (then it backfills); otherwise the ALTER fails.

**Q: When is a view not updatable?** aggregates, DISTINCT, GROUP BY, JOINs, non-deterministic functions.

**Q: PRIMARY KEY vs UNIQUE?** PK = unique + NOT NULL, one per table; UNIQUE allows NULL (behavior engine-dependent) and multiples per table; PK also commonly defines the clustered index.

## Exercises

1. Design a small `orders` schema with FK + CHECK + UNIQUE + ON DELETE semantics; argue RESTRICT vs CASCADE per table.
2. Write a view that hides salary columns and grants it to a role.
3. Model "one-to-one", "one-to-many", "many-to-many" with FKs (many-to-many needs a junction table).