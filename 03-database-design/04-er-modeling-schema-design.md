# ER Modeling & Schema Design

ER diagrams translate real-world requirements into relations. Interviewers often ask, "Design the schema for X" — this is your toolkit.

## 1. ER model basics

| Component | Box/symbol | Description |
|---|---|---|
| **Entity** | rectangle | real-world object with identity (Customer, Order) |
| **Attribute** | ellipse | property; key attr underlined, multi-valued double-ellipse |
| **Relationship** | diamond | association between entities (Places: Customer — Order) |

- **Entity set** = collection of like entities (→ table). **Attribute values** = columns.
- **Weak entity**: no key of its own (OrderItem depends on Order) — identified via owner + partial key.

## 2. Cardinality & participation

| Cardinality | Meaning | Example |
|---|---|---|
| 1:1 | one ↔ one | Department ↔ DepartmentHead |
| 1:N | one to many | Customer 1—N Orders |
| M:N | many to many | Student M—N Course |

**Mapping rules:**
- **1:1** — FK on either side (or merged).
- **1:N** — FK on the *N side*.
- **M:N** — need a **junction/junction-link table** having both FKs (plus its own PK or composite PK).

Participation: **total** (every entity participates — FK NOT NULL) vs **partial** (nullable FK). Weak entities always depend on a total relationship.

## 3. Schema design methodology (say this out loud)

```
1. Identify entities (nouns) and relationships (verbs).
2. Resolve attributes; mark keys; multi-valued → child tables.
3. Choose cardinalities; add FKs per mapping rules.
4. Name PLURAL-strategy: tables = plural or singular consistently; PK = <entity>_id.
5. Apply normalization (kill redundancy) THEN denormalize deliberately for hot reads.
6. Add indexes: PK auto, FK targets, filter columns, composite for "equality + range" queries.
7. Add constraints: NOT NULL, CHECK, UNIQUE, FK actions.
8. Migration + backfill plan later; versioned schema changes.
```

## 4. Example: e-commerce schema sketch

```sql
customers(customer_id PK, email UQ, name, created_at);
products(product_id PK, name, price, category_id FK);
categories(category_id PK, name);
orders(order_id PK, customer_id FK NOT NULL, status, total, created_at);
order_items(order_id FK, product_id FK, qty, price_snapshot, PK(order_id, product_id));
```
- `order_items` = junction table for M:N + snapshot price (historical accuracy).
- `total` on orders = controlled denormalization (avoid recompute) — justify it.

## 5. Modeling anti-patterns to name-check

| Anti-pattern | Problem | Fix |
|---|---|---|
| Repeating columns `phone1..phone3` | schema change for a data point | child table / JSONB |
| Comma-separated list in a cell | can't join, index, aggregate | junction table |
| NULL as "not set" everywhere | three-valued logic pain | default values or status columns |
| Over-NULLable `type` discriminator | unclear invariants | CHECK constraints / separate tables |
| Redundant aggregates (fail to update) | drift | compute on write via txn/triggers or at read |
| `Email/text as PK` | fragility, size, changing | surrogate id + unique constraint |

## 6. Interview design questions (practice list)

1. Design a **social feed** (users, posts, follows, likes) — mention fan-out/caching/denormalization.
2. Design a **messaging system** (1:1 chats, group chat, read receipts) — highlight indexes on (receiver_id, created_at).
3. Design a **flight booking** (flights, seats, bookings) — discuss concurrency on seat inventory (row locks!).
4. Design **multi-tenant SaaS tables** (tenant_id scoping + composite indexes).
5. Design a **notification system** — target as read-heavy, add goal-driven denormalization.

Each: talk about keys, FKs, indexes, where you'd add partial/covering indexes, constraints, and how you'd scale later (sharding key choice).

## Exercises

1. Draw ER + write DDL for a **library**: books, authors (M:N), members, loans (weak?). Add CHECKs and FK actions.
2. Convert a denormalized `sales(year, month, region, sales_rep, amount)` into normalized form; state the normal form achieved.
3. Defend adding `orders.total` (denormalized) vs computing from items — address integrity.