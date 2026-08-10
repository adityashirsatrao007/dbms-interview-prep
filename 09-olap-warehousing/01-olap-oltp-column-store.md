# OLAP, Warehousing & Columnar Storage

Interviewers separate "transaction (OLTP) people" from "analytics (OLAP) people" here. Know the two worlds, the star schema, why columns beat rows for analytics, and the SQL cubes.

## 1. OLTP vs OLAP vs HTAP — the exact boundary

| | OLTP (Online Transaction Processing) | OLAP (Online Analytical Processing) |
|---|---|---|
| Workload | many small reads/writes, high concurrency | few huge scans, complex aggregations |
| Users | end users / apps | analysts, dashboards, ML |
| Data | normalized, low dup | denormalized stars, summarized, historical |
| Access | by key (point) | by column/range over millions of rows |
| Goal | integrity + latency | throughput of aggregation |
| Example | order checkout, banking tx | "revenue by region by month" |
| Typical tech | PostgreSQL, MySQL (InnoDB) | ClickHouse, Snowflake, BigQuery, Redshift, DuckDB |

**HTAP** = one engine doing both (e.g., TiDB, Columnstore hybrids, Postgres's columnar forks like Citus/'Columnar'); always a pitch — "single copy, no ETL copy, hybrid scans."

## 2. Row-oriented vs column-oriented storage — the core mechanism

**Row store:** values of one row stored contiguously.

```
row1: [10 | Alice | 120000 | 2020-01-15]
row2: [20 | Bob   | 110000 | 2021-03-10]
```

**Column store:** all values of a column stored contiguously (per block).

```
col salary:    [120000, 110000, 95000, 88000, ...]
col hire_date: [2020-01-15, 2021-03-10, ...]
```

**Why columns win for analytics:**

| Factor | Row store | Column store |
|---|---|---|
| Scan of 1-2 columns | reads whole rows (waste) | reads only needed columns |
| Compression | poor (mixed types together) | excellent (same type runs; dictionary/run-length) |
| SIMD | not applicable | vectorized ops on runs |
| Point update one row | good | bad (rewrite a column page) |
| INSERT of a full new row | natural | many column pieces |

Rules of thumb: compression 5–20x on text/numeric columns; count/avg/sum over one column scan N rows = N/B blocks read column-wise vs N blocks row-wise (B = tuple/block). This is *the* mechanism answer for "why is analytics on warehouse cheaper."

## 3. Star vs Snowflake schema

**Star** — a central **fact table** (measures + dimension FKs) surrounded by **dimension tables** (descriptive, denormalized).

```mermaid
erDiagram
    FACT_SALES {
      int order_id PK
      int dim_date_id FK
      int dim_customer_id FK
      int dim_product_id FK
      int qty
      Money amount
    }
    DIM_DATE ||--o{ FACT_SALES : has
    DIM_CUSTOMER ||--o{ FACT_SALES : has
    DIM_PRODUCT ||--o{ FACT_SALES : has
    DIM_DATE { date the_date; string month; int year }
    DIM_CUSTOMER { int id; string name; string region }
    DIM_PRODUCT { int id; string name; string category }
```

Example DDL:

```sql
CREATE TABLE dim_product (
  product_id INT PRIMARY KEY, name TEXT, category TEXT, brand TEXT, list_price NUMERIC
);
CREATE TABLE dim_date (date_id INT PRIMARY KEY, the_date DATE, month_name TEXT, year INT);
CREATE TABLE fact_sales (
  order_id INT, date_id INT REFERENCES dim_date, customer_id INT REFERENCES dim_customer,
  product_id INT REFERENCES dim_product, qty INT, amount NUMERIC(12,2)
);
```

**Snowflake** = dimensions are **further normalized** into sub-dimensions (Category–Brand separate). Pros/cons:

| | Star | Snowflake |
|---|---|---|
| Query joins | few, intuitive (fact → each dim) | more joins (dim → sub-dim) |
| Storage duplication | some (category repeated per product) | less |
| ETL complexity | simpler | more |
| BI-tool friendliness | highest | medium |
| When | most warehouses default | when dim tables huge & shared |

Answer pattern: "Star for velocity and BI ergonomics; snowflake where dimension hierarchy is deep and storage matters."

## 4. Fact table design rule

- Facts/measures: numeric, additive (`SUM`), non-additive (`AVG`/ratio — compute from sums), semi-additive (balances).
- Grain = the level of a fact row: **define the grain first** ("one row per order line"). Never mix grains in one fact (sums then lie).
- Slowly Changing Dimensions (SCD): Type 2 (new row per version) gives full history — the "how do you track price/name changes" answer.

## 5. SQL grouping cubes — GROUPING SETS, ROLLUP, CUBE

The SQL features that do multi-level subtotals in one pass.

```sql
-- ROLLUP: totals at each level of a hierarchy (year, month, grand total)
SELECT year, month, SUM(amount) AS total
FROM fact_sales
GROUP BY ROLLUP(year, month)
ORDER BY year NULLS LAST, month NULLS LAST;

-- CUBE: all combinations (year x month every subset)
SELECT year, month, SUM(amount)
FROM fact_sales
GROUP BY CUBE(year, month);

-- GROUPING SETS: explicit combinations you choose
SELECT year, month, region, SUM(amount)
FROM fact_sales
GROUP BY GROUPING SETS ((year, month), (year, region), ());
```

Read all three as single-pass multi-aggregations. Identify subtotal rows with `GROUPING(year)`:

```sql
SELECT year, CASE WHEN GROUPING(year) = 1 THEN 'ALL-YEARS' ELSE year::text END grp,
       SUM(amount) FROM fact_sales GROUP BY ROLLUP(year);
```

PostgreSQL and MySQL (8.0) both support these; they are a favorite "do you know warehouse SQL" probe.

## 6. Partitions & materialized pre-aggregation (warehouse ops)

```sql
-- range partition by month for pruning (PG)
CREATE TABLE fact_sales_2024 PARTITION OF fact_sales
  FOR VALUES FROM ('2024-01-01') TO ('2025-01-01');
```
- Partition pruning confines scans to relevant months — the warehouse's answer to "why is my `WHERE month='2024-03'` fast."
- **Materialized aggregates**: pre-join + pre-aggregate the daily rollup, `REFRESH MATERIALIZED VIEW CONCURRENTLY`.

## 7. Warehouse engines quick board

| Engine | Style | Notes |
|---|---|---|
| ClickHouse | columnar | extreme compression, CODECs; SQL-ish |
| Snowflake/BigQuery | columnar + cloud | separation of storage/compute, on-demand pricing |
| DuckDB | embedded columnar | the "in-process OLAP" answer; ANALYZE everything |
| Redshift | columnar on PG heritage | Sortkeys/distkeys matter |
| Postgres | row | OLAP done with careful partitioning + materialized views |

## 8. Interview one-liners (say them back)

- "OLTP optimizes for transactions; OLAP for aggregations; columnar storage turns `SUM(salary)` from reading every row to scanning one compressed column."
- "Star schema = denormalized dims around a fact; define the grain before you define the columns."
- "ROLLUP/CUBE/GROUPING SETS compute many group totals in one scan instead of N scans."

## Exercises

1. Convert a report query (revenue by product-category × month) into star DDL with a defined grain.
2. Write GROUPING SETS that produce: monthly, per-region, and grand total in a single query; verify subtotal rows with GROUPING().
3. Justify columnar for a 10-billion-row timeseries scan vs row-store, citing compression and column-pruning.