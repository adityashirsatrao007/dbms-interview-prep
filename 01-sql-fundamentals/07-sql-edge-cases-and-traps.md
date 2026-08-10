# SQL Edge Cases & Traps — the "gotcha" file

These are the micro-questions that separate passes from fails. Each line here is a **drop-dead actual** someone will quiz you on.

## 1. Three-valued logic

- SQL comparisons return `TRUE / FALSE / UNKNOWN`.
- `WHERE cond` keeps only rows where cond = TRUE; UNKNOWN (from NULL comparisons) is dropped.
- `NOT (UNKNOWN)` = UNKNOWN (not TRUE). So `WHERE x NOT IN (...)` drops NULL x rows silently.

**Trap killer:** `WHERE salary NOT IN (3000, 5000)` filters out rows with `salary IS NULL` — surprising and classic.

## 2. `NOT IN` with a NULL inside the list → empty result

```sql
SELECT name FROM employees WHERE name NOT IN ('Alice', NULL);
```
Returns **zero rows** (a value can't be proven different from NULL). The fix: `NOT EXISTS` or `IS DISTINCT FROM` equivalents.

`>>>` employees has Alice, Bob, … → all dropped → 0 rows.

## 3. Aggregate NULL-handling

- `COUNT(expr)` ignores NULLs; `COUNT(*)` doesn't.
- `SUM/AVG/MIN/MAX` ignore NULLs; if all inputs NULL → result NULL (except COUNT).
- `NULLIF(a, b)` → NULL when a = b (great guard).
- `COALESCE(a, b, c)` → first non-NULL.

## 4. `COUNT(DISTINCT col)` vs `COUNT(col)` vs `COUNT(*)`

For a column with values `(1, 1, NULL)`:
- `COUNT(*)` → 3; `COUNT(col)` → 2; `COUNT(DISTINCT col)` → 1.

## 5. GROUP BY quirks

- Mixing aggregated and non-aggregated columns without grouping the non-aggregated → an error in PG/MySQL8 (only_full_group_by); older MySQL silently picks "any" value — never rely on it.
- `GROUP BY 1` = group by 1st SELECT column (positional, MySQL/SQLite support; PG too).
- HAVING without GROUP BY is legal (treats whole table as 1 group).

## 6. `UNION` vs `UNION ALL` + ORDER & LIMIT semantics

- `UNION` dedupes → requires a sort/group; `UNION ALL` faster.
- Column alignment is positional, **names come from the first SELECT**.
- `EXCEPT`/`MINUS` and `INTERSECT` behave on sets (distinct).

## 7. Aliases & ordering of evaluation

- `WHERE` can't use SELECT aliases; `ORDER BY` and `HAVING` can.
- `ORDER BY` uses SELECT-order numbers, e.g. `ORDER BY 2 DESC`.

## 8. String/LIKE/escape facts

- `LIKE '%_%'` — `_` matches exactly one char; an empty string does NOT match `'%_%'`.
- `ILIKE` (PG case-insensitive), `~` regex.
- `'a'` collation order is locale-dependent — never argue "ASCII order by default."

## 9. Date arithmetic (differ per engine — say it confidently per DB)

```sql
-- PostgreSQL
SELECT now() - interval '7 days' , date_trunc('month', now()) , extract(year from hire_date);
-- MySQL (different keywords!)
SELECT DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_FORMAT(hiredate, '%Y'), YEAR(hiredate);
```
Know the engine you interview for and say "in Postgres… whereas MySQL…".

## 10. `BETWEEN` is inclusive → boundary off-by-ones

```sql
WHERE salary BETWEEN 100 AND 200   -- includes 100 and 200
```
Date-range filtering with timestamps is the classic bug: `BETWEEN '2024-01-01' AND '2024-12-31'` misses rows on Dec 31 23:59 if stored with time. Use `>= … AND < next_day`.

## 11. ORDER BY NULLs position

PG: `NULLS LAST` needed for ASC put NULLs first by default (per locale frequently); MySQL/SQLite place NULLs first in ASC by default. Nail the engine's choice.

## 12. SELECT without FROM (functions)

`SELECT 1;`, `SELECT now();`, `SELECT version();` — valid. Oracle requires `FROM dual`.

## 13. Transaction DDL trap

MySQL: DDL (CREATE/ALTER/DROP/TRUNCATE) causes **implicit commit**; can't be rolled back. PostgreSQL: DDL is transactional (rollbackable). This changes "DROP + rollback" answers per engine.

## 14. `ORDER BY` in a subquery

Meaningless unless guarded by LIMIT — optimizer can drop ORDER BY inside subqueries. Don't rely on it for row ordering except with `LIMIT`.

## 15. Case-sensitivity of identifiers

Folding rules differ (Postgres: unquoted → lowercase; MySQL: collation-dependent; SQL Server: case-insensitive default). "[S]ELECT" vs "select" — say "unquoted identifiers are lowercased in Postgres" and give the quoted form.

## Final interview one-liners to have memorized

1. "NULL is a value-absence marker, not zero or empty."
2. "WHERE filters rows, HAVING filters groups, window filters nothing (use subquery)."
3. "BETWEEN is inclusive and foot-guns datetimes."
4. "UNION does a distinct pass, UNION ALL does not."
5. "COUNT(expr) skips NULLs."

## Exercises

1. Write the exact output of `SELECT COUNT(*), COUNT(x), COUNT(DISTINCT x) FROM t` for x = (1, NULL, 1, 2).
2. Explain why adding NULL to a NOT IN list empties the result.
3. Redesign a `status BETWEEN` filter as a half-open interval for correctness.