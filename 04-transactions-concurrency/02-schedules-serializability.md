# Schedules & Serializability — The Core Theory

The most-asked DBMS theory topic: **serializability**. Nail the precedence graph and you're set.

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