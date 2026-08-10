# Relational Algebra & Relational Calculus

Relational algebra is the procedural backbone of SQL. Every SELECT query maps to an algebra tree — knowing it wins you query-optimization and "how would the DB execute this" questions.

## 1. The eight operators

### Unary
| Operator | Greek | Meaning |
|---|---|---|
| **Selection** | σ (sigma) | filter rows by predicate |
| **Projection** | π (pi) | pick columns (dedupes by default) |
| **Rename** | ρ (rho) | rename relation/attributes |

### Binary (set + relational join)
| Operator | Symbol | Meaning |
|---|---|---|
| **Union** | ∪ | all tuples in A or B (dedup) |
| **Set difference** | − | A minus B |
| **Set intersection** | ∩ | in both (derivable: A − (A − B)) |
| **Cartesian product** | × | all combos |
| **Join** | ⋈ | combination of × + selection |

### Derived
**Theta join** `A ⋈θ B` = σθ(A × B). **Natural join** `A ⋈ B` = join on equal-named attributes. **Semi-join** `⋉`. **Outer joins** (keep unmatched with NULLs). **Division** `÷`.

## 2. Selection σ (WHERE)

```text
σ salary > 50000 ∧ dept = 'Eng'  (employees)
```

- Combine predicates with ∧ (AND), ∨ (OR), ¬ (NOT).
- `σ` is the cheap filter — pushed as low as possible in a query tree by optimizers.

## 3. Projection π (SELECT columns)

```text
π name, salary (employees)
```
- Eliminates duplicates by default (SQL ignores duplicates until DISTINCT — a key difference!).

## 4. The joins

```text
Inner:        A ⋈ B  (natural)        A ⋈θ B (theta with condition)
Left outer:   A ⟕ B    keeps all A rows, fills NULLs for missing B
Right outer:  A ⟖ B    the mirror
Full outer:   A ⟗ B    keeps both sides
Semi join:    A ⋉ B    A's tuples that have a match in B (no B cols)
Anti join:    A ▷ B    A's tuples with NO match in B  ← "NOT EXISTS", LEFT JOIN...IS NULL
```

**Interview gold:** `LEFT JOIN ... WHERE b.key IS NULL` = anti-join = set difference (A − π...B). Division ÷ handles "all" queries (below).

## 5. Division ÷ ("who is enrolled in ALL courses")

`A ÷ B` returns all tuples from A whose values over B's attributes match **every** tuple in B. SQL has no ÷; rewrite via double negation (`NOT EXISTS`/anti-join), or:

```sql
-- students who took EVERY course
SELECT student_id
FROM enrollments e
WHERE NOT EXISTS (
    SELECT 1 FROM courses c
    WHERE NOT EXISTS (
        SELECT 1 FROM enrollments e2
        WHERE e2.student_id = e.student_id AND e2.course_id = c.course_id
    )
);
```

Divisor heads — people trip on the nested double `NOT EXISTS`. Practice until automatic.

## 6. Query trees (why this matters for optimization)

SQL → parser → *algebraic tree* → optimizer rewrites it (pushing σ down, choosing join order, converting predicates) → physical plan of access methods.

```text
        π name
          │
         σ salary > 100k
          │
         ⋈ (emp.dept_id = dept.dept_id)
        /  \
   employees  departments
```

Optimizer rules you should be able to state:
- **Push σ down** (filter early) — biggest win.
- **Push π down** (drop unneeded cols early).
- Join reordering to minimize intermediate sizes; small-relation-first.
- σ over product → θ-join → natural join.

## 7. Relational Calculus

- **Tuple relational calculus (TRC)**: `{ t | predicate(t) }` — declarative "the set of tuples satisfying P". SQL's WHERE is essentially TRC's selection formula; ∀/∃ map to NOT EXISTS.
- **Domain calculus (DRC)**: predicates over attribute *domains* (QBE-style).
- TRC/DRC = **declarative** (what); algebra = **procedural** (how). A query is **safe** if it can't produce infinite results (no unbounded ¬∀).

**Codd's completeness theorem:** relational algebra and safe TRC are equivalent in expressive power.

## 8. Ask-me-anything answers

**Q: Is intersection derivable?** Yes: `A ∩ B = A − (A − B)`. Natural join is derivable too (× + σ + π). So the true core = σ, π, ×, ∪, −.

**Q: Why can't duplicate-output queries be pure algebra?** Relations are sets in relational algebra (no dupes), but SQL is a **multiset** (bag) algebra — so they add bag semantics.

**Q: What does an anti-join return?** Rows of A with no matching B row — that's your "orphan" detector, mapped to `NOT EXISTS`.

## Exercises

1. Express: "names of employees earning more than their department average" as an algebra expression + a query tree.
2. Write the algebra for "students who took all courses in dept X" (division-ish), then the SQL double NOT EXISTS.
3. Show σ + ⋈ derivation of a LEFT JOIN (σ over × + add NULL-padded rows).