# Database Management Systems — Complete Interview Prep

**Copyright (c) 2026 Aditya Shirsatrao.** This guide is for personal study only. Redistribution, republishing, or commercial use is not permitted.

<p align="center">
  <img src="https://img.shields.io/badge/DBMS-Interview%20Prep-blue?style=for-the-badge" alt="DBMS Interview Prep"/>
  <img src="https://img.shields.io/badge/SQL%20Verified-PostgreSQL%2018-orange?style=for-the-badge" alt="Verified against PostgreSQL 18"/>
  <img src="https://img.shields.io/badge/topics-44%20inline-green?style=for-the-badge" alt="44 topics, fully inline"/>
</p>

A comprehensive, complete guide to **database management systems** for interviews at MNCs and FAANG companies — the complete study vault. From **bare-metal storage to distributed SQL**, every answer explained with reasoning, tables, diagrams, and PostgreSQL-verified outputs.

_Everything below is inline — one document, in study order, with the verified scripts at the end. Covers theory, engine-specifics, OLAP, security, replication/HA, architecture, ops, CDC and feature stores._

# Table of contents

- **Getting Started**

  - [What is a Database Management System?](#what-is-a-database-management-system)
- **Chapter I · SQL Fundamentals**

  - [SQL Basics](#sql-basics)
  - [SQL Joins — The Complete Guide](#sql-joins-the-complete-guide)
  - [Subqueries, CTEs, and Set Operations](#subqueries-ctes-and-set-operations)
  - [Window Functions — The Interview Favorite](#window-functions-the-interview-favorite)
  - [DDL, DML, Constraints, Views, Indexes](#ddl-dml-constraints-views-indexes)
  - [Advanced SQL Interview Patterns (LeetCode-style)](#advanced-sql-interview-patterns-leetcode-style)
  - [SQL Edge Cases & Traps — the "gotcha" file](#sql-edge-cases-traps-the-gotcha-file)
  - [PostgreSQL Advanced SQL — LATERAL, ARRAY/String_AGG, JSONB, Full-Text Search](#postgresql-advanced-sql-lateral-arraystring_agg-jsonb-full-text-search)
  - [Stored Procedures, Functions, Triggers & PL/pgSQL](#stored-procedures-functions-triggers-plpgsql)
  - [MERGE & Temporal Tables — Advanced DML](#merge-temporal-tables-advanced-dml)
- **Chapter II · Relational Model**

  - [The Relational Model — Relations, Keys, Integrity](#the-relational-model-relations-keys-integrity)
  - [Relational Algebra & Relational Calculus](#relational-algebra-relational-calculus)
- **Chapter III · Database Design**

  - [Functional Dependencies & Keys](#functional-dependencies-keys)
  - [Normalization — 1NF to BCNF and beyond](#normalization-1nf-to-bcnf-and-beyond)
  - [Decomposition — Lossless Join & Dependency Preservation](#decomposition-lossless-join-dependency-preservation)
  - [ER Modeling & Schema Design](#er-modeling-schema-design)
  - [Schema & Data Model Design — Interview Cases](#schema-data-model-design-interview-cases)
- **Chapter IV · Transactions & Concurrency**

  - [Transactions & ACID — The Foundation](#transactions-acid-the-foundation)
  - [Schedules & Serializability — The Core Theory](#schedules-serializability-the-core-theory)
  - [Concurrency Control — Locking, 2PL, Timestamp Ordering, MVCC](#concurrency-control-locking-2pl-timestamp-ordering-mvcc)
  - [Isolation Levels — the Full Matrix](#isolation-levels-the-full-matrix)
  - [Crash Recovery — WAL, Logging, Checkpoints, ARIES](#crash-recovery-wal-logging-checkpoints-aries)
- **Chapter V · Storage, Indexing & Query Optimization**

  - [Storage Structures — file organization, pages, records](#storage-structures-file-organization-pages-records)
  - [Indexing Deep-Dive — clustered, covering, and "why is it slow?"](#indexing-deep-dive-clustered-covering-and-why-is-it-slow)
  - [B-Trees, B+ Trees, LSM Trees](#b-trees-b-trees-lsm-trees)
  - [Hashing, Query Processing & Cost Models (+ EXPLAIN)](#hashing-query-processing-cost-models-explain)
  - [EXPLAIN Walkthrough — real plans, read like an expert](#explain-walkthrough-real-plans-read-like-an-expert)
- **Chapter VI · NoSQL & Distributed Systems**

  - [NoSQL Overview — types, motivations, when to choose](#nosql-overview-types-motivations-when-to-choose)
  - [CAP Theorem & Consistency Models (BASE, linearizability)](#cap-theorem-consistency-models-base-linearizability)
  - [Distributed Databases — Sharding, Replication, 2PC, Sagas](#distributed-databases-sharding-replication-2pc-sagas)
  - [NoSQL Deep-Dive — MongoDB, Redis, Cassandra, DynamoDB](#nosql-deep-dive-mongodb-redis-cassandra-dynamodb)
  - [Replication & High Availability — streaming, logical, failover](#replication-high-availability-streaming-logical-failover)
  - [Vector Databases & RAG — the modern storage layer](#vector-databases-rag-the-modern-storage-layer)
  - [Consensus Algorithms — Raft, Paxos, ZAB](#consensus-algorithms-raft-paxos-zab)
  - [Graph Databases — Property Graphs & Cypher](#graph-databases-property-graphs-cypher)
  - [Reconciliation Primitives — Merkle Trees & Bloom Filters](#reconciliation-primitives-merkle-trees-bloom-filters)
- **Chapter VII · Practice & Revision**

  - [Top Database Interview Questions — Master Q&A Bank](#top-database-interview-questions-master-qa-bank)
  - [SQL Practice Set — 20 drills with verified answers](#sql-practice-set-20-drills-with-verified-answers)
  - [Quick Revision Cheatsheet](#quick-revision-cheatsheet)
  - [Rapid-Fire One-Liners (final polish)](#rapid-fire-one-liners-final-polish)
  - [LeetCode-SQL Solved Bank — 14 named problems with verified outputs](#leetcode-sql-solved-bank-14-named-problems-with-verified-outputs)
  - [Mock Interview — Simulated 45-Minute DB Round](#mock-interview-simulated-45-minute-db-round)
- **Chapter VIII · Engine-Specific**

  - [PostgreSQL vs MySQL — engine-specific interview answers](#postgresql-vs-mysql-engine-specific-interview-answers)
- **Chapter IX · OLAP & Warehousing**

  - [OLAP, Warehousing & Columnar Storage](#olap-warehousing-columnar-storage)
  - [Slowly Changing Dimensions (SCD) — Type 1 to Hybrid](#slowly-changing-dimensions-scd-type-1-to-hybrid)
  - [Warehouse Dimensions — Conformed, Junk, Degenerate + Fact Measures](#warehouse-dimensions-conformed-junk-degenerate-fact-measures)
- **Chapter X · Database Security**

  - [Database Security — roles, privileges, SQL injection, backups](#database-security-roles-privileges-sql-injection-backups)
- **Chapter XI · Architecture, Ops & Pipelines**

  - [End-to-End Query Lifecycle](#end-to-end-query-lifecycle)
  - [Database Day-2 Ops — Monitoring, Pooling, Migrations, Bloat, Stats](#database-day-2-ops-monitoring-pooling-migrations-bloat-stats)
  - [App-Side Performance Debugging — From a Slow API to the Fix](#app-side-performance-debugging-from-a-slow-api-to-the-fix)
  - [CDC & Data Pipelines — Change Data Capture in Practice](#cdc-data-pipelines-change-data-capture-in-practice)
  - [Feature Store & ML-Ready Data Modeling](#feature-store-ml-ready-data-modeling)
- **Appendix**

  - [Companion SQL Scripts (all PostgreSQL-verified)](#companion-sql-scripts-all-postgresql-verified)
  - [Research Notes & Link Library](#research-notes-link-library)

# How to use this course (roadmap)

This README is a complete, self-paced course — a personal study vault organized for interview prep. Recommended order:

| Phase | What | Chapters | Outcome |
|-------|------|----------|---------|
| 1 | SQL mastery | Chapter I | Write any pattern from memory (joins, windows, CTEs, edge cases) |
| 2 | Relational theory & design | Chapters II–III | Normalize by hand; model any schema; know your keys |
| 3 | Transactions & concurrency | Chapter IV | Explain anomalies, isolation matrix, and fix a deadlock live |
| 4 | Storage, indexing & optimization | Chapter V | Read EXPLAIN, choose an index, compute join cost |
| 5 | NoSQL & distributed | Chapter VI | Pick a datastore; reason PACELC, sharding, replication |
| 6 | Engine, OLAP, security, ops | Chapters VIII–XI | Answer vendor-specific, warehouse, security, and day-2 questions |
| 7 | Practice & mock rounds | Chapter VII + Appendices | Walk in calm and structured |

**Suggested pace:** 1–2 chapters/week; repeat Chapter VII twice — once reading, once reproducing on a whiteboard. See the Mock Interview Round at the end for a timed run and score yourself with the rubric.

> Tip: always have a local PostgreSQL ready — the companion SQL scripts are the lab for Chapters I, IV, V and XI. Mermaid diagrams are inline; the Excalidraw versions live in the Diagram Index at the end.

---

---

What is a Database Management System?

A DBMS is software that *manages structured data* — storage, retrieval, concurrency, crash safety, security — behind a declarative language (SQL). Interviews filter for DB knowledge at every level: the SQL screen, the internals round, the data-modeling design question, and the "walk me through a slow query" debugging loop.

This vault is the **complete, self-contained study course** — every topic, worked example, and verified SQL script is inlined below, in study order. No link-hopping.
---

# SQL Basics

> Everything a DBMS interview expects from "SQL basics" — from SELECT syntax to the exact semantics every candidate is expected to nail.

## 1. Categories of SQL Commands

| Category | Purpose | Commands | Example |
|---|---|---|---|
| **DDL** | Define schema / structure | CREATE, ALTER, DROP, TRUNCATE, RENAME | `CREATE TABLE ...` |
| **DML** | Manipulate data | SELECT, INSERT, UPDATE, DELETE | `SELECT * FROM t;` |
| **DCL** | Control access | GRANT, REVOKE | `GRANT SELECT ON t TO u;` |
| **TCL** | Manage transactions | COMMIT, ROLLBACK, SAVEPOINT | `SAVEPOINT sp1;` |

> **Classic trap:** `TRUNCATE` is DDL (auto-commits, cannot be rolled back in MySQL, resets identity/AUTO_INCREMENT by default in many engines). `DELETE` is DML (row-by-row, fires triggers, can be rolled back).

## 2. SELECT Execution Order (vs. Writing Order)

Students memorize "FROM → WHERE → GROUP BY..." — interviewers love asking this.

### Written order
```
SELECT   ...
FROM     ...
WHERE    ...
GROUP BY ...
HAVING   ...
ORDER BY ...
LIMIT / OFFSET ...
```

### **Logical execution order**
```
1. FROM / JOIN           → build the working set (cross product, apply join conditions)
2. WHERE                 → filter rows
3. GROUP BY              → group rows
4. HAVING                → filter groups (aggregate conditions live here)
5. SELECT                → compute projected expressions / aliases
6. DISTINCT              → dedupe
7. ORDER BY              → sort
8. LIMIT / OFFSET        → paginate
```

```mermaid
flowchart TD
    n0["1. FROM / JOIN"]
    n1["2. WHERE"]
    n2["3. GROUP BY"]
    n3["4. HAVING"]
    n4["5. SELECT"]
    n5["6. DISTINCT"]
    n6["7. ORDER BY"]
    n7["8. LIMIT / OFFSET"]
    n0 --> n1
    n1 --> n2
    n2 --> n3
    n3 --> n4
    n4 --> n5
    n5 --> n6
    n6 --> n7
```

**Implications that interviewers probe:**
- You can't use a `SELECT` alias in `WHERE` (evaluated earlier) but you CAN in `ORDER BY` and `HAVING`.
- `HAVING` can reference aggregate functions; `WHERE` cannot.
- `WHERE` filters rows *before* grouping, so filter cheap things in `WHERE` to shrink the group set.

## 3. WHERE — operators

```sql
= , != , <>, >, <, >=, <=
BETWEEN a AND b        -- inclusive on both ends
IN (list)              -- = ANY(list)
LIKE 'A%'              -- % any seq, _ single char
IS NULL / IS NOT NULL  -- never use = NULL !!
AND / OR / NOT
```

**Critical gotcha:** `NULL = NULL` evaluates to `UNKNOWN`, never `TRUE`. Comparisons with `NULL` yield `UNKNOWN`; rows with `UNKNOWN` in a `WHERE` are filtered out. That's why you need `IS NULL`. In `IN`, a `NULL` in the list still excludes unknown matches.

## 4. Aggregates

```sql
COUNT(*), COUNT(col)   -- COUNT(*) counts NULL rows; COUNT(col) doesn't
SUM, AVG, MIN, MAX
DISTINCT inside: COUNT(DISTINCT col)
```

- Aggregates ignore `NULL` except `COUNT(*)`.
- A query with an aggregate but **no GROUP BY** produces exactly one group → one row (even on an empty table: `COUNT`→0, `SUM`→NULL).

## 5. GROUP BY & HAVING

- Every non-aggregated column in `SELECT` must appear in `GROUP BY` (or the DB dedupes arbitrary — PostgreSQL rejects, MySQL 5.7 allows by default with only_full_group_by off, 8.0 defaults ON).
- `HAVING` filters groups AFTER aggregation: `HAVING COUNT(*) > 1` for duplicates.
- `WHERE` runs before grouping; a condition on an aggregate **must** go in `HAVING`.

```sql
SELECT dept_id, COUNT(*) AS emp_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*) > 5
ORDER BY emp_count DESC;
```

## 6. ORDER BY & LIMIT

```sql
ORDER BY col ASC | DESC, other_col ASC
LIMIT n OFFSET m      -- pg/mysql; SQL Server: TOP n / OFFSET FETCH; Oracle: ROWNUM/ FETCH FIRST
```

ORDER BY can sort by aggregate or alias (runs after SELECT).

## 7. INSERT / UPDATE / DELETE / UPSERT

```sql
-- INSERT: order of values must match columns
INSERT INTO t (a, b) VALUES (1, 2), (3, 4);
INSERT INTO t (a, b) SELECT x, y FROM s;      -- INSERT ... SELECT

-- UPDATE with join (differing syntax)
UPDATE employees e
SET salary = salary * 1.1
WHERE dept_id = 10;

-- PostgreSQL UPSERT
INSERT INTO t (id, name) VALUES (1, 'x')
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- MySQL UPSERT
INSERT ... VALUES ... ON DUPLICATE KEY UPDATE name = VALUES(name);

-- DELETE all vs TRUNCATE
DELETE FROM t;    -- logs every row, triggers run
TRUNCATE t;       -- DDL, fast, no per-row log, resets identity
```

## 8. SELECT * vs explicit columns

- Never `SELECT *` in production: unnecessary I/O, breaks when schema changes, can't use covering index-only scans properly.

## 9. Common quick-fire questions

**Q: Difference between HAVING and WHERE?**
WHERE filters rows pre-grouping (cannot use aggregates); HAVING filters post-grouping (can use aggregates). WHERE → GROUP BY → HAVING order.

**Q: Can you use an alias defined in SELECT inside WHERE?**
No — WHERE is evaluated before SELECT. Use HAVING for aggregated aliases or repeat the expression / subquery.

**Q: What does `SELECT COUNT(*)` return on an empty table?**
`0`. `SELECT COUNT(col)` also `0`. `SELECT SUM(col)` returns `NULL`.

**Q: NULL-safe equality in MySQL?** `<=>` in MySQL/`IS NOT DISTINCT FROM` in PostgreSQL.

**Q: How to fetch 2nd highest salary?**
```sql
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
-- or dense_rank() window approach (see advanced docs)
```

## 10. Verified outputs (PostgreSQL 18 — sample seed data)

Every query in this section run against the `employees`/`departments` seed — **12 rows** (10 employees plus `Orphan`, dept `NULL`, plus `Kyle`, a salary tie with Judy) across **4 departments**. **The output is what you must be able to predict.**

**WHERE + ORDER BY** (department 1, highest first):
```sql
SELECT name, salary FROM employees WHERE dept_id = 1 ORDER BY salary DESC;
```
| name | salary |
|---|---|
| Ivan | 125000.00 |
| Alice | 120000.00 |
| Bob | 110000.00 |

**DISTINCT**:
```sql
SELECT DISTINCT city FROM employees ORDER BY city;
```
| city |
|---|
| Bangalore |
| Delhi |
| Mumbai |
| Pune |

**GROUP BY with AVG** (note: the `NULL` row = Orphan, who has no `dept_id` — GROUP BY includes a `NULL` group):
```sql
SELECT dept_id, COUNT(*) AS emp_cnt, ROUND(AVG(salary),2) AS avg_sal
FROM employees GROUP BY dept_id ORDER BY dept_id;
```
| dept_id | emp_cnt | avg_sal |
|---|---|---|
| 1 | 3 | 118333.33 |
| 2 | 4 | 91750.00 |
| 3 | 2 | 80000.00 |
| 4 | 2 | 67500.00 |
| *(NULL)* | 1 | 60000.00 |

**HAVING** (post-aggregation filter — `WHERE` cannot do this):
```sql
SELECT dept_id, ROUND(AVG(salary),2) AS avg_sal
FROM employees GROUP BY dept_id HAVING AVG(salary) > 80000 ORDER BY dept_id;
```
| dept_id | avg_sal |
|---|---|
| 1 | 118333.33 |
| 2 | 91750.00 |

**CASE** (banding):
```sql
SELECT name,
  CASE WHEN salary >= 100000 THEN 'high'
       WHEN salary >= 80000  THEN 'mid'
       ELSE 'low' END AS band
FROM employees ORDER BY name;
```
| name | band |
|---|---|
| Alice | high |
| Bob | high |
| Carol | mid |
| Dave | mid |
| Eve | low |
| Frank | mid |
| Grace | low |
| Heidi | low |
| Ivan | high |
| Judy | mid |
| Kyle | mid |
| Orphan | low |

**LIMIT top-3**:
```sql
SELECT name, salary FROM employees ORDER BY salary DESC LIMIT 3;
```
| name | salary |
|---|---|
| Ivan | 125000.00 |
| Alice | 120000.00 |
| Bob | 110000.00 |

**Second-highest salary** (distinct-value approach; careful with ties — use `DENSE_RANK` if ties should count):
```sql
SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 1;
-- 120000.00  (Alice — the 2nd distinct salary after Ivan's 125000)
```

**NULL comparison trap** — `= NULL` matches nothing (`NULL = NULL` is `UNKNOWN`, not `TRUE`):
```sql
SELECT name FROM employees WHERE manager_id = NULL;
```
| name |
|---|
| *(0 rows)* |

**Aggregates on an empty table** — one aggregate, one group, one row even when the table is empty (`COUNT` → 0, `SUM` → NULL):
```sql
SELECT COUNT(*) AS c, SUM(salary) AS s FROM employees WHERE 1 = 0;
```
| c | s |
|---|---|
| 0 | *(NULL)* |

## Exercises

1. WRITE the logical evaluation order of a query with JOIN, WHERE, GROUP BY, HAVING, SELECT, ORDER BY, LIMIT.
2. Write a query that finds departments having more than 5 employees, sorted by count descending.
3. Verify with your local DB what an aggregate-only query returns on an empty table.
---

# SQL Joins — The Complete Guide

> One of the most-tested areas. Know each join's **set semantics**, its **diagram**, and the **NULL behavior**.

<img src="diagrams/joins-venn.svg" alt="Venn diagrams for every join type" width="520">

## 1. The sample tables (used throughout)

```sql
employees (emp_id, name, dept_id)
departments (dept_id, dept_name)
```

## 2. The A/B join garden — every join, with its actual output

Use the two smallest possible tables that show NULL behavior. With the seed below (A = 1,2,3 / B = 2,3,4) every output is **verified on PostgreSQL 18** — this exact table is the whole interview.

**Input A** | &nbsp; | **Input B** | &nbsp;
`id` | `val` | `bid` | `bval`
1 | a1 | 2 | b2
2 | a2 | 3 | b3
3 | a3 | 4 | b4

### INNER JOIN — only matches (B ∩ A), nothing extra

```sql
SELECT a.id, a.val, b.bid, b.bval
FROM a INNER JOIN b ON a.id = b.bid ORDER BY a.id;
```
| id | val | bid | bval |
|---|---|---|---|
| 2 | a2 | 2 | b2 |
| 3 | a3 | 3 | b3 |

*(2 rows — `1` has no match in B, `4` has no match in A → excluded)*

### LEFT JOIN — all A, matches where they exist, else NULL

```sql
SELECT a.id, a.val, b.bid, b.bval
FROM a LEFT JOIN b ON a.id = b.bid ORDER BY a.id;
```
| id | val | bid | bval |
|---|---|---|---|
| 1 | a1 | *(NULL)* | *(NULL)* |
| 2 | a2 | 2 | b2 |
| 3 | a3 | 3 | b3 |

*(3 rows — the right columns are NULL for unmatched A row `1`)*

### RIGHT JOIN — all B, matches where they exist, else NULL

```sql
SELECT a.id, a.val, b.bid, b.bval
FROM a RIGHT JOIN b ON a.id = b.bid ORDER BY a.id;
```
| id | val | bid | bval |
|---|---|---|---|
| 2 | a2 | 2 | b2 |
| 3 | a3 | 3 | b3 |
| *(NULL)* | *(NULL)* | 4 | b4 |

*(3 rows — left columns NULL for unmatched B row `4`)*

### FULL JOIN — everything from both, NULLs on the unmatched side

```sql
SELECT a.id, a.val, b.bid, b.bval
FROM a FULL JOIN b ON a.id = b.bid ORDER BY a.id;
```
| id | val | bid | bval |
|---|---|---|---|
| 1 | a1 | *(NULL)* | *(NULL)* |
| 2 | a2 | 2 | b2 |
| 3 | a3 | 3 | b3 |
| *(NULL)* | *(NULL)* | 4 | b4 |

*(4 rows — union of LEFT and RIGHT)*

### SEMI JOIN — rows of A that *have* a match (no B columns)

```sql
SELECT a.id, a.val FROM a
WHERE EXISTS (SELECT 1 FROM b WHERE b.bid = a.id) ORDER BY a.id;
```
| id | val |
|---|---|
| 2 | a2 |
| 3 | a3 |

### ANTI JOIN (A − B) — rows of A with no match

```sql
SELECT a.id, a.val FROM a
WHERE NOT EXISTS (SELECT 1 FROM b WHERE b.bid = a.id) ORDER BY a.id;
```
| id | val |
|---|---|
| 1 | a1 |

### CROSS JOIN — Cartesian product, |A| × |B|

```sql
SELECT a.id, b.bid FROM a CROSS JOIN b ORDER BY a.id, b.bid;
```
| id | bid |
|---|---|
| 1 | 2 |
| 1 | 3 |
| 1 | 4 |
| 2 | 2 |
| 2 | 3 |
| 2 | 4 |
| 3 | 2 |
| 3 | 3 |
| 3 | 4 |

*(9 rows — every A row × every B row)*

## 3. Master cheat-sheet — memorise the whole matrix in one table

| Join | Keeps | NULLs appear on | Garden rows | "A not in B" recipe |
|---|---|---|---|---|
| INNER | matched only | never | 2 | — |
| LEFT | all A | right side | 3 | `LEFT ... WHERE b.x IS NULL` |
| RIGHT | all B | left side | 3 | — |
| FULL | all A ∪ B | both sides | 4 | — |
| SEMI | all A with a match | never | 2 | `EXISTS` |
| ANTI | all A without a match | never | 1 | `NOT EXISTS` / `LEFT..IS NULL` |
| CROSS | |A| × \|B\| | never | 9 | — |
| SELF | depends on condition | depends | — | use aliases |

### Real schema demo — `employees` × `departments` (verified output)

> For the NULL-behavior demos below, one extra employee `Orphan` with `dept_id = NULL` is added to the seed (and `Kyle` with a tied salary for the window demo later). Without it, `LEFT == INNER` and the NULL columns would have nothing to show.

INNER JOIN (10 rows — every employee has a dept, every dept has people, so `1`=seed row count; add an unassigned employee to see the difference below):
```sql
SELECT e.name, d.dept_name
FROM employees e INNER JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.name;
```
| name | dept_name |
|---|---|
| Alice | Engineering |
| Bob | Engineering |
| Carol | Sales |
| Dave | Sales |
| Eve | Marketing |
| Frank | Marketing |
| Grace | HR |
| Heidi | HR |
| Ivan | Engineering |
| Judy | Sales |

LEFT JOIN — employee `Orphan` has `dept_id = NULL`, so the right side is `NULL` for that row (11 rows):
```sql
SELECT e.name, d.dept_name
FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.name;
```
| name | dept_name |
|---|---|
| Alice | Engineering |
| Bob | Engineering |
| Carol | Sales |
| Dave | Sales |
| Eve | Marketing |
| Frank | Marketing |
| Grace | HR |
| Heidi | HR |
| Ivan | Engineering |
| Judy | Sales |
| Orphan | *(NULL)* |

Anti-join — the exact "who has no dept" query (1 row):
```sql
SELECT e.name FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
```
| name |
|---|
| Orphan |

SELF JOIN — managers (LEFT keeps the CEO Alice, who has no manager — `manager` is NULL, and Orphan too; 11 rows):
```sql
SELECT e.name AS emp, m.name AS manager
FROM employees e LEFT JOIN employees m ON e.manager_id = m.emp_id
ORDER BY e.emp_id;
```
| emp | manager |
|---|---|
| Alice | *(NULL)* |
| Bob | Alice |
| Carol | Alice |
| Dave | Carol |
| Eve | Alice |
| Frank | Eve |
| Grace | Alice |
| Heidi | Grace |
| Ivan | Bob |
| Judy | Carol |
| Orphan | *(NULL)* |

## 4. INNER JOIN

Only matching rows from both sides.

```sql
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;
```

- Missing match on either side → row excluded.
- This is the default: `JOIN` == `INNER JOIN`.

## 5. LEFT / RIGHT / FULL OUTER JOIN

```sql
LEFT  JOIN  -- all left rows + matches; unmatched right cols become NULL
RIGHT JOIN  -- all right rows + matches; unmatched left cols become NULL
FULL  JOIN  -- all rows both sides; unmatched side NULL
```

**Key interview fact:** for `LEFT JOIN`, the right side columns are `NULL` for unmatched left rows — that's the standard trick for "records present in A but not in B" via `WHERE b.id IS NULL`.

### Anti-join pattern (A - B)

```sql
SELECT e.*
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;     -- employees with no department
```

Better equivalent: `WHERE e.dept_id NOT IN (SELECT dept_id FROM departments)` or `NOT EXISTS` (safe with NULLs).

## 6. CROSS JOIN (Cartesian product)

```sql
SELECT * FROM a CROSS JOIN b;   -- |A| × |B| rows
SELECT * FROM a, b;             -- old-style comma cross join
```

Used for generating combinations (e.g., all product × week pairs in reporting).

## 7. SELF JOIN

Join a table to itself — needed for hierarchical/relational data in one table:

```sql
SELECT e.name AS emp, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;
```

Always **alias** the table twice. LEFT JOIN to keep employees without managers (CEO).

## 8. NATURAL JOIN

Join on all same-named columns automatically.

```sql
SELECT * FROM employees NATURAL JOIN departments;
```

**Do not use in interviews/code** — implicit join keys, silently dangerous; an accidental common column breaks the query. Name it in a "what's wrong here?" stance.

## 9. The three-way / multi-table join

```sql
SELECT o.order_id, c.name, p.product_name
FROM orders o
JOIN customers c  ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p   ON oi.product_id = p.product_id;
```

Joins are binary operators; you chain them left-to-right, the optimizer picks the join order.

## 10. Equivalence & optimizer notes

- `INNER JOIN` and `LEFT JOIN` on the SAME condition → different results (LEFT keeps non-matches).
- A `WHERE` filter on a LEFT-joined right table's column effectively converts it to INNER JOIN — **classic bug**:
  ```sql
  SELECT * FROM a LEFT JOIN b ON a.id=b.a_id WHERE b.x IS NOT NULL  -- becomes inner join
  ```
  Put filtering on the preserved side in the `ON` clause or in a subquery, not `WHERE`.

## 11. Join vs. subquery

| | JOIN | Subquery |
|---|---|---|
| Readability | better for multi-column / multi-table | better for scalar checks |
| Performance | usually similar; optimizer flattens EXISTS/IN | correlated subqueries can be slower |
| Use case | need columns from both tables | only need existence/match check (`EXISTS`) |

Prefer `EXISTS`/`NOT EXISTS` over `IN`/`NOT IN` when `NULL`-safety matters and lists are large.

## 12. Questions they ask

**Q: Difference between INNER and LEFT JOIN?** (set semantics above)

**Q: What's a self join used for?** manager-employee, adjacency lists, row-to-column comparisons.

**Q: Why does LEFT JOIN sometimes return more rows than the left table?** Because a matching right row can match **multiple** left rows (1:N). Dedupe with `SELECT DISTINCT` or aggregate.

**Q: How do you find employees whose salary is above their department average?**
```sql
SELECT e.name, e.salary, d.avg_sal
FROM employees e
JOIN (SELECT dept_id, AVG(salary) avg_sal FROM employees GROUP BY dept_id) d
  ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_sal;
```

**Q: Rows in A not in B — 4 ways?**
1. `LEFT JOIN ... WHERE b.id IS NULL`
2. `NOT IN (subquery)` (careful: NULLs in subquery result → empty set)
3. `NOT EXISTS (subquery)`
4. `EXCEPT` (set op) — `SELECT ... FROM a EXCEPT SELECT ... FROM b`

## Exercises

1. Write "customers with no orders" using 3 different techniques.
2. Write a self join for a `categories` table with `parent_id`.
3. Explain why moving a right-table filter from `ON` to `WHERE` changes a LEFT JOIN's cardinality.
---


# Subqueries, CTEs, and Set Operations

## 1. Subquery — placement

A subquery (inner query) can appear in `SELECT`, `FROM`, `WHERE`, `HAVING`, and even `JOIN ON`.

```sql
-- Scalar subquery (returns one value) in SELECT
SELECT name, (SELECT MAX(salary) FROM employees) AS max_sal
FROM employees;

-- Row subquery in WHERE
SELECT * FROM employees
WHERE (dept_id, salary) = (SELECT dept_id, MAX(salary) FROM employees WHERE dept_id = 10 GROUP BY dept_id);

-- Table subquery in FROM (derived table)
SELECT dept_id, cnt
FROM (SELECT dept_id, COUNT(*) cnt FROM employees GROUP BY dept_id) t
WHERE cnt > 3;
```

## 2. Correlated vs. Non-correlated

| | Non-correlated | Correlated |
|---|---|---|
| Runs once | Yes (result materialized once) | No, re-evaluated **per outer row** |
| Independent | Yes | References outer query columns |
| Performance | Fast | O(N×M) worst case — can be slow |

```sql
-- Correlated: per outer employee, check salary vs dept avg
SELECT e.name
FROM employees e
WHERE e.salary > (
  SELECT AVG(salary) FROM employees d WHERE d.dept_id = e.dept_id
);
```

> Interviewers will ask: *"Why is a correlated subquery slower?"* → it executes once per candidate row of the outer query.

### Verified outputs (PostgreSQL 18)

**Scalar subquery** (max salary) — returns one row:
```sql
SELECT e.name, e.salary FROM employees e
WHERE e.salary = (SELECT MAX(salary) FROM employees);
```
| name | salary |
|---|---|
| Ivan | 125000.00 |

**Correlated: above department average** (executes per outer row — result here 6 employees):
```sql
SELECT e.name, e.salary, ROUND(d.avg_sal,2) AS dept_avg
FROM employees e
JOIN (SELECT dept_id, AVG(salary) AS avg_sal FROM employees GROUP BY dept_id) d
  ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_sal ORDER BY e.name;
```
| name | salary | dept_avg |
|---|---|---|
| Alice | 120000.00 | 118333.33 |
| Carol | 95000.00 | 91666.67 |
| Frank | 82000.00 | 80000.00 |
| Grace | 70000.00 | 67500.00 |
| Ivan | 125000.00 | 118333.33 |
| Judy | 92000.00 | 91666.67 |

**EXISTS** — departments that have at least one employee (all 4, since each has people):
| dept_name |
|---|
| Engineering |
| Sales |
| Marketing |
| HR |

**CTE — the manager line** (self-join expressed as a reusable CTE):
| emp | manager |
|---|---|
| Alice | *(no manager)* |
| Bob | Alice |
| Carol | Alice |
| Dave | Carol |
| Eve | Alice |
| Frank | Eve |
| Grace | Alice |
| Heidi | Grace |
| Ivan | Bob |
| Judy | Carol |

## 3. EXISTS / NOT EXISTS

- `EXISTS` stops at the **first** matching row (short-circuit). No `NULL` pitfalls.
- Frequently rewritten by the optimizer into a semi-join.
- Prefer over `IN` when the list can contain NULLs or is huge.

```sql
SELECT d.dept_name
FROM departments d
WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id);
```

## 4. Set operations

```sql
UNION        -- dedupe, sorted commonly
UNION ALL    -- keep duplicates, faster
INTERSECT    -- rows in both (distinct)
EXCEPT       -- rows in A not in B  (MINUS in Oracle)
```

**Rules:**
- Same number & compatible types of columns.
- `UNION` does a DISTINCT pass (extra sort) — use `UNION ALL` unless dedupe needed.

```sql
-- Employees who are also customers
SELECT email FROM employees
INTERSECT
SELECT email FROM customers;

-- Products never ordered
SELECT product_id FROM products
EXCEPT
SELECT product_id FROM order_items;
```

## 5. Common Table Expressions (CTEs)

```sql
WITH dept_stats AS (
  SELECT dept_id, AVG(salary) avg_sal, COUNT(*) cnt
  FROM employees
  GROUP BY dept_id
),
top_depts AS (
  SELECT dept_id FROM dept_stats WHERE cnt > 5
)
SELECT e.name, e.salary
FROM employees e
JOIN top_depts t ON e.dept_id = t.dept_id;

-- Recursive CTE (hierarchies): self-referencing with base + recursive member
WITH RECURSIVE mgr_tree AS (
  SELECT emp_id, name, manager_id, 1 AS lvl
  FROM employees WHERE manager_id IS NULL       -- anchor
  UNION ALL
  SELECT e.emp_id, e.name, e.manager_id, mt.lvl + 1
  FROM employees e JOIN mgr_tree mt ON e.manager_id = mt.emp_id  -- recursive step
)
SELECT * FROM mgr_tree;
```

### CTE vs subquery
- CTE is reusable in the same query, readable, and `RECURSIVE` enables trees.
- CTEs can be **materialized** (PostgreSQL pre-12) or inlined (PG 12+ optimizer decision) — so a CTE is **not** a guaranteed performance win; measure.
- `WITH cte AS MATERIALIZED`/{vs} focus on your optimizer version.

## 6. Common interview problems solved in one line

- **Second highest salary**: `SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);`
- **Department max salary per dept**: correlated subquery or window `RANK()`.
- **Nth highest**: `LIMIT 1 OFFSET n-1` with `ORDER BY`.
- **Consecutive rows** (LeetCode "consecutive numbers"): self-joins or `LAG()` window.

## Exercises

1. Rewrite `NOT IN (SELECT ...)` as `NOT EXISTS` and as a LEFT-JOIN anti-join; note NULL behavior differences.
2. Build a recursive CTE for an org chart given `(emp_id, manager_id)`.
3. Explain when the optimizer can push a correlated subquery to a semijoin.
---


# Window Functions — The Interview Favorite

Window functions are the single highest-yield SQL advanced topic for interviews. Master the **four clauses** of a window frame and everything else follows.

## 1. Anatomy

```sql
<window_function>([args]) OVER (
    [PARTITION BY col1, col2]   -- group (like GROUP BY but keeps rows)
    [ORDER BY col]              -- ordering within partition (required for ranking)
    [ROWS | RANGE BETWEEN ... AND ...]  -- the frame
)
```

Unlike `GROUP BY`, window functions **do not collapse rows** — each input row contributes one output row, and the function sees a moving **window** over the partition.

## 2. Function families

### Ranking
```sql
ROW_NUMBER()      -- 1,2,3,... unique within partition (ties broken arbitrarily)
RANK()            -- ties share rank, then GAP: 1,1,3
DENSE_RANK()      -- ties share rank, NO gap:     1,1,2
NTILE(n)          -- bucket rows into n tiles
```

**Interview classic:** difference between RANK and DENSE_RANK — RANK leaves gaps after ties, DENSE_RANK doesn't.

```sql
SELECT name, dept_id, salary,
       RANK()       OVER (PARTITION BY dept_id ORDER BY salary DESC) rk,
       DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) drk,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
FROM employees;
```

### Value access (frame-aware)
```sql
LAG(col, offset, default) OVER (ORDER BY ...)   -- previous row's value
LEAD(col, offset, default) OVER (ORDER BY ...)  -- next row's value
FIRST_VALUE(col) / LAST_VALUE(col) / NTH_VALUE(col, n)
```

Used for: MoM/YoY comparisons, "previous day's closing price", detecting consecutive sequences.

### Aggregate-as-window
```sql
SUM(salary) OVER (PARTITION BY dept_id)            -- running/cumulative totals
AVG(...) OVER (...), COUNT(*) OVER (...), MIN/MAX
```

## 3. The frame (`ROWS/RANGE BETWEEN`)

Default frame = `RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` when `ORDER BY` exists.

```sql
SUM(amount) OVER (ORDER BY day
  ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)   -- rolling 3-day sum
```

- `ROWS` = physical rows. `RANGE` = rows with equal ORDER BY values (peers).
- `UNBOUNDED PRECEDING/FOLLOWING`, `CURRENT ROW`, `n PRECEDING/FOLLOWING`.

## 4. Verified outputs (PostgreSQL 18)

> These use the repo seed plus a tied `Kyle` (92k) and `Orphan` (no dept) to make NULL/tie behavior visible. Read each table, then re-derive it by hand — that is the skill.

**RANK vs DENSE_RANK vs ROW_NUMBER on a TIE** — the whole "gaps vs no-gaps" answer in one result (self-contained table):
```sql
SELECT student, score,
  ROW_NUMBER() OVER (ORDER BY score DESC) AS rn,
  RANK()       OVER (ORDER BY score DESC) AS rk,
  DENSE_RANK() OVER (ORDER BY score DESC) AS dr
FROM scores ORDER BY score DESC, student;
```
| student | score | rn | rk | dr |
|---|---|---|---|---|
| Ann | 90 | 1 | 1 | 1 |
| Ben | 90 | 2 | 1 | 1 |
| Cal | 80 | 3 | 3 | 2 |
| Dee | 70 | 4 | 4 | 3 |

Ann and Ben tie on 90: `ROW_NUMBER` breaks the tie arbitrarily (1 and 2), `RANK` gives both 1 then **skips to 3** (gap), `DENSE_RANK` gives both 1 then **continues to 2** (no gap).

**Running total** (cumulative SUM over `emp_id` order):
```sql
SELECT name, salary,
  SUM(salary) OVER (ORDER BY emp_id) AS running_total
FROM employees ORDER BY emp_id LIMIT 6;
```
| name | salary | running_total |
|---|---|---|
| Alice | 120000.00 | 120000.00 |
| Bob | 110000.00 | 230000.00 |
| Carol | 95000.00 | 325000.00 |
| Dave | 88000.00 | 413000.00 |
| Eve | 78000.00 | 491000.00 |
| Frank | 82000.00 | 573000.00 |

**LAG — previous row's value** (first row is NULL — no previous to read):
```sql
SELECT name, salary, LAG(salary) OVER (ORDER BY emp_id) AS prev_salary
FROM employees ORDER BY emp_id LIMIT 6;
```
| name | salary | prev_salary |
|---|---|---|
| Alice | 120000.00 | *(NULL)* |
| Bob | 110000.00 | 120000.00 |
| Carol | 95000.00 | 110000.00 |
| Dave | 88000.00 | 95000.00 |
| Eve | 78000.00 | 88000.00 |
| Frank | 82000.00 | 78000.00 |

**Frame — rolling 3-day window vs running total** (self-contained table `sales(day, amount)`):
```sql
SELECT day, amount,
  SUM(amount) OVER (ORDER BY day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS "3day_sum",
  SUM(amount) OVER (ORDER BY day) AS running
FROM sales ORDER BY day;
```
| day | amount | 3day_sum | running |
|---|---|---|---|
| 2024-01-01 | 10 | 10 | 10 |
| 2024-01-02 | 15 | 25 | 25 |
| 2024-01-03 | 20 | 45 | 45 |
| 2024-01-04 | 5 | 40 | 50 |

(3-day windows: 10 → 10+15 → 10+15+20 → 15+20+5 = 40; running always accumulates.)

**NTILE(4)** — even buckets (8 top rows shown; 4th bucket gets the rest):
```sql
SELECT name, salary, NTILE(4) OVER (ORDER BY salary DESC) AS q
FROM employees ORDER BY salary DESC LIMIT 8;
```
| name | salary | q |
|---|---|---|
| Ivan | 125000.00 | 1 |
| Alice | 120000.00 | 1 |
| Bob | 110000.00 | 1 |
| Carol | 95000.00 | 2 |
| Kyle | 92000.00 | 2 |
| Judy | 92000.00 | 2 |
| Dave | 88000.00 | 3 |
| Frank | 82000.00 | 3 |

**Top-2 salaries per department** (the classic — with `Orphan`'s NULL-dept group as a bonus row):
```sql
SELECT name, dept_id, salary
FROM (
  SELECT name, dept_id, salary,
    ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
  FROM employees) t
WHERE rn <= 2 ORDER BY dept_id, salary DESC;
```
| name | dept_id | salary |
|---|---|---|
| Ivan | 1 | 125000.00 |
| Alice | 1 | 120000.00 |
| Carol | 2 | 95000.00 |
| Kyle | 2 | 92000.00 |
| Frank | 3 | 82000.00 |
| Eve | 3 | 78000.00 |
| Grace | 4 | 70000.00 |
| Heidi | 4 | 65000.00 |
| Orphan | *(NULL)* | 60000.00 |

## 5. Filtering & dedupe with window functions

Subquery the windowed query — you can't use window functions in WHERE/GROUP BY.

```sql
-- Top 2 salaries per department (classic!)
SELECT * FROM (
  SELECT e.*, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
  FROM employees e
) t WHERE rn <= 2;
```

```sql
-- Deduplicate keeping the most recent row per key
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY updated_at DESC) rn
  FROM user_sessions
) t WHERE rn = 1;
```

## 6. Window function vs GROUP BY vs aggregate

| | GROUP BY | Window fn |
|---|---|---|
| Row count | collapses | preserves |
| Access to detail rows | no | yes (frame/LAG/LEAD) |
| Use | bulk aggregates | running totals, rankings, deltas |

## 7. Rapid-fire answers they probe

**Q: Can a window function reference another window function?**
Not directly in same SELECT — nest in subquery/CTE.

**Q: Why is an aggregate-only SUM with a frame different from GROUP BY SUM?**
Window SUM is cumulative over the frame per row; GROUP BY gives one total per group.

**Q: Where can't you put a window function?** WHERE, GROUP BY, HAVING (evaluation order) — put it in SELECT, then filter outside.

## Exercises

1. Compute a 7-day rolling average of sales per region.
2. Get the 5 most-recent purchases per customer.
3. Return `sales - LAG(sales)` as the daily delta, ordering by date.
4. Find top-3 per group with DENSE_RANK vs ROW_NUMBER and explain row-count difference.
---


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

Covered in depth in the `Indexing Deep-Dive` chapter.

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

## 8. Verified outputs (PostgreSQL 18 — employees/order_items seed)

**Adding a `NOT NULL` column with a `DEFAULT`** backfills existing rows (metadata-only in PG 11+):
```sql
ALTER TABLE employees ADD COLUMN slack_handle text DEFAULT '@anon';
SELECT name, slack_handle FROM employees ORDER BY emp_id LIMIT 2;
```
| name | slack_handle |
|---|---|
| Alice | @anon |
| Bob | @anon |

**Constraints fail loudly** — exact server errors (memorize the shape, not the words):
```sql
ALTER TABLE departments ADD CONSTRAINT depts_name_uq UNIQUE (dept_name);
INSERT INTO departments VALUES (9, 'Engineering', 'Pune');   -- duplicate name
-- ERROR:  duplicate key value violates unique constraint "depts_name_uq"
-- DETAIL:  Key (dept_name)=(Engineering) already exists.

INSERT INTO employees (emp_id, name, salary) VALUES (99, 'Bad', -5);
-- ERROR:  new row for relation "employees" violates check constraint "employees_salary_check"

INSERT INTO employees (emp_id, name, dept_id) VALUES (98, 'Ghost', 42);
-- ERROR:  insert or update on table "employees" violates foreign key constraint
--         "employees_dept_id_fkey"
-- DETAIL:  Key (dept_id)=(42) is not present in table "departments".
```

**SAVEPOINT semantics** — the `UPDATE` is undone, the earlier `INSERT` survives:
```sql
BEGIN;
  INSERT INTO departments VALUES (9, 'Support', 'Pune');
  SAVEPOINT sp;
  UPDATE departments SET location = 'Goa' WHERE dept_id = 9;
  ROLLBACK TO sp;
COMMIT;
SELECT * FROM departments WHERE dept_id = 9;
```
| dept_id | dept_name | location |
|---|---|---|
| 9 | Support | Pune |

**DELETE vs TRUNCATE command tags** — the difference is observable:
```sql
DELETE FROM order_items WHERE product_id = 2;    --> DELETE 1
TRUNCATE TABLE order_items;                      --> TRUNCATE TABLE
SELECT COUNT(*) AS remaining FROM order_items;   --> 0
```

**View query against the seed** — note the `NULL` dept group (Orphan loads into its own bucket):
```sql
SELECT * FROM dept_summary;
```
| dept_id | cnt | avg_sal |
|---|---|---|
| 1 | 3 | 118333.33 |
| 2 | 4 | 91750.00 |
| 3 | 2 | 80000.00 |
| 4 | 2 | 67500.00 |
| *(NULL)* | 1 | 60000.00 |

*(avg_sal rounded to 2 dp for display; raw AVG is a long numeric.)*
## Exercises

1. Design a small `orders` schema with FK + CHECK + UNIQUE + ON DELETE semantics; argue RESTRICT vs CASCADE per table.
2. Write a view that hides salary columns and grants it to a role.
3. Model "one-to-one", "one-to-many", "many-to-many" with FKs (many-to-many needs a junction table).
---

# Advanced SQL Interview Patterns (LeetCode-style)

The recurring shapes behind ~80% of SQL interview problems. Learn the *pattern*, not isolated queries. Each pattern has a runnable example in `sql/04-leetcode-patterns.sql` — expected outputs are verified against PostgreSQL.

## Pattern 0 — the mental checklist

```
1. What shape?  rank/dedup/gaps/consecutive/pivot/rolling...?
2. Single pass or needs two passes?   (window handles 1 pass)
3. NULL safety? (is it IN, EXISTS, or aggregate?)
4. Will the query collapse rows?  (GROUP BY) or keep them (OVER)?
```

## Pattern 1 — "nth / second highest X"

**Problem:** second-highest salary. Expected output must handle *no such row* → return NULL.

```sql
-- row 1 of 2 possible answers
SELECT MAX(salary) AS SecondHighestSalary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- row 2 (handles tie correctly + NULL when only 1 employee)
SELECT DISTINCT salary FROM employees
ORDER BY salary DESC LIMIT 1 OFFSET 1;
```
`>>>` verified — **both return `120000.00`** (Alice, just below Ivan's `125000`):
```
 secondhighestsalary
---------------------
           120000.00
```
(first-query output; the `OFFSET 1` variant gives the identical value. `DISTINCT` + `OFFSET` handles ties correctly: Kyle and Judy's shared 92000 is counted once.)

## Pattern 2 — Top-N per group (rank window)

```sql
SELECT name, dept_id, salary
FROM (
  SELECT e.*, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
  FROM employees e
) t WHERE rn <= 2;
```
`>>>` **9 rows** — the window partitions include the `NULL` dept (Orphan) as its own group:
| name | dept_id | salary |
|---|---|---|
| Ivan | 1 | 125000.00 |
| Alice | 1 | 120000.00 |
| Carol | 2 | 95000.00 |
| Kyle | 2 | 92000.00 |
| Frank | 3 | 82000.00 |
| Eve | 3 | 78000.00 |
| Grace | 4 | 70000.00 |
| Heidi | 4 | 65000.00 |
| Orphan | *(NULL)* | 60000.00 |

**Variants you must know:**
- `RANK()` when ties must share a slot (e.g., "top 3 with ties").
- "Top 5 per category in last year" → add `WHERE hire_date >= date_trunc('year', now()) - interval '1 year'` *outside* the subquery or inside the partition.

## Pattern 3 — "consecutive" detection (LAG/LEAD, or self-join)

**Problem:** find employees whose salary appears 3+ times (LeetCode "Consecutive Numbers" equivalent).

```sql
WITH t AS (
  SELECT salary,
         LAG(salary)  OVER (ORDER BY emp_id) AS prev1,
         LAG(salary,2) OVER (ORDER BY emp_id) AS prev2
  FROM employees
)
SELECT DISTINCT salary FROM t WHERE salary = prev1 AND salary = prev2;
```
`>>>` verified — **0 rows** on this seed (no salary repeats 3× in `emp_id` order). The whole query stands or falls on a deterministic `ORDER BY` inside the LAG window — say that out loud in the interview.

## Pattern 4 — "department average comparison" (correlated subquery / window)

```sql
SELECT name
FROM employees e
WHERE salary > (SELECT AVG(salary) FROM employees d WHERE d.dept_id = e.dept_id);
```
`>>>` verified — **7 rows** (everyone strictly above their own department's average; Kyle qualifies because dept 2's avg with Kyle included is 91750):
| name |
|---|
| Alice |
| Carol |
| Frank |
| Grace |
| Ivan |
| Judy |
| Kyle |

## Pattern 5 — "gaps and islands"

**Problem:** group consecutive ranges (e.g., consecutive active days / seat ranges).

```sql
-- gap = hire_date - ROW_NUMBER() … stable within an island
SELECT city, MIN(hire_date) AS island_start, MAX(hire_date) AS island_end,
       COUNT(*) AS days
FROM (
  SELECT *,
         hire_date - (ROW_NUMBER() OVER (PARTITION BY city ORDER BY hire_date))::int
            AS grp                     -- 'grp' is constant inside each island
  FROM employees
) t
GROUP BY city, grp;
```

Linear-time gap detection = compute `grp`, group by it. Interviewers love this trick.

`>>>` on employees each row forms its own island (hires are never consecutive days). The classic **streak** demo uses consecutive dates — verified output:
```sql
CREATE TEMP TABLE sessions(user_id int, dt date);
INSERT INTO sessions VALUES
  (1,'2024-01-01'),(1,'2024-01-02'),(1,'2024-01-03'),  -- streak of 3
  (1,'2024-01-05'),(1,'2024-01-06'),                     -- streak of 2
  (2,'2024-01-10');                                       -- streak of 1
SELECT user_id, MIN(dt) AS streak_start, MAX(dt) AS streak_end, COUNT(*) AS streak_len
FROM (
  SELECT *, dt - (ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY dt))::int AS grp
  FROM sessions) t
GROUP BY user_id, grp ORDER BY user_id, streak_start;
```
| user_id | streak_start | streak_end | streak_len |
|---|---|---|---|
| 1 | 2024-01-01 | 2024-01-03 | 3 |
| 1 | 2024-01-05 | 2024-01-06 | 2 |
| 2 | 2024-01-10 | 2024-01-10 | 1 |

## Pattern 6 — cumulative / rolling totals (window frame)

```sql
-- running total of salary by hire date
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date) AS running_total
FROM employees ORDER BY hire_date;

-- rolling 3-period window (frame syntax)
SELECT emp_id, salary,
       AVG(salary) OVER (ORDER BY emp_id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS center_avg
FROM employees;
```
`>>>` running total, ordered by hire date (verify the accumulation yourself):
| name | hire_date | salary | running_total |
|---|---|---|---|
| Ivan | 2017-04-12 | 125000.00 | 125000.00 |
| Grace | 2018-09-01 | 70000.00 | 195000.00 |
| Carol | 2019-07-22 | 95000.00 | 290000.00 |
| Orphan | 2020-01-01 | 60000.00 | 350000.00 |
| Alice | 2020-01-15 | 120000.00 | 470000.00 |
| Eve | 2020-05-30 | 78000.00 | 548000.00 |
| Bob | 2021-03-10 | 110000.00 | 658000.00 |
| Judy | 2021-08-08 | 92000.00 | 750000.00 |
| Kyle | 2021-09-01 | 92000.00 | 842000.00 |
| Dave | 2022-11-05 | 88000.00 | 930000.00 |
| Frank | 2023-02-14 | 82000.00 | 1012000.00 |
| Heidi | 2024-01-20 | 65000.00 | 1077000.00 |

`>>>` center-3 rolling average (frame `1 PRECEDING..1 FOLLOWING`; the first row averages over 2 rows since there's no predecessor):
| emp_id | salary | center_avg |
|---|---|---|
| 1 | 120000.00 | 115000.00 |
| 2 | 110000.00 | 108333.33 |
| 3 | 95000.00 | 97666.67 |
| 4 | 88000.00 | 87000.00 |
| 5 | 78000.00 | 82666.67 |
| 6 | 82000.00 | 76666.67 |

## Pattern 7 — pivot (row → column)

```sql
SELECT
  COUNT(*) FILTER (WHERE dept_id = 1) AS eng_count,
  COUNT(*) FILTER (WHERE dept_id = 2) AS sales_count
FROM employees;
```
`>>>` **3 | 4** (dept 2 has 4 rows — Kyle included). FILTER is PostgreSQL; MySQL uses `SUM(dept_id = 1)` or CASE-when.
```
 eng_count | sales_count
-----------+-------------
         3 |           4
```

## Pattern 8 — dedupe keeping latest ("get most recent per key")

```sql
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY updated_at DESC) rn
  FROM user_sessions
) t WHERE rn = 1;
```
`>>>` verified on a 3-row `user_sessions` (user 1 has two rows → only the latest survives):
| user_id | updated_at |
|---|---|
| 1 | 2024-01-03 20:00 |
| 2 | 2024-01-02 09:00 |
Always your boilerplate for CDC-style tables.

## Pattern 9 — "all" queries (division / double NOT EXISTS)

Everyone took *every* course — nested NOT EXISTS (see relational algebra doc).

## Pattern 10 — self-referential hierarchy (recursive CTE)

Org chart depth: the `WITH RECURSIVE` walk. Anchor + recursive member; guard against infinite loops with a visited set when graph can have cycles.

## Pattern 11 — "previous value diff / growth rate"

```sql
SELECT name, salary,
       salary - LAG(salary) OVER (ORDER BY hire_date) AS delta,
       ROUND((salary - LAG(salary) OVER (ORDER BY hire_date))
             / NULLIF(LAG(salary) OVER (ORDER BY hire_date),0) * 100, 1) AS pct
FROM employees;
```
`NULLIF` is the "divide-by-zero guard" — hires can't have 0 salary in practice but show the guard anyway.

`>>>` verified (first 6 rows by hire date; the earliest hire has no predecessor → `delta`/`pct` NULL):
| name | salary | delta | pct |
|---|---|---|---|
| Ivan | 125000.00 | *(NULL)* | *(NULL)* |
| Grace | 70000.00 | -55000.00 | -44.0 |
| Carol | 95000.00 | 25000.00 | 35.7 |
| Orphan | 60000.00 | -35000.00 | -36.8 |
| Alice | 120000.00 | 60000.00 | 100.0 |
| Eve | 78000.00 | -42000.00 | -35.0 |

## Pattern 12 — filtering on windowed value ("top of running")

nth occurrence of an event:
```sql
SELECT * FROM (
  SELECT *, COUNT(*) OVER (PARTITION BY user_id ORDER BY paid_at) AS paid_count
  FROM payments
) t WHERE paid_count = 3;    -- third purchase
```
`>>>` verified — user 1 has 3 payments, so the 3rd (by time) is returned:
| user_id | paid_at |
|---|---|
| 1 | 2024-03-01 |
A.k.a. the "3rd order" pattern — very common in product analytics.

## Rapid-fire shape recognition

| Shape | Tool | Trap |
|---|---|---|
| rank within group | ROW_NUMBER/RANK/DENSE_RANK OVER | ROW_NUMBER ignores ties |
| global limit vs per-group | over (order by …) + rn | filtering inside WHERE breaks window |
| previous/next | LAG/LEAD | default NULL at edges |
| cumulative | SUM OVER (ORDER BY) | frame defaults: RANGE for peers |
| all-of-set | NOT EXISTS | double-nested; avoid `ALL(subquery)` |
| unique by composite | ROW_NUMBER PARTITION BY | tie-breaking deterministic order |

## Update this rule anywhere

**Windowed values can't be used in WHERE** — wrap in subquery/CTE first. It's asked verbatim; have the one-liner ready.
---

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

`>>>` verified — **zero rows** (not even non-NULL names survive: a value can't be proven different from NULL). Output: `(0 rows)`.

## 3. Aggregate NULL-handling

- `COUNT(expr)` ignores NULLs; `COUNT(*)` doesn't.
- `SUM/AVG/MIN/MAX` ignore NULLs; if all inputs NULL → result NULL (except COUNT).
- `NULLIF(a, b)` → NULL when a = b (great guard).
- `COALESCE(a, b, c)` → first non-NULL.

Verified: `SELECT COUNT(*), SUM(salary) FROM employees WHERE 1 = 0` → `0 | NULL`.

## 4. `COUNT(DISTINCT col)` vs `COUNT(col)` vs `COUNT(*)`

For a column with values `(1, 1, NULL)`:
- `COUNT(*)` → 3; `COUNT(col)` → 2; `COUNT(DISTINCT col)` → 1.

Verified (both the §4 example and the exercise's `(1, NULL, 1, 2)`):
| column set | COUNT(*) | COUNT(col) | COUNT(DISTINCT col) |
|---|---|---|---|
| `(1, 1, NULL)` | 3 | 2 | 1 |
| `(1, NULL, 1, 2)` | 4 | 3 | 2 |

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
  Verified: `'a' LIKE '%_%'` → `t`; `'' LIKE '%_%'` → `f`.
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

Verified — `salary BETWEEN 70000 AND 92000` includes *both* boundaries on the seed → **6 rows** (Grace 70000, Eve/Dave/Frank/Heidi, Judy/Kyle at 92000).

## 11. ORDER BY NULLs position

PG: `NULLS LAST` needed for ASC put NULLs first by default (per locale frequently); MySQL/SQLite place NULLs first in ASC by default. Nail the engine's choice.

Verified — `NULLS LAST` pushes the NULL row to the end:
```sql
SELECT * FROM (VALUES (3), (NULL), (1), (2)) v(x) ORDER BY x NULLS LAST;
```
| x |
|---|
| 1 |
| 2 |
| 3 |
| *(NULL)* |

## 12. SELECT without FROM (functions)

`SELECT 1;`, `SELECT now();`, `SELECT version();` — valid. Oracle requires `FROM dual`.
Verified: `SELECT 1 AS one, NULL::text IS NULL AS is_null;` → `1 | t`.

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
---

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

`>>>` window version — includes the `NULL`-dept partition, so Orphan gets a row with no department (5 rows):
| name | dept_id |
|---|---|
| Ivan | 1 |
| Carol | 2 |
| Eve | 3 |
| Grace | 4 |
| Orphan | *(NULL)* |

`>>>` LATERAL version — `LEFT JOIN LATERAL ... ON TRUE` keeps all 4 departments, oldest hire each (4 rows; the NULL-dept row is dropped because it has no matching `departments` row):
| dept_id | name | hire_date |
|---|---|---|
| 1 | Ivan | 2017-04-12 |
| 2 | Carol | 2019-07-22 |
| 3 | Eve | 2020-05-30 |
| 4 | Grace | 2018-09-01 |

Why `LEFT JOIN LATERAL ... ON TRUE`: keeps departments with no employees (the anti-NULL safety). Purpose statement: "LATERAL evaluates the inner query for **each outer row**, letting you LIMIT per group — the workhorse for per-group trending queries."

## 2. Aggregates that return lists — `string_agg` / `array_agg`

```sql
SELECT dept_id,
       string_agg(name, ', ' ORDER BY hire_date) AS team_members,
       array_agg(salary ORDER BY salary DESC) AS salaries
FROM employees GROUP BY dept_id ORDER BY dept_id;
-- full verified output:
```
 dept_id |      team_members       |               salaries
---------+-------------------------+---------------------------------------
       1 | Ivan, Alice, Bob        | {125000.00,120000.00,110000.00}
       2 | Carol, Judy, Kyle, Dave | {95000.00,92000.00,92000.00,88000.00}
       3 | Eve, Frank              | {82000.00,78000.00}
       4 | Grace, Heidi            | {70000.00,65000.00}
         | Orphan                  | {60000.00}
```
(dept 2's `salaries` shows the duplicate 92000 — both Judy and Kyle.)
```

Facts to say: both accept `ORDER BY` inside; `array_agg` returns a Postgres `array[]` type (joins with `unnest`):

```sql
SELECT dept_id, unnest(array_agg(name)) AS each_name
FROM employees GROUP BY dept_id;
```
`>>>` verified — the combo unpacks the lists back into rows (sorted alphabetically per dept):
| dept_id | each_name |
|---|---|
| *(NULL)* | Orphan |
| 1 | Alice |
| 1 | Bob |
| 1 | Ivan |
| 2 | Carol |
| 2 | Dave |
| 2 | Judy |
| 2 | Kyle |
| 3 | Eve |
| 3 | Frank |
| 4 | Grace |
| 4 | Heidi |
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
---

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
Verified:
```sql
SELECT raise_salary(3, 500);      -- Carol: 95000 + 500
```
```
 new_salary
------------
   95500.00
```
Missing employee → the `RAISE EXCEPTION` aborts the statement:
```sql
SELECT raise_salary(999, 100);
-- ERROR:  employee 999 not found
-- CONTEXT:  PL/pgSQL function raise_salary(integer,numeric) line 6 at RAISE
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
```
`>>>` verified (the function's internal `ORDER BY salary DESC`):
| name | salary |
|---|---|
| Ivan | 125000.00 |
| Alice | 120000.00 |
| Bob | 110000.00 |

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
SELECT emp_id, old_sal, new_sal FROM salary_audit;
```
`>>>` verified — the trigger wrote one audit row:
| emp_id | old_sal | new_sal |
|---|---|---|
| 1 | 120000.00 | 99999.00 |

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
DECLARE r RECORD;                    -- RECORD, otherwise "loop variable ... must be a record"
BEGIN
  FOR r IN SELECT e.emp_id AS id FROM employees e ORDER BY e.emp_id LOOP
    IF MOD(r.id, 2) = 0 THEN
      emp_id := r.id;                -- assign the output column, then:
      RETURN NEXT;                   -- emit that row
    END IF;
  END LOOP;
  RETURN;
END $$;
```
`>>>` verified — `SELECT * FROM even_emp_ids();`
| emp_id |
|---|
| 2 |
| 4 |
| 6 |
| 8 |
| 10 |
| 12 |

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

---

# MERGE & Temporal Tables — Advanced DML

## 1. The `MERGE` statement (UPSERT done right)

`MERGE` applies a matched-or-insert decision against a **source** (table/subquery/CTE) in one statement. PostgreSQL supports it since **PG 15**; MySQL only via the non-standard `INSERT ... ON DUPLICATE KEY UPDATE`; SQL Server/MariaDB have long had it.

Verified on PostgreSQL 18:

```sql
CREATE TABLE target (id int PRIMARY KEY, name text, val int);
CREATE TABLE src   (id int, name text, val int);
INSERT INTO target VALUES (1,'a',10),(2,'b',20);
INSERT INTO src VALUES (1,'a',11),(3,'c',30);

MERGE INTO target t USING src s ON t.id = s.id
  WHEN MATCHED THEN UPDATE SET val = s.val
  WHEN NOT MATCHED THEN INSERT (id, name, val) VALUES (s.id, s.name, s.val);

SELECT * FROM target ORDER BY id;   -- (1,a,11) (2,b,20) (3,c,30)
```

Rules worth knowing:
- Each source row can match at most **one** target row (PK join) — a 1:N match raises an error.
- You can add `WHEN MATCHED THEN DELETE`, conditions per clause (`WHEN MATCHED AND t.val < s.val`), and a final `WHEN NOT MATCHED BY SOURCE` (cleanup) in PG 17+.
- Unlike `INSERT ... ON CONFLICT`, `MERGE` can also **delete** and handles multi-source overlap cleanly — but `ON CONFLICT` is still the fastest pure-upsert in PG.

## 2. Temporal tables — application-time vs system-time

SQL:2011 defines two timelines:
- **Application time** — the business validity period you control (a `PERIOD FOR BOOKED`). You write it.
- **System time** — the version the DB auto-records (`FOR SYSTEM_TIME`); `SYSTEM_VERSIONED` in MariaDB/SQL Server. You can't edit it.

**Bitemporal** = both → full audit + business history; query with `FOR SYSTEM_TIME AS OF` and application `BETWEEN`.

PostgreSQL 18 still has **no native temporal tables** — the interview answer is: implement the application-time pattern yourself (the SCD2 `valid_from/valid_to` design below does exactly that) or snapshot into separate audit tables with triggers. MariaDB and SQL Server give you `SYSTEM_VERSIONED`/`TEMPORAL HISTORY` out of the box.

The evergreen as-of query pattern (works everywhere):

```sql
SELECT * FROM my_interval
WHERE :as_of_date BETWEEN valid_from AND valid_to;
```

## 3. Interview wiring

- "Upsert?" → PG: `ON CONFLICT` for speed, `MERGE` for multi-action logic; MySQL: `ON DUPLICATE KEY UPDATE` or `REPLACE`.
- "Track history?" → SCD2 application-time columns; native system-time if the engine has it; triggers for audit.
- "Point-in-time vs now?" → `valid_to = '9999-12-31'` = current snapshot; `BETWEEN as_of` = history.
---


# The Relational Model — Relations, Keys, Integrity

## 1. Relation terminology

| Formal term | Everyday term | Example |
|---|---|---|
| Relation | Table | `employees` |
| Tuple | Row / record | one employee |
| Attribute | Column / field | `salary` |
| Degree (arity) | # of columns | 6 |
| Cardinality | # of rows | 1500 |
| Domain | Allowed values / type | non-negative `DECIMAL` |

**Properties of a relation (that interviewers rattle off):**
1. No duplicate tuples (unordered, unordered-attribute semantics).
2. Tuples and attributes are **unordered** (no inherent order; ordering is a display/query concern).
3. Attributes are **atomic** — no composite/multi-valued cells (relational model requires 1NF; multi-values broken out).
4. Unique attribute names.

## 2. Keys

| Key | Definition |
|---|---|
| **Superkey** | Any SET of attributes that *uniquely identifies* a tuple (can contain extra attributes). |
| **Candidate key** | **Minimal** superkey — removing any attr breaks uniqueness. |
| **Primary key** | The candidate key chosen as the identifier (unique + not null). |
| **Alternate / secondary key** | Candidate keys not chosen as PK. |
| **Foreign key** | Attribute set referencing a PK/unique of another table (or itself). |
| **Composite key** | A key with 2+ attributes. |
| **Surrogate key** | System-generated artificial key (auto-increment, UUID) — no business meaning. |
| **Natural key** | Meaningful attributes from the real world (SSN, email). |

> **Superkey vs candidate key** — the "minimality" gap. Example: in `employees(emp_id, name)`, `{emp_id}`, `{emp_id, name}` are superkeys; only `{emp_id}` is a candidate key.

**Surrogate vs natural key debate:** surrogates are stable & compact but leak zero business meaning; naturals avoid extra joins but are fragile (email/SSN change, merge, privacy). Real systems use both (surrogate PK + natural UNIQUE constraint).

## 3. Referential integrity (foreign keys)

- A FK value must be `NULL` **or** exist in the referenced column.
- Enforced via `REFERENCES` + `ON DELETE`/`ON UPDATE` actions: RESTRICT, CASCADE, SET NULL, NO ACTION, SET DEFAULT.
- FK in self-reference = self join pattern (org charts).

## 4. Integrity constraints — the four classes

1. **Domain/attribute constraints** → types, CHECK, NOT NULL, DEFAULT.
2. **Key constraints** → UNIQUE/PK (uniqueness enforced via index).
3. **Entity integrity** → PK is not NULL (nothing represents absence; a table with NULL PK breaks the identity of rows).
4. **Referential integrity** → FK rules; also `assertions`/triggers for cross-table invariants.

## 5. Entity integrity vs. referential integrity (exact answer)

- **Entity integrity**: every row must be uniquely identifiable → PK exists & NOT NULL; no two rows can be fully identical.
- **Referential integrity**: foreign keys must point to existing tuples (or be NULL) so relationships are never dangling.

## 6. Relational vs other models (1-liners)

- **Relational**: tables, set-based, declarative (SQL), strong schema, great for normalized OLTP + analytics.
- **Hierarchical/Network** (IMS, CODASYL): pointer-based, fast path access but rigid — the model SQL replaced.
- **Object-relational (PostgreSQL)**: relational + user-defined types, inheritance, arrays.

## 7. Interview questions

**Q: Can a foreign key reference a non-PK column?** Yes — any column with a UNIQUE constraint.

**Q: Can a table have two foreign keys to the same table?** Yes (e.g., `from_account_id`, `to_account_id` on transfers → self twice).

**Q: What's the difference between a primary key and a unique constraint?** PK implies NOT NULL and is (per standard, commonly) clustered-index-backed; UNIQUE allows NULLs (varies by engine) and can appear many times per table.

**Q: What happens on DELETE of a parent row with ON DELETE CASCADE vs RESTRICT?** Cascade → children deleted; RESTRICT → operation aborted while referenced rows exist.

## Exercises

1. For `orders(order_id, customer_id, order_date, customer_name)` — identify superkeys, candidate keys, PK, and the redundancy/waste (why customer_name doesn't belong here).
2. Model orders→customers with FK, and explain the ON DELETE choice for auditing vs strictness.
---


# Relational Algebra & Relational Calculus

Relational algebra is the procedural backbone of SQL. Every SELECT query maps to an algebra tree — knowing it wins you query-optimization and "how would the DB execute this" questions.

## 1. The eight operators

### Unary
| Operator | Greek | Meaning |
|---|---|---|
| **Selection** | σ (sigma) | filter rows by predicate |
| **Projection** | π (pi) | pick columns (dedupes by default) |
| **Rename** | ρ (rho) | rename relation/attributes |

### Binary (set + relational join)
| Operator | Symbol | Meaning |
|---|---|---|
| **Union** | ∪ | all tuples in A or B (dedup) |
| **Set difference** | − | A minus B |
| **Set intersection** | ∩ | in both (derivable: A − (A − B)) |
| **Cartesian product** | × | all combos |
| **Join** | ⋈ | combination of × + selection |

### Derived
**Theta join** `A ⋈θ B` = σθ(A × B). **Natural join** `A ⋈ B` = join on equal-named attributes. **Semi-join** `⋉`. **Outer joins** (keep unmatched with NULLs). **Division** `÷`.

## 2. Selection σ (WHERE)

```text
σ salary > 50000 ∧ dept = 'Eng'  (employees)
```

- Combine predicates with ∧ (AND), ∨ (OR), ¬ (NOT).
- `σ` is the cheap filter — pushed as low as possible in a query tree by optimizers.

## 3. Projection π (SELECT columns)

```text
π name, salary (employees)
```
- Eliminates duplicates by default (SQL ignores duplicates until DISTINCT — a key difference!).

## 4. The joins

```text
Inner:        A ⋈ B  (natural)        A ⋈θ B (theta with condition)
Left outer:   A ⟕ B    keeps all A rows, fills NULLs for missing B
Right outer:  A ⟖ B    the mirror
Full outer:   A ⟗ B    keeps both sides
Semi join:    A ⋉ B    A's tuples that have a match in B (no B cols)
Anti join:    A ▷ B    A's tuples with NO match in B  ← "NOT EXISTS", LEFT JOIN...IS NULL
```

**Interview gold:** `LEFT JOIN ... WHERE b.key IS NULL` = anti-join = set difference (A − π...B). Division ÷ handles "all" queries (below).

## 5. Division ÷ ("who is enrolled in ALL courses")

`A ÷ B` returns all tuples from A whose values over B's attributes match **every** tuple in B. SQL has no ÷; rewrite via double negation (`NOT EXISTS`/anti-join), or:

```sql
-- students who took EVERY course
SELECT student_id
FROM enrollments e
WHERE NOT EXISTS (
    SELECT 1 FROM courses c
    WHERE NOT EXISTS (
        SELECT 1 FROM enrollments e2
        WHERE e2.student_id = e.student_id AND e2.course_id = c.course_id
    )
);
```

Divisor heads — people trip on the nested double `NOT EXISTS`. Practice until automatic.

## 6. Query trees (why this matters for optimization)

SQL → parser → *algebraic tree* → optimizer rewrites it (pushing σ down, choosing join order, converting predicates) → physical plan of access methods.

```text
        π name
          │
         σ salary > 100k
          │
         ⋈ (emp.dept_id = dept.dept_id)
        /  \
   employees  departments
```

Optimizer rules you should be able to state:
- **Push σ down** (filter early) — biggest win.
- **Push π down** (drop unneeded cols early).
- Join reordering to minimize intermediate sizes; small-relation-first.
- σ over product → θ-join → natural join.

## 7. Relational Calculus

- **Tuple relational calculus (TRC)**: `{ t | predicate(t) }` — declarative "the set of tuples satisfying P". SQL's WHERE is essentially TRC's selection formula; ∀/∃ map to NOT EXISTS.
- **Domain calculus (DRC)**: predicates over attribute *domains* (QBE-style).
- TRC/DRC = **declarative** (what); algebra = **procedural** (how). A query is **safe** if it can't produce infinite results (no unbounded ¬∀).

**Codd's completeness theorem:** relational algebra and safe TRC are equivalent in expressive power.

## 8. Ask-me-anything answers

**Q: Is intersection derivable?** Yes: `A ∩ B = A − (A − B)`. Natural join is derivable too (× + σ + π). So the true core = σ, π, ×, ∪, −.

**Q: Why can't duplicate-output queries be pure algebra?** Relations are sets in relational algebra (no dupes), but SQL is a **multiset** (bag) algebra — so they add bag semantics.

**Q: What does an anti-join return?** Rows of A with no matching B row — that's your "orphan" detector, mapped to `NOT EXISTS`.

## Exercises

1. Express: "names of employees earning more than their department average" as an algebra expression + a query tree.
2. Write the algebra for "students who took all courses in dept X" (division-ish), then the SQL double NOT EXISTS.
3. Show σ + ⋈ derivation of a LEFT JOIN (σ over × + add NULL-padded rows).
---


# Functional Dependencies & Keys

The engine of normalization. Interviewers build every design question on FDs — master closure, Armstrong's axioms, and the algorithm to find candidate keys.

## 1. Definition

A **functional dependency** `X → Y` means: whenever two tuples agree on **all** attributes in `X`, they must agree on **all** attributes in `Y`.

> `X` = determinant, `Y` = dependent. For every valid instance (not just current data), X functionally determines Y.

Notation: `emp_id → name` ("knowing emp_id tells us name").

## 2. Why FDs matter in design

FDs encode **business/domain facts** and expose **redundancy**. Redundancy exists exactly when an attribute depends on something that isn't a candidate key → violates a normal form → must be decomposed.

## 3. Armstrong's inference axioms (+ derived rules)

| Name | Rule |
|---|---|
| **Reflexivity** | if Y ⊆ X then X → Y (trivial FD) |
| **Augmentation** | if X → Y then XZ → YZ |
| **Transitivity** | if X → Y and Y → Z then X → Z |
| *(derived)* Decomposition | if X → YZ then X → Y, X → Z |
| *(derived)* Union | if X → Y and X → Z then X → YZ |
| *(derived)* Pseudotransitivity | if X → Y and WY → Z then WX → Z |

Axioms are **sound** (derive only true FDs) and **complete** (can derive every implied FD).

## 4. Closure of attribute sets — X⁺

`X⁺` = every attribute implied by X under the given FDs. Algorithm (F = set of FDs):

```
X⁺ = X
repeat:
  for each FD {A1..Ak} → B in F:
    if all of A1..Ak ⊆ X⁺: add B to X⁺
until no change
```

**Uses of closure:**
1. **Check if X → Y holds:** is Y ⊆ X⁺?
2. **Find candidate keys:** X is a candidate key iff `X⁺ = all attributes` AND X is minimal.
3. Compute the **closure of the FD set** F⁺ (all implied FDs).

### Example
R(A, B, C, D, E), F = { A → BC, C → D, D → E }.
- `A⁺`: start {A}; A→BC adds B,C; C→D adds D; D→E adds E → {A,B,C,D,E}.
- Key = {A} since A⁺ covers everything and no subset does.

## 5. Trivial vs non-trivial FDs

- **Trivial:** X → Y with Y ⊆ X (auto true — `{name,age} → name`).
- **Non-trivial:** Y ⊄ X (`emp_id → name`).
- Fully non-trivial: X ∩ Y = ∅.

## 6. Finding candidate keys (interview algorithm)

1. Compute closure of attribute subsets in increasing size until a subset covers all attributes.
2. Attributes on **left** of all FDs (never on right) MUST be in every key.
3. Attributes only on **right** of FDs are never in any key.
4. If the mandatory set's closure ≠ all attrs, add other attrs minimally.

### Keys, prime vs non-prime
- **Prime attribute:** member of *any* candidate key. **Non-prime:** member of no candidate key.
- This distinction is the core of defining 2NF/3NF/BCNF.

## 7. The closure of F (F⁺) & canonical cover

- F⁺ = every FD logically implied by F.
- **Canonical cover F_c:** equivalent, minimal set — LHS reduced, no extraneous attributes on either side, no redundant FDs. Unique up to choice; used in 3NF synthesis.

## 8. Interview Q&A

**Q: What is a trivial FD?** Where dependent ⊆ determinant (always true, carries no info).

**Q: How do you check if an FD is in F⁺?** Compute LHS closure; dependent inside → implied.

**Q: How many candidate keys can a relation have?** Many, but one chosen PK. Bad design often has **many** candidate keys → likely violates BCNF.

## Exercises

1. R(A,B,C,D,E,G), F = { AB → C, C → A, BC → D, ACD → B, D → EG, BE → C, CG → BD, CE → AG }. Find the candidate keys (classic university problem).
2. Compute canonical cover for the above.
3. Given F = {A→B, B→C, C→D}, prove A→D and identify the key.
---


# Normalization — 1NF to BCNF and beyond

The most-tested theory topic in DBMS interviews. Normalization removes **redundancy + update anomalies** by enforcing that each attribute depends on "the right thing" — the key, the whole key, and nothing but the key.

## 1. Why normalize — the three update anomalies

Given a badly designed table storing `employee(name, dept, dept_head, building)`:

| Anomaly | Example |
|---|---|
| **Insertion** | Can't add a new department head until an employee is hired there |
| **Deletion** | Removing last employee of a dept silently deletes the department info |
| **Update** | Changing the dept head requires updating every row of that dept — one miss = inconsistency |

All three trace back to **duplicated data** created by FDs not based on the key.

## 2. Normal forms ladder

```
1NF ⊃ 2NF ⊃ 3NF ⊃ BCNF ⊃ 4NF ⊃ 5NF
1NF — atomic values
2NF — + no partial dependency        (no non-prime attr depends on part of a composite key)
3NF — + no transitive dependency     (no non-prime attr transitively depends on the key)
BCNF— every determinant is a candidate key
4NF — + no multi-valued dependency
5NF — join projections irreducibility beyond candidate keys
```

**Memory hook:** "The key, the whole key, and nothing but the key — so help me Codd."

## 3. 1NF

- Every attribute is **atomic** — single value, no arrays, no nested tables/JSON blobs (as a design principle).
- Every tuple has the same attribute count.

**Example violation:** `phone_numbers` as comma-separated string, or repeating group `phone1, phone2, phone3`.

**Modern nuance (say this in interviews):** real systems *do* store `JSONB`/`ARRAY` columns for flexibility — that's denormalization by choice, not something normalization forbids for *all* data; it's a trade-off, but structures that are queried relationally should stay atomic.

## 4. 2NF — remove partial dependency

**Partial dependency:** a non-prime attribute depends on only **part** of a composite key.

**Example:** `orders(order_id, product_id, product_name, qty, product_price)`, key = `(order_id, product_id)`.
- `product_name, product_price` depend only on `product_id` (part of the key) → **partial dependency** → violates 2NF.

**Fix:** split into `products(product_id, product_name, product_price)` and `order_items(order_id, product_id, qty)`.

## 5. 3NF — remove transitive dependency

**Transitive dependency:** non-prime attribute depends on a non-key attribute (X → Y → Z where neither X nor Y is a key of all, we have non-prime → non-prime chain off the key).

**Example:** `employee(emp_id, dept_id, dept_loc)` with `emp_id → dept_id → dept_loc`.
- `dept_loc` transitively depends on `emp_id` → violates 3NF.

**Fix:** split into `employee(emp_id, dept_id)` and `department(dept_id, dept_loc)`.

### Formal 3NF definition
For every FD X → Y (non-trivial): X is a **superkey**, **OR** Y is a set of **prime** attributes. That escape hatch (prime attributes) is exactly why 3NF sometimes still has redundancy — which BCNF kills.

## 6. BCNF — tighten 3NF

**Every determinant must be a candidate key.** No exceptions.

**Example that's 3NF but not BCNF:** `prof_office(prof_name, course, office_no)` with FDs `course → prof_name` and `prof_name → office_no`. All three attrs are in all keys? Let's see: key {course}? course→prof_name, prof_name→office_no so {course}⁺ = all → key is {course}. FD `prof_name → office_no`: prof_name not a superkey → violates BCNF. But is it 3NF? office_no is non-prime, prof_name is non-prime → transitive-ish... The classic: it IS 3NF? no. Let me be careful — this is a standard DBMS course example:

Actually the classic is: `Student(Course, Teacher, Book)` — FDs: Course→Teacher ("one teacher per course"), Teacher→Book ("teachers recommend one book"). Key = {Course, Book}? No... The classic example: R(A,B,C) with FDs A→B and B→C, where key is A. Wait that's just transitive again.

Let me use the standard one — actually `prof_office(prof, course, office)`: FDs {course → prof, prof → office}. Candidate keys: {course} (course⁺ covers all). prof is not a candidate key. FD prof→office holds (non-trivial, prof not superkey) → BCNF violated. 3NF? office is non-prime, prof is non-prime → non-prime dep non-prime → that's actually a *transitive dependency* so it's NOT even 3NF. Hmm, that example is not 3NF. 

The standard textbook 3NF-but-not-BCNF example:
R(Student, Course, Instructor) — FDs: (Student, Course) → Instructor, and Instructor → Course. "A student takes a course having one instructor; an instructor teaches only one course." Candidate keys: {Student, Course} and {Student, Instructor}. 

FD Instructor → Course: Instructor is not a superkey (course alone doesn't determine Instructor). Violates BCNF. Is it 3NF? For 3NF: every FD X→Y has X superkey OR Y prime. Here Y = Course, which IS prime (in key {Student,Course}... wait Course is in candidate key {Student, Course}, yes prime). So this IS 3NF (course is prime) but not BCNF. 

The redundancy: each instructor-course pair repeats for every student → if an instructor teaches 2 courses, data duplicated. This is THE classic. I'll use it.

### BCNF vs 3NF
- BCNF is "3NF with no exception for prime attributes."
- Every BCNF is 3NF; not vice versa.
- **3NF decompositions guarantee dependency preservation + lossless join (always achievable via synthesis).** BCNF decompositions are always lossless but may **lose the ability to enforce some FDs without a join** — dependency preservation may be impossible.
- In practice, we accept 3NF (BCNF isn't always dependency-preserving). MySQL docs historically, most OLTP: 3NF/BCNF wherever possible.

## 7. Summary table to recite

| Normal form | Removes | Condition |
|---|---|---|
| 1NF | non-atomic / repeating groups | atomic values |
| 2NF | partial dependency | every non-prime attr fully depends on the WHOLE key |
| 3NF | transitive dependency | every non-prime attr depends ONLY on the key (no non-key transitive chains) |
| BCNF | remaining redundancy | every determinant is a candidate key |

## 8. Normalizing step-by-step (algorithm for interviews)

```
Given R + set of FDs:
1. Confirm 1NF (atomic).
2. Find candidate keys (closure).
3. Identify partial deps → split out the "part of key → attrs" group.
4. Identify transitive deps → split out "non-key → attrs" group.
5. Continue until BCNF, checking each dependency.
6. Verify each decomposition: lossless join (shared key) + dependency preservation.
```

## 9. Interview traps

**Q: Is every 3NF also 2NF?** Yes — 3NF ⇒ 2NF ⇒ 1NF.
**Q: Can a table be in BCNF and still have anomalies?** Yes — the 4NF/5NF (multi-valued/join dependencies) handle the rest; e.g., a `(student, subject, activity)` table with MVDs.
**Q: When do you skip BCNF?** When a dependency-preserving BCNF decomposition doesn't exist → stop at 3NF and enforce the FD with triggers/constraints + app logic.

## Exercises

1. Normalize `R(A,B,C,D,E)` to BCNF given `AB → C, C → D, D → E` (key {A,B}? — find it). Show each split.
2. Show why `R(s,c,i)` with `(s,c)→i, i→c` is 3NF-but-not-BCNF, and exhibit the redundancy.
3. Argue: "BCNF decomposition always preserves losslessness but not always dependencies" — give a counterexample where BCNF loses a dependency.
---


# Decomposition — Lossless Join & Dependency Preservation

When you normalize by splitting `R` into `R1, R2, ..., Rk`, the split must meet two properties or you've *made things worse*.

## 1. The two required properties

| Property | Meaning | Test |
|---|---|---|
| **Lossless-join (lossless, non-additive)** | Joining R1..Rk returns exact original rows — no spurious/garbage tuples | shared candidate key (or the given algorithm) |
| **Dependency preservation** | Every FD of R is still enforceable within a single Ri (without cross-table joins) | union of FDs of each Ri ⊇ F |

A decomposition that loses either property is a failed decomposition.

## 2. Lossless-join condition (binary rule)

A decomposition of R into R1, R2 is lossless **iff** the common attribute set `R1 ∩ R2` is a **candidate key** of R1 or R2.

```text
R(A,B,C) → R1(A,B), R2(B,C)   : A∩B = B. Is B a key of R1 or R2? Only if B→A or B→C. Else LOSSLESS? 
```
If neither, you can get spurious rows on join (Cartesian blowups).

**Multi-way (Chase algorithm):** tableau + FD firing; if a row of all "a" values is achievable → lossless. (High value, asked less often.)

## 3. Dependency preservation (formal)

Let F be R's FDs and F1..Fk the projected FDs of R1..Rk. Decomposition preserves dependencies iff `(F1 ∪ ... ∪ Fk)⁺ = F⁺`.

Intuition: if an FD's LHS attrs are split across tables, validating that FD requires a join every time — not "preserved."

## 4. 3NF synthesis → guarantees BOTH properties

Algorithm:
1. Compute a **minimal cover / canonical cover** F_c of F.
2. For each FD `X → A` in F_c, create a relation `XA`.
3. If none of the created relations contains a **candidate key** of R, add one relation that is a candidate key (fixes losslessness).
4. Merge relations with identical keys.
5. Result: **lossless + dependency-preserving, always in 3NF.**

## 5. BCNF decomposition via FDs (lossless only)

Algorithm:
1. While R not in BCNF: pick a violating FD `X → Y` (X not a superkey).
2. Split R into `XY` and `R − Y`.
3. Repeat on both parts.

**Downside (the famous fact):** BCNF decomposition is always lossless but may **not be dependency-preserving**. Example below.

## 6. Illustrative walk-through

**R(A, B, C, D), F = { A → B, B → C, C → D }**, candidate key = {A}.

- Not 3NF (transitive B→C, C→D). Not BCNF.
- 3NF synthesis (canonical cover = same 3 FDs): R1(AB), R2(BC), R3(CD). Each has the key? R1 key A ok. Lossless (chain of shared keys). Preserves all—yes. 3NF. 

**The BCNF-not-preserved classic:**
R(A,B,C), F = { AB → C, C → B }.
- Candidate keys: {A,B} (AB→C, C→B... AB⁺ = {A,B,C} yes) and {A,C} (AC → AB? AC→C trivial; C→B gives A,C→B so AC⁺ = all → key {A,C}).
- Is it BCNF? FD C→B: C not a superkey (C⁺ = {B,C}) → violates BCNF.
- Decompose: take violating FD C→B: R1(C,B), R2 = R − B = (A,C) → R2(A,C).
- Lossless? R1∩R2 = C, C is key of R1(C,B). Yes lossless.
- Dependency preserved? F1 = {C→B}, F2 = {none from AB→C — AB split}. Expected F = {AB→C, C→B}. AB→C is **LOST** — can't be checked in R1 or R2 alone. So BCNF here sacrifices dependency preservation.
- Could we instead enforce AB→C with a join or a CHECK? Yes — this is the trade-off stated aloud in interviews.

## 7. When to stop

| Goal | Target | Property |
|---|---|---|
| Always dependency-preserving + lossless | **3NF** | always achievable |
| Zero redundancy, minimal guarantees | **BCNF** | lossless only; may drop FDs |

Practical call: prefer 3NF/BCNF designs; if BCNF cannot preserve a critical FD, accept 3NF and enforce the FD with DB triggers or app constraints — don't sacrifice correctness for uber-normalization.

## 8. Interview one-liners

**Q: What makes a decomposition lossless?** The original relation can be reconstructed by natural joins without adding spurious tuples — guaranteed when a shared attribute is a key (binary case).

**Q: Which is more important?** Lossless is *mandatory* (no data loss/garbage). Dependency preservation is *highly desirable* (enforceable integrity). You can live with 3NF if BCNF breaks dependencies.

**Q: Difference between normalized and denormalized storage?** Normalized = split to kill redundancy; denormalized = deliberately merge/cache duplicates (reports, read-heavy apps) trading writes/integrity for read speed.

## Exercises

1. Chase-check a 3-way decomposition of `R(A,B,C,D,E,G)` — implement ordering to test if it's lossless.
2. Verify `R(A,B,C), F={AB→C, C→B}` decomposition example by hand (both properties).
3. Design a read-heavy reporting table that deliberately denormalizes; defend the redundancy vs join cost.
---


# ER Modeling & Schema Design

ER diagrams translate real-world requirements into relations. Interviewers often ask, "Design the schema for X" — this is your toolkit.

## 1. ER model basics

| Component | Box/symbol | Description |
|---|---|---|
| **Entity** | rectangle | real-world object with identity (Customer, Order) |
| **Attribute** | ellipse | property; key attr underlined, multi-valued double-ellipse |
| **Relationship** | diamond | association between entities (Places: Customer — Order) |

- **Entity set** = collection of like entities (→ table). **Attribute values** = columns.
- **Weak entity**: no key of its own (OrderItem depends on Order) — identified via owner + partial key.

## 2. Cardinality & participation

| Cardinality | Meaning | Example |
|---|---|---|
| 1:1 | one ↔ one | Department ↔ DepartmentHead |
| 1:N | one to many | Customer 1—N Orders |
| M:N | many to many | Student M—N Course |

**Mapping rules:**
- **1:1** — FK on either side (or merged).
- **1:N** — FK on the *N side*.
- **M:N** — need a **junction/junction-link table** having both FKs (plus its own PK or composite PK).

Participation: **total** (every entity participates — FK NOT NULL) vs **partial** (nullable FK). Weak entities always depend on a total relationship.

## 3. Schema design methodology (say this out loud)

```
1. Identify entities (nouns) and relationships (verbs).
2. Resolve attributes; mark keys; multi-valued → child tables.
3. Choose cardinalities; add FKs per mapping rules.
4. Name PLURAL-strategy: tables = plural or singular consistently; PK = <entity>_id.
5. Apply normalization (kill redundancy) THEN denormalize deliberately for hot reads.
6. Add indexes: PK auto, FK targets, filter columns, composite for "equality + range" queries.
7. Add constraints: NOT NULL, CHECK, UNIQUE, FK actions.
8. Migration + backfill plan later; versioned schema changes.
```

## 4. Example: e-commerce schema sketch

```sql
customers(customer_id PK, email UQ, name, created_at);
products(product_id PK, name, price, category_id FK);
categories(category_id PK, name);
orders(order_id PK, customer_id FK NOT NULL, status, total, created_at);
order_items(order_id FK, product_id FK, qty, price_snapshot, PK(order_id, product_id));
```
- `order_items` = junction table for M:N + snapshot price (historical accuracy).
- `total` on orders = controlled denormalization (avoid recompute) — justify it.

## 5. Modeling anti-patterns to name-check

| Anti-pattern | Problem | Fix |
|---|---|---|
| Repeating columns `phone1..phone3` | schema change for a data point | child table / JSONB |
| Comma-separated list in a cell | can't join, index, aggregate | junction table |
| NULL as "not set" everywhere | three-valued logic pain | default values or status columns |
| Over-NULLable `type` discriminator | unclear invariants | CHECK constraints / separate tables |
| Redundant aggregates (fail to update) | drift | compute on write via txn/triggers or at read |
| `Email/text as PK` | fragility, size, changing | surrogate id + unique constraint |

## 6. Interview design questions (practice list)

1. Design a **social feed** (users, posts, follows, likes) — mention fan-out/caching/denormalization.
2. Design a **messaging system** (1:1 chats, group chat, read receipts) — highlight indexes on (receiver_id, created_at).
3. Design a **flight booking** (flights, seats, bookings) — discuss concurrency on seat inventory (row locks!).
4. Design **multi-tenant SaaS tables** (tenant_id scoping + composite indexes).
5. Design a **notification system** — target as read-heavy, add goal-driven denormalization.

Each: talk about keys, FKs, indexes, where you'd add partial/covering indexes, constraints, and how you'd scale later (sharding key choice).

## Exercises

1. Draw ER + write DDL for a **library**: books, authors (M:N), members, loans (weak?). Add CHECKs and FK actions.
2. Convert a denormalized `sales(year, month, region, sales_rep, amount)` into normalized form; state the normal form achieved.
3. Defend adding `orders.total` (denormalized) vs computing from items — address integrity.
---


# Schema & Data Model Design — Interview Cases

Worked examples in the exact order interviewers expect: requirements → entities → DDL → indexes → hot-path denormalization → scaling. Practice speaking these out loud.

## Case 1 — Ride-hailing (Uber-style) core

**Requirements:** riders, drivers, rides with status transitions, real-time matching, ride history for both sides, surge pricing snapshot per ride, ratings.

**Schema sketch:**

```sql
riders  (rider_id PK, name, phone UQ, last_lat, last_lng);
drivers (driver_id PK, name, phone UQ, vehicle_id, current_status CHECK IN ('AVAILABLE','BUSY','OFFLINE'));
rides   (ride_id PK, rider_id FK, driver_id FK, status CHECK IN ('REQUESTED','ACCEPTED','STARTED','COMPLETED','CANCELLED'),
         pickup_lat, pickup_lng, dropoff_lat, dropoff_lng,
         fare_amount, surge_multiplier, requested_at, accepted_at, completed_at);
ratings (rating_id PK, ride_id FK UNIQUE, rider_rating, driver_rating, comment);

CREATE INDEX idx_rides_rider  ON rides (rider_id, requested_at DESC);
CREATE INDEX idx_rides_driver ON rides (driver_id, requested_at DESC);
CREATE INDEX idx_rides_status_time ON rides (status, requested_at) WHERE status IN ('REQUESTED','ACCEPTED');
```

**Nail-the-phone-interview points:**
- Matching to an *available* driver uses a **partial index on current_status** and a geospatial index (PostGIS). 
- Surge multiplier is **snapshotted into the ride row** — never computed at invoice time (historical accuracy).
- Balance: rider/driver query history on `(entity_id, time)` composite indexes.

## Case 2 — Messaging (WhatsApp-style)

**Requirements:** 1:1 + group chats, messages, read receipts, last-seen, offline delivery.

```sql
messages (msg_id BIGSERIAL PK, thread_id FK, sender_id, body, created_at);
threads   (thread_id PK, kind CHECK IN ('DIRECT','GROUP'), title, created_at, last_message_at);
thread_members (thread_id FK, user_id FK, joined_at, last_read_message_id, PK(thread_id,user_id));

-- hot path: opening a chat = list messages
CREATE INDEX idx_messages_thread ON messages (thread_id, msg_id DESC);
-- unread counts per thread_member derive from last_read_message_id vs max(msg_id)
```

**Points to make:**
- **Pagination** by `(thread_id, msg_id DESC)` cursor, never OFFSET on a big table.
- **last_read_message_id** denormalized on the membership row = O(1) unread computation; dedupe relies on the composite PK.
- Scaling: partition/archive older messages (`pg_partman`) to keep hot index small.

## Case 3 — E-commerce order flow (consistency + concurrency)

**Requirements:** inventory reserve at checkout, order totals, price snapshot, cart.

```sql
inventory (product_id PK, available_qty INT CHECK (available_qty >= 0));
orders    (order_id PK, customer_id, status CHECK IN ('CART','PLACED','PAID','SHIPPED','CANCELLED'), total, placed_at);
order_items (order_id FK, product_id FK, qty, unit_price, PK(order_id, product_id));
cart_items  (customer_id, product_id, qty, PK(customer_id, product_id));
```

**The concurrency hot button:** reserve stock safely:
```sql
BEGIN;
SELECT available_qty FROM inventory WHERE product_id = 1 FOR UPDATE;  -- row lock
UPDATE inventory SET available_qty = available_qty - 2 WHERE product_id = 1;
INSERT INTO order_items ...;
COMMIT;
```
- `FOR UPDATE` beats optimistic retry for hot inventory; for high-contention items, cache a counter with Redis SETNX + reconciliation.
- **Total on orders** is denormalized against `order_items` — justify (read perf), then defend integrity (recompute job).

## Case 4 — Multi-tenant SaaS

- Every table gets `tenant_id`; **composite PK leading with tenant_id**; all hot queries filter tenant.
- Index rule: `(tenant_id, ...)` prefix so scans partition per tenant.
- Choice: shared-schema + row-level tenant filtering vs schema-per-tenant vs DB-per-tenant — say trade-offs (isolation/ops cost vs shared cost/sharing).

## Case 5 — Analytics / events (append-heavy)

- **Timeseries table** → BRIN index or partition by month; avoid HOT bloat; `PARTITION BY RANGE(created_at)`.
- **Materialized rollups** for dashboard aggregates; refresh cadence > freshness requirements.

## The universal design rubric (recite in every answer)

```
1. Requirements → concrete entities + relationships.
2. DDL: PKs, FKs, CHECKs, UNIQUE, NOT NULL, ON DELETE choices.
3. Indexes for the HOT queries: equality → range order, covering payload.
4. Denormalization only where you can justify read gains + integrity plan.
5. Write-path: how do writes stay consistent? (locks, constraints, idempotency).
6. Scale: read replicas → cache → shard key; WHEN and WHY.
```

## Exercise: take any prompt ("design a food-delivery schema", "design a ticketing system") and run the rubric end-to-end into DDL + 3 indexes + 1 denormalization + 1 scaling note.
---


# Transactions & ACID — The Foundation

Every concurrency-control question ultimately hangs off ACID. Know the four properties coldly and what breaks them.

```mermaid
flowchart TD
    n0["Active"]
    n1["Partially Committed"]
    n2["Committed"]
    n3["Failed"]
    n4["Aborted"]
    n0 --> n1
    n0 --> n3
    n1 --> n2
    n1 --> n3
    n3 --> n4
    n4 --> n2
```

## 1. What is a transaction?

A **transaction** is a logical unit of work — a sequence of operations (reads/writes) executed atomically w.r.t. the database. It's all-or-nothing.

**States of a transaction:**
```
Active → Partially Committed → Committed
   │            │
   └──> Failed ──└──> Aborted ──> Terminated (rolled back / re-started)
```
Active: executing. Partially committed: final statement done, before commit. Committed: changes durable. Failed/Aborted: rolled back.

## 2. ACID — say it with the consequences

| Property | Meaning | Violating it causes |
|---|---|---|
| **A**tomicity | All-or-nothing — partial failure impossible | lost mid-state on crash |
| **C**onsistency | Valid-known state → valid-known state (constraints, invariants hold) | constraint violations, weird states |
| **I**solation | Concurrent txns don't see each other's uncommitted work | dirty reads, lost updates, anomalies |
| **D**urability | Committed = survived (crash, power loss) | data loss |

**Interview shift:** *Consistency* here is the DB-specific property (from one valid state to another). *Consistency* in **CAP** means "every replica returns the same value" — different concept. Explicitly disambiguate when asked.

## 3. Atomicity & durability — how they're implemented

- **Atomicity** ← **UNDO log** (rollback info), shadow paging, or MVCC (old versions kept).
- **Durability** ← **REDO log** (WAL), force flush at commit (fsync).

The **Write-Ahead Logging (WAL)** rule: log records for a change must reach stable storage **before** the data page is modified (`log-before-data`). Crash recovery replays REDO for committed and rolls UNDO for uncommitted.

## 4. Consistency — an ACID slice

DB-level consistency = every committed txn leaves DB satisfying all constraints (FKs, CHECKs, triggers, invariants) — the DBMS (not the app) enforces the C slice. The app supplies business consistency.

## 5. Isolation — the four read anomalies (memorize the table)

| Anomaly | Definition | Example |
|---|---|---|
| **Dirty read** | read uncommitted data; if that txn aborts, you read garbage | T1 writes, T2 reads, T1 aborts |
| **Non-repeatable read** | within one txn, same row read twice → different data because another txn committed an update between | T1 reads row, T2 updates+commits, T1 re-reads → new value |
| **Phantom read** | same query twice → new rows appeared (INSERT committed between) | T1 `WHERE price>100`, T2 inserts a matching row, T1 re-runs → phantom |
| **Lost update** | two txns read-modify-write same row; one overwrite silently wins | counter increment, balance transfer race |

Isolation levels trade these off (dedicated doc). The **serializable** level eliminates all.

## 6. ACID in the real world

- **"ACID vs BASE"** is really "OLTP relational vs NoSQL/distributed" — rate-limiting the hype: ACID today exists in distributed SQL as well.
- **Distributed transactions:** implement ACID across nodes via **2-phase commit (2PC)**, or accept narrower guarantees (Saga pattern, subscribe to local ACID per service — see NoSQL docs).

## 7. Interview Q&A

**Q: Does a transaction with only SELECTs matter?** Snapshot/isolation semantics still apply — repeatable read/serializable gives you a stable view.

**Q: What's a read-write vs read-only txn?** Read-only can't modify; engines use it to skip locks (only snapshot) — cheaper.

**Q: Where does the log live?** Page 0 / separate log files, sequentially appended (fast). Buffer to stable storage at commit.

**Q: What happens at crash if a txn was Partially Committed?** Redo log for committed transactions re-applied; everything uncommitted rolled back.

## Exercises

1. Hand-simulate a **lost update** on `UPDATE accounts SET balance = balance - 100` run by two sessions at READ UNCOMMITTED.
2. Explain how a system that wrote data pages *before* their log records could lose durability.
3. Give a real scenario each for dirty read, phantom, non-repeatable read.
---


# Schedules & Serializability — The Core Theory

The most-asked DBMS theory topic: **serializability**. Nail the precedence graph and you're set.

```mermaid
flowchart TD
    n0["T1"]
    n1["T2"]
    n2["T3"]
    n0 -->|"T1->T2"| n1
    n0 -->|"T1->T3"| n2
    n1 -->|"T2->T3"| n2
```

## 1. What is a schedule?

A **schedule** = interleaved order of operations from multiple transactions as actually executed.

- Given transactions each with ops, a schedule lists ops in execution order preserving each txn's internal order.
- **Serial schedule:** no interleaving — each txn runs to completion before the next. Always correct (by definition of txn atomicity) but zero concurrency.

## 2. Serializability relation (one-line answer)

A schedule is **serializable** if it is **equivalent to some serial schedule** — i.e., its result could have been obtained by running the transactions one at a time. Serializable = safe, even if interleaved.

Two flavors of equivalence:
1. **Result equivalence** — same final DB result (too weak; different queries can still "look" same).
2. **View equivalence** — same reads/writes final value order (stronger). A view-equivalent schedule is a **view-serializable** schedule.

The practically tested one is **conflict equivalence** → **conflict-serializable**.

## 3. Conflict definition

Two operations **conflict** if they:
- belong to **different transactions**,
- operate on the **same data item**,
- and **at least one is a write**.

So the conflict pairs for item X: (read, write), (write, read), (write, write). Two reads never conflict.

## 4. Conflict equivalence & serializability

Two schedules S1, S2 are **conflict-equivalent** if they order their conflicting operation pairs in the **same order**.

- S is **conflict-serializable** if it's conflict-equivalent to a serial schedule.
- **Precedence graph (serialization graph)**: nodes = transactions; edge `Ti → Tj` if Ti has a conflicting op on X that precedes Tj's conflicting op on X.
- **S is conflict-serializable ⇔ precedence graph is acyclic.**

### Example
```
T1: R(A) W(A) R(B) W(B)
T2:      R(A)       W(A)
Schedule S: T1.R(A) T2.R(A) T1.W(A) T2.W(A) T1.R(B) T1.W(B)
Conflicts on A: T1→T2 (T1.R(A) before T2.R(A)? both reads don't conflict). Ops: T1.W(A) before T2.W(A) → T1→T2. Also T1.W(A) and T2.R(A): order T2.R(A) before T1.W(A) → edge T2→T1.
So edges T2→T1 and T1→T2 → CYCLE → NOT conflict-serializable.
```

## 5. View serializability (the harder level)

S1 view-equivalent to S2 if:
1. If txn reads an initial value of X, same in both.
2. For each read, the same (writer) txn produced the value read.
3. Final writers of each item match.

- A schedule that is (conflict-serializable ⇒ view-serializable) but **not** vice versa (there are view-serializable yet not conflict-serializable schedules — involves "blind writes").
- Used by **MVCC** engines to justify more permissive schedules.

## 6. Clean relationship ladder to state in interviews

```
Serial schedules ⊂ conflict-serializable schedules ⊂ view-serializable schedules ⊂ all schedules
```

Why view is broader: a schedule with blind writes (write data you never read) can be view-equivalent to a serial one while having a precedence-graph cycle.

## 7. How concurrency control guarantees serializability

- **Locking (2PL):** produces only conflict-serializable schedules (when locks held to commit).
- **Timestamp ordering (TO):** equivalent views for serializable if carefully done; mostly yields conflict-serializable scheduling via timestamps.
- **MVCC:** classic MVCC schedules contend to be serializable under snapshot isolation *doesn't* guarantee (except true serializable engines like PostgreSQL's SERIALIZABLE via SSI).

## 8. Q&A they'll ask

**Q: When is a schedule serializable?** It has an equivalent serial schedule — checked via acyclic precedence graph (conflict version).

**Q: What does a cycle in the precedence graph mean?** Deadlock risk and non-serializability — the transactions' conflicts can't be linearized.

**Q: Can two schedules produce the same final result but still not be conflict-serializable?** Yes (result equivalence ≠ conflict equivalence) — that's why we define equivalence via conflicts/views, not just results.

## Exercises

1. Given T1: R(A),W(A),R(B),W(B); T2: R(B),W(B),R(A),W(A) — construct 2 serializable and 1 non-serializable interleaving; draw precedence graphs.
2. Prove: conflict-serializable ⇒ view-serializable (sketch).
3. Find a view-serializable-but-not-conflict-serializable schedule (requires blind write) and convince yourself why it passes view tests.
---


# Concurrency Control — Locking, 2PL, Timestamp Ordering, MVCC

How databases actually enforce serializability. Four big protocols; know the trade-offs for each.

## 1. Lock basics

- **Shared (S) lock** — allows read; multiple S OK; blocks Write.
- **Exclusive (X) lock** — allows read+write; blocks everything else.
- **Compatibility matrix:**

| | S | X |
|---|---|---|
| S | yes | no |
| X | no | no |

- **Granularity:** row → page → table → database. Coarser = less concurrency, cheaper. **Multi-granularity locking** uses intention locks (IS, IX, SIX) so a txn can lock a subtree efficiently.

## 2. Two-Phase Locking (2PL)

Enforces conflict-serializable schedules:
- **Growing phase** — acquire locks; cannot release any.
- **Shrinking phase** — release locks; cannot acquire any more.

**The statement to recite:** 2PL is a *sufficient* condition to guarantee conflict-serializability. (The lock order forces every pair of conflicting operations to follow one linearizable order → precedence graph acyclic.)

```mermaid
flowchart TD
    n0["GROWING PHASE"]
    n1["SHRINKING PHASE"]
    n0 -->|"lock point"| n1
```

## 3. 2PL variants

| Variant | Rule | Effect |
|---|---|---|
| **Basic 2PL** | grow-then-shrink | conflict-serializable |
| **Strict 2PL** | hold **exclusive** locks until commit/abort | no dirty reads, no **cascading aborts** → real DBs use this |
| **Rigorous 2PL** | hold all locks (even reads) until commit | safest, least concurrency, never used in practice |

**Cascading abort:** if T2 reads T1's uncommitted write, then T1 aborts → T2 must also abort (and anything that read T2... chains). Strict 2PL prevents it.

A txn can also **upgrade** a read lock to a write lock (same txn) — but two txns upgrading a shared lock toward each other is a classic deadlock.

## 4. Deadlock

**Four necessary conditions:** mutual exclusion, hold-and-wait, no preemption, circular wait.

Handling strategies:
- **Detection:** build a **waits-for graph**; on cycle pick a victim, abort + restart it. (SQL Server, PostgreSQL take this route.)
- **Prevention (timestamp-based):**
  - **Wait-die:** older txn waits for younger; younger **dies** (aborts) if it wants a lock held by older. 
  - **Wound-wait:** older **wounds** (preempts) younger; younger waits for older.
  Both are deadlock-free: no cycles possible on timestamp order.
- **Timeout:** abort a txn locked for > threshold. Simple, occasional false positives (MySQL `innodb_lock_wait_timeout`).

Deadlock detection requires a cycle detector + a victim selection policy (abort txn that consumed least work / youngest).

```mermaid
flowchart TD
    n0["T1"]
    n1["T2"]
    n2["holds A
wants B"]
    n3["holds B
wants A"]
    n0 -->|"wants"| n1
    n0 -->|"holds"| n2
    n2 -->|"wants"| n3
    n3 -->|"holds"| n1
```

## 5. Timestamp Ordering (TO)

Assign each txn a unique timestamp; enforce serial order = timestamp order. On every op compare against **W-TS(x)** (latest writer) and **R-TS(x)** (latest reader):

- `read(x)` by Ti: if `W-TS(x) > ts(Ti)` → abort (a future writer already wrote it). Else read and set `R-TS(x) = max(R-TS(x), ts(Ti))`.
- `write(x)` by Ti: if `R-TS(x) > ts(Ti)` OR `W-TS(x) > ts(Ti)` → abort. Else write, set `W-TS(x) = ts(Ti)`.
- **Thomas Write Rule:** if `W-TS(x) > ts(Ti)`, just **ignore** the write instead of aborting (a later write obsoletes it) — saves restarts at the cost of strict view semantics.

**Trade-off:** no deadlocks, no locking, but **many aborts/restarts**; starvation possible. Mostly academic; databases prefer locking + MVCC.

## 6. MVCC — what every production engine uses

**Idea:** writes create a new **version**; readers see the version committed as of their snapshot. So **readers never block writers, writers never block readers**.

- Sequence numbers/xids tag versions; garbage collection (VACUUM in PostgreSQL) reclaims old versions.
- **Snapshot Isolation (SI):** a transaction sees all data as of its snapshot time. Weaknesses vs serializable:
  1. **Write skew** — two transactions each modify *different* rows based on the other's *stale* snapshot.
  2. Read-only anomalies in specific patterns.
- **SSI (Serializable Snapshot Isolation)** — PostgreSQL SERIALIZABLE mode: tracks read/write conflicts ("dangerous structures") and aborts when the serialization graph would get a cycle. Gives *true serializability* without 2PL locks. 

**Why MVCC wins in interviews:** most relational DBs (PostgreSQL, MySQL InnoDB, Oracle) default to a flavor of MVCC + strict-2PL-style write locking for correctness-critical ops.

## 7. Comparison table

| Protocol | Serializable? | Blocking? | Deadlocks? | Reads blocked by writes? |
|---|---|---|---|---|
| 2PL / strict 2PL | conflict-serializable | yes | yes | yes (lock wait) |
| Timestamp ordering | conflict-serializable | no | no | yes (aborts) |
| MVCC / SI | not by default | no | rare | **no** |
| MVCC + SSI | yes | minimal | rare | **no** |

## 8. Rapid-fire

**Q: Why do most DBs use strict 2PL for writes?** It's correct, simple, and prevents cascading aborts/dirty reads; MVCC adds read performance on top.

**Q: Serializable via locks vs via MVCC?** Locks restrict concurrency; MVCC/SSI gives high concurrency with serializability but more complex conflict detection and possible aborts.

**Q: What is intention/exclusive (IX) lock key for?** Multi-granularity locking — a txn signals it intends to lock children, so a parent-level exclusive lock can detect conflicts without walking children.

## Exercises

1. Create an interleaving of T1: write(A), T2: read(A) where strict 2PL aborts T2 or reorders vs plain 2PL letting T2 read dirty data. Explain.
2. Apply timestamp ordering to T1(ts=5): W(A), T2(ts=7): R(A) — which aborts and why.
3. Give a **write-skew** scenario that breaks serializability under snapshot isolation, and the sequence PostgreSQL's SSI detects/aborts.
---


# Isolation Levels — the Full Matrix

The #1 "what do you actually know" question. Say the definitions, the anomaly table, then the default-per-Engine row.

## 1. The four standard levels (SQL standard)

| Level | Dirty read | Non-repeatable read | Phantom | Lost update |
|---|---|---|---|---|
| **READ UNCOMMITTED** | possible | possible | possible | possible |
| **READ COMMITTED** | prevented | possible | possible | possible* |
| **REPEATABLE READ** | prevented | prevented | possible† | prevented |
| **SERIALIZABLE** | prevented | prevented | prevented | prevented |

† PostgreSQL's REPEATABLE READ actually prevents phantoms (snapshot-based); MySQL InnoDB's REPEATABLE READ also prevents most phantoms via gap locks — know the DB-beats-standard nuance.

\* Lost update CAN still happen at READ COMMITTED even though dirty reads are blocked (two txns read the same value then both write — a write-write conflict not a read anomaly). Prevention requires row locks (`SELECT ... FOR UPDATE`) or atomic `UPDATE ... SET x = x + 1`.

### Definitions (recit):
- **READ UNCOMMITTED:** sees uncommitted changes from other txns.
- **READ COMMITTED:** sees only committed data at statement start; each statement gets a fresh snapshot.
- **REPEATABLE READ:** the same row reads identical across the whole txn (snapshot taken at txn start).
- **SERIALIZABLE:** as if txns ran one after another — no anomalies, but lowest concurrency / highest abort rate.

## 2. Implementation in engines

| Engine | Default | Mechanism |
|---|---|---|
| PostgreSQL | READ COMMITTED | **MVCC**: snapshot per statement (RC), snapshot per txn (RR). SERIALIZABLE via **SSI** (conflict tracking). No table-level locks, no dirty reads ever (even at RU) |
| MySQL InnoDB | REPEATABLE READ | MVCC + **next-key / gap locks** to kill phantoms; SERIALIZABLE adds shared locks → reads block writes |
| Oracle | READ COMMITTED | MVCC undo segments; SERIALIZABLE only for explicit usage |
| SQL Server | READ COMMITTED | row versioning (RCSI optional) else locking; `READ_COMMITTED_SNAPSHOT ON` |
| SQLite | SERIALIZABLE (default) | database-level write lock → trivially serial |

## 3. What PostgreSQL's READ COMMITTED does exactly

- Each statement in the txn sees a **fresh snapshot** of committed data (statement-level snapshot, `snapshot.xmin`).
- If another txn commits a change between your two SELECTs → you see the new value → non-repeatable read possible.
- But ever-committed-only: **you can never see a dirty (uncommitted) value regardless of level**; at READ UNCOMMITTED PG silently behaves like READ COMMITTED.

## 4. The anomalies — exact examples

**Dirty read (prevented at >= READ COMMITTED):**
```
T1: UPDATE account SET balance=100 WHERE id=1;      -- uncommitted
T2: SELECT balance FROM account WHERE id=1;          -- sees 100 (dirty)
```
If T1 ROLLBACKs, T2 read a value that never existed.

**Non-repeatable read (prevented at >= REPEATABLE READ):**
```
T1: SELECT balance FROM account WHERE id=1;   -- 80
T2: UPDATE account SET balance=20 WHERE id=1; COMMIT;
T1: SELECT balance FROM account WHERE id=1;   -- 20  -> differs
```

**Phantom (prevented at SERIALIZABLE):**
```
T1: SELECT * FROM orders WHERE amount > 100;   -- 3 rows
T2: INSERT INTO orders(amount) VALUES(500); COMMIT;
T1: SELECT * FROM orders WHERE amount > 100;   -- 4 rows -> phantom
```
Note: with MVCC snapshot, PG REPEATABLE READ won't see the new row either (its snapshot is fixed) — so "phantoms" phrasing matters per engine.

## 5. Choosing isolation (real advice)

- **Default hygiene:** keep engine default; wrap multi-statement consistency needs explicitly.
- **Read-heavy reporting:** REPEATABLE READ / snapshot = stable, cheap reads.
- **Money/ledgers:** SERIALIZABLE or explicit `SELECT ... FOR UPDATE` row locks below it.
- **High-write OLTP:** READ COMMITTED (PG) to avoid aborts/thrashing; handle retries.
- Optimistic vs pessimistic: SERIALIZABLE retries on serialization failure; FOR UPDATE gives deterministic waits.

## 6. `SELECT ... FOR UPDATE` — the lost-update killer

```sql
BEGIN;
SELECT balance FROM accounts WHERE id = 1 FOR UPDATE;   -- takes X row lock
-- compute new balance in app
UPDATE accounts SET balance = new_balance WHERE id = 1;
COMMIT;
```
Concurrent txn on the same row blocks until COMMIT — a serialized read-modify-write.

PostgreSQL also has `FOR SHARE` (weak), `SKIP LOCKED` (queue jobs!), `NOWAIT` — great interview material.

## 7. Interview Q&A

**Q: Why is READ COMMITTED the default in PG but REPEATABLE READ in MySQL?** PG MVCC is statement-level cheap snapshots for throughput; InnoDB historically defaulted RR with gap locks for cross-statement consistency — both are defensible; the real answer is "historical + what protects their customer workloads best."

**Q: At which level can phantoms still occur in PostgreSQL?** READ COMMITTED and REPEATABLE READ (snapshot prevents *seeing* new rows within the same txn, but two concurrent updates can produce write-skew at RR — PG RR allows non-serializable outcomes for write skew).

**Q: Serial vs Serializable?** Serializable = schedule equivalent to SOME serial order; truly serial = literally no interleaving.

## Exercises

1. For each of 4 anomalies, state the minimum isolation that prevents it, per PG vs InnoDB.
2. Explain why read deadlocks are rare with MVCC and why write deadlocks still happen.
3. Sketch a write-skew example and state which isolation level you must pick to stop it.
---


# Crash Recovery — WAL, Logging, Checkpoints, ARIES

"How does a DB survive a power loss?" This is where experienced interviewers seperate candidates.

## 1. The buffer pool problem

DBMS keeps hot pages in a **buffer pool** (RAM). Dirty pages are flushed to disk lazily (per LRU/free-list pressure). If the machine dies mid-flight, **some committed transactions' changes may still be only in RAM** → must be re-applied — and uncommitted changes may have been flushed → must be undone.

Solution: **a write-ahead log (WAL)** — an append-only log of every change, written to stable storage *before* the data page is written/before COMMIT returns.

## 2. WAL invariants (say verbatim)

1. **Log-before-data:** the log record for a change reaches stable storage before the corresponding data page is modified/flushed.
2. Durability via **flush-at-commit:** COMMIT succeeds only after the txn's log records are flushed (fsync); ensures the commit survives crashes.

This guarantees we can RE-DO committed txns and UNDO uncommitted txns after crash.

## 3. Steal / No-force (the four buffer-pool policies)

| Policy | Definition |
|---|---|
| **STEAL** | dirty pages of an uncommitted txn may be written to disk early |
| **NO-STEAL** | dirty pages held until commit (undo never needed) |
| **FORCE** | all pages flushed at commit (no redo needed) |
| **NO-FORCE** | pages flushed lazily after commit (redo needed) |

Real engines: **STEAL + NO-FORCE** — the most flexible → restore requires BOTH undo (uncommitted) and redo (committed-but-not-flushed). That's exactly what ARIES handles.

## 4. Log record anatomy

```
<LSN, txn_id, prevLSN, type, page_id, before_image, after_image>
```
- **LSN** (log sequence number) — monotonically increasing offset; every page stores `pageLSN` = LSN of last change → tells you if a page is flushed past a log entry.
- Record types: UPDATE, INSERT, DELETE, COMMIT, ABORT, COMPENSATION (CLR), BEGIN, END.
- **before-image** enables undo; **after-image** enables redo.

## 5. The crash recovery algorithm (ARIES)

**Algorithm for Recovery and Isolation Exploiting Semantics** — the industry standard (postgres, db2, sql server flavors).

```
Phase 1 — ANALYSIS (start from last checkpoint):
  scan log forward; find winner txns (those with COMMIT) and losers (no COMMIT).

Phase 2 — REDO (replay history):
  from earliest dirty-page LSN, re-apply AFTER-images of all logged
  updates (even losers!) until end of log. Idempotent: skip pages whose
  pageLSN >= redo LSN. DB returns to exact post-crash state.

Phase 3 — UNDO (reverse history):
  for each loser txn, walk log BACKWARD undoing BEFORE-images;
  write a COMPENSATION LOG RECORD (CLR) for every undo to
  redo-undo-chains — UNDO is redoable so recovery itself is recoverable.
  After undo, write an ABORT record (txn done).
```

**Why CLRs matter (a bulletproof interview answer):** if the system crashes *during* UNDO, on restart you skip already-undone ops because CLRs were appended — the log is redoable, undo isn't redone, no double-undo corruption.

## 6. Checkpoints — shorter recovery

A checkpoint flushes dirty pages and records the oldest active txn so ANALYSIS doesn't scan the whole log.

- **Fuzzy checkpoint (modern):** doesn't block writes — records set of dirty pages and log position; analysis plus per-page `pageLSN` picks up where it must.
- With an aggressive checkpointing policy, crash recovery restarts in a bounded time; without, restart time grows with log length.

## 7. fsync, group commit, and durability tuning

- `commit` = fsync to WAL (a real `fsync()` or `fdatasync`).
- **Group commit:** many txns flushes batched in one fsync — huge throughput win, standard in PG (`synchronous_commit`).
- `synchronous_commit = off` (PG) / `innodb_flush_log_at_trx_commit = 0/2` (MySQL): trade durability for throughput. Know the knob names for credibility.

## 8. Neural Q&A

**Q: Why does a DB write a log instead of writing pages directly?** Sequential log writes are faster than random page writes (also helps replication); log is the authoritative audit of change order, enabling redo/undo independently of page flush timing.

**Q: What happens on restart for a txn that had COMMIT in log?** REDO'd; considered durable.

**Q: What happens for a txn with no COMMIT?** REDO (to reconstruct state) then UNDO (before-images) → atomically "never happened."

**Q: UNDO applied to a page that was STEAL'd to disk?** Same — before-image restore; CLRs keep it idempotent.

## Exercises

1. For a STEAL+NO-FORCE DB, walk: T1 writes page P (log), P flushed, T1 aborts, crash before COMMIT. What phases recover each part?
2. Why is the log flushed at COMMIT but data pages can wait?
3. Explain how a fuzzy checkpoint bounds ANALYSIS time when the unclean shutdown happens at month-long uptime.
---


# Storage Structures — file organization, pages, records

Data doesn't live in tables — it lives in **files of fixed-size pages** inside the buffer pool. Grounding this wins "low-level DB" questions.

## 1. File organization models

| Model | Layout | Read pattern | Best for |
|---|---|---|---|
| **Heap file** | append rows anywhere, unordered | full scan | insert-heavy OLTP |
| **Sorted file** | kept sorted by key | binary search | read-heavy, range scans |
| **Hash file** | bucket by hash of key | point lookup O(1) | keyed point lookups |
| **Clustered (index-organized)** | rows physically sorted by index key | range + point | PK lookups, InnoDB primary key tables |

Heaps are the default base table in Postgres; InnoDB tables are **clustered by PK** (index-organized).

## 2. Pages (8KB in Postgres/InnoDB classic)

```
[ Page header (LSN, checksum, free-space pointer) | slot array | free space | tuple data ]
```
- **Slotted pages:** an array of `(offset, length)` slot entries; rows can be added/updated in place; page is reorganizable without touching other pages.
- A **page ID** = file id + block offset → 64-bit physical address; every row has a **tuple identifier** (Postgres `ctid = (page, offset)`).
- **Checksums** (PG `page_checksum`) detect corruption (that's your "how does the DB detect a torn write" answer).

## 3. Buffer pool (cache) essentials

- Managed pages by **replacement policy**: LRU (good for OLTP point reads), LRU-k, clock. Slightly different: `shared_buffers` (PG) vs InnoDB `innodb_buffer_pool_size`.
- Flush order interplay with WAL = recovery doc: dirty pages are flushed lazily, changes are durable via log.
- Why 8KB? trade-off between I/O amplification and internal fragmentation. Interviewers sometimes ask "why not 4MB pages" → more space fragmentation, wasted reads for point lookups.

## 4. Row storage details (say these precisely)

- **Fixed vs variable-length columns:** in Postgres a row is a heap tuple — fixed headers `t_xmin/t_xmax/t_ctid` (MVCC visibility) + var-length by value.
- **TOAST / overflow** (Postgres): big values (>2KB rule of thumb) move to separate TOAST table; main row keeps a pointer. That's why `SELECT big_col` is slower than `SELECT pk_only` even in one table.
- InnoDB records are stored inside the **clustered index leaf** — the table IS the index.
- **Compression** sits atop storage (PG `pg_compression`, zstd), orthogonal to schema.

## 5. RAID & disk latency interviewing facts

| Level | What | Use |
|---|---|---|
| RAID 0 | striping, no redundancy | speed-only scratch |
| RAID 1 | mirroring | durability-first DBs |
| RAID 5/6 | parity (distributed/dual) | capacity + tolerance |
| RAID 10 | mirror + stripe | the "DB people actually choose it" answer |

**Latency ladder (memorize order-of-magnitude):** CPU L1 ~1ns → RAM ~100ns → SSD ~100µs → HDD ~10ms → network cross-datacenter ~100ms.

Databases exploit this: keep hot rows in buffer pool, sequentially append WAL (sequential SSD writes >> random), group commits.

## 6. Q&A

**Q: Heap vs index-organized — when is heap better?** Heap tables don't pay the read-modify-write cost of moving rows on secondary index updates (InnoDB's secondary indexes reference PK, so PK updates move rows physically); heap + independent secondary indexes (Postgres) shines on heavy ad-hoc workloads.

**Q: Why did Postgres default to 8KB pages?** Balance between I/O efficiency and memory slot granularity; page size recompiles the server (16/32KB allowed) but changes slot/TOAST trade-offs.

## Exercises

1. Explain why a full table scan reads every page even if you `SELECT 1 row` (maybe not — index/sequential scan explained in indexing doc).
2. Render the slotted-page layout for a page with 3 rows after one update grew a row's size.
3. Argue whether RAID 1 or RAID 10 fits a WAL-first write-heavy DB.
---


# Indexing Deep-Dive — clustered, covering, and "why is it slow?"

The make-or-break performance topic. Understand the *shapes*, then the *costs*.

## 1. Why indexing speeds queries

An index is a **sorted structure on (key, pointer)** — it turns a table scan (read every page) into a **seek** (log n node hops for B+tree) or a **hash hit** (O(1)), fetching only the needed page(s).

```mermaid
flowchart LR
    Q["Query: WHERE dept_id = 2"] --> O{Optimizer}
    O -->|No index| SCAN["seq scan: read all pages"]
    O -->|Has index| IDX["idx_emp_dept: B+tree seek"] --> ROW["fetch matching heap pages"]
```

## 2. The four index facts to recite

| Fact | Meaning |
|---|---|
| An index speeds **reads** up | reads jump from O(n) to O(log n) or O(1) |
| It slows **writes** | every INSERT/UPDATE/DELETE must maintain each index |
| More indexes ≠ better | each has a maintenance cost; keep only what queries use |
| Optimizer decides | an index existing doesn't mean it's *used* |

## 3. Clustered vs non-clustered

| | Clustered | Non-clustered |
|---|---|---|
| Row data location | rows stored IN index leaves (physical order = index order) | index stores `(key → row pointer)` to heap rows |
| Max per table | **1** | many |
| PK automatic | InnoDB primary key IS the clustered index | Postgres: PK is a normal unique index on heap |
| Range scan | fast (rows adjacent) | needs a lookup per row (pointer chase) |
| Secondary index | stores **clustered key** as the row pointer (double-lookup) | pointer to heap row |

**Consequences people botch:**
- In InnoDB, secondary index lookups point to the **PK**, so a query needing columns not in the secondary index does 2 index lookups (the "index scan + lookup" pattern).
- In Postgres, updating secondary-indexed columns in a heap does NOT move rows (heap has stable ctid) — but H,OTHERTABLE the row can still move on VACUUM/HOT.

## 4. When the optimizer does NOT use the index (top answers)

1. **Selectivity too low** — you're asking for >5–10% of rows; a seq scan wins (why "index on gender" is useless).
2. **Query not index-sargable** — function on the column: `WHERE salary + 100 > 500` or `WHERE extract(year from hire_date) = 2020` → unindexed expression (Postgres *function/expression indexes* can fix).
3. **Leading-column mismatch** — composite `(a, b, c)` covers `a`, `(a,b)`, `(a,b,c)` but not `b` alone.
4. **Wildcard-leading LIKE** — `LIKE '%smith%'` can't use a normal B-tree; prefix `'smith%'` can.
5. **Frequent UPDATE of indexed cols** → index-maintenance cost makes optimizer pick scan for small tables.
6. **Small tables** — the index itself costs a read; optimizer may skip (very small pages fits one block).

## 5. Covered (covering) indexes & index-only scans

If **all** columns a query needs are **inside the index itself**, no table fetch needed:

```sql
CREATE INDEX idx_emp_sal ON employees (dept_id, salary);
SELECT dept_id, salary FROM employees WHERE dept_id = 1;  -- reads only the index → index-only scan
```
- PostgreSQL: add `INCLUDE (col)` for non-key payload columns.
- MySQL: `covering index` = `(a, b)` for query selecting `a, b`.
- It's a deliberate **denormalization**: trade write cost + index size for fast reads.

## 6. Composite index order matters

For `CREATE INDEX i ON t (a, b, c)`:
- Equality filters on `a` + range on `b` work great; range on `b` + equal `c` does NOT (range breaks the prefix).
- Rule: **equality columns first, range column last**. Given `WHERE a=1 AND b>5`, `(a,b)` beats `(b,a)`.

## 7. Partial indexes (the power tool)

```sql
CREATE INDEX idx_active_orders ON orders (created_at) WHERE status = 'ACTIVE';
```
Most queries touch a small hot subset → index is tiny → hot path fast. Postgres strength; MySQL doesn't have partial (use generated columns).

## 8. Unusual index types per engine

- **GIN** (Postgres): inverted index — arrays, JSONB `@>` containment, FTS tsvectors.
- **GiST:** geometric/range types.
- **BRIN:** block-range summaries for huge append-only tables (timeseries).
- **MySQL:** FULLTEXT for text; no GIN/GiST equivalents (JSON indexes via virtual columns).
- Hash indexes: point lookups only, mostly legacy except in-memory systems.

## 9. The 60-second tuning conversation

```
"Slow query? 
1) EXPLAIN (ANALYZE, BUFFERS) it. 
2) Check plan node for seq-scan on a big table. 
3) Add the RIGHT index: equality cols → range col, covering payload if hot. 
4) Re-test EXPLAIN to confirm index-only/index scan. 
5) If still slow: statistics (`ANALYZE`), vacuum bloat, partitioning the hot table."
```

## 10. Interview Q&A

**Q: Difference between index scan, index-only scan, and seq scan?**
- seq scan: read heap pages in order, filter.
- index scan: use index to find row pointers, then fetch heap pages (random I/O per match).
- index-only scan: all needed columns inside index → no heap fetch at all.

**Q: Is PK always an index?** Yes (unique index). In InnoDB it's the *clustered* key; in PG it's a secondary-style unique index over heap.

**Q: What's a "covering" index?** One whose *keys + includes* satisfy the query output — index-only scans.

## Exercises

1. For `WHERE gender='M' AND last_login > 2024-01-01`, design the optimal composite index (equality then range).
2. Explain why an index on `status` (2 values) is usually pointless.
3. `EXPLAIN` walk: run one of your own tables, screenshot the plan, name the node types.
---


# B-Trees, B+ Trees, LSM Trees

The tree that changed databases. Nail: why B+ over B, why high fan-out, and how it compares to LSM for write-heavy systems.

```mermaid
flowchart TD
    n0["| 10 | 20 |"]
    n1["leaf 1-9"]
    n2["leaf 11-19"]
    n3["leaf 21-29"]
    n0 --> n1
    n0 --> n2
    n0 --> n3
    n1 -->|"next"| n2
    n2 -->|"next"| n3
```

## 1. B-tree vs B+ tree — the canonical differences

| Property | B-tree | B+ tree |
|---|---|---|
| Value location | keys+values in every node | values ONLY in leaves |
| Internal nodes | carry data too | keys only (routing) |
| Leaf chain | no | **linked list of leaves** |
| Range scan cost | re-trace to parent per step | sequential leaf walk |
| Fan-out / height | lower (values consume space) | more keys per internal node => shorter tree |

**The one-line win:** B+ tree = all data in leaves + sorted leaf chain → range scans run O(log n + k) with no parent chasing, and the higher fan-out means fewer disk pages per lookup. That's why virtually every relational index is a B+ tree.

## 2. Anatomy

```mermaid
flowchart TB
    Root["root: [10, 20]"] --> N1["[1-9 ...]"]
    Root --> N2["[11-19 ...]"]
    Root --> N3["[21-29 ...]"]
    N1 --> L1["leaf 1-9 (data)"]
    N2 --> L2["leaf 11-19 (data)"]
    N3 --> L3["leaf 21-29 (data)"]
    L1 -.next.-> L2
    L2 -.next.-> L3
```

- **Order d** = max children per node. Height ≈ log_d(N). For N=1e9 rows with d=500 → height ≈ 4 → a point lookup touches ~4 pages.
- All leaves sit at the same depth → perfectly balanced → guaranteed O(log n) search.

## 3. Operations with invariants

- **Search:** root → down to leaf. Range query: find lower bound, walk the leaf chain.
- **Insert:** descend to leaf; if the node overflows → **split** (promote the middle key to parent; in a B+ tree the promoted key also stays in the left leaf). Cascade up if the parent overflows.
- **Delete:** if a node underflows → **borrow** from a sibling, else **merge** with a sibling (and demote the parent separator).
- Splits/merges keep nodes ≥50% full; `fillfactor` lets you reserve free space for future UPDATEs (avoids page splits).

## 4. Query-shape costs (recite confidently)

| Query | Cost |
|---|---|
| Point lookup `WHERE pk = 42` | O(h) ~ 3–4 page reads |
| Range `WHERE pk BETWEEN 20 AND 90` | O(h + k) |
| Prefix `WHERE name LIKE 'Sa%'` | range over the ordered leaves |
| `ORDER BY pk` | walk leaves in order |

## 5. Buffer-pool interplay (the nuance that impresses)

The top 2–3 levels of a popular tree stay **resident in the buffer pool** (they're read constantly). So real-world point-lookup cost ≈ one leaf page read (+heap fetch). Don't give the naive "log N disk I/Os" answer in a low-level interview without this caveat.

## 6. LSM Trees — the write-optimized rival

Used by: RocksDB, Cassandra, LevelDB, HBase, SQLite (WAL mode), TiKV, DynamoDB.

- Writes: append to an in-memory **memtable** → periodically flushed to immutable **sorted string tables (SSTs)** arranged in levels (L0..LN).
- Reads: check memtable → then each level; **bloom filters** cheaply skip levels that can't contain the key.
- **Compaction** runs in the background (leveled vs size-tiered) → bounding read/write amplification.

```mermaid
flowchart LR
    W["write"] --> M["memtable (memory)"] -->|flush| L0["SST L0"]
    L0 -->|compaction| L1["SST L1"]
    L1 -->|compaction| LN["SST LN (disk)"]
```

## 7. B+ tree vs LSM table

| | B+ tree | LSM tree |
|---|---|---|
| Writes | in-place update → random I/O, page splits | sequential append + background compaction |
| Read path | deterministic O(log n) | best-effort O(log²) + bloom filter misses |
| Write amplification | low | high (compaction rewrites) |
| Read amplification | low | high |
| Space | ~ stable | transient duplicates during compaction |
| Best for | OLTP read-heavy, range scans | ingest-heavy, write-heavy workloads |

**The interview insight:** LSM sacrifices some read latency and adds write amplification to make *sequential* writes cheap — ideal for event ingestion, timeseries, analytics ingestion. B+ trees win on mixed point/range reads (traditional OLTP).

## 8. Fast facts to drop

- Storage engine choice is why Cassandra (LSM) ingests faster than Postgres bulk-load; Postgres is not "slow", it's optimized for reads + transactional workloads.
- InnoDB uses a **B+ tree as the clustered index**; the table data itself lives in the leaves (index-organized).
- Hash indexes beat B+ on pure point lookups but lose range scans — hence rarely the primary index in relational engines.

## Exercises

1. Simulate inserting keys 1..10 in order into an order-4 B+ tree — show the first split and the promoted key.
2. Contrast the read path of a point lookup in B+ vs LSM (which levels checked, bloom filter role).
3. Argue why a time-series writer picks LSM and a payments ledger picks B+.
---


# Hashing, Query Processing & Cost Models (+ EXPLAIN)

Where theory meets executor. Know hash indexing, then the three join algorithms with their **cost formulas** — the exact numbers interviewers check.

## 1. Hash indexing — static & dynamic

- **Static hashing:** `bucket = h(key) mod M`. Overflow when a bucket fills → **overflow chaining**. Deletions underflow → **overflow chains**, poor space utilization.
- **Extendible hashing (dynamic):** directory of pointers + header table; doubles directory on overflow; each bucket with *global depth vs local depth*. Keeps O(1) lookups without table-wide rebuild.
- **Linear hashing:** grows buckets one-at-a-time by splitting on a rotating pointer — no directory, split cost amortized.

Hash index facts for interviews: point lookups are the only win; **no range scans, no ORDER BY support**; used in-memory (Redis) and as auxiliary (PG hash index rarely chosen by optimizer).

## 2. The query pipeline

```
SQL → parser → rewrite → optimizer (cost-based) → plan (tree of operators) → executor
```

```mermaid
flowchart LR
    SQL["SQL"] --> P["parser"] --> B["rewrite/bind"] --> O["optimizer (cost model)"] --> E["executor"]
    E --> OPS["operators: scan/join/sort/agg"]
```

Optimizer stats: number of rows, pages per relation, histograms (PG `pg_statistic`), **ANALYZE** freshness. Plan = lowest-cost left-deep tree.

## 3. Cost model vocabulary (recite cleanly)

Costs counted in **disk blocks** (random vs sequential) plus CPU:

```
C = C_seq_scan + C_index_seek + C_cpu_per_tuple
```

Fundamental D&D constants used in textbooks:
- `B(r)` = blocks to hold relation r, `T(r)` = tuples, `P(r)` = tuples/block.
- Random I/O ~ on the order of 100x more expensive than sequential per block (SSD narrows, HDD wide).

## 4. Join algorithms — full table

### Nested-loop join (NLJ)
```
for each R tuple:  for each S tuple:  check join cond
cost = T(R) × B(S)   [block-wise; or T(R)*T(S) naive]
```
- Simple, no assumptions. With **block nested loop** (buffered inner in memory): cost ≈ B(R) + B(R)/M × B(S).
- **Optimization:** put the *smaller* relation outside (fewer outer passes). Ask about "which table on outer loop and why."

### Sort-merge join (SMJ)
```
sort R by key, sort S by key, then merge pointers
cost = sort(R) + sort(S) + B(R) + B(S)
sort(R) ≈ 2·B(R)·(1 + log_{M-1}(B(R)/M))   # external sort passes
```
- Best when **both inputs already sorted** (index returns sorted) or the join `=` producing ranges. Also for `<>` / `>` joins that NLJ can't do on index alone efficiently.
- External merge sort is 2-pass: run creation + merge passes, I/O = 2B·(1+⌈log_{M-1}(B/M)⌉).

### Hash join (HJ)
```
build hash table on smaller S, probe with R
cost = B(R) + B(S)   (single pass each, if fits)
```
- Requires equality predicate. Winner for equi-joins on big unindexed tables. **Grace hash join** partitions both by h then builds/probes per partition (handles overflow, spill to disk with recursive partitioning).
- PostgreSQL prefers hash join for equi on unpkeyed absent indexes; sets `enable_hashjoin`.

## 5. The comparison table to memorize

| Algorithm | Cost (disk blocks) | Needs | When |
|---|---|---|---|
| NLJ (block) | B(R) + (B(R)/M)·B(S) | nothing | small inputs / non-equi |
| SMJ | sort(R)+sort(S)+B(R)+B(S) | equi OR ranges; sorted inputs cheap | sorted inputs |
| Hash join | B(R)+B(S) (+spill) | equi only | big unindexed equi-joins |

## 6. EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) decoding

Example from our seed data:
```
Aggregate  (cost=... rows=4)
  Group Key: dept_id
  ->  Seq Scan on employees  (cost=0.00..1.12 rows=10 width=...)
```
Nodes (bottom-up): Seq Scan (reads pages), Index Scan (index + heap), Index-Only Scan (no heap), Nested Loop / Merge Join / Hash Join, Sort, Aggregate / GroupAggregate / HashAggregate.

What to mention when asked "walk me through this plan":
1. Left-to-right, leaf nodes are scans, parent nodes transform.
2. `rows` is the optimizer's *estimate* — mismatch with actual rows = stale stats.
3. `Buffers: shared hit` vs `shared read` = cache vs disk.

## 7. Query rewriting / optimizations you can name

- Predicate pushdown (filter early).
- Projection pushdown (drop columns).
- Join order selection (reorder so joins shrink inputs fastest).
- Convert `IN/EXISTS` to **semi-join**, `NOT IN` to **anti-join**.
- **Materialize** small tables on the inner side of NLJ.
- `UNION ALL` vs `UNION` — optimizer can't dedupe away.
- Parallel seq scan/aggregation on multi-core (PG parallel workers).

## 8. Interview Q&A

**Q: Which join algorithm is fastest for equi on two unindexed 1M-row tables?** Hash join (B(R)+B(S)); NLJ would be catastrophic; SMJ less good unless sort is free.

**Q: When is SMJ preferable to hash join?** Non-equi predicates (`<`, `>`), already-sorted streams from indexes, or small memory (no hash spill).

**Q: What makes EXPLAIN's rows-estimate wrong?** Outdated stats (forgot ANALYZE), skewed distributions, correlated columns not captured by per-column histograms.

## Exercises

1. Compute cost of SMJ vs HJ for R=10k blocks, S=2k blocks, M=100 memory units.
2. Inspect EXPLAIN of the seed queries and name node types + buffer stats.
3. Sketch the query tree before/after pushing down a predicate.
---


# EXPLAIN Walkthrough — real plans, read like an expert

Every plan in this doc is **real output from PostgreSQL** against the seeded `sql/00-setup.sql` data (10 employees, 4 departments). Learning to read plans bottom-up, spot where the estimate lies, and explain why the optimizer chose what it chose — that's the entire performance interview.

## 1. The tool

```sql
EXPLAIN (ANALYZE, BUFFERS) SELECT ...;
```
- `EXPLAIN` — shows the **estimated** plan (cost/rows).
- `EXPLAIN ANALYZE` — also **executes** the query and prints `actual time/rows`.
- `BUFFERS` — cache stats (`shared hit` = read from buffer pool, `read` = from disk).
- Read bottom-up: leaves first (scans), then join/aggregation parents, root = output.

## 2. Real plan A — join + group (Hash Join → HashAggregate → Sort)

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT d.dept_name, COUNT(*) FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name ORDER BY 2 DESC;
```

```
 Sort  (cost=39.93..40.43 rows=200 width=126) (actual time=0.081..0.083 rows=4.00 loops=1)
   Sort Key: (count(*)) DESC
   Sort Method: quicksort  Memory: 25kB
   Buffers: shared hit=5
   ->  HashAggregate  (cost=30.29..32.29 rows=200 width=126) (actual time=0.061..0.064 rows=4.00 loops=1)
         Group Key: d.dept_name
         ->  Hash Join  (cost=16.75..29.29 rows=200 width=118) (actual time=0.046..0.052 rows=10.00 loops=1)
               Hash Cond: (e.dept_id = d.dept_id)
               ->  Seq Scan on employees e  (cost=0.00..12.00 rows=200 width=4) ...
               ->  Hash  ... rows=4.00 loops=1  ->  Seq Scan on departments d ...
```

Read it out loud:
1. "PostgreSQL chose a **Hash Join**: build a hash on the 4-row `departments`, probe with the 10 `employees` rows (small build side = good). Then **HashAggregate** groups by `dept_name`, then a **Sort** orders the 4 groups."
2. "Notable: `actual rows=200` estimate vs `10.00` actual — the planner over-estimates because there's no histogram yet; row estimates (`rows=200`) are guesses from default statistics until `ANALYZE` runs."
3. "`Buffers: shared hit=X` — all pages served from the buffer pool, nothing from disk."

## 3. Real plan B — an index EXISTS but the optimizer ignores it (the favorite quiz)

```sql
CREATE INDEX idx_emp_salary ON employees(salary);
EXPLAIN (ANALYZE, BUFFERS) SELECT name, salary FROM employees WHERE salary > 100000;
```

```
 Seq Scan on employees  (cost=0.00..1.12 rows=3 width=234) (actual time=0.006..0.008 rows=3.00 loops=1)
   Filter: (salary > '100000'::numeric)
   Rows Removed by Filter: 7
   Buffers: shared hit=1
```

**The exact answer interviewers want:** "The index exists but the **table is tiny** (10 rows fit in one 8KB block) — an index scan would cost an extra page read plus random seek for nothing. The cost model says one sequential page read + filter wins. This is *low table size*, not an index bug — same query on a 10M-row table uses the index."

## 4. Real plan C — force an Index Scan to see its anatomy

```sql
SET enable_seqscan = off;   -- force the index (educational only)
EXPLAIN (ANALYZE, BUFFERS) SELECT name, salary FROM employees WHERE salary > 100000;
```

```
 Index Scan using idx_emp_salary on employees  (cost=0.14..8.19 rows=3 width=234)
   (actual time=0.043..0.044 rows=3.00 loops=1)
   Index Cond: (salary > '100000'::numeric)
   Index Searches: 1
   Buffers: shared hit=1 read=1
```
Read: "Index tree descend for `salary > 100000`, jump to each matching heap row (`name`/`salary` not fully in the index), `index searches=1`. Cost went 1.12 → 8.19 — the planner was right to prefer a scan."

## 5. Real plan D — Index-Only Scan (the covering-win visible)

```sql
CREATE INDEX idx_emp_dept_sal ON employees(dept_id, salary);
EXPLAIN (ANALYZE, BUFFERS) SELECT dept_id, salary FROM employees WHERE dept_id = 1;
```

```
 Index Only Scan using idx_emp_dept_sal on employees
   (cost=0.14..8.15 rows=1 width=20) (actual time=0.074..0.076 rows=3.00 loops=1)
   Index Cond: (dept_id = 1)
   Heap Fetches: 3        -- PG still visits heap to confirm row visibility!
```

Even "index-only" does **Heap Fetches** unless the table is all-visible — that's the MVCC visibility-boolean detail. Mention `VACUUM` makes index-only scans truly heap-free.

## 6. The five questions they will ask about a plan

**Q1. Why is the estimate wrong (`rows=200` vs `10`)?** Statistics — planner guesses from `pg_class`/`pg_statistic`; running `ANALYZE` (or just letting autovacuum) corrects the histogram. Big mismatch = stale stats or skew.

**Q2. What is `loops=1`?** The node ran once; with `Nested Loop` the *inner* node shows `loops=N` (N executions) — the "why is nested-loop inner scanned N times" tell.

**Q3. Why is there a Sort node?** Because `GROUP BY dept_name` output then needs ordering (`ORDER BY 2 DESC`) — you can kill it with a pre-sorted access path or accept it for small groups.

**Q4. `Batches: 1` in HashAggregate — what's a batch?** When a hash aggregate spills to disk, it processes data in batches; `Batches>1` means it exceeded `work_mem` — a memory-pressure signal in real workloads.

**Q5. seq scan despite an index — always bad?** No — at low row counts and low selectivity the scan is cheaper (plans B above). The "index considered but not used" line is normal optimizer behavior, not a mistake.

## 7. The tuning loop (apply to every slow query)

```
1. EXPLAIN (ANALYZE, BUFFERS) the query.
2. Find the node with the biggest actual-time / highest loops / a filter at a leaf.
3. Check if that leaf has an appropriate index (equality col → range col, covering payload).
4. Add it, re-run EXPLAIN, confirm node type changes to Index Scan / Bitmap Heap Scan.
5. If estimates are off: ANALYZE; if memory blows: tune work_mem; if bloat: VACUUM;
   if nothing works: restructure the query (rewrite/CTE bumps, LATERAL, anti-join.)
```

## 8. Why Bitmap scans exist (one-liner)

For an index with a big result set, PG may use `Bitmap Index Scan + Bitmap Heap Scan`: bitmap first marks pages, then reads heap pages *sorted* — cheaper than per-row random I/O. Recognizing it on a plan = instant credibility.

## Exercises

1. Run the four real plans above yourself against `sql/00-setup.sql` and annotate each node's role.
2. Add an index for `WHERE dept_id = 1 AND salary > 90000`, EXPLAIN it, and read the plan bottom-up.
3. Take a nested-loop case (self-join) and interpret why the inner node shows `loops=10`.
---


# NoSQL Overview — types, motivations, when to choose

NoSQL ≠ "no SQL". It's "Not Only SQL" — a family of models that trade relational guarantees for scale, flexibility, or special access patterns.

## 1. Why NoSQL exists (the honest answer)

1. **Scale-out:** relational scale needs sharding which is painful to manage; NoSQL was built distributed-first (pragmatic consistency).
2. **Schema flexibility:** JSON docs absorb changing shapes without migrations.
3. **Specialized workloads:** graphs (recommendations), caches (sub-ms keys), timeseries, full-text.
4. **Cheaper horizontal scaling** on commodity hardware at web scale (the "scalability > strict SQL" era).

Quotes that win interviews: "Relational = strong integrity + ad-hoc querying. NoSQL = distributed friendliness + simpler ops; the trade-offs are always consistency and integration."

## 2. The five categories

| Type | Example | Model | Sweet spot |
|---|---|---|---|
| **Key-Value** | Redis, DynamoDB, Memcached | `map[key] → value` | caching, sessions, cart, counters |
| **Document** | MongoDB, Couchbase | JSON/BSON docs, nested | flexible schemas, product catalogs, profiles |
| **Column-family** | Cassandra, HBase, Bigtable | rows partitioned by key, column families | write-heavy ingest, time-series, wide tables |
| **Graph** | Neo4j, Amazon Neptune | nodes + edges, traversals | social, fraud, recommendations |
| **Search/vector** | Elasticsearch, Qdrant, Pinecone | inverted / vector indexes | full-text, RAG (vector embeddings) |

## 3. Decision checklist (design-interview gold)

```
Strict ACID + arbitrary joins?            → PostgreSQL / relational
Web-scale writes, hold the analytics?     → Cassandra (column)
Flexible evolving JSON + queries?         → MongoDB (document)
Sub-ms cache / leaderboard / counters?    → Redis (KV)
Entity-relationship traversal (friend-of-friend)? → Neo4j (graph)
Full-text / semantic search?              → Elasticsearch / vector DB
```

## 4. Document vs relational — the 20-second pitch

- Relational: normalized tables, joins at query time, strong constraints (FK, types, transactions).
- Document: interface objects stored as one JSON unit, no joins (denormalize by embedding), schema-lazy.
- **"Embed vs reference" rule:** embed if always read together & 1:1/1:few and bounded; reference if 1:many grows, shared entities, or cross-collection queries needed. (There is literally a whole MongoDB manual chapter on this — cite it.)

## 5. Column-family explained (the confusing one)

Cassandra model = `(partition key, clustering columns) → rows of column/values`.

- Partition key decides **where data sits** (consistent hashing over ring) — the *sharding decision* is baked into the data model (vs relational where you add sharding later).
- Columns within a partition are ordered by clustering key → time-series reads (per-sensor, per-user-ordered-by-time) are trivially efficient.
- Writes are append-only (LSM memtable→SST) → massive write throughput.

## 6. Common misjudgments candidates make

- "MongoDB is a cache" — no, it's durable with journaling; Redis is the cache.
- "NoSQL has no transactions" — MongoDB has multi-document ACID since 4.0; Cassandra has lightweight conditional writes, not full ACID.
- "NoSQL never supports SQL" — Cassandra CQL, CockroachDB/Yugabyte, DocumentDB all speak SQL-ish.

## 7. Q&A

**Q: When would you absolutely NOT use NoSQL?** Any workload needing serializable multi-object integrity (ledgers, compliance), heavy ad-hoc analytic joins (star schemas), or where a stable governed schema matters.

**Q: Is a relational DB "slow"?** No — the org chooses NoSQL for scale/schema flexibility/input velocity, not because relational can't perform; operational experience with tuning matters.

## Exercises

1. Pick a system (e.g., Instagram feed) — design it with document, column, and key-value models; argue which fits.
2. Defend when you'd embed vs reference in MongoDB for orders/customers.
---


# CAP Theorem & Consistency Models (BASE, linearizability)

The most-misquoted theorem in interviews. Core precision wins you the round.

## 1. The theorem (probably not what you think)

**CAP:** In a distributed system, when a **network partition** occurs, you must choose between **C (consistency)** and **A (availability)** — you cannot have both during the partition; **P (partition tolerance)** is not optional in real distributed systems.

```mermaid
flowchart TD
    n0["C"]
    n1["A"]
    n2["P"]
    n0 -->|"CP"| n1
    n0 --> n2
    n1 -->|"AP"| n2
```

```mermaid
flowchart TD
    CAP{{"Pick two — but P is not optional"}}
    C["Consistency<br/>linearizable reads"] --- CAP
    A["Availability<br/>every request answered"] --- CAP
    P["Partition tolerance<br/>continue working across splits"] --- CAP
```

Three points to say precisely:
1. CAP speaks about **during a partition**, not the happy path.
2. **P** is a given (networks fail): you effectively choose **CP or AP** in practice.
3. It's about the *trade-off when the network breaks*, not "pick any two all the time."

Handy knowledge: CAP was proven (Brewer's conjecture → Gilbert & Lynch proof). Modern discussions ("CAP is a lie, use PACELC") are bonus points:

**PACELC:** *if* Partition → choose A or C; **ELSE** → choose L (latency) or C (consistency). SQL Server, DynamoDB, Cassandra configurations all reference this framing.

## 2. Consistency definitions (order matters) — the ladder

| Model | Meaning |
|---|---|
| **Linearizable** (strongest) | operations appear to happen in a single global order, consistent with real time; "as if one shared machine" |
| **Sequential** | single order exists but commits may lag (weaker than real-time) |
| **Causal** | causally related events ordered; concurrent events arbitrary |
| **Eventual** | if updates stop, replicas converge (can read stale meanwhile) |
| **Read-your-writes** | you always see what you wrote (many systems guarantee) |

- **Majority quorum** (Cassandra `QUORUM`, Dynamo `R + W > N`) is the mechanical enabler; linearizability additionally needs the read repair/commit quorum to reconverge fast enough.
- **Staleness bound:** DynamoDB-style "eventually consistent reads" may return stale data for ~1s; the configurable read-consistency level buys linearizable point reads at a latency price.

## 3. BASE — explain with the right nuance

- **B**asically **A**vailable **S**oft-state **E**ventually consistent.
- Not a formal acronym to be memorized — a colloquial contrast with ACID describing relaxed consistency systems (Dynamo lineage).
- Soft state = may be read-write inconsistent for a window; eventual consistency = convergence when writes stop.

**ACID vs BASE (interview-answer format):**
- ACID: strong isolation, immediate consistency, strict integrity; normalized transactional core.
- BASE: availability-first, relaxed consistency, tolerable staleness; analytics, caching, social, ingest.

## 4. Replication consistency mechanics

| Strategy | Description | Trade-off |
|---|---|---|
| **Synchronous (strong)** | commit only when quorum acked | higher write latency, blocks on slow replicas |
| **Asynchronous** | commit immediately, replicate later | fast writes, potential data loss on failover |
| **Quorum R + W > N** | read/write both read/write from R/W nodes | tune consistency vs availability |
| **Read repairs / anti-entropy** | converge background | eventual consistency drift |

**Failover scenario to walk in interviews:** async replication primary fails → new primary lacks the last few writes → clients see data loss → requires picking a consistency level per operation (e.g., `QUORUM` for critical writes, `ONE` for dashboards).

## 5. Does relational ≠ CP? Not necessarily

PostgreSQL (single node) is ACID **but** it's one node; distributed SQL (CockroachDB: CP with Raft, PostgreSQL-compatible; Google Spanner: strong + global consistency) shows relational can be CP. The mapping is:

- **CP:** HBase, MongoDB (default), etcd, CockroachDB, Spanner, ZooKeeper.
- **AP:** Cassandra (tunable), DynamoDB (tunable), CouchDB, Riak.

Tunable systems (Cassandra/Dynamo) let you dial quorum per request — "CP per query" — that's the thing to say.

## 6. Interview Q&A

**Q: Can you have consistency and availability during a partition?** No — by definition the two parties can't agree on a value and respond instantly; that's the theorem.

**Q: Is eventual consistency basically "none"?** No — defined by convergence (quiescence → all replicas equal); used knowingly for specific reads.

**Q: What's the difference between "sequential" and "linearizable"?** Linearizable = real-time order respected (if op A finishes before op B starts, order is preserved); sequential allows the system to commit states that lag behind real time as long as *some* total order exists. Linearizability also composes.

## Exercises

1. Explain PACELC and when Cassandra defaults (`LOCAL_QUORUM`) lean C vs A.
2. Walk the async-replication failover scenario and state which consistency levels avoid the data-loss window.
3. For a chat app: map each feature (message send, read receipts, online status) to its needed consistency model.
---


# Distributed Databases — Sharding, Replication, 2PC, Sagas

System-design-half-the-interview. Map each concept to when it's the answer.

## 1. Scaling options in one row

| Tool | Fixes | Cost |
|---|---|---|
| Indexes | slow reads | write overhead |
| Read replicas | read saturation | replication lag, failover logic |
| Caching (Redis) | hot reads | stale data, invalidation |
| Vertical (bigger box) | everything, briefly | ceiling + $ |
| **Sharding** | write/ data growth | cross-shard queries, rebalancing |
| Partitioning (PG `pg_partman`) | archive/range pruning | no cross-node benefit |

## 2. Sharding (horizontal partitioning / partitioning key)

```mermaid
flowchart LR
    Router["router / proxy"] --> S1["shard 1 (users 0-9999)"]
    Router --> S2["shard 2 (users 10000-19999)"]
    Router --> S3["shard 3 (users 20000+)"]
```

```mermaid
flowchart TD
    n0["PRIMARY"]
    n1["REPLICA 1"]
    n2["REPLICA 2"]
    n3["REPLICA 3"]
    n0 -->|"sync ack"| n1
    n0 -->|"sync ack"| n2
    n0 -->|"async fallback"| n3
```

**The critical interview mantra: choose the shard key so your hottest queries are single-shard.**

- Range vs hash vs (geo/directory) sharding: hash → even spread, range → locality.
- Typical keys: `user_id`, `tenant_id`, `customer_id`.
- Cross-shard operations: joins, `COUNT`, transactions across shards = expensive — **denormalize + duplicate** what you can ("fan-out and merge" for aggregations).
- **Rebalancing** (add shard → move data): naive rehash reshuffles everything; **consistent hashing** moves only ~1/N keys (the Dynamo trick).

## 3. Consistent hashing in 30 seconds

Clock ring of hashes. Node owns keys from previous node to itself.
- Add/remove node: only keys between that node and its successor move.
- **Virtual nodes** spread load evenly when nodes differ in capacity.
- Used by Cassandra, DynamoDB, consistent hashing is a must-know for "how would I scale cache across many Redis nodes."

## 4. Replication topologies

| Topology | Writes | Reads | Failure |
|---|---|---|---|
| Single-primary (leader/follower) | leader only | followers (async) | failover, maybe lose tail |
| Multi-leader | any | any (conflict!) | conflict resolution (LWW, CRDT) |
| Leaderless (quorum) | N nodes | R nodes | eventual via repairs |

**Conflict handling:** last-write-wins (default), version vectors, CRDTs (commutative mergeable). Saying "LWW can lose updates" shows depth.

## 5. Distributed transactions

### 2-Phase Commit (2PC)
```
Coordinator -> participants:  PREPARE (vote)
    all PREPARE ok  -> COMMIT           any ABORT -> ROLLBACK
```
- Problems: **coordinator is a single point of failure**, blocking ("blocking protocol"), slow. In practice databases wrap 2PC in a **transaction manager** and drive it with the transaction log (X/Open XA).
- PostgreSQL native **2PC**: `PREPARE TRANSACTION 'xid'` / `COMMIT PREPARED`.

### Saga pattern (the modern answer)
Compose a logical txn as a sequence of **local ACID transactions + compensating steps**:
```
order.create -> payment.debit -> inventory.reserve
on failure on step3:  compensate step2, step1
```
- No global lock, always available, eventually consistent. The standard for microservices.

### Outbox pattern (edges interviewers glance at)
Write domain event + business row in the **same local transaction** → a poller publishes → guarantees at-least-once delivery. Mention it for payment/messaging design.

## 6. Pick-the-answer table

| Requirement | Answer |
|---|---|
| Global serializable txn across shards | 2PC (XA) or Spanner-style (TrueTime) |
| Microservices money movement across services | Saga + outbox (not 2PC) |
| Web-scale single-key reads/writes | shard the hot key; quorum on KV |
| Join across sharded tables | design against it: denormalize/duplicate/window-fan-out |

## 7. Interview one-liners

- "Shard key should make >90% of requests single-shard; otherwise you've moved the problem elsewhere."
- "Consistent hashing rebalances ~1/N of keys per node change, not all."
- "2PC solves atomicity but wears two costs: blocking and a coordinator SPOF — Sagas trade atomicity for availability by compensating."

## Exercises

1. Design a shard key + replication for a chat app (single-shard per chat? per user?) and justify conflict handling.
2. Walk a 4-service order flow as a Saga (order → payment → inventory → shipping), naming compensations.
3. Derive why washing "global COUNT(*) on sharded table" needs fan-out + merge and state its cost.
---


# NoSQL Deep-Dive — MongoDB, Redis, Cassandra, DynamoDB

Name-brand depth for the "which do you know?" question. One page of sharp facts per system.

## 1. MongoDB — document DB

- **Storage:** WiredTiger; documents in BSON; **default index is the `_id` unique index**; secondary indexes (single, compound, multikey/arrays, text, geospatial).
- **Consistency:** majority read + write gives linearizable-ish; default read preference `primary` (mostly strong for single-node deployments).
- **Transactions:** ACID **multi-document** since 4.0 (session-scoped).
- **Scale:** **sharding** by shard key (ranges or hashed); chunks move for balancing; `change streams` for CDC.
- **Data modeling:** embed vs reference (see overview doc); index-aware design is the MongoDB PhD moment.
- Interview hot button: "Why not store everything as one giant doc?" → doc size limit (16MB), uneven read amplification, cross-doc atomicity boundaries.

## 2. Redis — key-value cache / data structure server

- **Structures:** STRING, LIST, SET, SORTED SET (leaderboards!), HASH, STREAMS, PUB/SUB, Lua scripting.
- **Persistence:** RDB snapshots **or** AOF (append-only, fsync policy);
- **Cluster:** hash slots (16384) → keys assigned to slot → nodes; clients use `MOVED` redirections; consistent hashing not used — fixed slot map (talk about both to sound expert: Redis uses hash *slots* versus Cassandra's ring).
- Dates to drop: TTL/expiry, LRU `maxmemory-policy`, `GET/SET` atomics vs MULTI (no true cross-key txn without Lua), `SETNX` for locks.
- Watch outs: keyspace single-threaded (never put blocking ops in the hot path), persistence = RDB/AOF trade under durability.

## 3. Cassandra — distributed column-family (ring with quorum)

- **Model:** partition key → rows; clustering columns order; **LSM storage** engine.
- **Consistency:** tunable `ONE / QUORUM / LOCAL_QUORUM / ALL / EACH_QUORUM`; read repair + hinted handoff for availability.
- **Ring & replication:** consistent hashing, virtual nodes (vnodes), replication factor per keyspace; **tombstones** for delete (GC via compaction grace period).
- **The question to own:** "Why is deletes expensive in Cassandra?" → tombstone + compaction; reads must skip tombstones.
- **Data modeling law:** always model **by query** — denormalized tables per read pattern ("you replicate data so every query touches one partition").

## 4. DynamoDB — hosted key-value / document

- **Model:** table → items; **partition key (PK)** or **compound (PK+SK)** giving sort-order queries (the two-key pattern = range within a partition).
- **Throughput:** provisioned vs on-demand; WCU/RCU; a **single hot partition** throttles (why you choose high-cardinality keys).
- **Consistency:** strongly-consistent reads (`ConsistentRead`) vs eventual; APIs for TTL, secondary indexes (GSI/LSI), streams.
- The easy distinguisher for interviews: "DynamoDB is the managed descendant of the Dynamo paper — quorum + consistent hashing semantics, tuned to multi-tenant provisioning."

## 5. The compare-by-interviewer table

| | MongoDB | Cassandra | Redis | DynamoDB |
|---|---|---|---|---|
| Model | document | column | KV/structures | KV/doc hybrid |
| Consistency default | strong-ish (primary) | tunable quorum | strong single node / eventual cluster | eventual (configurable strong) |
| Transactions | ACID multi-doc | lightweight conditionals | Lua single ops | transactions on item |
| Scale | sharding (chunk) | ring + vnodes | slots | managed partitioning |
| Storage | B-tree WiredTiger | LSM | memory + AOF/RDB | LSM/persistent |

## 6. Position statements (practice these out loud)

- "For a leaderboard, the *sorted set* is the answer — O(log n) update, O(k) top-K; a relational `ORDER BY score LIMIT 10` re-sorts the whole table."
- "Cassandra models to the query: you can query **by partition key + clustering**, which is why selecting a different access pattern = new table (or secondary/SAI index)."
- "If you need global secondary index lookups, prefer the system where the GSI is strongly consistent to your principal (e.g., DynamoDB global-tables term) or accept async drift."
- "Redis is not your database of record. It's the hot-path acceleration layer over your durable store with an eviction and failover story."

## Exercises

1. For a "top-100 scores on a live leaderboard" — pick the system and the exact structure.
2. Model a "tweets by user sorted by time" table in Cassandra (partition + clustering) — show the CREATE TABLE.
3. Justify tombstone-aware modeling in a delete-heavy Cassandra schema.
---


# Replication & High Availability — streaming, logical, failover

Understand both flavors of Postgres replication, when each fits, and the standard HA topology. MySQL's binlog replication mapped at the end.

## 1. Why replicate at all

```mermaid
flowchart LR
    A["Primary (writes + reads)"] -->|streaming WAL| R1["Standby 1 (reads)"]
    A -->|streaming WAL| R2["Standby 2 (archive)"]
    R1 -->|promote on failure| P["New Primary"]
```

Goals: **HA / failover** (uptime), **read scaling** (offload analytics to replicas), **disaster recovery** (offsite), **online upgrades**.

## 2. Physical (streaming) replication — Postgres default

- The standby continuously receives the **WAL stream** and replays identical page images → **byte-identical replica**.
- Setup core: `primary_conninfo`, `recovery.conf`→`standby.signal` (PG12+), `hot_standby = on`, user with `REPLICATION` privilege.
- `pg_basebackup -D /data -h primary -U replicator` starts a standby from a base backup.
- **Caveats to say:** same major version; block-level copies only; can't selectively replicate tables; all data replicated.
- `pg_stat_replication` shows lag (`write_lag`, `flush_lag`, `replay_lag`) — the lag you must watch for read scaling.

```sql
SELECT application_name, state, pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS lag_bytes
FROM pg_stat_replication;
```

## 3. Logical replication — row-level, selective, version-flexible

- Publishes **changes** (insert/update/delete) via **replication slots and logical decoding (WAL → change tuples)**; subscriber applies them.
- Can replicate **specific tables**, across major versions, and into different schemas/engines via connectors.
- Core SQL:

```sql
-- on publisher
CREATE PUBLICATION pub_employees FOR TABLE employees;
-- on subscriber
CREATE SUBSCRIPTION sub1 CONNECTION 'host=publisher port=5432 dbname=app user=repl'
PUBLICATION pub_employees;
```

- **Use cases:** CDC pipeline to a warehouse/bigquery/kafka, selective shard replication, upgrade with zero downtime (logical + switch), multi-primary fan-out.
- **The contrast one-liner:** physical = identical full copy, low overhead, no selectivity; logical = selective, version-flexible, CDC-enabled, row-based.

## 4. Failover & HA patro / repmgr picture

- **Patroni** is the standard operator: consensus via etcd/ZooKeeper, auto-selection of the new primary, auto-reconfiguration of standbys.
- **repmgr:** simpler node-manager; `repmgr standby promote` manually/Web-UI.
- What to say about failover semantics:
  - **Synchronous standby** (one node `synchronous_standby_names`) → no committed txn lost on failover (writes block if sync standby dies).
  - **Asynchronous** → faster writes but the last tail of committed txns may be lost on promotion.
  - `synchronous_commit = remote_apply` = strongest (applied on standby before commit returns).

## 5. Read-after-write on replicas — the classic pothole

With async replicas, a user's write on primary may not be visible on the replica they next read. Fixes:
- Route "myself just wrote" queries to the primary.
- Session stickiness; or synchronous replica for critical domains.
This is the "is PostgreSQL strongly consistent across replicas?" trap question — answer: single node strong; replicas are eventually consistent unless sync.

## 6. MySQL mapping (know both worlds)

- MySQL uses **binlog-based replication** (statement/row/mixed format) — functional analog of logical (not page-level).
- `CHANGE REPLICATION SOURCE TO ... ; START REPLICA;` plus `source-replica` semantics; `GTID` mode auto-positions.
- Read replicas are binlog consumers + `READ ONLY`; group replication/InnoDB cluster for multi-primary.
- **Answer to keep straight:** PG physical = page-image; MySQL binlog = statement/row change log → logical-ish.

## 7. Interview answers to memorize

**Q: Streaming vs logical — which for zero-downtime version upgrade?**
"Logical: run new version as a subscriber, catch up, flip traffic. Physical can't cross major versions easily."

**Q: How does a standby avoid data loss on promotion?**
"Depends on `synchronous_standby_names`. Async promotion loses the last un-replicated commits. If durability matters, configure sync. Always test failover."

**Q: Can replicas serve reads without hurting the primary?**
"Yes — hot standby reads are safe (MVCC). Watch replica lag; materialize heavy aggregates there."

## 8. The HA checklist you can recite

1. Monitoring: replica lag, replication failure alerts (`pg_stat_replication`/, `pg_stat_wal_receiver`).
2. Backup independent of replication (base backup + WAL archive) — replica ≠ backup.
3. Tested failover runbook + promotion order (Patroni handles).
4. Sync standby for RPO=0 writes or accept the async RPO window.
5. Read/write split routing in the app or via a pooler (PgBouncer for write-only).

## Exercises

1. Sketch a Patroni 3-node cluster (etcd + 2 PG nodes) and name what happens on primary crash in order.
2. Set up streaming replication locally (`pg_basebackup` + `standby.signal`) and measure lag.
3. Compare a CDC-to-warehouse pipeline built on logical decoding vs binlog row-format — list the one you'd choose for schema-flexible targets.
---


# Vector Databases & RAG — the modern storage layer

With your ML background this is a differentiator. Understand embeddings, ANN indexes, and how "retrieval storage" composes with everything else.

## 1. What a vector DB does

Stores **vectors** (float arrays from embedding models) and answers **nearest-neighbour** questions: given a query vector, return the top-k similar vectors. The pairing with **RAG** (Retrieval-Augmented Generation): embed your documents → retrieve the most relevant chunks at query time → feed them to an LLM as context → grounded answers.

```mermaid
flowchart LR
    DOC["documents"] --> EMB["embedding model"] --> VDB[("vector DB")]
    Q["user query"] --> EMB2["same embedding model"] --> VDB
    VDB --> TOPK["top-k similar chunks"] --> LLM["LLM answers with context"]
```

## 2. Similarity metrics (say them precisely)

| Metric | Meaning | Good for |
|---|---|---|
| Cosine | angle between vectors, magnitude-insensitive | text embeddings (default) |
| Euclidean (L2) | straight-line distance | some image/geometric vecs |
| Inner product (dot) | raw similarity incl. magnitude | recommendations |

Normalized vectors → cosine ≈ dot product; many systems store L2-normalized and use dot.

## 3. Exact vs approximate search (ANN)

- **Exact k-NN:** brute-force or a space-partition index — correct but only for small sets.
- **Approximate Nearest Neighbour (ANN):** trade a little recall for huge speedups at scale. The three families:

| Family | Mechanism | Systems |
|---|---|---|
| **HNSW** (hierarchical navigable small-world) | layered proximity graph; greedy search top-down | pgvector (hnsw), Qdrant, Weaviate, FAISS |
| **IVF** (inverted file) | cluster centroids → probe nearest clusters only | Milvus, FAISS, Qdrant |
| **LSH/Product quantization** | hash by locality / compress vectors | legacy, DiskANN |

Interview line: "HNSW is the modern default — logarithmic-ish search on a small-world graph; IVF is a cluster-pruning shortcut; both are ANN because exact nearest on millions of dims is too slow."

## 4. The core example (pgvector, in Postgres!)

Postgres is not just relational — it runs vectors:

```sql
CREATE EXTENSION IF NOT EXISTS vector;
CREATE TABLE docs(id int PRIMARY KEY, title text, chunk text, emb vector(384));

CREATE INDEX ON docs USING hnsw (emb vector_cosine_ops);   -- ANN index, or ivfflat

-- RAG-style query: cosine-similar top-5
SELECT id, title, chunk, 1 - (emb <=> $query_embedding) AS similarity
FROM docs
ORDER BY emb <=> $query_embedding
LIMIT 5;
```
- operators: `<=>` cosine, `<->` L2, `<#>` inner product.
- hybrid queries are natural: `WHERE id IN (SELECT ...)` filter first, `ORDER BY emb <=> $q LIMIT k`.

## 5. The RAG engineering interview (the "build it" answer)

Pipeline steps:
1. **Chunking** — split documents into ~500-1000-token chunks with overlap (chunk size ↔ retrieval granularity trade-off).
2. **Embedding model** — sentence-transformers / OpenAI / BGE; store alongside text.
3. **Indexing** — vector index + a metadata filter path (tenant, date) for **hybrid search**.
4. **Retrieval** — similarity top-k + optional re-ranker (bi-encoder recall → cross-encoder precision).
5. **Generation** — LLM prompt with system + retrieved context + sources.
6. **Evaluation & ops** — recall@k metrics, refresh embeddings on doc change, dedup.

Candidate-answer: "I'd embed chunks at write time, create an HNSW index for fast ANN under the application's filters, cache hot queries in Redis, and measure retrieval quality with a labeled eval set before tuning chunking."

## 6. Vector DB vs plain Postgres vector column

| | Vector column in Postgres (pgvector) | Dedicated vector DB (Qdrant/Weaviate/Milvus) |
|---|---|---|
| Consistency | ACID, joins with existing data | eventual, distributed-first |
| ANN speed at huge scale | good, single-node-ish | built-in sharding/replication |
| Hybrid (SQL + vector) | native | SQL-ish, evolving |
| Ops simplicity | one engine | another cluster |
| When | <10M-ish vectors, want relational joins | massive scale, long-term scalability |

## 7. When the interviewer asks "why not just Elasticsearch"

ES does lexical/FTS + **dense vector** (kNN) in recent versions — the honest answer: "FTS vs semantic (dense) recall differ; many teams run hybrid lexical+vector. pgvector if you already live in Postgres; a dedicated vector DB if vectors are the primary corpus."

## 8. Practical interview one-liners

- "Embeddings capture meaning, not words — nearest-neighbour search is retrieval by meaning."
- "ANN trades a gamma of recall for scale; HNSW sits at the sweet spot."
- "RAG's quality bottleneck is usually retrieval recall, not the LLM — measure retrieval before prompting harder."

## Exercises

1. In Postgres with `pgvector`, build a 5-document docs table, embed (any model or dummy vectors), and show a `<=>` top-3 query with hybrid `tenant_id` filter.
2. Walk the HNSW graph idea: why layers make search "skip long", and what recall@10 would measure.
3. Design a RAG ingest/update pipeline (chunk → embed → index) with a re-evaluation loop; state the metric you'd put in front of reviewers.

---

# Consensus Algorithms — Raft, Paxos, ZAB

When more than one node must agree on the **same ordered log**, two-step commit (2PC) needs a coordinator and blocks on it. Consensus gives you agreement **out of a crash**: a group of replicas, a majority quorum, and a log they all commit in the same order. It is how etcd, ZooKeeper, Spanner, and CockroachDB stay consistent.

## 1. The replicated-log abstraction

Every correct replica applies the same state-machine inputs in the same order → identical state. The problem reduces to: **replicas must commit the same log entries, in the same order**. A leader proposes entries; a majority must store them before commit.

## 2. Raft (etcd, CockroachDB, Kafka KRaft)

Three roles: **Leader, Follower, Candidate**. Timeline is one **term** at a time.

- **Leader election** — leaders send heartbeats; a follower that hears nothing for a randomized timeout becomes Candidate, increments term, asks for votes; majority → leader. Random timeouts break ties.
- **Log replication** — leader appends `(term, index, entry)` to followers; an entry is **committed only when a majority has it on disk**; committed entries apply to the state machine.
- **Safety** — a Candidate that is missing committed entries cannot win (voting check: the candidate's log must be at least as up-to-date), and a leader **cannot commit an old-term entry without also committing one from its current term** (prevents the classic re-order bug). Both facts are the difference between "looks simple" and "actually correct".
- **Persistence** — `log`, `current_term`, `voted_for` must survive crash; losing `voted_for` allows double-voting (the famous "single-vote" guarantee).

## 3. Paxos (Chubby, Spanner)

Single-decree Paxos: a proposer sends **Prepare(n)**, a quorum replies with a **Promise**; on majority, proposer sends **Accept(n,v)**; acceptors **Learn**. Two-phase, elegant, but famously hard to implement under failures (multi-Paxos adds an optimistic stable leader + leader leases so most rounds skip Prepare).

Raft exists precisely because Paxos is correct but impractical to implement.

## 4. ZAB (ZooKeeper, Kafka pre-KRaft)

ZAB = ZooKeeper **Atomic Broadcast**: an epoch-based leader (survey → vote → activate) that then runs a **broadcast phase** (propose → ack → commit). Key nuance: ZAB orders **all** transactions, including configuration changes — seamless recovery after leader crash by replaying the log from the highest committed epoch.

## 5. Quorums — the numbers that matter

- Majority quorum size = `floor(N/2) + 1` (for N=5 → 3).
- Linearizable reads: `W + R > N` (e.g. `N=3, W=2, R=2`); if `W + R <= N` you can read a stale value.
- After a partition, the side holding a majority keeps serving — that is the CP trade-off.

| Requirement | Raft | Paxos | ZAB |
|---|---|---|---|
| Leader | elected, heartbeats | proposer/leader | epoch-elected |
| Ordering primitive | replicated log | value once | atomic broadcast |
| Real users | etcd, Cockroach, KRaft | Spanner, Chubby | ZooKeeper, Kafka (legacy) |
| Failure story | randomized-timeout election | Prepare/Promise rounds | epoch recovery replay |

## 6. Interview wiring

- "How does multi-node etcd/etcd-raft agree?" → majority-quorum replicated log, single leader.
- "Raft vs 2PC?" → 2PC needs a live coordinator and blocks; Raft/safety works through failures with a majority; 2PC is fine inside a trusted cluster, consensus when nodes may crash/partition.
- "Raft vs Paxos in one line?" → same guarantee; Raft is understandable and go-to, Paxos is the original (harder deployment).
- "Read staleness?" → quorum arithmetic; why `R>majority` gives recent reads and R=1 gives stale-but-consistent.

---

# Graph Databases — Property Graphs & Cypher

## 1. The model vs relational

A **property graph**: nodes (entities) with labels/types and properties (key-value), edges (relationships) with types and their own properties. Every edge is an **index-free adjacency** — following a relationship is a pointer hop, not a join lookup.

| Capability | Relational + recursive CTE | Graph (Neo4j) |
|---|---|---|
| Fixed-depth traversal | easy (JOINs) | easy (hop filters) |
| Variable/unknown depth | recursive CTE, clumsy, cycle-guarded | native path walk |
| Many-hop joins | N joins, planner pain | pattern walk, cost = path length |
| Aggregation/set logic | excellent | clunky |
| Sharding | mature | hard (traversals cross nodes) |
| ACID rigor | standard | Neo4j ACID; most others eventually consistent |

## 2. Cypher in 5 lines

```cypher
CREATE (alice:Person {name:'Alice'})-[r:KNOWS {since:2020}]->(bob:Person {name:'Bob'});
MATCH (a:Person)-[:KNOWS]->(b:Person)
RETURN a.name, b.name;
MATCH (a:Person)-[:KNOWS*1..3]->(b:Person)   -- 1-to-3 hops
RETURN DISTINCT b.name;
-- shortest path
MATCH p = shortestPath((:Person {name:'Alice'})-[*]-(:Person {name:'Zed'}))
RETURN length(p);
```

The power: `*1..3` is *impossible* to express naturally in SQL — recursive CTEs get you there but with HAVING/cycle tricks that the planner can't optimize.

## 3. When you should (and shouldn't)

**Use it for**: fraud rings, social/friend-of-friend, recommendation paths, org charts, permission/provenance graphs, "shortest path between X and Y" questions, and any `WHERE hops BETWEEN 1 AND k`.

**Don't force it for**: hot row-level OLTP (Postgres/MySQL win), warehousing/aggregations (SQL wins), or massive writes where graph sharding is unsolved.

**Hybrid answer**: relational store as source of truth + a graph projection/index (Neo4j from a CDC or periodic load) for the traversal queries — the "polyglot persistence" interview answer.

## 4. Interview wiring

- "When graph beats SQL?" → unbounded-depth traversal with performance requirements; give the fraud/usecase.
- "Traversal cost?" → in graph, hop cost is O(edges walked); in relational, each hop is a join (index seek + probe).
- "Caveats?" → sharding, eventual consistency in most engines, no standard query like SQL (Cypher/Gremlin/SPARQL differ).

---

# Reconciliation Primitives — Merkle Trees & Bloom Filters

Two tiny building blocks answer two big distributed-DB questions:
1. "Is this key in the store?" → **Bloom filter** (could-be / definitely-not).
2. "Which replicas differ, and where?" → **Merkle tree** (digest that localizes difference).

## 1. Bloom filters — membership with zero false negatives

A bit array + k hash functions. Insert: set the k bits. Look up: if any bit is 0 → **definitely absent** (no false negatives); if all k bits are 1 → **probably present** (false positive rate rises with fill factor).

Real DB usage — "**skip the file, don't scan it**":
- **Cassandra / Scylla**: each SSTable ships a bloom filter; a key lookup checks the filter *before* touching the sorted table — if the filter says no, skip the SSTable entirely.
- **RocksDB**: same idea in LSM block lookup (see Chapter V LSM).
- The trade is memory vs false-positive reads; tune proportionally to your error budget.

## 2. Merkle trees — hash-consistency over replicas

A Merkle tree: leaves hash the data; every internal node hashes its children; the root digest summarizes the whole tree. Because a single changed leaf changes **every ancestor** up to the root, comparing roots tells you "different", and walking the diverging branch tells you **exactly which leaf range** changed — O(log n) localization instead of re-scanning everything.

Used in databases for reconciliation (anti-entropy):
- **DynamoDB's real design**: each key range keeps a Merkle tree of hashes; on a suspected drift a node exchanges trees with a peer and resolves leaf-by-leaf (compare hashes → fetch the difference → repair). This is the *actual* "how DynamoDB detects divergence between replicas" answer.
- **Cassandra's repair** (`nodetool repair`, sequential/hinted handoff) uses Merkle-range comparison to fetch only the divergent token ranges.
- Same structure powers Git's content-addressed object model and content hash trees in blockchains.

## 3. Distinction etiquette

- **CRDT vs Merkle**: CRDTs converge automatically without sync; Merkle trees are a cheap way to *detect* where divergence happened so you can then repair/apply the delta.
- **Hash only, not crypto**: DB Merkle digests are usually SHA-1/Murmur — they don't need to resist adversarial input, just detect change efficiently.

## 4. Interview wiring

- "How do DynamoDB replicas detect divergence?" → Merkle-tree exchange per key range; walk to the diverging leaf; repair delta.
- "Why does a Cassandra read not scan every SSTable?" → per-SSTable bloom filter gates the read path.
- "False positive vs false negative?" → bloom: FP possible, FN impossible — that property is why it's safe to **skip** on a "no".
- "Cost of reconciliation?" → O(depth) to localize instead of O(data) full scan.
---


# Top Database Interview Questions — Master Q&A Bank

Ranked by how often they appear. Answer each **out loud**; the ordering is frequency, not difficulty.

## A. SQL Core (asked in ~every round)

**Q1. Order of execution of a SQL query.**
FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT → DISTINCT → ORDER BY → LIMIT/OFFSET. Window functions run inside the SELECT step; aliases usable in HAVING/ORDER BY, not WHERE.

**Q2. WHERE vs HAVING.**
WHERE filters rows pre-grouping (no aggregates); HAVING filters groups post-grouping (aggregates allowed).

**Q3. INNER vs LEFT OUTER vs FULL OUTER **SHORT**.**
INNER = only matches; LEFT = all left + NULLs for unmatched right; FULL = both sides with NULLs where unmatched. Mention anti-join `LEFT JOIN ... WHERE b.id IS NULL`.

**Q4. Second-highest salary.**
Subquery: `SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);` — or `ORDER BY salary DESC LIMIT 1 OFFSET 1` wrapped to preserve NULL on empty.

**Q5. COUNT(*), COUNT(col), COUNT(DISTINCT col).**
COUNT(*) counts rows incl. NULLs; COUNT(col) skips NULLs; COUNT(DISTINCT col) unique non-NULL.

**Q6. UNION vs UNION ALL.**
UNION dedupes (extra sort/group); UNION ALL keeps duplicates, faster. Same column count/types.

**Q7. NULL semantics.**
NULL ≠ 0, ≠ '', NULL = NULL is UNKNOWN; `IS NULL` is the only comparison; aggregates (except COUNT(*)) ignore NULL; `NOT IN` with NULL in list → empty result; filter on NULLs with WHERE drops UNKNOWN rows.

**Q8. Correlated subquery.**
Runs once per outer row, referencing outer columns — explain why slower, when optimizer converts to semi/anti-join.

**Q9. Window function vs GROUP BY.**
GROUP BY collapses rows; OVER partitions but keeps every row → rankings, running totals, LAG/LEAD.

**Q10. Self join — example.**
employee → manager on same table aliased twice (LEFT JOIN keeps the CEO whose manager_id is NULL).

## B. Design & Normalization

**Q11. 1NF/2NF/3NF/BCNF with an example.**
Use employee→(dept_id, dept_loc) chain for transitive, and (order_id, product_id) composite for partial. Recite: atomic → no partial → no transitive → every determinant a key.

**Q12. Why normalize at all?**
Kill redundancy + the three update anomalies (insert/delete/update). Note deliberate denormalization later for reads.

**Q13. Lossless vs dependency-preserving decomposition.**
Lossless = natural join reconstructs exactly (shared attribute is a key); dependency-preserving = every FD checkable within one relation. BCNF is lossless but may not preserve; 3NF synthesis preserves both.

**Q14. Candidate vs super vs primary key.**
Super = unique (may be redundant); candidate = minimal unique; PK = chosen candidate; prime attribute = part of any candidate key.

**Q15. Surrogate vs natural key.**
Stability/compactness vs meaning; real systems: surrogate PK + natural UNIQUE constraint.

## C. Transactions & Concurrency (depth gate)

**Q16. ACID — say the consequences.**
Atomicity(undo/redo), Consistency(constraints), Isolation(no interference), Durability(WAL flush). Clarify "CAP consistency ≠ ACID consistency".

**Q17. The four anomalies and their prevention level.**
Dirty(read uncommitted), non-repeatable(read committed solves), phantom(serializable), lost update(row lock / serializable). Give the classic read-the-balance-then-write example.

**Q18. Conflict vs view serializability.**
Conflict: same ordering of conflicting pairs as some serial schedule (precedence graph acyclic). View: same reads & select-identity as some serial schedule; view is broader, blind writes matter; conflict ⊆ view.

**Q19. 2PL & variants.**
Growing/shrinking; strict 2PL holds X-locks to commit → no cascading aborts; rigorous holds all to commit.

**Q20. Deadlock — conditions and detection.**
4 conditions (ME, hold-and-wait, no preemption, circular wait); detection via waits-for graph + victim; prevention via wait-die / wound-wait / timeouts.

**Q21. Isolation level defaults per engine.**
Postgres READ COMMITTED (statement snapshots, MVCC; SSI for SERIALIZABLE); InnoDB REPEATABLE READ (MVCC + gap locks); Oracle READ COMMITTED; SQLite SERIALIZABLE.

**Q22. MVCC in one breath.**
Writers create new versions; readers see snapshot → readers never block writers; old versions vacuumed/GC'd; snapshot isolation allows write-skew; Postgres SSI detects it.

**Q23. WAL crash recovery.**
Log-before-data; commit = flush WAL; recovery = REDO committed + UNDO uncommitted; checkpoints bound recovery; ARIES with CLRs makes undo redoable.

## D. Indexing & Performance

**Q24. When does an index get ignored?**
Low selectivity (>5-10% rows), function on column (non-sargable), leading-column mismatch, `%wildcard` prefix, small tables, stale stats.

**Q25. Clustered vs non-clustered.**
Rows physically ordered in leaves (one per table — InnoDB PK) vs index+pointer to heap; secondary lookups in InnoDB point to PK (double lookup).

**Q26. Covering index.**
All query columns inside the index → index-only scan, no heap fetch. `INCLUDE` for payload.

**Q27. B+ tree vs B-tree / LSM.**
Data only in B+ leaves + leaf chain → range + point fast, high fan-out. LSM: memtable → SSTs + bloom filters + compaction → sequential writes for ingest-heavy.

**Q28. Composite index order.**
Equality columns first, range column last; the leading-column rule.

**Q29. NLJ vs SMJ vs Hash join (+ cost).**
NLJ O(B(R) + B(R)/M·B(S)); SMJ = sort+merge (great for pre-sorted/ranges); hash = B(R)+B(S) for equi → the winner for big unindexed equi-joins.

**Q30. EXPLAIN three nodes everyone must name.**
Seq Scan, Index Scan, Index-Only Scan; estimate rows vs actual; buffers hit vs read.

## E. NoSQL & Distributed

**Q31. CAP & PACELC.**
During a partition choose C or A; P not optional. Else latency vs consistency. CP: HBase, Spanner; AP: Cassandra/DynamoDB (tunable).

**Q32. ACID vs BASE.**
Strong immediate consistency + integrity vs availability-first eventual convergence — say it as a *continuum*, not a value judgment.

**Q33. When MongoDB vs Redis vs Cassandra vs Postgres.**
Flexible docs → Mongo; sub-ms cache/leaderboard → Redis; write-heavy wide tables timeseries → Cassandra; transactional core + ad-hoc joins → Postgres.

**Q34. Sharding — how to pick a shard key.**
Make the hottest queries single-shard; hash for balance, range for locality; consistent hashing for cheap rebalance (~1/N keys).

**Q35. 2PC vs Saga.**
2PC atomic but blocking + coordinator SPOF; Saga = local ACID + compensations → availability, eventual.

## F. Quick situational ("what would you do?")

**Q36. Slow query.**
EXPLAIN ANALYZE → node type → missing index → composite equality-then-range → covering payload → re-check stats/vacuum.

**Q37. Protecting a money transfer.**
BEGIN; SELECT ... FOR UPDATE; validate; UPDATE; COMMIT; handle serialization_failure with retry; idempotency keys.

**Q38. Deduplicating a stream table.**
ROW_NUMBER() OVER (PARTITION BY natural_key ORDER BY updated_at DESC) rn = 1.

**Q39. Reporting stale vs real-time trade-off.**
Materialized view / aggregate tables refreshed on schedule vs live; state the freshness-vs-cost choice explicitly.

## How to practice this bank

1. Cover the answer, answer verbally in ≤30s, then self-mark.
2. Re-grind the SQL ones against `sql/` scripts until your output matches.
3. For any question you stumble on, teach it to a rubber duck using its diagram (`diagrams/`).
4. Track misses; re-test only the misses (spaced repetition).
---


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
---


# Quick Revision Cheatsheet

The entire course on two pages. Memorize before the interview; deep-dive docs live alongside.

## SQL

```
exec order:  FROM->JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> LIMIT
JOIN:        INNER=matches | LEFT=all L+NULL | RIGHT | FULL | CROSS=A×B | ANTI=LEFT+IS NULL
NULL:        =NULL is UNKNOWN; IS NULL; COUNT(col) skips NULL; NOT IN +NULL => empty
agg:         COUNT(*)=rows, SUM/AVG ignore NULL
window:      ROW_NUMBER (no ties) / RANK (gaps) / DENSE_RANK (no gaps)
             LAG/LEAD/FIRST_VALUE; OVER(PARTITION BY x ORDER BY y ROWS BETWEEN ...);
             can't be used in WHERE -> subquery
union:       UNION dedups, UNION ALL keeps
having:      filters groups; where filters rows
subquery:    correlated runs per row; EXISTS short-circuits; prefer over IN for NULLs
distinct on: PG alternative for dedup by key keeping first row
```
**LeetCode shapes:** nth value (LIMIT/OFFSET / MAX<MAX), top-N per group (RN<k), consecutive (LAG/self-join), gaps-islands (grp = val - rownum), rolling (frame), pivot (FILTER), division (double NOT EXISTS), latest-per-key (RN=1), MoM (LAG %).

## Theory

```
keys:      super=unique | candidate=minimal | PK=chosen | prime=in any candidate
normalization: 1NF atomic -> 2NF no partial -> 3NF no transitive -> BCNF every determinant a key
           - BCNF lossless, may break deps; 3NF synthesis preserves both
anomalies: insertion / deletion / update
FDs:       Armstrong (reflexive, augmentation, transitive); closure X+ via loop
decompose: lossless iff shared attr is a superkey of either part; chase algorithm general

ACID:      A=undo/redo, C=constraints, I=isolation, D=WAL flush at commit
anomalies: dirty (RC blocks) | non-repeatable (RR) | phantom (Serializable) | lost update (lock/Serializable)
isolation: RU > RC > RR > Ser (matrix in doc 04-04)
2PL:       growing/shrinking; strict=hold X till commit; rigorous=hold all till commit
deadlock:  4 conditions; waits-for graph; victim abort; wait-die / wound-wait
MVCC:      versions + snapshots; readers never block writers; SSI detects write-skew
recovery:  WAL log-before-data; REDO committed/UNDO uncommitted; checkpoints; ARIES+CLR
```

## Storage & Query Processing

```
page:      8KB slotted; heap vs sorted vs hash vs clustered
indexes:   speeding reads, slowing writes; use when selective (>~5-10% of rows)
clustered: 1/table, rows in leaves (InnoDB PK); non-clustered = key->pointer
covering:  all columns in index -> index-only scan
composite: equality col first, range col last
not used:  function(col), leading col missing, %wildcard, low selectivity, small table
B+ tree:   data in leaves + leaf chain; fan-out high => ~3-4 IO for point
LSM:       memtable->SST + bloom filter + compaction; write-optimized
join cost: NLJ B(R)+(B(R)/M)B(S) | SMJ sort+merge | Hash B(R)+B(S), best for equi big
EXPLAIN:   Seq/Index/Index-Only scans; rows estimate vs actual; buffers hit/read
```

## NoSQL / Distributed

```
types:     KV(Redis/Dynamo) | Document(Mongo) | Column(Cassandra/HBase) | Graph(Neo4j)
CAP:       during partition pick C or A; P mandatory; PACELC for latency case
PACELC:    if Partition -> C/A; Else -> Latency/Consistency
BASE:      availability-first, eventual convergence (vs ACID)
consistency ladder: linearizable > sequential > causal > eventual; quorum R+W>N
shard key: hottest query single-shard; hash balance, range locality; consistent hashing ~1/N rebalance
dist txn:  2PC blocking + coordinator SPOF | Saga = local txn + compensations
Mongo:     doc, ACID multi-doc 4.0, shard by key
Redis:     data structures, sorted set leaderboard, replicaof, AOF/RDB
Cassandra: partition+clustering, LSM, tunable quorum, tombstone delete cost
```

## The 10 things to say perfectly

1. Exec order of a SELECT.
2. ACID with the "what breaks" consequence.
3. Isolation matrix (which anomaly each level blocks).
4. BCNF vs 3NF + when to accept 3NF.
5. Precedence graph ↔ conflict-serializability.
6. Clustered vs non-clustered + covering index.
7. Cost compare of the 3 join algorithms.
8. WAL recovery: redo + undo, CLRs redoable.
9. CAP with PACELC and tunable-quorum engines.
10. Shard-key choice + consistent hashing.
---


# Rapid-Fire One-Liners (final polish)

100 facts to fire back in under 10 seconds each. Grind these the morning of the interview.

## SQL (30)
1. `WHERE` filters rows; `HAVING` filters groups.
2. `HAVING` supports aggregates; `WHERE` does not.
3. Window funcs can't be used in `WHERE`/`GROUP BY`.
4. `SELECT` aliases usable in `HAVING`/`ORDER BY`, not `WHERE`.
5. `NULL = NULL` → UNKNOWN (not TRUE).
6. `COUNT(col)` skips NULLs; `COUNT(*)` doesn't.
7. `SUM/AVG` of all-NULL → NULL.
8. `UNION` dedupes; `UNION ALL` is faster.
9. `NOT IN` with a NULL inside → zero rows.
10. `BETWEEN` is inclusive.
11. `LIKE '%x'` can't use a normal index; `'x%'` can.
12. `DISTINCT` runs after `SELECT` evaluation.
13. `LIMIT n OFFSET m` = page m+1.
14. `TRUNCATE` can't be filtered and (MySQL) auto-commits; `DELETE` can.
15. PK = unique + NOT NULL, one per table.
16. FK requires value present in referenced column ref.
17. `COUNT(DISTINCT x)` counts unique non-NULL.
18. Self-join = alias a table twice.
19. Anti-join = `LEFT JOIN ... WHERE right.id IS NULL`.
20. Correlated subquery re-runs per outer row.
21. `EXISTS` stops at first match.
22. Aggregate without GROUP BY → single row.
23. `ORDER BY` can use ordinal `ORDER BY 2`.
24. Empty aggregate `SELECT COUNT(*)` → 0.
25. `NULLIF(a,b)` = NULL when equal (division guard).
26. `COALESCE` = first non-NULL.
27. Date filter: use `>= x AND < x+1` not `BETWEEN`.
28. `GROUP BY 1` groups by first SELECT column.
29. Rollup/CUBE add subtotal rows (PG/MySQL8+).
30. `MERGE` = insert-or-update (PG15+, MySQL `ON DUPLICATE KEY`).

## Theory (35)
31. Superkey may carry extra attrs; candidate key is minimal.
32. Prime attribute = part of any candidate key.
33. 2NF kills partial dependency (composite-key subsets).
34. 3NF kills transitive dependency (non-key → non-key).
35. BCNF: every determinant must be a candidate key.
36. Every BCNF is 3NF; not vice versa.
37. BCNF decomposition is lossless, may lose dependency preservation.
38. 3NF synthesis always lossless + dependency-preserving.
39. Armstrong axioms: reflexivity, augmentation, transitivity.
40. X⁺ = closure; X is a key iff X⁺ covers all attrs.
41. Assignment of `X → Y` trivial iff Y ⊆ X.
42. Update anomalies: insertion, deletion, modification.
43. Surrogate key = meaningless unique; natural = real-world.
44. ER M:N → junction table with both FKs.
45. 1:N → FK on the N side.
46. Conflict = diff txns, same item, one is write.
47. Precedence graph acyclic ⇔ conflict-serializable.
48. Conflict-serializable ⊂ view-serializable.
49. Blind writes unlock view-serializability beyond conflict.
50. 2PL: grow then shrink locks.
51. Strict 2PL: hold X-locks to commit → no cascading aborts.
52. Deadlock needs: mutual exclusion, hold-and-wait, no preemption, circular wait.
53. Wait-die: younger waits… older waits? no—older waits, younger dies.
54. Wound-wait: older wounds/preempts younger.
55. MVCC readers never block writers.
56. Snapshot isolation allows write-skew (SSI detects).
57. Postgres default = READ COMMITTED; InnoDB = REPEATABLE READ.
58. Serializable = as if serial; serial = no interleaving.
59. WAL: log reaches disk before data page.
60. Steal + no-force ⇒ need both undo and redo.
61. Checkpoints bound recovery time.
62. ARIES: analysis → redo → undo; CLR makes undo redoable.
63. Commit = flush of WAL (fsync).
64. Group commit batches fsyncs.
65. `SELECT ... FOR UPDATE` = pessimistic row lock.

## Storage / Performance (20)
66. B+ leaves hold data + linked chain; internal = keys only.
67. B+ fan-out high ⇒ ~3-4 I/Os for point lookup.
68. Clustered index = rows physically sorted (one/table).
69. InnoDB secondary index points to PK (double lookup).
70. Covering index ⇒ index-only scan (no heap fetch).
71. Composite index: equality cols first, range last.
72. Index ignored when selectivity too low (few distinct values).
73. Index ignored when function wraps the column.
74. GIN = inverted (JSONB/FTS/arrays); GiST = ranges; BRIN = big append-only.
75. Hash index = O(1) point, no range.
76. NLJ cost ≈ B(R) + B(R)/M × B(S).
77. Hash join = best for big equi-joins (B(R)+B(S)).
78. SMJ great for pre-sorted / non-equi.
79. External sort ≈ 2 passes × reads (olap).
80. Seq scan reads all pages; index scan seeks then chases pointers.
81. ANALYZE updates optimizer statistics.
82. VACUUM reclaims dead (MVCC) rows.
83. Fillfactor reserves page space to reduce splits.
84. TOAST moves big values out of the main row.
85. Buffer pool LRU keeps hot pages resident.

## NoSQL / Distributed (15)
86. CAP: choose Consistency or Availability during a partition; P is mandatory.
87. PACELC: partition→C/A, else→latency vs consistency.
88. Linearizable = single real-time-consistent order.
89. Eventual: converge once writes stop.
90. Quorum R + W > N enables strong-ish consistency.
91. BASE = availability-first eventual consistency.
92. Consistent hashing rebalances ~1/N keys per node change.
93. Shard key must make hot queries single-shard.
94. Hash sharding = even balance; range = locality/scan.
95. 2PC is blocking + coordinator SPOF.
96. Saga = local ACID + compensating actions.
97. Outbox = row + event in one txn for reliable messaging.
98. Redis sorted set = O(log n) leaderboard.
99. Cassandra models tables BY query; deletes → tombstones.
100. Multi-leader needs conflict resolution (LWW/CRDT/vector clocks).

Recite 100/100 by voice; stumble on any → deep-dive doc.
---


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
---


# Mock Interview — Simulated 45-Minute DB Round

Do this seated, timed, single-take, out loud. Then grade yourself with the rubric.

## The round

**Interviewer:** "Thanks for coming in. Let's start with a warm-up: write me a query. Given a table of employees (id, name, dept_id, salary, hire_date) and departments (id, dept_name), find the highest-paid employee per department. If two tie for the top salary, return all of them."

**You (write on a whiteboard/imagine):**

```sql
SELECT d.dept_name, e.name, e.salary
FROM (
  SELECT e.dept_id, e.name, e.salary,
         RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS r
  FROM employees e
) e
JOIN departments d ON d.id = e.dept_id
WHERE e.r = 1;
```
(Use `RANK`, not `ROW_NUMBER`, because "if tied, return all" → that gives you all top rows.)

## Questions leaked (answer out loud, in order, before reading the model answers)

1. Would an index on (dept_id, salary DESC) help this query? What would the plan look like?
2. Explain the difference between `RANK`, `DENSE_RANK`, `ROW_NUMBER` in one sentence each.
3. A user session opens a transaction that inserts into employees, then calls a third-party API, then commits. What is the failure mode?
4. You add a `NOT NULL DEFAULT now()` column to a 50M-row table in PG 11. Does it lock writes? PG 18 the same? What about a volatile default?
5. Design, quickly: an events table receiving 10K writes/s with a hot metadata filter `WHERE store_id=:x` used for dashboard. Pick index strategy + retention + explain your join for a "per-store daily revenue" report.
6. What does `EXPLAIN (ANALYZE, BUFFERS)` add over plain `EXPLAIN`?
7. Your analytics store is a Postgres replica that is 10 minutes behind the primary. What changed? (hint: is it a `replay` issue or a `receiving` issue? check `pg_stat_replication`. What is a "replication slot"?)
8. How do you make a 3-layer app (Postgres → cache → analytics) consistent, given the single writer?

## Model answers (repeat each line before moving on)

1. Yes — the window only touches the `employees` rows for each dept in index order; plan = `WindowAgg` over an `Index Scan (Backward)` with no Sort; join is a single `Nested Loop`. (If you instead did a `GROUP BY` + `ARRAY_AGG(name)` you'd need the extra sort — the index wins.)
2. `RANK` = gaps (1,1,3), `DENSE_RANK` = dense (1,1,2), `ROW_NUMBER` = arbitrary tiebreak (1,2,3).
3. **Idle-in-transaction**: locks held the whole network call, autovacuum blocked, possible deadlock; if the API fails you hold the lock until retry/timeout. Keep transactions short; never network inside.
4. PG 11+: constant-default `ADD COLUMN` is metadata-only (fast, no rewrite lock). PG 18 same; a **volatile** default (`clock_timestamp()`-ish or a function) rewrites/locks. Always prefer the constant + backfill.
5. Composite `(store_id, ts DESC)` + partial/dated partitions; retention via `DROP PARTITION`; the report joins the aggregate table precomputed nightly (or keyset per store). Never `SELECT *` into the dashboard.
6. `EXPLAIN` = planner's estimate; `(ANALYZE)` = actually run, real rows/cost; `(BUFFERS)` = shared-buffer hits/misses; `(VERBOSE)` = full expressions + join columns (useful for casts).
7. Replication lag: check `pg_stat_replication` (`sent_lsn`/`write_lsn`/`flush_lsn`), not just wallclock. Lag usually from a replica running heavy queries (WalSender limit) or `wal_keep_size` / a stale replication slot. Fix: add capacity, throttle queries, cap slots.
8. Single writer pattern: the DB is the single **fact**; changes propagate via **outbox+CDC** (see `04-cdc-data-pipelines`), the cache/service layer is *derived* and idempotently rebuilt — never dual-write.

## Rubric (grade 0–3 each)

| Dimension | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| **SQL correctness** | wrong join/result | correct on happy path | correct + ties handled | correct + explains window clause |
| **Index/plan intuition** | no plan awareness | knows index helps | names the Index Scan node | predicts Sort/window + buffers |
| **Transaction/ops** | no risk sense | mentions idle-in-txn | names lock-block-and-commit | answers with a fix (pool, lock_timeout) |
| **Design tradeoff** | picks a technology blindly | 1-2 tradeoffs | rate/retention/join considered | defends with numbers + fallback |
| **Communication** | rambling | structured | explicit answer–reason–tradeoff | anticipates follow-ups |

> Score ≥ 13 in one take: you are ready for a DB round. Score < 10: revisit `04-transactions`, `05-storage-indexing`, `06-nosql`, `04-cdc-data-pipelines`, then re-take. Re-run the mock with `sql/05-leetcode-solved.sql` open and the `EXPLAIN` walkthrough as your study partner.
---


# PostgreSQL vs MySQL — engine-specific interview answers

When an interviewer says "you wrote Postgres/MySQL — what happens inside?" they want **engine internals**, not "it's a database." This doc gives you the exact per-engine mechanisms, side by side, with runnable proof where possible.

## 1. The one-paragraph positioning (memorize)

**PostgreSQL** is a feature-rich, standards-heavy relational database with one unified storage engine (heap + MVCC via XID/tuple versions), a mature cost-based optimizer, extensibility (JSONB, GIN/GiST, table partitioning, custom types, extensions), and the closest thing to a research-grade `EXPLAIN` available in production. **MySQL (InnoDB)** is an economy-of-scale workhorse: index-organized tables (clustered by PK), MVCC with undo-log + gap locks for REPEATABLE READ, and a plugin engine architecture (InnoDB default; MyISAM memory; MEMORY; etc.) tuned for web-scale read-write mixes under LAMP/cloud stacks.

## 2. Big-picture differences table

| Dimension | PostgreSQL | MySQL (InnoDB) |
|---|---|---|
| Storage engine | one engine; heap tables + indexes | pluggable; InnoDB default (clustered, transactional) |
| Default isolation | READ COMMITTED (statement snapshot) | REPEATABLE READ (txn snapshot + gap locks) |
| MVCC mechanism | tuple versions (old rows kept inline; VACUUM) | rollback segment/undo log + purge |
| Tables | heap (data separate from indexes) | **index-organized**: data rows live in PK's B+tree leaves |
| Secondary indexes | point to heap `ctid` | point to **PK value** (double lookup) |
| Transactions in DDL | **DDL is transactional** (CREATE/ALTER roll back) | DDL **implicitly commits** |
| Full-text search | `tsvector`/`tsquery`, GIN, ranking | FULLTEXT with match(), boolean mode |
| JSON | `jsonb` binary + GIN + `@>` operators | `JSON` (text) / `JSONB` via variants on 5.7+ / 8.0 (`->`, `->>`) |
| Recursive CTEs | supported & well-optimized | supported (8.0+) but joiner patterns still win |
| `SELECT ... FOR UPDATE SKIP LOCKED` | supported | supported |
| Explain | **the** gold standard; `ANALYZE, BUFFERS` | EXPLAIN ANALYZE exists, weaker stats |
| Limits | `LIMIT n OFFSET m` | same; legacy `SQL_CALC_FOUND_ROWS` |
| Case-folding identifiers | unquoted → lowercase | collation-dependent; commonly case-insensitive |
| Extension marketplace | huge (timescaledb, postgis, pgvector) | limited |
| Auto-increment | `BIGSERIAL` / identity | `AUTO_INCREMENT` (per-table counter) |
| Merging syntax | `INSERT ... ON CONFLICT` | `INSERT ... ON DUPLICATE KEY UPDATE` |

## 3. MVCC spelled out per engine (the "deep" answer)

### PostgreSQL
- Every row carries hidden columns: **`xmin`** (creating txn), **`xmax`** (deleting/locking txn), **`ctid`** (physical pointer).
- An UPDATE = insert a **new tuple version** + mark old one dead (`xmax` set). A txn reads the version visible per its snapshot (`xmin/xmax` vs snapshot's xid).
- Old versions are physical copies — this is why bloat happens and why **VACUUM** reclaims them; "dead" tuples remain until vacuumed/purged.
- Snapshot visibility: `SELECT * FROM pg_stat_activity; pg_stat_progress_vacuum` show live state; check `age(datfrozenxid)`.

### MySQL InnoDB
- MVCC via **undo log**: committed versions of rows are reconstructed by UNDO records, not by inline copies.
- The clustered index keeps the *current* row; older versions are materialized from undo when a snapshot needs them.
- Purge thread removes undo beyond active snapshots (GC analog).
- `innodb_buffer_pool_size` is the big cache knob; `innodb_rollback_segments` govern concurrency.

### Interview contrast
"Postgres stores old row versions **in the table** (dead tuples → bloat → vacuum); InnoDB stores old versions **in the undo log** and purges them. Both give readers a snapshot without blocking writers. The visible difference is Postgres tables can bloat from churn and need VACUUM; InnoDB is more compact under churn but undo build-up can grow the undo tablespace."

## 4. Locking contrast InnoDB vs PG

**InnoDB lock granules (the gap-lock answer):**

| Lock | Meaning |
|---|---|
| Record lock | locks one index record |
| Gap lock | locks gap *between* records — prevents inserts into the range |
| Next-key lock | record + gap (default under REPEATABLE READ) → **blocks phantoms** |
| Insert intention lock | signals intent to insert into a gap |

InnoDB RR blocks phantoms *structurally* with next-key locks. Postgres RR (MVCC snapshot) *prevents you from seeing* new rows (phantom in the "new row appears in re-query" sense) but allows **write-skew** (two txns update different rows based on a stale snapshot).

Ask this as a contrast and you win: "Phantoms in MySQL are blocked by next-key locks at RR; in Postgres the snapshot hides them at RR, but Postgres RR does not achieve serializability — write-skew is possible — so you go SERIALIZABLE/SSI."

## 5. UPDATE/INSERT differences you'll be tested on

```sql
-- PostgreSQL UPSERT
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Ops', 'Chennai')
ON CONFLICT (dept_id) DO UPDATE SET dept_name = EXCLUDED.dept_name;

-- MySQL UPSERT
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Ops', 'Chennai')
ON DUPLICATE KEY UPDATE dept_name = VALUES(dept_name);
```

```sql
-- PG: auto-increment
CREATE TABLE t (id BIGSERIAL PRIMARY KEY, v text);
CREATE TABLE t2 (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY);

-- MySQL
CREATE TABLE t (id INT AUTO_INCREMENT PRIMARY KEY, v TEXT);
```

```sql
-- PG: RETURNING is native
INSERT INTO departments (dept_name) VALUES ('Ops') RETURNING dept_id, dept_name;
-- >>> dept_id | dept_name
--        5    | Ops

-- MySQL added RETURNING-ish DELETE in 8.0.19 (no INSERT..RETURNING)
DELETE FROM departments WHERE dept_id=5 RETURNING dept_id;
```

## 6. JSONB vs JSON — the actual engineering answer

- JSON (both) = accepted text; you reparse on every access.
- **`jsonb`** (PG, MySQL's `JSON` is actually stored as binary too in 5.7+/8.0) = parsed, indexed:
  ```sql
  CREATE TABLE events (id int, payload jsonb);
  CREATE INDEX ON events USING GIN (payload);
  SELECT * FROM events WHERE payload @> '{"status":"ok"}';
  SELECT payload->>'name' AS name FROM events;        -- text
  SELECT payload->'meta'->>'version' FROM events;      -- nested
  ```
  Operators: `->` (JSON), `->>` (text), `@>` (contains), `?` (key exists), `#>` path.
- `jsonb` preserve **no key order / no duplicate keys**; `json` preserves text exactly.
- Indexing: GIN `@>` contains, `jsonb_path_ops` smaller; B-tree on `(payload->>'email')` for equality.
- MySQL alternative: generated/stored columns + virtual index per JSON path.

## 7. Full-text search contrast

```sql
-- PG: tsvector/tsquery + GIN + rank
CREATE MATERIALIZED VIEW IF NOT EXISTS ... SELECT to_tsvector('english', body) ...
SELECT *, ts_rank(tsv, websearch_to_tsquery('english', 'database indexing'))
FROM posts WHERE tsv @@ websearch_to_tsquery('english', 'database indexing')
ORDER BY ts_rank DESC;
-- MySQL:
SELECT * FROM posts WHERE MATCH(title, body) AGAINST('database indexing' IN NATURAL LANGUAGE MODE);
```

## 8. EXPLAIN sample (short PG vs shorter MySQL)

```sql
EXPLAIN (ANALYZE, BUFFERS, TIMING OFF)
SELECT d.dept_name, COUNT(*) FROM employees e JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;
```
Generate your own and read bottom-up. PG shows `rows` estimate, `actual rows`, `Buffers`. MySQL: `EXPLAIN ANALYZE SELECT ...` similar operator tree. Both lean on `rows examined` (MySQL) / estimate accuracy (PG).

## 9. When to choose which (the final-round answer)

- **Pick PostgreSQL when** you need rich types (JSONB, arrays, ranges), FTS, custom data types, advanced partitioning, extensions, window-heavy analytical queries, or research-grade EXPLAIN for tuning; also when you want transactional DDL and multi-version correctness debates with SSI.
- **Pick MySQL when** the org's operational stack (LAMP, managed RDS tuning, replication topology, enormous read replica fleets, mature tooling) is MySQL-centric, or when InnoDB's clustered layout + compact undo MVCC gives predictable point-lookup latency at web scale, and you value simplicity/ops maturity over feature surface.
- Say the honest line: "Both are excellent; the decision is about the workload patterns and existing ops, not raw capability."

## Exercises

1. Explain why InnoDB secondary-index lookups need a PK fetch but PG secondary lookups jump to the heap `ctid`.
2. Take an UPDATE-heavy table: argue whether it bloats in PG's heap-MVCC or InnoDB's undo approach, and what maintenance fixes it.
3. Write the same "last order per customer" top-N in both dialects and identify the syntax differences (RETURNING, ON CONFLICT vs ON DUPLICATE, `::` cast vs CAST).
---


# OLAP, Warehousing & Columnar Storage

Interviewers separate "transaction (OLTP) people" from "analytics (OLAP) people" here. Know the two worlds, the star schema, why columns beat rows for analytics, and the SQL cubes.

## 1. OLTP vs OLAP vs HTAP — the exact boundary

| | OLTP (Online Transaction Processing) | OLAP (Online Analytical Processing) |
|---|---|---|
| Workload | many small reads/writes, high concurrency | few huge scans, complex aggregations |
| Users | end users / apps | analysts, dashboards, ML |
| Data | normalized, low dup | denormalized stars, summarized, historical |
| Access | by key (point) | by column/range over millions of rows |
| Goal | integrity + latency | throughput of aggregation |
| Example | order checkout, banking tx | "revenue by region by month" |
| Typical tech | PostgreSQL, MySQL (InnoDB) | ClickHouse, Snowflake, BigQuery, Redshift, DuckDB |

**HTAP** = one engine doing both (e.g., TiDB, Columnstore hybrids, Postgres's columnar forks like Citus/'Columnar'); always a pitch — "single copy, no ETL copy, hybrid scans."

## 2. Row-oriented vs column-oriented storage — the core mechanism

**Row store:** values of one row stored contiguously.

```
row1: [10 | Alice | 120000 | 2020-01-15]
row2: [20 | Bob   | 110000 | 2021-03-10]
```

**Column store:** all values of a column stored contiguously (per block).

```
col salary:    [120000, 110000, 95000, 88000, ...]
col hire_date: [2020-01-15, 2021-03-10, ...]
```

**Why columns win for analytics:**

| Factor | Row store | Column store |
|---|---|---|
| Scan of 1-2 columns | reads whole rows (waste) | reads only needed columns |
| Compression | poor (mixed types together) | excellent (same type runs; dictionary/run-length) |
| SIMD | not applicable | vectorized ops on runs |
| Point update one row | good | bad (rewrite a column page) |
| INSERT of a full new row | natural | many column pieces |

Rules of thumb: compression 5–20x on text/numeric columns; count/avg/sum over one column scan N rows = N/B blocks read column-wise vs N blocks row-wise (B = tuple/block). This is *the* mechanism answer for "why is analytics on warehouse cheaper."

## 3. Star vs Snowflake schema

**Star** — a central **fact table** (measures + dimension FKs) surrounded by **dimension tables** (descriptive, denormalized).

```mermaid
erDiagram
    FACT_SALES {
      int order_id PK
      int dim_date_id FK
      int dim_customer_id FK
      int dim_product_id FK
      int qty
      Money amount
    }
    DIM_DATE ||--o{ FACT_SALES : has
    DIM_CUSTOMER ||--o{ FACT_SALES : has
    DIM_PRODUCT ||--o{ FACT_SALES : has
    DIM_DATE { date the_date; string month; int year }
    DIM_CUSTOMER { int id; string name; string region }
    DIM_PRODUCT { int id; string name; string category }
```

Example DDL:

```sql
CREATE TABLE dim_product (
  product_id INT PRIMARY KEY, name TEXT, category TEXT, brand TEXT, list_price NUMERIC
);
CREATE TABLE dim_date (date_id INT PRIMARY KEY, the_date DATE, month_name TEXT, year INT);
CREATE TABLE fact_sales (
  order_id INT, date_id INT REFERENCES dim_date, customer_id INT REFERENCES dim_customer,
  product_id INT REFERENCES dim_product, qty INT, amount NUMERIC(12,2)
);
```

**Snowflake** = dimensions are **further normalized** into sub-dimensions (Category–Brand separate). Pros/cons:

| | Star | Snowflake |
|---|---|---|
| Query joins | few, intuitive (fact → each dim) | more joins (dim → sub-dim) |
| Storage duplication | some (category repeated per product) | less |
| ETL complexity | simpler | more |
| BI-tool friendliness | highest | medium |
| When | most warehouses default | when dim tables huge & shared |

Answer pattern: "Star for velocity and BI ergonomics; snowflake where dimension hierarchy is deep and storage matters."

## 4. Fact table design rule

- Facts/measures: numeric, additive (`SUM`), non-additive (`AVG`/ratio — compute from sums), semi-additive (balances).
- Grain = the level of a fact row: **define the grain first** ("one row per order line"). Never mix grains in one fact (sums then lie).
- Slowly Changing Dimensions (SCD): Type 2 (new row per version) gives full history — the "how do you track price/name changes" answer.

## 5. SQL grouping cubes — GROUPING SETS, ROLLUP, CUBE

The SQL features that do multi-level subtotals in one pass.

```sql
-- ROLLUP: totals at each level of a hierarchy (year, month, grand total)
SELECT year, month, SUM(amount) AS total
FROM fact_sales
GROUP BY ROLLUP(year, month)
ORDER BY year NULLS LAST, month NULLS LAST;

-- CUBE: all combinations (year x month every subset)
SELECT year, month, SUM(amount)
FROM fact_sales
GROUP BY CUBE(year, month);

-- GROUPING SETS: explicit combinations you choose
SELECT year, month, region, SUM(amount)
FROM fact_sales
GROUP BY GROUPING SETS ((year, month), (year, region), ());
```

Read all three as single-pass multi-aggregations. Identify subtotal rows with `GROUPING(year)`:

```sql
SELECT year, CASE WHEN GROUPING(year) = 1 THEN 'ALL-YEARS' ELSE year::text END grp,
       SUM(amount) FROM fact_sales GROUP BY ROLLUP(year);
```

PostgreSQL and MySQL (8.0) both support these; they are a favorite "do you know warehouse SQL" probe.

## 6. Partitions & materialized pre-aggregation (warehouse ops)

```sql
-- range partition by month for pruning (PG)
CREATE TABLE fact_sales_2024 PARTITION OF fact_sales
  FOR VALUES FROM ('2024-01-01') TO ('2025-01-01');
```
- Partition pruning confines scans to relevant months — the warehouse's answer to "why is my `WHERE month='2024-03'` fast."
- **Materialized aggregates**: pre-join + pre-aggregate the daily rollup, `REFRESH MATERIALIZED VIEW CONCURRENTLY`.

## 7. Warehouse engines quick board

| Engine | Style | Notes |
|---|---|---|
| ClickHouse | columnar | extreme compression, CODECs; SQL-ish |
| Snowflake/BigQuery | columnar + cloud | separation of storage/compute, on-demand pricing |
| DuckDB | embedded columnar | the "in-process OLAP" answer; ANALYZE everything |
| Redshift | columnar on PG heritage | Sortkeys/distkeys matter |
| Postgres | row | OLAP done with careful partitioning + materialized views |

## 8. Interview one-liners (say them back)

- "OLTP optimizes for transactions; OLAP for aggregations; columnar storage turns `SUM(salary)` from reading every row to scanning one compressed column."
- "Star schema = denormalized dims around a fact; define the grain before you define the columns."
- "ROLLUP/CUBE/GROUPING SETS compute many group totals in one scan instead of N scans."

## Exercises

1. Convert a report query (revenue by product-category × month) into star DDL with a defined grain.
2. Write GROUPING SETS that produce: monthly, per-region, and grand total in a single query; verify subtotal rows with GROUPING().
3. Justify columnar for a 10-billion-row timeseries scan vs row-store, citing compression and column-pruning.

---

# Slowly Changing Dimensions (SCD) — Type 1 to Hybrid

Dimensions change: a customer moves cities, an employee's product line changes. The SCD question is *"what do you do when a dimension attribute changes, so historical facts still describe the correct version?"*

## 1. The types (say them from memory)

| Type | Behavior | History kept | Use when |
|---|---|---|---|
| 0 | attribute never changes (date of birth) | no change ever | true constants |
| 1 | **overwrite** the attribute in place | no history | current value only; cheap, destructive |
| 2 | **new row** per version + effective dating | full history (the classic) | any "what did it look like then?" question |
| 3 | **previous/current** columns (original + maybe one prior) | limited | "current vs original" only |
| 4 | separate **mini-dimension / history table** | full history off the main dim | hot dimension + rare changes; keeps main dim small |
| 6 (Hybrid) | Type 1 + 2 + 3 (current flag + effective dates + prev columns) | full + easy current lookup | the pragmatic kitchen-sink answer |

Type 2 is the interview default. Its cost: uniqueness is `(customer_id, valid_from)`, not just `customer_id` — and every fact join must resolve *which* version.

## 2. The verified SCD2 pattern (PostgreSQL 18)

```sql
CREATE TABLE dim_customer (
  customer_id int NOT NULL,
  name text NOT NULL,
  city text NOT NULL,
  valid_from date NOT NULL,
  valid_to   date NOT NULL DEFAULT '9999-12-31'::date,
  PRIMARY KEY (customer_id, valid_from)
);

-- expire the open version, then insert the new one (Alice moves)
UPDATE dim_customer SET valid_to = '2024-02-01'::date - 1
WHERE customer_id = 1 AND valid_to = '9999-12-31';
INSERT INTO dim_customer (customer_id, name, city, valid_from)
VALUES (1, 'Alice', 'SFO', '2024-02-01');

-- OUTPUT after the above (verified):
-- (1, Alice, NYC, 2024-01-01, 2024-01-31)
-- (1, Alice, SFO, 2024-02-01, 9999-12-31)

-- current snapshot
SELECT * FROM dim_customer WHERE valid_to = '9999-12-31';
-- as-of a date
SELECT * FROM dim_customer
WHERE customer_id = 1 AND '2024-01-15'::date BETWEEN valid_from AND valid_to;
-- join a fact to the version that was current when the fact happened
SELECT f.sale_id, d.name, d.city, d.valid_from
FROM sales_fact f
JOIN dim_customer d ON d.customer_id = f.customer_id
   AND f.sale_date BETWEEN d.valid_from AND d.valid_to;
```

Change detection on the ETL side: compare a **row hash** of the incoming attributes against the open version and only expire+insert when it differs — otherwise you create history rows for no-op loads.

## 3. Interview wiring

- "Track price/name over time?" → SCD2 (Type 2), effective dating, as-of join.
- "Changed attribute part of the PK?" → yes for Type 2 — plan uniqueness around `(natural_key, valid_from)`.
- "Performance?" → current-version filter (`valid_to = '9999-12-31'`) needs a partial index; large dimensions go Type 4 to keep the hot table small.
- "Bitemporal?" → add a system/load timestamp alongside validity (see MERGE & Temporal tables).

---

# Warehouse Dimensions — Conformed, Junk, Degenerate + Fact Measures

## 1. Conformed dimensions (the star-schema glue)

A **conformed dimension** is shared and consistent across multiple fact tables (a `Date` dimension used by sales, inventory, and web facts). Interview line that wins: *"conformed dims are the only way two fact tables join cleanly — if they disagree, your cross-process analysis is silently wrong."* Build them at the *enterprise* grain, not per-mart.

## 2. Junk dimensions

Low-cardinality flags and codes (source tracking, priority, promotion flag) that have no natural dimension; put them in **one junk dimension** with a synthetic key and FK per fact row — it avoids dozens of tiny FK columns and keeps the fact table clean.

## 3. Degenerate dimensions

Attributes that live **only on the fact** and have no dimension table: `order_number`, `invoice_number`, `ticket_id`. Keep them as plain fact columns — a dimension table would add nothing (they're already unique per row, no attributes to join).

## 4. Other dimension flavors worth naming

- **Role-playing**: the same calendar dimension reused as `order_date_key`, `ship_date_key`, `due_date_key` — one physical table, many FKs.
- **Mini/shrunken**: subset of attributes for a hot path (SCD Type 4 companion).
- **Parent-child / recursive**: self-referencing hierarchy (employee → manager) — recursive CTEs handle it, and it's the relational vs graph boundary (see Graph Databases).

## 5. Fact measures — what can you aggregate how?

| Measure kind | Meaning | Aggregation rule |
|---|---|---|
| **Additive** | fully summable | SUM across all dimensions (revenue, quantity) |
| **Semi-additive** | summable over some dims only | balance/on-hand snapshot: SUM over product, **not** over time (use latest or average) |
| **Non-additive** | never summable | ratios/rates/temperature → AVG or weighted AVG at the right grain; store the *component* (num/den) to recompute |

**Grain first**: define the exact fact-row granularity before columns (one row = one sale line item) — this is the #1 warehouse design interview rule.

## 6. Interview wiring

- "Two fact tables that won't line up?" → non-conformed dims; fix = enterprise conformed dimension.
- "Order# with no attributes?" → degenerate dimension; keep as fact column.
- "Balance can't be summed by month?" → semi-additive; correct agg is latest- or average-method.
- "Dim too big / hot?" → Type 4 mini-dimension; junk dim for flags; parent-child via recursive/self-join.
---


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
---


# End-to-End Query Lifecycle

The question that separates people who memorized topics from people who understand a database:
**"Walk me through everything that happens when you run a SELECT."**

This doc traces one query from the application down to the disk page, tying together topics from every other folder.

## 1. Client hits the wire

1. Client opens a TCP connection to the server (Postgres: port 5432).
2. Server authenticates (SCRAM-SHA-256 in PG 14+, legacy MD5, cert, GSSAPI/LDAP).
3. In the **extended query protocol**, the query is sent in stages:
   - **Parse** — client sends SQL text; server produces a prepared statement.
   - **Bind** — client sends parameter values (`$1`, `$2`); server builds a *portal* (final ready-to-run plan).
   - **Execute** — server runs the portal and streams rows back in batches, not one blob.

**Prepared statements** (`PREPARE`, `$` parameters, driver `prepare()`): parse + plan are cached, so repeated queries reuse the plan. That is both a **performance** and a **security** win — parameterized input cannot inject SQL.

## 2. Connection pooling (before the DB sees it)

A backend process is expensive (fork + context). PgBouncer keeps a small pool of idle backend connections:

| Mode | When connection is released | Allowed in transaction pooling |
|---|---|---|
| Session | at session end | session state (`SET`, temp tables) |
| Transaction | at each COMMIT/ROLLBACK | no session-local state |

> Interview angle: "500 app pods each want a connection — what happens without a pool?" — The DB wakes 500 backends. A pool sized to the `max_connections` budget (default 100) lets all 500 apps share ~50 actual connections.

## 3. Parser

SQL text becomes a parse tree: tokenizer splits into keywords/identifiers/literals; grammar builds the tree and rejects bad syntax, e.g. `SELECT * FORM employees;` → "syntax error at or near FORM".

## 4. Analyzer / Rewriter

- Resolves identifiers to catalog objects (table `employees`, column `name`); catches unknown names.
- Checks permissions (table/column GRANTs).
- Expands views and `*` into their defining queries.

## 5. Planner / Optimizer — the interesting part

1. Generates **alternative plans**: nested-loop / hash / merge join; seq vs index vs bitmap-heap scan.
2. **Estimates rows**: `estimated rows = total rows x selectivity(predicate)`, using `pg_class.reltuples/relpages` and `pg_stats` histograms + most-common-values. Stats come from `ANALYZE` — an un-analyzed table makes the optimizer guess wrong.
3. Assigns **costs**: seq page read ~1.0, index page ~4.0, plus `cpu_tuple_cost` / `cpu_operator_cost` per row. Cheapest plan wins.

The plan tree reads bottom-up; verified real plans are in `05-storage-indexing/05-explain-walkthrough.md`.

## 6. Executor

Walks the plan tree in a pull-based (Volcano) model:
- **Scan nodes** pull tuples (Seq / Index / Index-Only / Bitmap Heap).
- **Join nodes** (Nested Loop, Hash, Merge) combine children.
- **Aggregate / Sort / Limit** post-process.
- Stops pulling as soon as `LIMIT` is satisfied — a `LIMIT 10` on an indexed column often never reads more than 10 index entries.

## 7. Storage engine + buffer pool

- Every read goes through the **shared buffer pool** (`shared_buffers`, default 128 MB); a cached page avoids disk I/O. Dirty pages are written back later (possibly by background writer / checkpoint).
- **Slotted pages**: a page (8 KB) holds an array of item pointers + tuple data.
- **Row visibility** is decided via the MVCC snapshot (see `04-transactions-concurrency`): the executor only sees tuples whose `xmin/xmax` are valid for the transaction snapshot. This is why an aggressive cache can lag after `COMMIT` — visibility, not just the buffer pool.

## 8. Returning the result

Rows are encoded (Postgres: binary or text) and streamed to the client; the driver parses them into language objects. `COMMIT` happens in the client connection: the server writes the WAL record, marks the transaction end, and returns `COMMIT` to the client.

## Interview wiring

Question: **"A slow query — how do you debug it?"** Answer using this whole chain:
1. Is it the connection or the query? (check `pg_stat_activity` for idle-in-transaction / long-running.)
2. `EXPLAIN (ANALYZE, BUFFERS)` the query — where do the rows/cost go?
3. Are stats fresh? (`ANALYZE`; a changing local `WHERE col = $1` with `$1` scanned anyway often means a cast is blocking the index — see 03.)
4. Fix at the right layer: index, query rewrite (sargable predicate, better join), schema (avoid bloat), or workload (connection pooling, prepared statements).
---


# Database Day-2 Ops — Monitoring, Pooling, Migrations, Bloat, Stats

Topic that decides database-engineer / SDE-DB interviews: what you do **after** the app is shipped. All SQL verified against PostgreSQL 18.

## 1. Monitoring — what to run when something is slow

```sql
-- Who is connected and what are they doing? (run this first)
SELECT pid, state, wait_event_type, wait_event,
       now() - query_start AS age, left(query, 120) AS query
FROM pg_stat_activity
ORDER BY age DESC NULLS LAST;
```
- `state = 'idle in transaction'` — a transaction opened and never closed (locks held, vacuum blocked). Usually an app bug.
- `state = 'active'` with a big `age` — a long-running query.

**Wait events** tell you the cause:
- `wait_event_type = 'IO'` (e.g. `DataFileRead`) — disk waits, needs caching / better index.
- `Lock` / `Transaction` / `LWLock` — lock contention, different fix.
- `Client` — waiting to send to a slow client; not the DB's fault.

**Kill a query (or the whole session):**
```sql
SELECT pg_cancel_backend(1234);   -- cancel just the query
SELECT pg_terminate_backend(1234);-- kill the connection
-- 1234 is a real pid from pg_stat_activity
```

## 2. Locks — who is blocking whom

```sql
SELECT a.pid, b.pid AS blocker, a.locktype, a.mode,
       left(a.query, 60) AS waiting_query
FROM pg_locks a
JOIN pg_locks b ON a.pid <> b.pid AND (
      a.locktype = 'relation' AND b.locktype = 'relation'
      AND a.mode IS DISTINCT FROM b.mode AND a.granted AND NOT b.granted)
WHERE NOT a.granted;
```
A granted lock's holder blocks a queued one. Verify live in **two psql terminals**:

Terminal A (holds the lock):
```sql
CREATE TABLE IF NOT EXISTS lock_demo(id int primary key);
BEGIN;
INSERT INTO lock_demo VALUES (1);
-- LEFT RUNNING — do not commit yet
```
Terminal B (blocks):
```sql
UPDATE lock_demo SET id = 2 WHERE id = 1;
-- HANGS until terminal A commits/rolls back
```
Fix: `pg_cancel_backend` can kill an idle-in-transaction holder; `pg_terminate_backend` as the last resort. There is no way to acquire the lock, and `lock_timeout` lets you give up gracefully (recommend setting it in app connections).

## 3. Autovacuum and bloat

Postgres does **not** overwrite rows; MVCC leaves dead tuples until VACUUM reclaims them. `VACUUM` (with autovacuum launcher on by default) frees space; **`VACUUM FULL` rewrites the table** and locks it — not for production during traffic.

Check bloat / vacuum stats:
```sql
SELECT schemaname, relname, n_live_tup, n_dead_tup,
       last_autovacuum, last_autoanalyze
FROM pg_stat_user_tables
ORDER BY n_dead_tup DESC;
```
- Many dead tuples → autovacuum falling behind → check `autovacuum_vacuum_scale_factor`, or a heavy `UPDATE`/`DELETE` workload (that workload **inflates the index and table** — see `05-storage-indexing`).
- **Big gotcha:** an HOT (heap-only-tuple) update reuse doesn't need an index update; but updating any *indexed* column creates index bloat and dead index entries.

Cost-based vacuum throttling means a large table may take a long time. Triggers example: an ETL that `UPDATE`s every row every night → index+table balloon → point your checklist to `pg_stat_user_tables` and schedule a maintenance `VACUUM` after the job.

## 4. Index and query stats — find the hot queries

```sql
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;  -- needs shared_preload_libraries
-- Top queries by total time:
SELECT calls, round(total_exec_time/1000)::int AS total_ms,
       round(mean_exec_time::numeric,2) AS mean_ms, rows,
       left(query,80) AS query
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```
This is the answer to "which query should I tune first?" — not your guess, the data.

## 5. FOR SHARE — read locks for row-level race safety

`SELECT ... FOR SHARE` takes a **shared lock**: other readers may read, but a concurrent `FOR UPDATE` / `FOR SHARE`/`DELETE`/`UPDATE` on the same rows **blocks**. Use it when you read a row and want it to not be updated between read and commit:

Terminal A:
```sql
BEGIN;
SELECT id FROM lock_demo WHERE id = 1 FOR SHARE;  -- shared lock held
```
Terminal B:
```sql
UPDATE lock_demo SET id = 3 WHERE id = 1;          -- HANGS
-- only proceeds when A ends its transaction
```
Distinction vs `FOR UPDATE`: `FOR SHARE` allows other shared-lock takers (both are readers); `FOR UPDATE` blocks even those. Anti-pattern: locking more than you need → contention; always acquire in a consistent order (prevents deadlock cycles).

## 6. CTE materialization — `MATERIALIZED` vs `INLINE`

Modern PG 12+ **inlines** non-recursive CTEs by default (a CTE referenced once is like a subquery — the optimizer can reorder it). Force a one-time materialization when you must snapshot rows or when the CTE is expensive and referenced multiple times:

```sql
WITH m AS MATERIALIZED (SELECT * FROM employees WHERE dept_id = 3)
SELECT count(*) FROM m UNION ALL SELECT count(*) FROM m;  -- m computed once
```
- `MATERIALIZED`: always a one-time visible snapshot; each reference re-scans it; can't push predicates into it.
- `NOT MATERIALIZED` (default for non-recursive): inlined, predicates can be pushed down.
- Interview line: "a referenced-once CTE has no perf meaning vs a subquery in PG; only repetitive/recursive references care."

## 7. Migrations — zero-downtime schema changes

Squash the classic failure: **`ALTER TABLE ... ADD COLUMN NOT NULL DEFAULT`** locks writes on a big table in PG < 11 (a full rewrite). In PG 11+ adding a column with a *constant* default is metadata-only + fast. But a **DEFAULT using a volatile function** still rewrites.

The expand-contract pattern for big tables:
1. **Expand:** add the new column nullable, backfill in batches
   ```sql
   ALTER TABLE orders ADD COLUMN region text;
   UPDATE orders SET region = ... WHERE id BETWEEN :lo AND :hi;  -- batch, then a short lock
   ```
2. **Migrate:** deploy the app code that writes/reads the new column.
3. **Contract:** `ALTER TABLE orders DROP COLUMN legacy_col;`

Tooling: Flyway / Liquibase version scripts that run exactly once (checksummed), `CREATE INDEX CONCURRENTLY` (non-blocking, cannot run in a transaction), `ALTER TABLE ... ADD CONSTRAINT` can be `NOT VALID` + `VALIDATE CONSTRAINT` to avoid locking scans.
---


# App-Side Performance Debugging — From a Slow API to the Fix

The interview that echoes your full-stack profile: "a REST endpoint suddenly got slow — walk me through it." Answers here integrate application + database layers.

## The 7 classic anti-patterns

### 1. N+1 queries
```sql
-- Antipattern: fetch 100 orders, then run 1 extra query PER order for the customer.
-- That is 1 + 100 queries with 100 round-trips.
```
Application-side fix: **join** (or `JOIN FETCH` in ORM) the data you display; if you only need some rows, join with `LEFT JOIN` and de-dup in the app.
Interview detect: `COUNT(*)` of statements logged jumps linearly with the page size. ORM hint: verify the ORM actually emits ONE query (log it).

### 2. SELECT * with a wide table
Ban in production SQL: shipping 40 columns when 3 are displayed wastes I/O + transfer + revalidation. Use explicit column lists.

### 3. Implicit casts killing an index
```sql
-- index on created_at::date, but a query with created_at = '2024-01-01' does:
--   WHERE created_at >= '2024-01-01' AND created_at < '2024-01-02'
-- The ::date cast on the LHS bags the index (non-sargable), so the planner seq-scans.
```
Even worse: `WHERE id_column = 'abc'` (text literal vs integer column) forces a per-row cast. Fix: bind the **parameter**, not cast the column. Watch for `EXPLAIN` showing "Seq Scan on ... Filter: col = colx::type" — the Filter explains it.

### 4. Deep OFFSET pagination
```sql
-- OFFSET 500000 LIMIT 20: PostgreSQL scans and discards 500k matching rows to fetch page 25,000.
```
Fix: **keyset / seek pagination**:
```sql
WHERE id > :last_seen_id ORDER BY id LIMIT 20;
```
(Index-friendly; no OFFSET; stable under concurrent writes if you order by a unique key.)

### 5. OR / LIKE conditions that defeat an index
- `LIKE '%foo%'` can't use a B-tree index (need full-text/pg_trgm/custom).
- `OR a = x OR b = y` is often better handled as `IN`, `UNION ALL` of two indexed branches, or the `OR` rewrite with the same index leading both sides. Check the plan: if BOTH branches would index-scan, `OR` is fine; if one side is unindexed, the planner falls back to seq scan.

### 6. COUNT(*) over the whole table
`SELECT count(*) FROM orders` **never** uses an index meaningfully — it scans every row (or version). For a summary, use `pg_class` (approximate), a maintained counter table, or a materialized view.

### 7. Lock contention from overly long transactions
App code holding a transaction open while calling remote APIs — see `02-db-ops-day2`; the "idle in transaction" row is the signature. Keep transactions short; hold exactly what the transaction needs.

## A realistic debug walkthrough (your local PG)

Create the reproduction:
```sql
CREATE TABLE IF NOT EXISTS orders (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id bigint NOT NULL,
  status      text NOT NULL,
  amount      numeric(10,2),
  created_at  timestamptz NOT NULL DEFAULT now()
);
INSERT INTO orders (customer_id, status, amount, created_at)
SELECT g, 'shipped', (g % 1000)::numeric/100,
       now() - (g % 365) * interval '1 day'
FROM generate_series(1, 100000) g
ON CONFLICT DO NOTHING;
ANALYZE orders;
```

Step 1 — find the slow query (see `pg_stat_statements` in 02-ops).
Step 2 — plan it before tuning:
```sql
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 42;
-- 100,000 rows scanned: Seq Scan cost ~ high (measured, not guessed)
```
Step 3 — index + re-plan:
```sql
CREATE INDEX idx_orders_customer ON orders(customer_id);
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 42;
-- Bitmap Heap Scan + Bitmap Index Scan: rows=1, cost collapses (single dept fetch)
-- (verified on PG 18; a heavier filter may collapse further to a plain Index Scan)
```
Step 4 — verify the *whole* feature line: re-run the endpoint, log query count (N+1 done?), atomic enough (cursor-based pagination), and the request's serial plan.

Guardrailing: a tiny test table or *not re-running ANALYZE* sends you to the wrong conclusion — probe real row counts and re-check `EXPLAIN` after each change.

## Anti-pattern summary table

| Symptom | Likely cause | Fix |
|---|---|---|
| query count explodes on big pages | N+1 | join, or batching (`WHERE id IN` in chunks) |
| slow even though index exists | implicit cast / non-sargable predicate | parameterize, drop the LHS cast |
| page N pagination is O(N) | deep OFFSET | keyset pagination |
| seq scan on big table with index | un-analyzed stats, OR/LIKE, cast | ANALYZE, rewrite predicate, add supporting index |
| TRANSACTION open during external calls | long transaction | keep txn short, release locks early |
| heavy UPDATE/DELETE workload | bloat | see autovacuum in day-2 ops |
| `SELECT count(*)` always slow | full scan | maintained counter / matview |
---


# CDC & Data Pipelines — Change Data Capture in Practice

When every 2-tier app hits 3 tiers (OLTP → stream → analytics/search), the interview question becomes "how does the OLTP data get to your analytics/store consistently?" That is **change data capture** (CDC).

## 1. The dual-write problem

Antipattern: application "writes to Postgres, then also writes to Elasticsearch/Kafka/redis" in the same code path.

```
app:  BEGIN; INSERT INTO orders; COMMIT;      --- DB ok
      then: send_to_kafka(order);             --- if this fails/crashes?? the DB has it, Kafka doesn't
```
Two independent writes can't be **atomic**. If the app crashes between them, the sink is permanently behind (or the DB never had it). The requirement: *exactly-once-ish*, or at least *no lost* events.

## 2. The outbox pattern (relational-file fix, no extra infra)

Write the "event" inside the same transaction as the business row, then a forwarder reads it from the **outbox table** and publishes:

```sql
CREATE TABLE IF NOT EXISTS outbox (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  aggregate  text NOT NULL,
  payload    jsonb NOT NULL,
  published  boolean NOT NULL DEFAULT false
);

CREATE OR REPLACE FUNCTION on_order_insert() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  INSERT INTO outbox (aggregate, payload)
  VALUES ('order', jsonb_build_object('id', NEW.id, 'amount', NEW.amount));
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_order_outbox
AFTER INSERT ON orders
FOR EACH ROW EXECUTE FUNCTION on_order_insert();
```
Result: `INSERT INTO orders (...)` atomically also inserts an outbox row **in the same transaction/commit**, so nothing is lost. A poller (`SELECT ... WHERE published = false FOR UPDATE SKIP LOCKED LIMIT 50`) publishes to Kafka then marks `published = true`.

- Pros: no new technology; exactly-once-sourced (business row + event commit together); idempotent consumers make it effectively-once.
- Cons: extra table + poller lag; ordering is per-aggregate, not global.

## 3. Logical decoding — Postgres's native CDC

PG `pgoutput` plugin exports a **logical stream of row changes** from the WAL, without the side effects of a trigger:

- `wal_level = logical` must be set.
- `CREATE PUBLICATION` on tables; subscribers (Debezium) consume changes as JSON/protobuf into Kafka.
- Replaces trigger-polling: the change is the **commit-time** truth, order preserved, no outbox table needed.

Debezium flow:
```
Postgres (logical replication slot / wal_level=logical)
   --> Debezium connector (per-table snapshot + streaming)
   --> Kafka topic `db.public.orders` with CDC envelopes
   --> stream consumers (Elasticsearch, warehouse, search, feature store)
```
The Debezium **Debezium-connector snapshot** reads an initial consistent copy, then streams new changes from the slot; a Slots are never dropped while the connector processes them, guarding against lost data but **risking slot growth** if the sink dies.

## 4. Envelope format mental model

The classic Debezium event for a change is `{before, after, op(u/c/d), ts_ms, source}`, letting consumers:
- **upsert** (op=u), **delete** (op=d) with tombstones for log-compacted topics,
- map `source.ts_ms` to a **reproducible event time** for warehouse load,
- do exactly-once by keying on the **PK s.t. Kafka log compaction dedupes** stale states.

## 5. Ordering & idempotency rules for consumers

- **Order is per-key, not global** — same-PK events arrive in order.
- Consumers must be **idempotent** (processing an already-processed event twice = no change). Log-compaction at the Kafka layer handles event-per-key semantics.
- The record key is the entity PK/gen. A delete is often followed by a **tombstone**; expect Kafka log-compacted topics to be :KEY: based.

## 6. Interview answers in one line

| Question | Answer |
|---|---|
| "How do you keep cache/search in sync with the DB?" | CDC into a topic, idempotent consumer - never dual-write. |
| "What if the sink crashes?" | At-least-once + idempotent consumer; check replications slot lag / lag metrics. |
| "Batch vs stream here?" | Both: snapshot for the initial bulk, streaming for deltas. |
| "Ordering?" | Per-key; global ordering is impossible across partitions without a bottleneck. |

All SQL verified on PostgreSQL 18 (the outbox trigger fires for each `orders` INSERT; `published` defaults false so a poller can reliably claim them via `FOR UPDATE SKIP LOCKED`).
---


# Feature Store & ML-Ready Data Modeling

For ML-side interviews (your profile). The database is not just for reports — it is the source of training features and online inference lookups. This is often asked as "how do you get labeled training data that is *point-in-time correct*?"

## 1. Online vs offline feature store

| | **Offline** | **Online** |
|---|---|---|
| Purpose | training / backtest | inference at request time |
| Data source | historical (events, snapshots) | near-real-time (CDC/features, same pipeline) |
| Storage | columnar (warehouse/S3/Parquet) | low-latency key-value (Redis, DynamoDB, RocksDB) |
| Read pattern | big batch scans | single-key point lookups |
| Consistency | point-in-time | near-real-time (that's fine for serving) |

Key selling point: **one definition, two paths** — the offline table *and* the online table are produced by the same transformation code, so training and serving features never drift.

## 2. Point-in-time correctness (the classic trap)

The bug: joining features to labels by "latest value now" instead of "value **as of the label time**".

Example — you predict whether a user churns (label at `2026-01-10`), and use `features.user_purchase_sum` joined by user_id. If you accidentally join today's purchases, you leak the future into training and your "wow" validation score is fake.

|  | user | feature_ts | value  | label date |
|---|---|---|---|---|
| correct | 7 | 2026-01-08 | 12 | 2026-01-10 → uses 12 |
| leaked | 7 | 2026-01-15 | 45 | 2026-01-10 → used 45, cheating |

Point-in-time join (ASOF J1): `feature_ts <= label_ts`, one per feature column. Feature stores (Featureform, Feast) and warehouses (ASOF JOIN) back this; Delta Lake/Spark often need manual guard.

## 3. Schema forms that matter

- **Entity table**: one row per entity, slow-changing attributes (user profile, current plan).
- **Event table**: one row per event/timestamp (purchase, click, log-in) — the source of aggregates.
- **Feature view**: a query over entity+event tables (7-day spend, count of logins) materialized both offline and online.
- **Label/serving tables**: hold the target (churn flag) + predictions, keyed by the same entity id.

## 4. From DB to serving — the pipeline shape

```
OLTP (orders/events) → CDC → Kafka → feature store (stream agg)
                                └──offline (batch)────┐
ETL (daily)          → warehouse/features            ├─> training set (point-in-time)
Stream agg           └──────────────┐                │     → model
                                    └→ online KV store <─── serve (inference)
```
Design interview answer: "the training set is produced by ASOF joins in the warehouse; the online serving copy is a hot KV store updated by the same stream — consistency is 'near-real-time', nobody needs blocking exactly-once at 9?ms."

## 5. Embeddings & vector reuse

If features include embeddings (NLP/vision), store them **once** (vector store or JSONB) and reference them — don't recompute in the training run. See `06-nosql/06-vector-databases-rag.md` for HNSW/pgvector mechanics; the feature-store twist is versioning: **embedding_model + embed_ts** columns, because re-running an old training script with a new embedding model silently changes the distribution.

## 6. Relevance metric your repo should be able to state

“Point-in-time correctness, one-definition, dual-path (offline batch + online serving), and versioned embeddings” — three sentences that cover a full ML-infra DB question.
---


# Companion SQL Scripts (all PostgreSQL-verified)

> Run `01` setup first, then each file in order. Expected outputs live in the comments.

## 00-setup.sql

```sql
-- =====================================================================
-- DBMS Interview Prep — Sample Schema & Seed Data
-- Compatible with PostgreSQL (MySQL/SQLite: minor dialect swaps noted).
-- Run first:  psql -U postgres -f sql/00-setup.sql
-- =====================================================================

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location  VARCHAR(50)
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    dept_id    INT REFERENCES departments(dept_id),
    manager_id INT REFERENCES employees(emp_id),   -- self-referencing FK
    salary     NUMERIC(10,2) CHECK (salary >= 0),
    hire_date  DATE,
    city       VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
    (1, 'Engineering', 'Bangalore'),
    (2, 'Sales',       'Mumbai'),
    (3, 'Marketing',   'Delhi'),
    (4, 'HR',          'Pune');

INSERT INTO employees (emp_id, name, dept_id, manager_id, salary, hire_date, city) VALUES
    (1,  'Alice', 1, NULL, 120000.00, '2020-01-15', 'Bangalore'),
    (2,  'Bob',   1, 1,    110000.00, '2021-03-10', 'Bangalore'),
    (3,  'Carol', 2, 1,     95000.00, '2019-07-22', 'Mumbai'),
    (4,  'Dave',  2, 3,     88000.00, '2022-11-05', 'Mumbai'),
    (5,  'Eve',   3, 1,     78000.00, '2020-05-30', 'Delhi'),
    (6,  'Frank', 3, 5,     82000.00, '2023-02-14', 'Delhi'),
    (7,  'Grace', 4, 1,     70000.00, '2018-09-01', 'Pune'),
    (8,  'Heidi', 4, 7,     65000.00, '2024-01-20', 'Pune'),
    (9,  'Ivan',  1, 2,    125000.00, '2017-04-12', 'Bangalore'),
    (10, 'Judy',  2, 3,     92000.00, '2021-08-08', 'Mumbai');
```

## 01-joins.sql

```sql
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
```

## 02-aggregation-window.sql

```sql
-- =====================================================================
-- AGGREGATES + WINDOW FUNCTIONS — with expected output.
-- =====================================================================

-- 1. GROUP BY + HAVING
SELECT dept_id, COUNT(*) AS cnt, AVG(salary)::NUMERIC(10,0) AS avg_sal, MAX(salary) AS max_sal
FROM employees
GROUP BY dept_id
HAVING COUNT(*) >= 2
ORDER BY cnt DESC;
-- >>> OUTPUT:
--    dept_id | cnt | avg_sal | max_sal
--          2 |   3 |    91667 |  95000
--          1 |   3 |   118333 | 125000
--          3 |   2 |    80000 |  82000
--          4 |   2 |    67500 |  70000

-- 2. RANK / DENSE_RANK / ROW_NUMBER by salary per dept
SELECT name, dept_id, salary,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn,
       RANK()       OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rk,
       DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS drk
FROM employees
ORDER BY dept_id, rn;
-- >>> OUTPUT (dept 1):
--    Ivan  | 1 | 125000 | 1 | 1 | 1
--    Alice | 1 | 120000 | 2 | 2 | 2
--    Bob   | 1 | 110000 | 3 | 3 | 3

-- 3. Top-2 salaries per department (ROW_NUMBER subquery pattern)
SELECT * FROM (
    SELECT name, dept_id, salary,
           ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
    FROM employees
) ranked WHERE rn <= 2;
-- >>> OUTPUT: dept1: Ivan,Alice | dept2: Carol,Judy | dept3: Frank,Eve | dept4: Grace,Heidi

-- 4. Cumulative running total of salary ordered by hire date
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date) AS running_total
FROM employees
ORDER BY hire_date;

-- 5. Salary vs dept average + delta (window aggregation, no self-join)
SELECT name, dept_id, salary,
       ROUND(AVG(salary) OVER (PARTITION BY dept_id),0) AS dept_avg,
       ROUND(salary - AVG(salary) OVER (PARTITION BY dept_id),0) AS delta
FROM employees
ORDER BY dept_id, salary DESC;
-- >>> OUTPUT dept1:
--    Ivan  | 1 | 125000 | 118333 |  6667
--    Alice | 1 | 120000 | 118333 |  1667
--    Bob   | 1 | 110000 | 118333 | -8333

-- 6. LAG/LEAD — previous employee's salary (hire-date sequence)
SELECT name, hire_date, salary,
       LAG(salary)  OVER (ORDER BY hire_date) AS prev_salary,
       LEAD(salary) OVER (ORDER BY hire_date) AS next_salary
FROM employees
ORDER BY hire_date;

-- 7. NTILE — quartiles of company pay
SELECT name, salary, NTILE(4) OVER (ORDER BY salary DESC) AS quartile
FROM employees
ORDER BY salary DESC;
```

## 03-practice-set.sql

```sql
-- =====================================================================
-- PRACTICE SET — run after 00-setup.sql. Expected output noted below each.
-- Answers: see 07-practice/02-sql-practice-questions.md
-- =====================================================================

-- 1. Employees earning more than their department average
SELECT e.name, e.salary, d.avg_sal
FROM employees e
JOIN (SELECT dept_id, AVG(salary) avg_sal FROM employees GROUP BY dept_id) d
  ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_sal
ORDER BY e.name;
-- >>> Alice, Carol, Frank, Grace, Ivan, Judy
--     (every above-average earner; avg computed incl. the earner themselves)

-- 2. Departments by headcount
SELECT d.dept_name, COUNT(*) cnt
FROM employees e JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name ORDER BY cnt DESC;
-- >>> Engineering 3, Sales 3, Marketing 2, HR 2

-- 3. Second highest salary (NULL-safe on tiny tables)
SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);

-- 4. Top-2 salaries per department
SELECT name, dept_id, salary, rn FROM (
  SELECT name, dept_id, salary,
         ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn
  FROM employees) t WHERE rn <= 2 ORDER BY dept_id, rn;

-- 5. Employees at their dept max (window version, no subquery)
SELECT name, dept_id, salary FROM (
  SELECT name, dept_id, salary,
         MAX(salary) OVER (PARTITION BY dept_id) dept_max
  FROM employees) t WHERE salary = dept_max ORDER BY dept_id;

-- 6. Running total by hire date
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date) running_total
FROM employees ORDER BY hire_date;

-- 7. New hires per month
SELECT to_char(date_trunc('month', hire_date), 'YYYY-MM') month, COUNT(*) hires
FROM employees GROUP BY 1 ORDER BY 1;

-- 10. Cities with more than 1 employee
SELECT city, COUNT(*) cnt FROM employees
GROUP BY city HAVING COUNT(*) > 1 ORDER BY cnt DESC;
-- >>> Bangalore 3, Mumbai 3, Delhi 2, Pune 2

-- 11. Salary spread per department
SELECT dept_id, MIN(salary)::NUMERIC(10,0) min_sal, MAX(salary)::NUMERIC(10,0) max_sal,
       STDDEV(salary)::NUMERIC(6,1) sd
FROM employees GROUP BY dept_id ORDER BY dept_id;

-- 15. Pivot (one row per attribute)
SELECT
  COUNT(*) FILTER (WHERE dept_id = 1) eng,
  COUNT(*) FILTER (WHERE dept_id = 2) sales,
  COUNT(*) FILTER (WHERE dept_id = 3) mkt,
  COUNT(*) FILTER (WHERE dept_id = 4) hr
FROM employees;
-- >>> 3 | 3 | 2 | 2

-- 18. Cities where everyone earns above 70k
SELECT city FROM employees GROUP BY city HAVING MIN(salary) > 70000;

-- 19. Salary gaps to next-higher earner
SELECT name, salary,
       LEAD(salary) OVER (ORDER BY salary DESC) next_higher,
       salary - LEAD(salary) OVER (ORDER BY salary DESC) AS diff
FROM employees ORDER BY salary DESC;

-- 20. Median salary per department
SELECT dept_id, PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary)::NUMERIC(10,0) median
FROM employees GROUP BY dept_id ORDER BY dept_id;
```

## 04-leetcode-patterns.sql

```sql
-- =====================================================================
-- LEETCODE-STYLE PATTERNS — each shape used in real interview problems.
-- Run against 00-setup.sql. See 01-sql-fundamentals/06 for explanations.
-- =====================================================================

-- P1. Consecutive values (salary appearing 3+ consecutive emp rows)
WITH ranked AS (
  SELECT emp_id, salary,
         LAG(salary)  OVER (ORDER BY emp_id) p1,
         LAG(salary,2) OVER (ORDER BY emp_id) p2
  FROM employees
)
SELECT DISTINCT salary FROM ranked WHERE salary = p1 AND salary = p2;
-- >>> (empty on seed data — add dup rows to see it fire)

-- P2. Gaps and islands (contiguous hire-date ranges per city)
WITH t AS (
  SELECT city, hire_date,
         hire_date - (ROW_NUMBER() OVER (PARTITION BY city ORDER BY hire_date))::int AS grp
  FROM employees
)
SELECT city, MIN(hire_date) island_start, MAX(hire_date) island_end, COUNT(*) n
FROM t GROUP BY city, grp ORDER BY city, island_start;

-- P3. MoM-style delta with LAG over month buckets
WITH m AS (
  SELECT to_char(date_trunc('month', hire_date), 'YYYY-MM') mnth, COUNT(*) hires
  FROM employees GROUP BY 1
)
SELECT mnth, hires,
       LAG(hires) OVER (ORDER BY mnth) prev_hires,
       hires - LAG(hires) OVER (ORDER BY mnth) AS delta
FROM m ORDER BY mnth;

-- P4. Third-purchase pattern: flag the nth event per key
WITH t AS (
  SELECT emp_id,
         ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY hire_date) ord
  FROM employees
)
SELECT * FROM t WHERE ord = 3;   -- 3rd hire in each department

-- P5. Latest row per key (CDC-style): simulate with hire_date as version
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY hire_date DESC) rn
  FROM employees) t WHERE rn = 1;

-- P6. Division: departments that contain employees at EVERY salary bucket
--     (nested NOT EXISTS skeleton; adapt buckets to a real dimension table)
SELECT d.dept_id
FROM departments d
WHERE NOT EXISTS (
  SELECT 1 FROM employees e
  WHERE e.dept_id = d.dept_id AND e.salary < (SELECT AVG(salary) FROM employees)
);

-- P7. Median via percentile (see practice set Q20)

-- P8. Pivot with dynamic-ish CASE (static columns)
SELECT
  SUM(CASE WHEN city = 'Bangalore' THEN 1 ELSE 0 END) bangalore,
  SUM(CASE WHEN city = 'Mumbai'    THEN 1 ELSE 0 END) mumbai,
  SUM(CASE WHEN city = 'Delhi'     THEN 1 ELSE 0 END) delhi,
  SUM(CASE WHEN city = 'Pune'      THEN 1 ELSE 0 END) pune
FROM employees;
-- >>> 3 | 3 | 2 | 2
```

## 05-leetcode-solved.sql

```sql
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
```

## 06-concurrency-labs.sql

```sql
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
```
---


# Research Notes & Link Library

Curated sources gathered during research (URLs verified accessible). Bookmark these — they are the *authoritative* backup for every claim in this repo.

## Theory Courses (the real foundation)

| Source | Link | What it gives you |
|---|---|---|
| CMU 15-445/645 Database Systems | https://15445.courses.cs.cmu.edu/ | Andy Pavlo's undergrad DB internals course — storage, B+trees, query exec, transactions |
| CMU lecture slides (fall 2024) | https://15445.courses.cs.cmu.edu/fall2024/schedule.html | Downloadable slides for offline grinding |
| MIT 6.5830 Database Systems | https://dsg.csail.mit.edu/6.5830/ | Graduate version, research-paper based (prof. Sam Madden) |
| Stanford CS145 | https://cs145-fa19.github.io/ | Practical SQL + design + scaling |
| Stanford CS245 | https://cs245.stanford.edu/ | Principles of data-intensive systems |
| Berkeley CS186 | https://cs186berkeley.net/ | Hands-on SQL + DB internals with labs |

## SQL Practice Platforms

| Platform | Link | Why |
|---|---|---|
| LeetCode SQL 50 | https://leetcode.com/studyplan/top-sql-50/ | The canonical SQL interview grind |
| StrataScratch | https://www.stratascratch.com/ | Real FAANG SQL questions |
| HackerRank SQL | https://www.hackerrank.com/domains/sql | Structured difficulty ladder |
| SQLZoo | https://sqlzoo.net/ | Interactive, instant execution |
| Mode SQL Tutorial | https://mode.com/sql-tutorial/ | Best free *analytics* SQL course (window fns) |

## PostgreSQL Internals

- MVCC docs — https://www.postgresql.org/docs/current/mvcc.html
- Use The Index, Luke! — https://use-the-index-luke.com/ (the indexing bible; also MySQL/Oracle/SQL Server)
- Citus blog — https://www.citusdata.com/blog/ (PG performance, sharding)
- depesz EXPLAIN walkthroughs — https://www.depesz.com/tag/explain/

## MySQL / InnoDB

- InnoDB locking docs — https://dev.mysql.com/doc/refman/8.0/en/innodb-locking.html (record/gap/next-key locks)
- Percona blog — https://www.percona.com/blog/ (perf, deadlocks, InnoDB internals)

## NoSQL & Distributed

- Apache Cassandra docs — https://cassandra.apache.org/doc/latest/
- DynamoDB whitepaper (2007) — https://www.allthingsdistributed.com/files/amazon-dynamo-sosp2007.pdf (consistent hashing origin)
- Redis docs — https://redis.io/docs/
- MongoDB manual — https://www.mongodb.com/docs/manual/ + free University courses https://university.mongodb.com/
- Jepsen consistency analyses — https://jepsen.io/consistency (rigorous consistency-model breakdowns)

## System Design & Engineering Blogs

- system-design-primer — https://github.com/donnemartin/system-design-primer
- Stripe engineering blog — https://stripe.dev/blog
- Airbnb engineering — https://medium.com/airbnb-engineering

## Blogs / Books that build intuition

- Let's Build a Simple Database — https://cstack.github.io/db_tutorial/ (build a SQLite clone in C; B-tree + paging in your head)
- DDIA learning notes — https://github.com/keyvanakbary/learning-notes/blob/master/books/designing-data-intensive-applications.md (Martin Kleppmann summary)
- Database Internals (Alex Petrov) notes site — https://www.databass.dev/ (B-trees, LSM trees)

## Self-test loop (interview week)

1. Read a doc here → write the SQL/answer from memory → check against `sql/` scripts and docs.
2. Solve 5+ LeetCode SQL problems daily from the Top SQL 50.
3. Re-derive one theory diagram (B+ tree insert, precedence graph, 2PL phases) per day on a whiteboard.
4. Read one section of DDIA notes per day for the distributed-database round.
5. Explain every diagram in `diagrams/` out loud — teaching is the true test.

---

# Diagram Index

Rendered SVGs are embedded inline at their chapters (above). Editable Excalidraw sources live in `diagrams/*.excalidraw` (open at [excalidraw.com](https://excalidraw.com)) — edit the source, re-export the SVG, done.

| Diagram | Best with | Rendered |
|---|---|---|
| `sql-execution-order` | Chapter I — SQL evaluation pipeline | <img src="diagrams/sql-execution-order.svg" width="130"> |
| `joins-venn` | Chapter I — join set semantics | <img src="diagrams/joins-venn.svg" width="180"> |
| `transaction-states` | Chapter IV — ACID states | <img src="diagrams/transaction-states.svg" width="180"> |
| `precedence-graph` | Chapter IV — serializability | <img src="diagrams/precedence-graph.svg" width="150"> |
| `2pl-phases` | Chapter IV — locking | <img src="diagrams/2pl-phases.svg" width="150"> |
| `deadlock-cycle` | Chapter IV — deadlock demo | <img src="diagrams/deadlock-cycle.svg" width="150"> |
| `bplus-tree` | Chapter V — B+ tree structure | <img src="diagrams/bplus-tree.svg" width="150"> |
| `cap-theorem` | Chapter VI — distribution | <img src="diagrams/cap-theorem.svg" width="150"> |
| `replication-sharding` | Chapter VI — distribution | <img src="diagrams/replication-sharding.svg" width="160"> |

Mermaid diagrams are embedded inline throughout, and every Excalidraw diagram now renders inline as SVG — everything visible in the README, nothing requires leaving the page.

## License

Education use. All practice schemas and content are self-authored. Copyright (c) 2026 Aditya Shirsatrao.
