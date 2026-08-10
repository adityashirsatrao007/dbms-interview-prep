# Replication & High Availability — streaming, logical, failover

Understand both flavors of Postgres replication, when each fits, and the standard HA topology. MySQL's binlog replication mapped at the end.

## 1. Why replicate at all

```mermaid
flowchart LR
    A["Primary (writes + reads)"] -->|streaming WAL| R1["Standby 1 (reads)"]
    A -->|streaming WAL| R2["Standby 2 (archive)"]
    R1 -->|promote on failure| P["New Primary"]
```

Goals: **HA / failover** (uptime), **read scaling** (offload analytics to replicas), **disaster recovery** (offsite), **online upgrades**.

## 2. Physical (streaming) replication — Postgres default

- The standby continuously receives the **WAL stream** and replays identical page images → **byte-identical replica**.
- Setup core: `primary_conninfo`, `recovery.conf`→`standby.signal` (PG12+), `hot_standby = on`, user with `REPLICATION` privilege.
- `pg_basebackup -D /data -h primary -U replicator` starts a standby from a base backup.
- **Caveats to say:** same major version; block-level copies only; can't selectively replicate tables; all data replicated.
- `pg_stat_replication` shows lag (`write_lag`, `flush_lag`, `replay_lag`) — the lag you must watch for read scaling.

```sql
SELECT application_name, state, pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS lag_bytes
FROM pg_stat_replication;
```

## 3. Logical replication — row-level, selective, version-flexible

- Publishes **changes** (insert/update/delete) via **replication slots and logical decoding (WAL → change tuples)**; subscriber applies them.
- Can replicate **specific tables**, across major versions, and into different schemas/engines via connectors.
- Core SQL:

```sql
-- on publisher
CREATE PUBLICATION pub_employees FOR TABLE employees;
-- on subscriber
CREATE SUBSCRIPTION sub1 CONNECTION 'host=publisher port=5432 dbname=app user=repl'
PUBLICATION pub_employees;
```

- **Use cases:** CDC pipeline to a warehouse/bigquery/kafka, selective shard replication, upgrade with zero downtime (logical + switch), multi-primary fan-out.
- **The contrast one-liner:** physical = identical full copy, low overhead, no selectivity; logical = selective, version-flexible, CDC-enabled, row-based.

## 4. Failover & HA patro / repmgr picture

- **Patroni** is the standard operator: consensus via etcd/ZooKeeper, auto-selection of the new primary, auto-reconfiguration of standbys.
- **repmgr:** simpler node-manager; `repmgr standby promote` manually/Web-UI.
- What to say about failover semantics:
  - **Synchronous standby** (one node `synchronous_standby_names`) → no committed txn lost on failover (writes block if sync standby dies).
  - **Asynchronous** → faster writes but the last tail of committed txns may be lost on promotion.
  - `synchronous_commit = remote_apply` = strongest (applied on standby before commit returns).

## 5. Read-after-write on replicas — the classic pothole

With async replicas, a user's write on primary may not be visible on the replica they next read. Fixes:
- Route "myself just wrote" queries to the primary.
- Session stickiness; or synchronous replica for critical domains.
This is the "is PostgreSQL strongly consistent across replicas?" trap question — answer: single node strong; replicas are eventually consistent unless sync.

## 6. MySQL mapping (know both worlds)

- MySQL uses **binlog-based replication** (statement/row/mixed format) — functional analog of logical (not page-level).
- `CHANGE REPLICATION SOURCE TO ... ; START REPLICA;` plus `source-replica` semantics; `GTID` mode auto-positions.
- Read replicas are binlog consumers + `READ ONLY`; group replication/InnoDB cluster for multi-primary.
- **Answer to keep straight:** PG physical = page-image; MySQL binlog = statement/row change log → logical-ish.

## 7. Interview answers to memorize

**Q: Streaming vs logical — which for zero-downtime version upgrade?**
"Logical: run new version as a subscriber, catch up, flip traffic. Physical can't cross major versions easily."

**Q: How does a standby avoid data loss on promotion?**
"Depends on `synchronous_standby_names`. Async promotion loses the last un-replicated commits. If durability matters, configure sync. Always test failover."

**Q: Can replicas serve reads without hurting the primary?**
"Yes — hot standby reads are safe (MVCC). Watch replica lag; materialize heavy aggregates there."

## 8. The HA checklist you can recite

1. Monitoring: replica lag, replication failure alerts (`pg_stat_replication`/, `pg_stat_wal_receiver`).
2. Backup independent of replication (base backup + WAL archive) — replica ≠ backup.
3. Tested failover runbook + promotion order (Patroni handles).
4. Sync standby for RPO=0 writes or accept the async RPO window.
5. Read/write split routing in the app or via a pooler (PgBouncer for write-only).

## Exercises

1. Sketch a Patroni 3-node cluster (etcd + 2 PG nodes) and name what happens on primary crash in order.
2. Set up streaming replication locally (`pg_basebackup` + `standby.signal`) and measure lag.
3. Compare a CDC-to-warehouse pipeline built on logical decoding vs binlog row-format — list the one you'd choose for schema-flexible targets.