# Distributed Databases — Sharding, Replication, 2PC, Sagas

System-design-half-the-interview. Map each concept to when it's the answer.

## 1. Scaling options in one row

| Tool | Fixes | Cost |
|---|---|---|
| Indexes | slow reads | write overhead |
| Read replicas | read saturation | replication lag, failover logic |
| Caching (Redis) | hot reads | stale data, invalidation |
| Vertical (bigger box) | everything, briefly | ceiling + $ |
| **Sharding** | write/ data growth | cross-shard queries, rebalancing |
| Partitioning (PG `pg_partman`) | archive/range pruning | no cross-node benefit |

## 2. Sharding (horizontal partitioning / partitioning key)

```mermaid
flowchart LR
    Router["router / proxy"] --> S1["shard 1 (users 0-9999)"]
    Router --> S2["shard 2 (users 10000-19999)"]
    Router --> S3["shard 3 (users 20000+)"]
```

**The critical interview mantra: choose the shard key so your hottest queries are single-shard.**

- Range vs hash vs (geo/directory) sharding: hash → even spread, range → locality.
- Typical keys: `user_id`, `tenant_id`, `customer_id`.
- Cross-shard operations: joins, `COUNT`, transactions across shards = expensive — **denormalize + duplicate** what you can ("fan-out and merge" for aggregations).
- **Rebalancing** (add shard → move data): naive rehash reshuffles everything; **consistent hashing** moves only ~1/N keys (the Dynamo trick).

## 3. Consistent hashing in 30 seconds

Clock ring of hashes. Node owns keys from previous node to itself.
- Add/remove node: only keys between that node and its successor move.
- **Virtual nodes** spread load evenly when nodes differ in capacity.
- Used by Cassandra, DynamoDB, consistent hashing is a must-know for "how would I scale cache across many Redis nodes."

## 4. Replication topologies

| Topology | Writes | Reads | Failure |
|---|---|---|---|
| Single-primary (leader/follower) | leader only | followers (async) | failover, maybe lose tail |
| Multi-leader | any | any (conflict!) | conflict resolution (LWW, CRDT) |
| Leaderless (quorum) | N nodes | R nodes | eventual via repairs |

**Conflict handling:** last-write-wins (default), version vectors, CRDTs (commutative mergeable). Saying "LWW can lose updates" shows depth.

## 5. Distributed transactions

### 2-Phase Commit (2PC)
```
Coordinator -> participants:  PREPARE (vote)
    all PREPARE ok  -> COMMIT           any ABORT -> ROLLBACK
```
- Problems: **coordinator is a single point of failure**, blocking ("blocking protocol"), slow. In practice databases wrap 2PC in a **transaction manager** and drive it with the transaction log (X/Open XA).
- PostgreSQL native **2PC**: `PREPARE TRANSACTION 'xid'` / `COMMIT PREPARED`.

### Saga pattern (the modern answer)
Compose a logical txn as a sequence of **local ACID transactions + compensating steps**:
```
order.create -> payment.debit -> inventory.reserve
on failure on step3:  compensate step2, step1
```
- No global lock, always available, eventually consistent. The standard for microservices.

### Outbox pattern (edges interviewers glance at)
Write domain event + business row in the **same local transaction** → a poller publishes → guarantees at-least-once delivery. Mention it for payment/messaging design.

## 6. Pick-the-answer table

| Requirement | Answer |
|---|---|
| Global serializable txn across shards | 2PC (XA) or Spanner-style (TrueTime) |
| Microservices money movement across services | Saga + outbox (not 2PC) |
| Web-scale single-key reads/writes | shard the hot key; quorum on KV |
| Join across sharded tables | design against it: denormalize/duplicate/window-fan-out |

## 7. Interview one-liners

- "Shard key should make >90% of requests single-shard; otherwise you've moved the problem elsewhere."
- "Consistent hashing rebalances ~1/N of keys per node change, not all."
- "2PC solves atomicity but wears two costs: blocking and a coordinator SPOF — Sagas trade atomicity for availability by compensating."

## Exercises

1. Design a shard key + replication for a chat app (single-shard per chat? per user?) and justify conflict handling.
2. Walk a 4-service order flow as a Saga (order → payment → inventory → shipping), naming compensations.
3. Derive why washing "global COUNT(*) on sharded table" needs fan-out + merge and state its cost.