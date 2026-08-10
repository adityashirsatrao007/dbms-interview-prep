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