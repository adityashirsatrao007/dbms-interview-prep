# Database Security — roles, privileges, SQL injection, backups

Security is a real interview lane (and your background). Know how a database *enforces* access, how to exploit-and-fix SQL injection, and how data is protected at rest/in transit and recovered.

## 1. Roles & privileges — the access-control model

PostgreSQL uses **roles** (users = roles with LOGIN). Two independent privilege axes: **object privileges** (per table/view/function) and **database-level** (connect, create, temp).

```sql
-- create a login role
CREATE ROLE analyst LOGIN PASSWORD 'str0ng-pass';

-- object privileges
GRANT SELECT, INSERT ON employees TO analyst;
GRANT SELECT ON departments TO PUBLIC;                    -- everyone
GRANT EXECUTE ON FUNCTION refresh_reports() TO analyst;
REVOKE INSERT ON employees FROM analyst;

-- database-level
GRANT CONNECT ON DATABASE app TO analyst;
GRANT USAGE, CREATE ON SCHEMA analytics TO analyst;
```

**Privilege checks:**
1. Grants can be given to **roles**, then roles to roles (`GRANT analyst TO manager_role`) — inheritance keeps administration sane.
2. `REVOKE` undoes; `REVOKE ALL ... FROM ...` clears.
3. **The principle as an interview answer:** "least privilege — grant per role, never blanket PUBLIC, and revoke default schema-usage from public where needed."

## 2. Encapsulating access — views, security definer, RLS

- **Views as row/column filtering:** expose a view with only needed columns (see SQL doc) — simplest row-level-ish layer.
- **Row-Level Security (RLS)** is the real per-row mechanism:

```sql
CREATE POLICY tenant_isolation ON employees
  USING (tenant_id = current_setting('app.tenant_id')::int)
  FOR SELECT;
ALTER TABLE employees ENABLE ROW LEVEL SECURITY;
```

- **`SECURITY DEFINER` functions:** run with the function owner's privileges (used for carefully-guarded helpers) — always say "risk: escalation; restrict + lint harder."
- **Column-level grants:** `GRANT SELECT (name, email) ON customers TO support` — columns you don't list are invisible/hidden-enough.

## 3. Password & auth hygiene to mention

- Store **hashes** (bcrypt/scrypt/argon2id), never plaintext; salt per user.
- Connection encryption: TLS/SSL; `sslmode=require/verify-full`; MySQL `require ssl`.
- Credential handling: secrets managers, no creds in source (`.env`-style stays out of git), least-privilege service accounts.
- Audit via `pg_audit` / MySQL general log for sensitive paths.

## 4. SQL injection — the full exploit-and-defend story

**The bug:** application concatenates user input into SQL text.

```python
# VULNERABLE
q = f"SELECT * FROM users WHERE email = '{email}' AND password_hash = '{pwd}'"
```
Input `email = "' OR 1=1 --"` turns it into:

```sql
SELECT * FROM users WHERE email = '' OR 1=1 -- ' AND password_hash = '...'
```
→ authentication bypass (the comment swallows the rest). Variants: `UNION SELECT` data exfil, stacked queries (`; DROP TABLE`), time-based blind injection (`SLEEP`/`pg_sleep`), error-based.

**The defense stack (say all three):**
1. **Parameterized queries / prepared statements** — *always*: the driver sends SQL structure + values separately, so input cannot become syntax.

```python
cur.execute("SELECT * FROM users WHERE email = %s AND password_hash = %s", (email, pwd))   # psycopg2
# MySQLdb:  cur.execute("... WHERE email = %s AND password_hash = %s", (email, pwd))
```

2. **Stored procedures** — force a fixed SQL shape; ORM with bound parameters same effect.
3. **Defense-in-depth:** input validation/allow-lists, least-privilege DB accounts (no DROP for app user), WAF, prepared-statement-only ORM rules, and a rule that *only parameterized SQL* passes code review.

**Bonus you can add:** query written in an ORM is only safe if it parameterizes — `.raw()` / `.query(sql_string)` paths re-open injection; watch string formatting in LINQ-to-SQL/raw caches.

**Detection trap:** `' OR 1=1 --` still shows up in logs; blind injection uses timing — DBs with `statement_timeout` (PG) mitigate runaway.

## 5. Data-at-rest protection

- **Transparent Data Encryption (TDE)**: AES at the file/page level (MySQL Enterprise TDE; PG via `pg_tde`/file-system/dm-crypt). Say it protects "copy the disk" theft, not DB-granted access.
- Field-level encryption in app (sensitive PII) with keys in a KMS; leverage **pgcrypto** for hashing (`crypt()`/`gen_salt('bf')`).

```sql
CREATE EXTENSION pgcrypto;
SELECT crypt('secret', gen_salt('bf', 10));   -- bcrypt hash
```

- Backups must be encrypted & access-controlled too — plaintext dumps defeat everything.

## 6. Backup & recovery (the ops answer)

**PostgreSQL:**
```bash
pg_dump -h localhost -U app dbname > db.sql                     # logical dump
pg_dump -Fc dbname | gzip > db.dump.gz                          # custom format
psql -h target dbname < db.sql                                   # restore
pg_restore -d dbname db.dump                                     # restore custom
```
- **Point-in-Time Recovery (PITR):** base backup + WAL archiving + `recovery.conf`/`recovery_target_time` → restore to any moment.
- **Continuous archiving:** `archive_command = 'cp %p /wal_archive/%f'`; on restore, replay WAL to target time.

**MySQL:**
- `mysqldump --single-transaction db > db.sql` (consistent dump), `mysql < db.sql` restore; binary log (binlog) enables PITR; managed clouds snapshot + binlog retention.

**The recovery quiz answer:** "RPO = how much data you can lose (WAL/binlog cadence); RTO = how fast you're back (restore speed vs log replay). Pick per criticality; test the restore."

## 7. Auditing & anomaly fundamentals

- `pg_stat_statements` for query tracking; `pg_audit` for DDL/DML audit trail.
- Track: failed logins, large result sets, unusual time-of-day access, `SELECT *` on sensitive tables.
- MySQL: general_log (dev only), `performance_schema`.

## 8. Interview Q&A

**Q: How do you prevent your app from dropping tables with the DB user it connects as?**
Least privilege: app role has only SELECT/INSERT/UPDATE/DELETE on app tables — no DDL, no `pg_catalog` manipulation; DDL happens with a separate migration role from CI.

**Q: Parameterized queries vs prepared statements — difference?**
Parameterized = bind protocol (structure sent once, values later); prepared = parsed/planned reuse (`PREPARE`/`EXECUTE`). Both prevent injection by separating code from data; prepared adds a planable-cost reuse.

**Q: RLS vs a WHERE clause in every query?**
The app's WHERE is bypassable by any code path; RLS is enforced **by the database engine per role**, so every query — dashboards, reports, code — respects the policy. Combined with `SECURITY DEFINER` carefully.

## Exercises

1. Write a safe login query in your language's driver (bound params), then show the injection string and why it fails against it.
2. Build polices for `employees` (analyst sees only own-tenant rows; HR sees all) and enable RLS; test with two roles.
3. Simulate a `pg_dump` + restore into a scratch DB, then verify a row survived; describe how PITR would change RPO.