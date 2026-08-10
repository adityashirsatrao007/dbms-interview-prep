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