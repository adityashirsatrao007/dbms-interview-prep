# PostgreSQL Advanced SQL — LATERAL, ARRAY/String_AGG, JSONB, Full-Text Search

The "do you actually live in Postgres" layer. Each feature: **mechanism → syntax → expected behavior** with runnable examples.

## 1. `LATERAL` — the correlated step-up

`LATERAL` lets a FROM item's subquery reference columns **from earlier FROM items**, evaluated per row. It replaces most invoices of "correlated subquery" and enables per-group top-N without two passes.

```sql
-- Top-1 hire per department WITHOUT LATERAL (two scans)
SELECT name, dept_id FROM (
  SELECT name, dept_id, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY hire_date) rn
  FROM employees) t WHERE rn = 1;

-- With LATERAL (one scan, clearer)
SELECT e.dept_id, sub.name, sub.hire_date
FROM departments e
LEFT JOIN LATERAL (
  SELECT name, hire_date FROM employees emp
  WHERE emp.dept_id = e.dept_id ORDER BY hire_date LIMIT 1
) sub ON TRUE
ORDER BY e.dept_id;
```

Why `LEFT JOIN LATERAL ... ON TRUE`: keeps departments with no employees (the anti-NULL safety). Purpose statement: "LATERAL evaluates the inner query for **each outer row**, letting you LIMIT per group — the workhorse for per-group trending queries."

## 2. Aggregates that return lists — `string_agg` / `array_agg`

```sql
SELECT dept_id,
       string_agg(name, ', ' ORDER BY hire_date) AS team_members,
       array_agg(salary ORDER BY salary DESC) AS salaries
FROM employees GROUP BY dept_id ORDER BY dept_id;
-- >>> dept 1: team_members = Ivan, Alice, Bob ; salaries = {125000,120000,110000}
```

Facts to say: both accept `ORDER BY` inside; `array_agg` returns a Postgres `array[]` type (joins with `unnest`):

```sql
SELECT dept_id, unnest(array_agg(name)) AS each_name
FROM employees GROUP BY dept_id;
```
The `unnest`-with-aggregate combo converts a comma-list back to rows — the standard "pivot cycle".

## 3. JSONB — the feature everyone asks about

### Operators table (recite)

| Operator | Returns | Meaning |
|---|---|---|
| `-> 'k'` | JSON | field as JSON (keeps nesting) |
| `->> 'k'` | text | field as text |
| `#> '{a,b}'` | JSON | path |
| `#>> '{a,b}'` | text | path as text |
| `@>` | bool | left contains right |
| `?` | bool | top-level key exists |
| `||` | jsonb | merge two documents |

### Example with actual query

```sql
CREATE TEMP TABLE events(
  id int, payload jsonb
);
INSERT INTO events VALUES
  (1, '{"user":{"id":1,"name":"alice"},"action":"login"}'),
  (2, '{"user":{"id":2,"name":"bob"},"action":"checkout"}');

SELECT payload ->> 'action' AS act,
       payload #>> '{user,name}' AS who
FROM events
WHERE payload @> '{"action":"login"}';
```
```
act     | who
--------+------
login   | alice
```
- `@>` needs a **GIN** index to be efficient: `CREATE INDEX ON events USING GIN (payload);` (or `GIN (payload jsonb_path_ops)` smaller/faster for `@>`).
- Top-level scalar equality: `CREATE INDEX ON events ((payload ->> 'action'));` then `WHERE payload ->> 'action' = 'login'`.

## 4. Full-Text Search (FTS)

**Pipeline:** text → `to_tsvector(regconfig, text)` (tokenize + stem + drop stopwords) → match with `tsquery`.

```sql
DROP TABLE IF EXISTS posts; CREATE TEMP TABLE posts(id int, title text, body text);
INSERT INTO posts VALUES
  (1,'Database tuning','Indexes and query plans reduce cost.'),
  (2,'Recipe','Bake bread with flour.');

-- searchable vector
SELECT id, to_tsvector('english', title || ' ' || body) AS tsv FROM posts;

-- match
SELECT id, title
FROM posts
WHERE to_tsvector('english', body) @@ to_tsquery('english', 'index & cost');
```
```
 id |      title
----+----------------
  1 | Database tuning
```
- `@@` is the match operator; `ts_rank(tsv, query)` ranks results.
- Index for scale: **GIN** on a `tsvector` column (kept by a generated column or trigger):
  ```sql
  ALTER TABLE posts ADD COLUMN tsv tsvector
    GENERATED ALWAYS AS (to_tsvector('english', coalesce(title,'') || ' ' || coalesce(body,''))) STORED;
  CREATE INDEX posts_tsv_idx ON posts USING GIN (tsv);
  ```
- `websearch_to_tsquery('english', 'database tuning')` parses friendly user input (quoted phrases, `-` negation).
- Postgres FTS is the "poor-man's Elasticsearch" — honest answer when the interviewer asks why not ES.

## 5. JSONB + FTS combined (search documents)

```sql
CREATE INDEX ON events USING GIN (to_tsvector('english', payload ->> 'action'));
SELECT * FROM events
WHERE to_tsvector('english', payload ->> 'action') @@ to_tsquery('english', 'login');
```
The expression-based GIN is the trick for "search inside JSONB text."

## 6. Interview Q&A

**Q: When does LATERAL beat a window function?** When you need a **bounded per-group subset** (top-3, latest-5) — the window computes ranking over the whole partition, LATERAL + LIMIT reads only what it returns; also when the inner query needs a correlated, non-aggregate condition.

**Q: string_agg vs array_agg?** `string_agg` returns text (delimiter string), `array_agg` returns an array (elements, order preserved).

**Q: jsonb vs hstore vs arrays?** jsonb = full nested JSON + GIN; hstore = flat key-value (legacy); arrays = typed ordered lists but not object semantics.

## Exercises

1. Write the top 2 salaried employees per department using `LATERAL` and confirm it matches the `ROW_NUMBER` version.
2. Produce "department: employees (comma list)" in one row per department using `string_agg`.
3. Build a `posts` table, add a GIN tsvector index, run a ranked search and interpret the plan via `EXPLAIN`.