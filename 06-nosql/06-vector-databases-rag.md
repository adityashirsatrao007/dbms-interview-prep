# Vector Databases & RAG — the modern storage layer

With your ML background this is a differentiator. Understand embeddings, ANN indexes, and how "retrieval storage" composes with everything else.

## 1. What a vector DB does

Stores **vectors** (float arrays from embedding models) and answers **nearest-neighbour** questions: given a query vector, return the top-k similar vectors. The pairing with **RAG** (Retrieval-Augmented Generation): embed your documents → retrieve the most relevant chunks at query time → feed them to an LLM as context → grounded answers.

```mermaid
flowchart LR
    DOC["documents"] --> EMB["embedding model"] --> VDB[("vector DB")]
    Q["user query"] --> EMB2["same embedding model"] --> VDB
    VDB --> TOPK["top-k similar chunks"] --> LLM["LLM answers with context"]
```

## 2. Similarity metrics (say them precisely)

| Metric | Meaning | Good for |
|---|---|---|
| Cosine | angle between vectors, magnitude-insensitive | text embeddings (default) |
| Euclidean (L2) | straight-line distance | some image/geometric vecs |
| Inner product (dot) | raw similarity incl. magnitude | recommendations |

Normalized vectors → cosine ≈ dot product; many systems store L2-normalized and use dot.

## 3. Exact vs approximate search (ANN)

- **Exact k-NN:** brute-force or a space-partition index — correct but only for small sets.
- **Approximate Nearest Neighbour (ANN):** trade a little recall for huge speedups at scale. The three families:

| Family | Mechanism | Systems |
|---|---|---|
| **HNSW** (hierarchical navigable small-world) | layered proximity graph; greedy search top-down | pgvector (hnsw), Qdrant, Weaviate, FAISS |
| **IVF** (inverted file) | cluster centroids → probe nearest clusters only | Milvus, FAISS, Qdrant |
| **LSH/Product quantization** | hash by locality / compress vectors | legacy, DiskANN |

Interview line: "HNSW is the modern default — logarithmic-ish search on a small-world graph; IVF is a cluster-pruning shortcut; both are ANN because exact nearest on millions of dims is too slow."

## 4. The core example (pgvector, in Postgres!)

Postgres is not just relational — it runs vectors:

```sql
CREATE EXTENSION IF NOT EXISTS vector;
CREATE TABLE docs(id int PRIMARY KEY, title text, chunk text, emb vector(384));

CREATE INDEX ON docs USING hnsw (emb vector_cosine_ops);   -- ANN index, or ivfflat

-- RAG-style query: cosine-similar top-5
SELECT id, title, chunk, 1 - (emb <=> $query_embedding) AS similarity
FROM docs
ORDER BY emb <=> $query_embedding
LIMIT 5;
```
- operators: `<=>` cosine, `<->` L2, `<#>` inner product.
- hybrid queries are natural: `WHERE id IN (SELECT ...)` filter first, `ORDER BY emb <=> $q LIMIT k`.

## 5. The RAG engineering interview (the "build it" answer)

Pipeline steps:
1. **Chunking** — split documents into ~500-1000-token chunks with overlap (chunk size ↔ retrieval granularity trade-off).
2. **Embedding model** — sentence-transformers / OpenAI / BGE; store alongside text.
3. **Indexing** — vector index + a metadata filter path (tenant, date) for **hybrid search**.
4. **Retrieval** — similarity top-k + optional re-ranker (bi-encoder recall → cross-encoder precision).
5. **Generation** — LLM prompt with system + retrieved context + sources.
6. **Evaluation & ops** — recall@k metrics, refresh embeddings on doc change, dedup.

Candidate-answer: "I'd embed chunks at write time, create an HNSW index for fast ANN under the application's filters, cache hot queries in Redis, and measure retrieval quality with a labeled eval set before tuning chunking."

## 6. Vector DB vs plain Postgres vector column

| | Vector column in Postgres (pgvector) | Dedicated vector DB (Qdrant/Weaviate/Milvus) |
|---|---|---|
| Consistency | ACID, joins with existing data | eventual, distributed-first |
| ANN speed at huge scale | good, single-node-ish | built-in sharding/replication |
| Hybrid (SQL + vector) | native | SQL-ish, evolving |
| Ops simplicity | one engine | another cluster |
| When | <10M-ish vectors, want relational joins | massive scale, long-term scalability |

## 7. When the interviewer asks "why not just Elasticsearch"

ES does lexical/FTS + **dense vector** (kNN) in recent versions — the honest answer: "FTS vs semantic (dense) recall differ; many teams run hybrid lexical+vector. pgvector if you already live in Postgres; a dedicated vector DB if vectors are the primary corpus."

## 8. Practical interview one-liners

- "Embeddings capture meaning, not words — nearest-neighbour search is retrieval by meaning."
- "ANN trades a gamma of recall for scale; HNSW sits at the sweet spot."
- "RAG's quality bottleneck is usually retrieval recall, not the LLM — measure retrieval before prompting harder."

## Exercises

1. In Postgres with `pgvector`, build a 5-document docs table, embed (any model or dummy vectors), and show a `<=>` top-3 query with hybrid `tenant_id` filter.
2. Walk the HNSW graph idea: why layers make search "skip long", and what recall@10 would measure.
3. Design a RAG ingest/update pipeline (chunk → embed → index) with a re-evaluation loop; state the metric you'd put in front of reviewers.