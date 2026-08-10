# Transactions & ACID — The Foundation

Every concurrency-control question ultimately hangs off ACID. Know the four properties coldly and what breaks them.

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