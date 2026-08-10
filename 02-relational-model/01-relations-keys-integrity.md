# The Relational Model — Relations, Keys, Integrity

## 1. Relation terminology

| Formal term | Everyday term | Example |
|---|---|---|
| Relation | Table | `employees` |
| Tuple | Row / record | one employee |
| Attribute | Column / field | `salary` |
| Degree (arity) | # of columns | 6 |
| Cardinality | # of rows | 1500 |
| Domain | Allowed values / type | non-negative `DECIMAL` |

**Properties of a relation (that interviewers rattle off):**
1. No duplicate tuples (unordered, unordered-attribute semantics).
2. Tuples and attributes are **unordered** (no inherent order; ordering is a display/query concern).
3. Attributes are **atomic** — no composite/multi-valued cells (relational model requires 1NF; multi-values broken out).
4. Unique attribute names.

## 2. Keys

| Key | Definition |
|---|---|
| **Superkey** | Any SET of attributes that *uniquely identifies* a tuple (can contain extra attributes). |
| **Candidate key** | **Minimal** superkey — removing any attr breaks uniqueness. |
| **Primary key** | The candidate key chosen as the identifier (unique + not null). |
| **Alternate / secondary key** | Candidate keys not chosen as PK. |
| **Foreign key** | Attribute set referencing a PK/unique of another table (or itself). |
| **Composite key** | A key with 2+ attributes. |
| **Surrogate key** | System-generated artificial key (auto-increment, UUID) — no business meaning. |
| **Natural key** | Meaningful attributes from the real world (SSN, email). |

> **Superkey vs candidate key** — the "minimality" gap. Example: in `employees(emp_id, name)`, `{emp_id}`, `{emp_id, name}` are superkeys; only `{emp_id}` is a candidate key.

**Surrogate vs natural key debate:** surrogates are stable & compact but leak zero business meaning; naturals avoid extra joins but are fragile (email/SSN change, merge, privacy). Real systems use both (surrogate PK + natural UNIQUE constraint).

## 3. Referential integrity (foreign keys)

- A FK value must be `NULL` **or** exist in the referenced column.
- Enforced via `REFERENCES` + `ON DELETE`/`ON UPDATE` actions: RESTRICT, CASCADE, SET NULL, NO ACTION, SET DEFAULT.
- FK in self-reference = self join pattern (org charts).

## 4. Integrity constraints — the four classes

1. **Domain/attribute constraints** → types, CHECK, NOT NULL, DEFAULT.
2. **Key constraints** → UNIQUE/PK (uniqueness enforced via index).
3. **Entity integrity** → PK is not NULL (nothing represents absence; a table with NULL PK breaks the identity of rows).
4. **Referential integrity** → FK rules; also `assertions`/triggers for cross-table invariants.

## 5. Entity integrity vs. referential integrity (exact answer)

- **Entity integrity**: every row must be uniquely identifiable → PK exists & NOT NULL; no two rows can be fully identical.
- **Referential integrity**: foreign keys must point to existing tuples (or be NULL) so relationships are never dangling.

## 6. Relational vs other models (1-liners)

- **Relational**: tables, set-based, declarative (SQL), strong schema, great for normalized OLTP + analytics.
- **Hierarchical/Network** (IMS, CODASYL): pointer-based, fast path access but rigid — the model SQL replaced.
- **Object-relational (PostgreSQL)**: relational + user-defined types, inheritance, arrays.

## 7. Interview questions

**Q: Can a foreign key reference a non-PK column?** Yes — any column with a UNIQUE constraint.

**Q: Can a table have two foreign keys to the same table?** Yes (e.g., `from_account_id`, `to_account_id` on transfers → self twice).

**Q: What's the difference between a primary key and a unique constraint?** PK implies NOT NULL and is (per standard, commonly) clustered-index-backed; UNIQUE allows NULLs (varies by engine) and can appear many times per table.

**Q: What happens on DELETE of a parent row with ON DELETE CASCADE vs RESTRICT?** Cascade → children deleted; RESTRICT → operation aborted while referenced rows exist.

## Exercises

1. For `orders(order_id, customer_id, order_date, customer_name)` — identify superkeys, candidate keys, PK, and the redundancy/waste (why customer_name doesn't belong here).
2. Model orders→customers with FK, and explain the ON DELETE choice for auditing vs strictness.