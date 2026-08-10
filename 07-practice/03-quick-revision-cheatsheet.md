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