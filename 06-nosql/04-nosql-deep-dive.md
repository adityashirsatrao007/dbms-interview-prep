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