# Schema & Data Model Design — Interview Cases

Worked examples in the exact order interviewers expect: requirements → entities → DDL → indexes → hot-path denormalization → scaling. Practice speaking these out loud.

## Case 1 — Ride-hailing (Uber-style) core

**Requirements:** riders, drivers, rides with status transitions, real-time matching, ride history for both sides, surge pricing snapshot per ride, ratings.

**Schema sketch:**

```sql
riders  (rider_id PK, name, phone UQ, last_lat, last_lng);
drivers (driver_id PK, name, phone UQ, vehicle_id, current_status CHECK IN ('AVAILABLE','BUSY','OFFLINE'));
rides   (ride_id PK, rider_id FK, driver_id FK, status CHECK IN ('REQUESTED','ACCEPTED','STARTED','COMPLETED','CANCELLED'),
         pickup_lat, pickup_lng, dropoff_lat, dropoff_lng,
         fare_amount, surge_multiplier, requested_at, accepted_at, completed_at);
ratings (rating_id PK, ride_id FK UNIQUE, rider_rating, driver_rating, comment);

CREATE INDEX idx_rides_rider  ON rides (rider_id, requested_at DESC);
CREATE INDEX idx_rides_driver ON rides (driver_id, requested_at DESC);
CREATE INDEX idx_rides_status_time ON rides (status, requested_at) WHERE status IN ('REQUESTED','ACCEPTED');
```

**Nail-the-phone-interview points:**
- Matching to an *available* driver uses a **partial index on current_status** and a geospatial index (PostGIS). 
- Surge multiplier is **snapshotted into the ride row** — never computed at invoice time (historical accuracy).
- Balance: rider/driver query history on `(entity_id, time)` composite indexes.

## Case 2 — Messaging (WhatsApp-style)

**Requirements:** 1:1 + group chats, messages, read receipts, last-seen, offline delivery.

```sql
messages (msg_id BIGSERIAL PK, thread_id FK, sender_id, body, created_at);
threads   (thread_id PK, kind CHECK IN ('DIRECT','GROUP'), title, created_at, last_message_at);
thread_members (thread_id FK, user_id FK, joined_at, last_read_message_id, PK(thread_id,user_id));

-- hot path: opening a chat = list messages
CREATE INDEX idx_messages_thread ON messages (thread_id, msg_id DESC);
-- unread counts per thread_member derive from last_read_message_id vs max(msg_id)
```

**Points to make:**
- **Pagination** by `(thread_id, msg_id DESC)` cursor, never OFFSET on a big table.
- **last_read_message_id** denormalized on the membership row = O(1) unread computation; dedupe relies on the composite PK.
- Scaling: partition/archive older messages (`pg_partman`) to keep hot index small.

## Case 3 — E-commerce order flow (consistency + concurrency)

**Requirements:** inventory reserve at checkout, order totals, price snapshot, cart.

```sql
inventory (product_id PK, available_qty INT CHECK (available_qty >= 0));
orders    (order_id PK, customer_id, status CHECK IN ('CART','PLACED','PAID','SHIPPED','CANCELLED'), total, placed_at);
order_items (order_id FK, product_id FK, qty, unit_price, PK(order_id, product_id));
cart_items  (customer_id, product_id, qty, PK(customer_id, product_id));
```

**The concurrency hot button:** reserve stock safely:
```sql
BEGIN;
SELECT available_qty FROM inventory WHERE product_id = 1 FOR UPDATE;  -- row lock
UPDATE inventory SET available_qty = available_qty - 2 WHERE product_id = 1;
INSERT INTO order_items ...;
COMMIT;
```
- `FOR UPDATE` beats optimistic retry for hot inventory; for high-contention items, cache a counter with Redis SETNX + reconciliation.
- **Total on orders** is denormalized against `order_items` — justify (read perf), then defend integrity (recompute job).

## Case 4 — Multi-tenant SaaS

- Every table gets `tenant_id`; **composite PK leading with tenant_id**; all hot queries filter tenant.
- Index rule: `(tenant_id, ...)` prefix so scans partition per tenant.
- Choice: shared-schema + row-level tenant filtering vs schema-per-tenant vs DB-per-tenant — say trade-offs (isolation/ops cost vs shared cost/sharing).

## Case 5 — Analytics / events (append-heavy)

- **Timeseries table** → BRIN index or partition by month; avoid HOT bloat; `PARTITION BY RANGE(created_at)`.
- **Materialized rollups** for dashboard aggregates; refresh cadence > freshness requirements.

## The universal design rubric (recite in every answer)

```
1. Requirements → concrete entities + relationships.
2. DDL: PKs, FKs, CHECKs, UNIQUE, NOT NULL, ON DELETE choices.
3. Indexes for the HOT queries: equality → range order, covering payload.
4. Denormalization only where you can justify read gains + integrity plan.
5. Write-path: how do writes stay consistent? (locks, constraints, idempotency).
6. Scale: read replicas → cache → shard key; WHEN and WHY.
```

## Exercise: take any prompt ("design a food-delivery schema", "design a ticketing system") and run the rubric end-to-end into DDL + 3 indexes + 1 denormalization + 1 scaling note.