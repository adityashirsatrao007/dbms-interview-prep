<p align="center">
  <img src="https://img.shields.io/badge/DBMS-Interview%20Prep-blue?style=for-the-badge" alt="DBMS Interview Prep"/>
  <img src="https://img.shields.io/badge/SQL%20Verified-PostgreSQL-orange?style=for-the-badge" alt="Verified against PostgreSQL"/>
  <img src="https://img.shields.io/badge/topics-40%2B-green?style=for-the-badge" alt="40+ topics"/>
</p>

# Database Management Systems — Complete Interview Prep

From **bare-metal storage to distributed SQL** — a research-backed, diagram-rich, code-verified course covering *every* DBMS interview topic. Built so you don't get filtered on the database round.

> Every SQL script in `sql/` was executed against PostgreSQL and the expected output is embedded in the comments. Theory docs carry Excalidraw + Mermaid diagrams. Sources in `references/` are the authoritative extensions (CMU, MIT, Berkeley, official docs).

## Course map

```mermaid
flowchart LR
    A["01 · SQL Fundamentals"] --> B["02 · Relational Model"]
    B --> C["03 · Database Design"]
    C --> D["04 · Transactions and Concurrency"]
    D --> E["05 · Storage, Indexing and Query Optimization"]
    E --> F["06 · NoSQL and Distributed"]
    F --> G["07 · Practice and Revision"]
    G --> H["08 · Engine-Specific"]
    G --> I["09 · OLAP and Warehousing"]
    G --> J["10 · Database Security"]
    H --> K["11 · Architecture, Ops and Pipelines"]
    I --> K
    J --> K
    A -.- S["sql/ runnable and verified scripts"]
```

## Table of contents

### 01 · SQL Fundamentals — from basics to LeetCode patterns
| File | Covers |
|---|---|
| [01-sql-basics.md](01-sql-fundamentals/01-sql-basics.md) | command categories, evaluation order, WHERE, grouping, aggregates |
| [02-sql-joins.md](01-sql-fundamentals/02-sql-joins.md) | full join set semantics, anti-join, self join, join-vs-subquery |
| [03-subqueries-cte-setops.md](01-sql-fundamentals/03-subqueries-cte-setops.md) | correlated vs non-correlated, EXISTS, recursive CTEs, set ops |
| [04-window-functions.md](01-sql-fundamentals/04-window-functions.md) | RANK/DENSE_RANK/ROW_NUMBER, frames, LAG/LEAD, top-N pattern |
| [05-ddl-dml-views-indexes.md](01-sql-fundamentals/05-ddl-dml-views-indexes.md) | DDL/DML/DCL/TCL, constraints, views, materialized views |
| [06-advanced-sql-interview-patterns.md](01-sql-fundamentals/06-advanced-sql-interview-patterns.md) | the 12 LeetCode shapes (nth value, gaps-islands, division, pivot…) |
| [07-sql-edge-cases-and-traps.md](01-sql-fundamentals/07-sql-edge-cases-and-traps.md) | NULL three-valued logic, NOT IN trap, BETWEEN off-by-ones, engine quirks |
| [08-postgres-advanced-sql.md](01-sql-fundamentals/08-postgres-advanced-sql.md) | LATERAL, string_agg/array_agg, JSONB operators + GIN, full-text search |
| [09-procedures-triggers-plpgsql.md](01-sql-fundamentals/09-procedures-triggers-plpgsql.md) | stored functions/procedures, PL/pgSQL anatomy, triggers, NEW/OLD, security-definer |

### 02 · Relational Model
| File | Covers |
|---|---|
| [01-relations-keys-integrity.md](02-relational-model/01-relations-keys-integrity.md) | relation properties, super/candidate/PK/FK, entity vs referential integrity |
| [02-relational-algebra-calculus.md](02-relational-model/02-relational-algebra-calculus.md) | σ π ρ ⋈ ÷, query trees, safe TRC/DRC, anti-join algebra |

### 03 · Database Design
| File | Covers |
|---|---|
| [01-functional-dependencies.md](03-database-design/01-functional-dependencies.md) | Armstrong axioms, closure X⁺, candidate-key algorithm, canonical cover |
| [02-normalization.md](03-database-design/02-normalization.md) | 1NF→BCNF with the exact step-by-step + anomalies |
| [03-decomposition.md](03-database-design/03-decomposition.md) | lossless-join, dependency preservation, 3NF synthesis vs BCNF |
| [04-er-modeling-schema-design.md](03-database-design/04-er-modeling-schema-design.md) | ER mapping rules, junction tables, schema DDL + anti-patterns |
| [05-design-interview-cases.md](03-database-design/05-design-interview-cases.md) | Uber-like rides, WhatsApp chats, e-commerce inventory — full DDL walkthroughs |

### 04 · Transactions & Concurrency
| File | Covers |
|---|---|
| [01-acid-transactions.md](04-transactions-concurrency/01-acid-transactions.md) | ACID + what breaks each, states, anomalies |
| [02-schedules-serializability.md](04-transactions-concurrency/02-schedules-serializability.md) | schedules, conflicts, precedence graph, conflict vs view serializability |
| [03-concurrency-control.md](04-transactions-concurrency/03-concurrency-control.md) | lock matrix, 2PL & variants, wait-die/wound-wait, timestamp ordering, MVCC/SSI |
| [04-isolation-levels.md](04-transactions-concurrency/04-isolation-levels.md) | full anomaly matrix, engine defaults, FOR UPDATE, write-skew |
| [05-recovery-wal-aries.md](04-transactions-concurrency/05-recovery-wal-aries.md) | WAL, steal/no-force, REDO/UNDO, ARIES + CLRs, checkpoints |

### 05 · Storage, Indexing & Query Optimization
| File | Covers |
|---|---|
| [01-storage-structures.md](05-storage-indexing/01-storage-structures.md) | heap/sorted/hash/clustered files, slotted pages, buffer pool, RAID |
| [02-indexing-deep-dive.md](05-storage-indexing/02-indexing-deep-dive.md) | clustered vs non-clustered, covering indexes, when indexes get ignored, GIN/GiST/BRIN |
| [03-btree-bplus-lsm.md](05-storage-indexing/03-btree-bplus-lsm.md) | B-tree vs B+ vs LSM, split/merge, cost per query shape |
| [04-hashing-query-processing.md](05-storage-indexing/04-hashing-query-processing.md) | hashing, cost model, NLJ/SMJ/Hash joins **with cost formulas**, EXPLAIN |
| [05-explain-walkthrough.md](05-storage-indexing/05-explain-walkthrough.md) | **real** EXPLAIN plans read bottom-up — seq vs index scan, join/agg nodes |

### 06 · NoSQL & Distributed
| File | Covers |
|---|---|
| [01-nosql-overview-types.md](06-nosql/01-nosql-overview-types.md) | KV/Document/Column/Graph, when to choose each |
| [02-cap-consistency.md](06-nosql/02-cap-consistency.md) | CAP, PACELC, consistency ladder, BASE, quorums |
| [03-distributed-sharding-replication.md](06-nosql/03-distributed-sharding-replication.md) | shard-key choice, consistent hashing, 2PC vs Saga vs Outbox |
| [04-nosql-deep-dive.md](06-nosql/04-nosql-deep-dive.md) | MongoDB, Redis, Cassandra, DynamoDB — the decisive facts |
| [05-replication-ha-postgres.md](06-nosql/05-replication-ha-postgres.md) | streaming vs logical replication, Patroni/repmgr, failover, MySQL binlog |
| [06-vector-databases-rag.md](06-nosql/06-vector-databases-rag.md) | embeddings, ANN (HNSW/IVF), pgvector, RAG pipeline design |

### 07 · Practice & Revision
| File | Covers |
|---|---|
| [01-top-interview-questions.md](07-practice/01-top-interview-questions.md) | 39-question master Q&A bank by frequency |
| [02-sql-practice-questions.md](07-practice/02-sql-practice-questions.md) | 20 SQL drills with answers + expected output |
| [03-quick-revision-cheatsheet.md](07-practice/03-quick-revision-cheatsheet.md) | the whole course on ~2 pages |
| [04-rapid-fire-one-liners.md](07-practice/04-rapid-fire-one-liners.md) | 100 ten-second answers — grind the morning of |
| [05-leetcode-sql-solved-bank.md](07-practice/05-leetcode-sql-solved-bank.md) | **14 named LeetCode problems** — statement, sample input, verified output |
| [06-mock-interview-round.md](07-practice/06-mock-interview-round.md) | timed 45-min DB round — query + Q&A + model answers + scoring rubric |

### 08 · Engine-Specific
| File | Covers |
|---|---|
| [01-postgres-vs-mysql.md](08-engine-specific/01-postgres-vs-mysql.md) | MVCC mechanism contrast (tuples vs undo), InnoDB gap/next-key locks, JSONB vs JSON, indexes, UPSERT/RETURNING, when-to-pick |

### 09 · OLAP & Warehousing
| File | Covers |
|---|---|
| [01-olap-oltp-column-store.md](09-olap-warehousing/01-olap-oltp-column-store.md) | OLTP vs OLAP vs HTAP, row vs columnar storage (compression/SIMD), star vs snowflake + facts/grain, ROLLUP/CUBE/GROUPING SETS, warehouses board |

### 10 · Database Security
| File | Covers |
|---|---|
| [01-roles-sqlinjection-backup.md](10-database-security/01-roles-sqlinjection-backup.md) | roles/privileges, RLS policies, column grants, **SQL injection exploit + parameterization defense**, TDE/pgcrypto, pg_dump + PITR, backup/RPO/RTO |

### 11 · Database Architecture, Ops & Pipelines (research gaps filled)
| File | Covers |
|---|---|
| [01-end-to-end-query-lifecycle.md](11-database-architecture/01-end-to-end-query-lifecycle.md) | trace one SELECT: client → pooling → parser → analyzer → planner → executor → buffer pool → MVCC → result; prepared statements |
| [02-db-ops-day2.md](11-database-architecture/02-db-ops-day2.md) | `pg_stat_activity`/`pg_locks`/wait-events, killing queries, lock lab, autovacuum & bloat, `pg_stat_statements`, **FOR SHARE**, CTE materialization, zero-downtime migrations |
| [03-app-side-performance-debugging.md](11-database-architecture/03-app-side-performance-debugging.md) | N+1, SELECT *, **implicit casts killing indexes**, deep OFFSET, OR/LIKE, COUNT(*); the 7 anti-patterns with fixes + a verified debug walkthrough |
| [04-cdc-data-pipelines.md](11-database-architecture/04-cdc-data-pipelines.md) | dual-write problem, **outbox pattern (verified trigger)**, logical decoding + Debezium → Kafka, envelopes, ordering/idempotency |
| [05-feature-store-ml.md](11-database-architecture/05-feature-store-ml.md) | online vs offline stores, **point-in-time correctness**, entity/event/feature views, versioned embeddings |

### sql/ — runnable & verified scripts (PostgreSQL)
| File | Contents |
|---|---|
| [00-setup.sql](sql/00-setup.sql) | sample schema + seed data (10 employees, 4 depts) |
| [01-joins.sql](sql/01-joins.sql) | every join + anti-join + the classic LEFT-JOIN bug |
| [02-aggregation-window.sql](sql/02-aggregation-window.sql) | RANK patterns, running totals, LAG/LEAD, NTILE |
| [03-practice-set.sql](sql/03-practice-set.sql) | all 20 drills, executable |
| [04-leetcode-patterns.sql](sql/04-leetcode-patterns.sql) | the 12 patterns, executable |
| [05-leetcode-solved.sql](sql/05-leetcode-solved.sql) | the 14 solved LeetCode problems, PostgreSQL-verified |
| [06-concurrency-labs.sql](sql/06-concurrency-labs.sql) | **live two-session labs**: read committed, repeatable read, lost update, FOR UPDATE, deadlock, SSI write-skew |

Run it all:

```bash
psql -U postgres -f sql/00-setup.sql
psql -U postgres -f sql/01-joins.sql
psql -U postgres -f sql/02-aggregation-window.sql
psql -U postgres -f sql/03-practice-set.sql
psql -U postgres -f sql/04-leetcode-patterns.sql
psql -U postgres -f sql/05-leetcode-solved.sql
# concurrency labs need TWO terminals — open sql/06-concurrency-labs.sql and follow
```

## Diagrams

Editable **Excalidraw** diagrams (open in [excalidraw.com](https://excalidraw.com) or VS Code) live in [`diagrams/`](diagrams/):

| Diagram | File | Topic |
|---|---|---|
| SQL execution order | [sql-execution-order.excalidraw](diagrams/sql-execution-order.excalidraw) | evaluation pipeline |
| B+ tree | [bplus-tree.excalidraw](diagrams/bplus-tree.excalidraw) | internal vs leaf + sibling chain |
| Transaction states | [transaction-states.excalidraw](diagrams/transaction-states.excalidraw) | state machine |
| 2PL phases | [2pl-phases.excalidraw](diagrams/2pl-phases.excalidraw) | growing/shrinking |
| Deadlock cycle | [deadlock-cycle.excalidraw](diagrams/deadlock-cycle.excalidraw) | circular wait |
| Precedence graph | [precedence-graph.excalidraw](diagrams/precedence-graph.excalidraw) | serializability |
| Join set semantics | [joins-venn.excalidraw](diagrams/joins-venn.excalidraw) | INNER/LEFT/FULL/ANTI |
| CAP triangle | [cap-theorem.excalidraw](diagrams/cap-theorem.excalidraw) | distribution trade-offs |
| Replication | [replication-sharding.excalidraw](diagrams/replication-sharding.excalidraw) | primary + replicas |

**Mermaid diagrams** are embedded inline in the docs and render natively on GitHub (see `02-indexing-deep-dive.md`, `03-btree-bplus-lsm.md`, `02-cap-consistency.md`, `03-distributed-sharding-replication.md`).

## Research & references

📚 [references/01-research-notes.md](references/01-research-notes.md) — curated, URL-verified sources: CMU 15-445, MIT 6.5830, Berkeley CS186, LeetCode SQL 50, StrataScratch, PG/MySQL official docs, DynamoDB paper, Jepsen, DDIA notes, and more.

## How to study (7-day plan)

| Day | Focus | Deliverable |
|---|---|---|
| 1 | 01-SQL entire folder | run `sql/01` + `04`, top-N & gaps-islands solved from memory |
| 2 | 02 + 03 design | normalize a denormalized example by hand; write DDL for e-commerce |
| 3 | 04 transactions | go live: run `sql/06-concurrency-labs.sql` in two psql sessions — anomalies, FOR UPDATE, deadlock, SSI |
| 4 | 05 storage & indexing | EXPLAIN every `sql/` query (`05-explain-walkthrough`); compute join cost by hand |
| 5 | 06 NoSQL + distributed | pick systems for 3 use cases; PACELC pitch; read replication-HA + vector/RAG docs |
| 6 | 07 practice | 01 master bank out loud + 04 rapid-fire ×2; grind 05 solved bank + **06 mock round** |
| 7 | mock day | 5 LeetCode SQL + teach the diagrams to a rubber duck; run **11 architecture** — trace a query end-to-end, debug a slow query, plan a CDC pipeline |

> Concurrency is best learned live: open two psql sessions, run the anomaly scripts, and watch locks/aborts happen. Theory + terminal = confident answers.

## License

Education use. All practice schemas and content are self-authored.