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