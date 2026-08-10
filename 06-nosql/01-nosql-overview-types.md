# NoSQL Overview — types, motivations, when to choose

NoSQL ≠ "no SQL". It's "Not Only SQL" — a family of models that trade relational guarantees for scale, flexibility, or special access patterns.

## 1. Why NoSQL exists (the honest answer)

1. **Scale-out:** relational scale needs sharding which is painful to manage; NoSQL was built distributed-first (pragmatic consistency).
2. **Schema flexibility:** JSON docs absorb changing shapes without migrations.
3. **Specialized workloads:** graphs (recommendations), caches (sub-ms keys), timeseries, full-text.
4. **Cheaper horizontal scaling** on commodity hardware at web scale (the "scalability > strict SQL" era).

Quotes that win interviews: "Relational = strong integrity + ad-hoc querying. NoSQL = distributed friendliness + simpler ops; the trade-offs are always consistency and integration."

## 2. The five categories

| Type | Example | Model | Sweet spot |
|---|---|---|---|
| **Key-Value** | Redis, DynamoDB, Memcached | `map[key] → value` | caching, sessions, cart, counters |
| **Document** | MongoDB, Couchbase | JSON/BSON docs, nested | flexible schemas, product catalogs, profiles |
| **Column-family** | Cassandra, HBase, Bigtable | rows partitioned by key, column families | write-heavy ingest, time-series, wide tables |
| **Graph** | Neo4j, Amazon Neptune | nodes + edges, traversals | social, fraud, recommendations |
| **Search/vector** | Elasticsearch, Qdrant, Pinecone | inverted / vector indexes | full-text, RAG (vector embeddings) |

## 3. Decision checklist (design-interview gold)

```
Strict ACID + arbitrary joins?            → PostgreSQL / relational
Web-scale writes, hold the analytics?     → Cassandra (column)
Flexible evolving JSON + queries?         → MongoDB (document)
Sub-ms cache / leaderboard / counters?    → Redis (KV)
Entity-relationship traversal (friend-of-friend)? → Neo4j (graph)
Full-text / semantic search?              → Elasticsearch / vector DB
```

## 4. Document vs relational — the 20-second pitch

- Relational: normalized tables, joins at query time, strong constraints (FK, types, transactions).
- Document: interface objects stored as one JSON unit, no joins (denormalize by embedding), schema-lazy.
- **"Embed vs reference" rule:** embed if always read together & 1:1/1:few and bounded; reference if 1:many grows, shared entities, or cross-collection queries needed. (There is literally a whole MongoDB manual chapter on this — cite it.)

## 5. Column-family explained (the confusing one)

Cassandra model = `(partition key, clustering columns) → rows of column/values`.

- Partition key decides **where data sits** (consistent hashing over ring) — the *sharding decision* is baked into the data model (vs relational where you add sharding later).
- Columns within a partition are ordered by clustering key → time-series reads (per-sensor, per-user-ordered-by-time) are trivially efficient.
- Writes are append-only (LSM memtable→SST) → massive write throughput.

## 6. Common misjudgments candidates make

- "MongoDB is a cache" — no, it's durable with journaling; Redis is the cache.
- "NoSQL has no transactions" — MongoDB has multi-document ACID since 4.0; Cassandra has lightweight conditional writes, not full ACID.
- "NoSQL never supports SQL" — Cassandra CQL, CockroachDB/Yugabyte, DocumentDB all speak SQL-ish.

## 7. Q&A

**Q: When would you absolutely NOT use NoSQL?** Any workload needing serializable multi-object integrity (ledgers, compliance), heavy ad-hoc analytic joins (star schemas), or where a stable governed schema matters.

**Q: Is a relational DB "slow"?** No — the org chooses NoSQL for scale/schema flexibility/input velocity, not because relational can't perform; operational experience with tuning matters.

## Exercises

1. Pick a system (e.g., Instagram feed) — design it with document, column, and key-value models; argue which fits.
2. Defend when you'd embed vs reference in MongoDB for orders/customers.