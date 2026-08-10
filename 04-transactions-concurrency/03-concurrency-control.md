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