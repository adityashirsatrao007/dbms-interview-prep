# Normalization — 1NF to BCNF and beyond

The most-tested theory topic in DBMS interviews. Normalization removes **redundancy + update anomalies** by enforcing that each attribute depends on "the right thing" — the key, the whole key, and nothing but the key.

## 1. Why normalize — the three update anomalies

Given a badly designed table storing `employee(name, dept, dept_head, building)`:

| Anomaly | Example |
|---|---|
| **Insertion** | Can't add a new department head until an employee is hired there |
| **Deletion** | Removing last employee of a dept silently deletes the department info |
| **Update** | Changing the dept head requires updating every row of that dept — one miss = inconsistency |

All three trace back to **duplicated data** created by FDs not based on the key.

## 2. Normal forms ladder

```
1NF ⊃ 2NF ⊃ 3NF ⊃ BCNF ⊃ 4NF ⊃ 5NF
1NF — atomic values
2NF — + no partial dependency        (no non-prime attr depends on part of a composite key)
3NF — + no transitive dependency     (no non-prime attr transitively depends on the key)
BCNF— every determinant is a candidate key
4NF — + no multi-valued dependency
5NF — join projections irreducibility beyond candidate keys
```

**Memory hook:** "The key, the whole key, and nothing but the key — so help me Codd."

## 3. 1NF

- Every attribute is **atomic** — single value, no arrays, no nested tables/JSON blobs (as a design principle).
- Every tuple has the same attribute count.

**Example violation:** `phone_numbers` as comma-separated string, or repeating group `phone1, phone2, phone3`.

**Modern nuance (say this in interviews):** real systems *do* store `JSONB`/`ARRAY` columns for flexibility — that's denormalization by choice, not something normalization forbids for *all* data; it's a trade-off, but structures that are queried relationally should stay atomic.

## 4. 2NF — remove partial dependency

**Partial dependency:** a non-prime attribute depends on only **part** of a composite key.

**Example:** `orders(order_id, product_id, product_name, qty, product_price)`, key = `(order_id, product_id)`.
- `product_name, product_price` depend only on `product_id` (part of the key) → **partial dependency** → violates 2NF.

**Fix:** split into `products(product_id, product_name, product_price)` and `order_items(order_id, product_id, qty)`.

## 5. 3NF — remove transitive dependency

**Transitive dependency:** non-prime attribute depends on a non-key attribute (X → Y → Z where neither X nor Y is a key of all, we have non-prime → non-prime chain off the key).

**Example:** `employee(emp_id, dept_id, dept_loc)` with `emp_id → dept_id → dept_loc`.
- `dept_loc` transitively depends on `emp_id` → violates 3NF.

**Fix:** split into `employee(emp_id, dept_id)` and `department(dept_id, dept_loc)`.

### Formal 3NF definition
For every FD X → Y (non-trivial): X is a **superkey**, **OR** Y is a set of **prime** attributes. That escape hatch (prime attributes) is exactly why 3NF sometimes still has redundancy — which BCNF kills.

## 6. BCNF — tighten 3NF

**Every determinant must be a candidate key.** No exceptions.

**Example that's 3NF but not BCNF:** `prof_office(prof_name, course, office_no)` with FDs `course → prof_name` and `prof_name → office_no`. All three attrs are in all keys? Let's see: key {course}? course→prof_name, prof_name→office_no so {course}⁺ = all → key is {course}. FD `prof_name → office_no`: prof_name not a superkey → violates BCNF. But is it 3NF? office_no is non-prime, prof_name is non-prime → transitive-ish... The classic: it IS 3NF? no. Let me be careful — this is a standard DBMS course example:

Actually the classic is: `Student(Course, Teacher, Book)` — FDs: Course→Teacher ("one teacher per course"), Teacher→Book ("teachers recommend one book"). Key = {Course, Book}? No... The classic example: R(A,B,C) with FDs A→B and B→C, where key is A. Wait that's just transitive again.

Let me use the standard one — actually `prof_office(prof, course, office)`: FDs {course → prof, prof → office}. Candidate keys: {course} (course⁺ covers all). prof is not a candidate key. FD prof→office holds (non-trivial, prof not superkey) → BCNF violated. 3NF? office is non-prime, prof is non-prime → non-prime dep non-prime → that's actually a *transitive dependency* so it's NOT even 3NF. Hmm, that example is not 3NF. 

The standard textbook 3NF-but-not-BCNF example:
R(Student, Course, Instructor) — FDs: (Student, Course) → Instructor, and Instructor → Course. "A student takes a course having one instructor; an instructor teaches only one course." Candidate keys: {Student, Course} and {Student, Instructor}. 

FD Instructor → Course: Instructor is not a superkey (course alone doesn't determine Instructor). Violates BCNF. Is it 3NF? For 3NF: every FD X→Y has X superkey OR Y prime. Here Y = Course, which IS prime (in key {Student,Course}... wait Course is in candidate key {Student, Course}, yes prime). So this IS 3NF (course is prime) but not BCNF. 

The redundancy: each instructor-course pair repeats for every student → if an instructor teaches 2 courses, data duplicated. This is THE classic. I'll use it.

### BCNF vs 3NF
- BCNF is "3NF with no exception for prime attributes."
- Every BCNF is 3NF; not vice versa.
- **3NF decompositions guarantee dependency preservation + lossless join (always achievable via synthesis).** BCNF decompositions are always lossless but may **lose the ability to enforce some FDs without a join** — dependency preservation may be impossible.
- In practice, we accept 3NF (BCNF isn't always dependency-preserving). MySQL docs historically, most OLTP: 3NF/BCNF wherever possible.

## 7. Summary table to recite

| Normal form | Removes | Condition |
|---|---|---|
| 1NF | non-atomic / repeating groups | atomic values |
| 2NF | partial dependency | every non-prime attr fully depends on the WHOLE key |
| 3NF | transitive dependency | every non-prime attr depends ONLY on the key (no non-key transitive chains) |
| BCNF | remaining redundancy | every determinant is a candidate key |

## 8. Normalizing step-by-step (algorithm for interviews)

```
Given R + set of FDs:
1. Confirm 1NF (atomic).
2. Find candidate keys (closure).
3. Identify partial deps → split out the "part of key → attrs" group.
4. Identify transitive deps → split out "non-key → attrs" group.
5. Continue until BCNF, checking each dependency.
6. Verify each decomposition: lossless join (shared key) + dependency preservation.
```

## 9. Interview traps

**Q: Is every 3NF also 2NF?** Yes — 3NF ⇒ 2NF ⇒ 1NF.
**Q: Can a table be in BCNF and still have anomalies?** Yes — the 4NF/5NF (multi-valued/join dependencies) handle the rest; e.g., a `(student, subject, activity)` table with MVDs.
**Q: When do you skip BCNF?** When a dependency-preserving BCNF decomposition doesn't exist → stop at 3NF and enforce the FD with triggers/constraints + app logic.

## Exercises

1. Normalize `R(A,B,C,D,E)` to BCNF given `AB → C, C → D, D → E` (key {A,B}? — find it). Show each split.
2. Show why `R(s,c,i)` with `(s,c)→i, i→c` is 3NF-but-not-BCNF, and exhibit the redundancy.
3. Argue: "BCNF decomposition always preserves losslessness but not always dependencies" — give a counterexample where BCNF loses a dependency.