# Storage Structures — file organization, pages, records

Data doesn't live in tables — it lives in **files of fixed-size pages** inside the buffer pool. Grounding this wins "low-level DB" questions.

## 1. File organization models

| Model | Layout | Read pattern | Best for |
|---|---|---|---|
| **Heap file** | append rows anywhere, unordered | full scan | insert-heavy OLTP |
| **Sorted file** | kept sorted by key | binary search | read-heavy, range scans |
| **Hash file** | bucket by hash of key | point lookup O(1) | keyed point lookups |
| **Clustered (index-organized)** | rows physically sorted by index key | range + point | PK lookups, InnoDB primary key tables |

Heaps are the default base table in Postgres; InnoDB tables are **clustered by PK** (index-organized).

## 2. Pages (8KB in Postgres/InnoDB classic)

```
[ Page header (LSN, checksum, free-space pointer) | slot array | free space | tuple data ]
```
- **Slotted pages:** an array of `(offset, length)` slot entries; rows can be added/updated in place; page is reorganizable without touching other pages.
- A **page ID** = file id + block offset → 64-bit physical address; every row has a **tuple identifier** (Postgres `ctid = (page, offset)`).
- **Checksums** (PG `page_checksum`) detect corruption (that's your "how does the DB detect a torn write" answer).

## 3. Buffer pool (cache) essentials

- Managed pages by **replacement policy**: LRU (good for OLTP point reads), LRU-k, clock. Slightly different: `shared_buffers` (PG) vs InnoDB `innodb_buffer_pool_size`.
- Flush order interplay with WAL = recovery doc: dirty pages are flushed lazily, changes are durable via log.
- Why 8KB? trade-off between I/O amplification and internal fragmentation. Interviewers sometimes ask "why not 4MB pages" → more space fragmentation, wasted reads for point lookups.

## 4. Row storage details (say these precisely)

- **Fixed vs variable-length columns:** in Postgres a row is a heap tuple — fixed headers `t_xmin/t_xmax/t_ctid` (MVCC visibility) + var-length by value.
- **TOAST / overflow** (Postgres): big values (>2KB rule of thumb) move to separate TOAST table; main row keeps a pointer. That's why `SELECT big_col` is slower than `SELECT pk_only` even in one table.
- InnoDB records are stored inside the **clustered index leaf** — the table IS the index.
- **Compression** sits atop storage (PG `pg_compression`, zstd), orthogonal to schema.

## 5. RAID & disk latency interviewing facts

| Level | What | Use |
|---|---|---|
| RAID 0 | striping, no redundancy | speed-only scratch |
| RAID 1 | mirroring | durability-first DBs |
| RAID 5/6 | parity (distributed/dual) | capacity + tolerance |
| RAID 10 | mirror + stripe | the "DB people actually choose it" answer |

**Latency ladder (memorize order-of-magnitude):** CPU L1 ~1ns → RAM ~100ns → SSD ~100µs → HDD ~10ms → network cross-datacenter ~100ms.

Databases exploit this: keep hot rows in buffer pool, sequentially append WAL (sequential SSD writes >> random), group commits.

## 6. Q&A

**Q: Heap vs index-organized — when is heap better?** Heap tables don't pay the read-modify-write cost of moving rows on secondary index updates (InnoDB's secondary indexes reference PK, so PK updates move rows physically); heap + independent secondary indexes (Postgres) shines on heavy ad-hoc workloads.

**Q: Why did Postgres default to 8KB pages?** Balance between I/O efficiency and memory slot granularity; page size recompiles the server (16/32KB allowed) but changes slot/TOAST trade-offs.

## Exercises

1. Explain why a full table scan reads every page even if you `SELECT 1 row` (maybe not — index/sequential scan explained in indexing doc).
2. Render the slotted-page layout for a page with 3 rows after one update grew a row's size.
3. Argue whether RAID 1 or RAID 10 fits a WAL-first write-heavy DB.