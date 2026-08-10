# B-Trees, B+ Trees, LSM Trees

The tree that changed databases. Nail: why B+ over B, why high fan-out, and how it compares to LSM for write-heavy systems.

## 1. B-tree vs B+ tree — the canonical differences

| Property | B-tree | B+ tree |
|---|---|---|
| Value location | keys+values in every node | values ONLY in leaves |
| Internal nodes | carry data too | keys only (routing) |
| Leaf chain | no | **linked list of leaves** |
| Range scan cost | re-trace to parent per step | sequential leaf walk |
| Fan-out / height | lower (values consume space) | more keys per internal node => shorter tree |

**The one-line win:** B+ tree = all data in leaves + sorted leaf chain → range scans run O(log n + k) with no parent chasing, and the higher fan-out means fewer disk pages per lookup. That's why virtually every relational index is a B+ tree.

## 2. Anatomy

```mermaid
flowchart TB
    Root["root: [10, 20]"] --> N1["[1-9 ...]"]
    Root --> N2["[11-19 ...]"]
    Root --> N3["[21-29 ...]"]
    N1 --> L1["leaf 1-9 (data)"]
    N2 --> L2["leaf 11-19 (data)"]
    N3 --> L3["leaf 21-29 (data)"]
    L1 -.next.-> L2
    L2 -.next.-> L3
```

- **Order d** = max children per node. Height ≈ log_d(N). For N=1e9 rows with d=500 → height ≈ 4 → a point lookup touches ~4 pages.
- All leaves sit at the same depth → perfectly balanced → guaranteed O(log n) search.

## 3. Operations with invariants

- **Search:** root → down to leaf. Range query: find lower bound, walk the leaf chain.
- **Insert:** descend to leaf; if the node overflows → **split** (promote the middle key to parent; in a B+ tree the promoted key also stays in the left leaf). Cascade up if the parent overflows.
- **Delete:** if a node underflows → **borrow** from a sibling, else **merge** with a sibling (and demote the parent separator).
- Splits/merges keep nodes ≥50% full; `fillfactor` lets you reserve free space for future UPDATEs (avoids page splits).

## 4. Query-shape costs (recite confidently)

| Query | Cost |
|---|---|
| Point lookup `WHERE pk = 42` | O(h) ~ 3–4 page reads |
| Range `WHERE pk BETWEEN 20 AND 90` | O(h + k) |
| Prefix `WHERE name LIKE 'Sa%'` | range over the ordered leaves |
| `ORDER BY pk` | walk leaves in order |

## 5. Buffer-pool interplay (the nuance that impresses)

The top 2–3 levels of a popular tree stay **resident in the buffer pool** (they're read constantly). So real-world point-lookup cost ≈ one leaf page read (+heap fetch). Don't give the naive "log N disk I/Os" answer in a low-level interview without this caveat.

## 6. LSM Trees — the write-optimized rival

Used by: RocksDB, Cassandra, LevelDB, HBase, SQLite (WAL mode), TiKV, DynamoDB.

- Writes: append to an in-memory **memtable** → periodically flushed to immutable **sorted string tables (SSTs)** arranged in levels (L0..LN).
- Reads: check memtable → then each level; **bloom filters** cheaply skip levels that can't contain the key.
- **Compaction** runs in the background (leveled vs size-tiered) → bounding read/write amplification.

```mermaid
flowchart LR
    W["write"] --> M["memtable (memory)"] -->|flush| L0["SST L0"]
    L0 -->|compaction| L1["SST L1"]
    L1 -->|compaction| LN["SST LN (disk)"]
```

## 7. B+ tree vs LSM table

| | B+ tree | LSM tree |
|---|---|---|
| Writes | in-place update → random I/O, page splits | sequential append + background compaction |
| Read path | deterministic O(log n) | best-effort O(log²) + bloom filter misses |
| Write amplification | low | high (compaction rewrites) |
| Read amplification | low | high |
| Space | ~ stable | transient duplicates during compaction |
| Best for | OLTP read-heavy, range scans | ingest-heavy, write-heavy workloads |

**The interview insight:** LSM sacrifices some read latency and adds write amplification to make *sequential* writes cheap — ideal for event ingestion, timeseries, analytics ingestion. B+ trees win on mixed point/range reads (traditional OLTP).

## 8. Fast facts to drop

- Storage engine choice is why Cassandra (LSM) ingests faster than Postgres bulk-load; Postgres is not "slow", it's optimized for reads + transactional workloads.
- InnoDB uses a **B+ tree as the clustered index**; the table data itself lives in the leaves (index-organized).
- Hash indexes beat B+ on pure point lookups but lose range scans — hence rarely the primary index in relational engines.

## Exercises

1. Simulate inserting keys 1..10 in order into an order-4 B+ tree — show the first split and the promoted key.
2. Contrast the read path of a point lookup in B+ vs LSM (which levels checked, bloom filter role).
3. Argue why a time-series writer picks LSM and a payments ledger picks B+.