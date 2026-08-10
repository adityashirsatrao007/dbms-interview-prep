# CAP Theorem & Consistency Models (BASE, linearizability)

The most-misquoted theorem in interviews. Core precision wins you the round.

## 1. The theorem (probably not what you think)

**CAP:** In a distributed system, when a **network partition** occurs, you must choose between **C (consistency)** and **A (availability)** — you cannot have both during the partition; **P (partition tolerance)** is not optional in real distributed systems.

```mermaid
flowchart TD
    CAP{{"Pick two — but P is not optional"}}
    C["Consistency<br/>linearizable reads"] --- CAP
    A["Availability<br/>every request answered"] --- CAP
    P["Partition tolerance<br/>continue working across splits"] --- CAP
```

Three points to say precisely:
1. CAP speaks about **during a partition**, not the happy path.
2. **P** is a given (networks fail): you effectively choose **CP or AP** in practice.
3. It's about the *trade-off when the network breaks*, not "pick any two all the time."

Handy knowledge: CAP was proven (Brewer's conjecture → Gilbert & Lynch proof). Modern discussions ("CAP is a lie, use PACELC") are bonus points:

**PACELC:** *if* Partition → choose A or C; **ELSE** → choose L (latency) or C (consistency). SQL Server, DynamoDB, Cassandra configurations all reference this framing.

## 2. Consistency definitions (order matters) — the ladder

| Model | Meaning |
|---|---|
| **Linearizable** (strongest) | operations appear to happen in a single global order, consistent with real time; "as if one shared machine" |
| **Sequential** | single order exists but commits may lag (weaker than real-time) |
| **Causal** | causally related events ordered; concurrent events arbitrary |
| **Eventual** | if updates stop, replicas converge (can read stale meanwhile) |
| **Read-your-writes** | you always see what you wrote (many systems guarantee) |

- **Majority quorum** (Cassandra `QUORUM`, Dynamo `R + W > N`) is the mechanical enabler; linearizability additionally needs the read repair/commit quorum to reconverge fast enough.
- **Staleness bound:** DynamoDB-style "eventually consistent reads" may return stale data for ~1s; the configurable read-consistency level buys linearizable point reads at a latency price.

## 3. BASE — explain with the right nuance

- **B**asically **A**vailable **S**oft-state **E**ventually consistent.
- Not a formal acronym to be memorized — a colloquial contrast with ACID describing relaxed consistency systems (Dynamo lineage).
- Soft state = may be read-write inconsistent for a window; eventual consistency = convergence when writes stop.

**ACID vs BASE (interview-answer format):**
- ACID: strong isolation, immediate consistency, strict integrity; normalized transactional core.
- BASE: availability-first, relaxed consistency, tolerable staleness; analytics, caching, social, ingest.

## 4. Replication consistency mechanics

| Strategy | Description | Trade-off |
|---|---|---|
| **Synchronous (strong)** | commit only when quorum acked | higher write latency, blocks on slow replicas |
| **Asynchronous** | commit immediately, replicate later | fast writes, potential data loss on failover |
| **Quorum R + W > N** | read/write both read/write from R/W nodes | tune consistency vs availability |
| **Read repairs / anti-entropy** | converge background | eventual consistency drift |

**Failover scenario to walk in interviews:** async replication primary fails → new primary lacks the last few writes → clients see data loss → requires picking a consistency level per operation (e.g., `QUORUM` for critical writes, `ONE` for dashboards).

## 5. Does relational ≠ CP? Not necessarily

PostgreSQL (single node) is ACID **but** it's one node; distributed SQL (CockroachDB: CP with Raft, PostgreSQL-compatible; Google Spanner: strong + global consistency) shows relational can be CP. The mapping is:

- **CP:** HBase, MongoDB (default), etcd, CockroachDB, Spanner, ZooKeeper.
- **AP:** Cassandra (tunable), DynamoDB (tunable), CouchDB, Riak.

Tunable systems (Cassandra/Dynamo) let you dial quorum per request — "CP per query" — that's the thing to say.

## 6. Interview Q&A

**Q: Can you have consistency and availability during a partition?** No — by definition the two parties can't agree on a value and respond instantly; that's the theorem.

**Q: Is eventual consistency basically "none"?** No — defined by convergence (quiescence → all replicas equal); used knowingly for specific reads.

**Q: What's the difference between "sequential" and "linearizable"?** Linearizable = real-time order respected (if op A finishes before op B starts, order is preserved); sequential allows the system to commit states that lag behind real time as long as *some* total order exists. Linearizability also composes.

## Exercises

1. Explain PACELC and when Cassandra defaults (`LOCAL_QUORUM`) lean C vs A.
2. Walk the async-replication failover scenario and state which consistency levels avoid the data-loss window.
3. For a chat app: map each feature (message send, read receipts, online status) to its needed consistency model.