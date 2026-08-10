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