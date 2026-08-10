# CDC & Data Pipelines — Change Data Capture in Practice

When every 2-tier app hits 3 tiers (OLTP → stream → analytics/search), the interview question becomes "how does the OLTP data get to your analytics/store consistently?" That is **change data capture** (CDC).

## 1. The dual-write problem

Antipattern: application "writes to Postgres, then also writes to Elasticsearch/Kafka/redis" in the same code path.

```
app:  BEGIN; INSERT INTO orders; COMMIT;      --- DB ok
      then: send_to_kafka(order);             --- if this fails/crashes?? the DB has it, Kafka doesn't
```
Two independent writes can't be **atomic**. If the app crashes between them, the sink is permanently behind (or the DB never had it). The requirement: *exactly-once-ish*, or at least *no lost* events.

## 2. The outbox pattern (relational-file fix, no extra infra)

Write the "event" inside the same transaction as the business row, then a forwarder reads it from the **outbox table** and publishes:

```sql
CREATE TABLE IF NOT EXISTS outbox (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  aggregate  text NOT NULL,
  payload    jsonb NOT NULL,
  published  boolean NOT NULL DEFAULT false
);

CREATE OR REPLACE FUNCTION on_order_insert() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  INSERT INTO outbox (aggregate, payload)
  VALUES ('order', jsonb_build_object('id', NEW.id, 'amount', NEW.amount));
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_order_outbox
AFTER INSERT ON orders
FOR EACH ROW EXECUTE FUNCTION on_order_insert();
```
Result: `INSERT INTO orders (...)` atomically also inserts an outbox row **in the same transaction/commit**, so nothing is lost. A poller (`SELECT ... WHERE published = false FOR UPDATE SKIP LOCKED LIMIT 50`) publishes to Kafka then marks `published = true`.

- Pros: no new technology; exactly-once-sourced (business row + event commit together); idempotent consumers make it effectively-once.
- Cons: extra table + poller lag; ordering is per-aggregate, not global.

## 3. Logical decoding — Postgres's native CDC

PG `pgoutput` plugin exports a **logical stream of row changes** from the WAL, without the side effects of a trigger:

- `wal_level = logical` must be set.
- `CREATE PUBLICATION` on tables; subscribers (Debezium) consume changes as JSON/protobuf into Kafka.
- Replaces trigger-polling: the change is the **commit-time** truth, order preserved, no outbox table needed.

Debezium flow:
```
Postgres (logical replication slot / wal_level=logical)
   --> Debezium connector (per-table snapshot + streaming)
   --> Kafka topic `db.public.orders` with CDC envelopes
   --> stream consumers (Elasticsearch, warehouse, search, feature store)
```
The Debezium **Debezium-connector snapshot** reads an initial consistent copy, then streams new changes from the slot; a Slots are never dropped while the connector processes them, guarding against lost data but **risking slot growth** if the sink dies.

## 4. Envelope format mental model

The classic Debezium event for a change is `{before, after, op(u/c/d), ts_ms, source}`, letting consumers:
- **upsert** (op=u), **delete** (op=d) with tombstones for log-compacted topics,
- map `source.ts_ms` to a **reproducible event time** for warehouse load,
- do exactly-once by keying on the **PK s.t. Kafka log compaction dedupes** stale states.

## 5. Ordering & idempotency rules for consumers

- **Order is per-key, not global** — same-PK events arrive in order.
- Consumers must be **idempotent** (processing an already-processed event twice = no change). Log-compaction at the Kafka layer handles event-per-key semantics.
- The record key is the entity PK/gen. A delete is often followed by a **tombstone**; expect Kafka log-compacted topics to be :KEY: based.

## 6. Interview answers in one line

| Question | Answer |
|---|---|
| "How do you keep cache/search in sync with the DB?" | CDC into a topic, idempotent consumer - never dual-write. |
| "What if the sink crashes?" | At-least-once + idempotent consumer; check replications slot lag / lag metrics. |
| "Batch vs stream here?" | Both: snapshot for the initial bulk, streaming for deltas. |
| "Ordering?" | Per-key; global ordering is impossible across partitions without a bottleneck. |

All SQL verified on PostgreSQL 18 (the outbox trigger fires for each `orders` INSERT; `published` defaults false so a poller can reliably claim them via `FOR UPDATE SKIP LOCKED`).