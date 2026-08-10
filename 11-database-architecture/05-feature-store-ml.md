# Feature Store & ML-Ready Data Modeling

For ML-side interviews (your profile). The database is not just for reports — it is the source of training features and online inference lookups. This is often asked as "how do you get labeled training data that is *point-in-time correct*?"

## 1. Online vs offline feature store

| | **Offline** | **Online** |
|---|---|---|
| Purpose | training / backtest | inference at request time |
| Data source | historical (events, snapshots) | near-real-time (CDC/features, same pipeline) |
| Storage | columnar (warehouse/S3/Parquet) | low-latency key-value (Redis, DynamoDB, RocksDB) |
| Read pattern | big batch scans | single-key point lookups |
| Consistency | point-in-time | near-real-time (that's fine for serving) |

Key selling point: **one definition, two paths** — the offline table *and* the online table are produced by the same transformation code, so training and serving features never drift.

## 2. Point-in-time correctness (the classic trap)

The bug: joining features to labels by "latest value now" instead of "value **as of the label time**".

Example — you predict whether a user churns (label at `2026-01-10`), and use `features.user_purchase_sum` joined by user_id. If you accidentally join today's purchases, you leak the future into training and your "wow" validation score is fake.

|  | user | feature_ts | value  | label date |
|---|---|---|---|---|
| correct | 7 | 2026-01-08 | 12 | 2026-01-10 → uses 12 |
| leaked | 7 | 2026-01-15 | 45 | 2026-01-10 → used 45, cheating |

Point-in-time join (ASOF J1): `feature_ts <= label_ts`, one per feature column. Feature stores (Featureform, Feast) and warehouses (ASOF JOIN) back this; Delta Lake/Spark often need manual guard.

## 3. Schema forms that matter

- **Entity table**: one row per entity, slow-changing attributes (user profile, current plan).
- **Event table**: one row per event/timestamp (purchase, click, log-in) — the source of aggregates.
- **Feature view**: a query over entity+event tables (7-day spend, count of logins) materialized both offline and online.
- **Label/serving tables**: hold the target (churn flag) + predictions, keyed by the same entity id.

## 4. From DB to serving — the pipeline shape

```
OLTP (orders/events) → CDC → Kafka → feature store (stream agg)
                                └──offline (batch)────┐
ETL (daily)          → warehouse/features            ├─> training set (point-in-time)
Stream agg           └──────────────┐                │     → model
                                    └→ online KV store <─── serve (inference)
```
Design interview answer: "the training set is produced by ASOF joins in the warehouse; the online serving copy is a hot KV store updated by the same stream — consistency is 'near-real-time', nobody needs blocking exactly-once at 9?ms."

## 5. Embeddings & vector reuse

If features include embeddings (NLP/vision), store them **once** (vector store or JSONB) and reference them — don't recompute in the training run. See `06-nosql/06-vector-databases-rag.md` for HNSW/pgvector mechanics; the feature-store twist is versioning: **embedding_model + embed_ts** columns, because re-running an old training script with a new embedding model silently changes the distribution.

## 6. Relevance metric your repo should be able to state

“Point-in-time correctness, one-definition, dual-path (offline batch + online serving), and versioned embeddings” — three sentences that cover a full ML-infra DB question.