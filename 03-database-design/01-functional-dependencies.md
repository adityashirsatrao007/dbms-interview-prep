# Functional Dependencies & Keys

The engine of normalization. Interviewers build every design question on FDs — master closure, Armstrong's axioms, and the algorithm to find candidate keys.

## 1. Definition

A **functional dependency** `X → Y` means: whenever two tuples agree on **all** attributes in `X`, they must agree on **all** attributes in `Y`.

> `X` = determinant, `Y` = dependent. For every valid instance (not just current data), X functionally determines Y.

Notation: `emp_id → name` ("knowing emp_id tells us name").

## 2. Why FDs matter in design

FDs encode **business/domain facts** and expose **redundancy**. Redundancy exists exactly when an attribute depends on something that isn't a candidate key → violates a normal form → must be decomposed.

## 3. Armstrong's inference axioms (+ derived rules)

| Name | Rule |
|---|---|
| **Reflexivity** | if Y ⊆ X then X → Y (trivial FD) |
| **Augmentation** | if X → Y then XZ → YZ |
| **Transitivity** | if X → Y and Y → Z then X → Z |
| *(derived)* Decomposition | if X → YZ then X → Y, X → Z |
| *(derived)* Union | if X → Y and X → Z then X → YZ |
| *(derived)* Pseudotransitivity | if X → Y and WY → Z then WX → Z |

Axioms are **sound** (derive only true FDs) and **complete** (can derive every implied FD).

## 4. Closure of attribute sets — X⁺

`X⁺` = every attribute implied by X under the given FDs. Algorithm (F = set of FDs):

```
X⁺ = X
repeat:
  for each FD {A1..Ak} → B in F:
    if all of A1..Ak ⊆ X⁺: add B to X⁺
until no change
```

**Uses of closure:**
1. **Check if X → Y holds:** is Y ⊆ X⁺?
2. **Find candidate keys:** X is a candidate key iff `X⁺ = all attributes` AND X is minimal.
3. Compute the **closure of the FD set** F⁺ (all implied FDs).

### Example
R(A, B, C, D, E), F = { A → BC, C → D, D → E }.
- `A⁺`: start {A}; A→BC adds B,C; C→D adds D; D→E adds E → {A,B,C,D,E}.
- Key = {A} since A⁺ covers everything and no subset does.

## 5. Trivial vs non-trivial FDs

- **Trivial:** X → Y with Y ⊆ X (auto true — `{name,age} → name`).
- **Non-trivial:** Y ⊄ X (`emp_id → name`).
- Fully non-trivial: X ∩ Y = ∅.

## 6. Finding candidate keys (interview algorithm)

1. Compute closure of attribute subsets in increasing size until a subset covers all attributes.
2. Attributes on **left** of all FDs (never on right) MUST be in every key.
3. Attributes only on **right** of FDs are never in any key.
4. If the mandatory set's closure ≠ all attrs, add other attrs minimally.

### Keys, prime vs non-prime
- **Prime attribute:** member of *any* candidate key. **Non-prime:** member of no candidate key.
- This distinction is the core of defining 2NF/3NF/BCNF.

## 7. The closure of F (F⁺) & canonical cover

- F⁺ = every FD logically implied by F.
- **Canonical cover F_c:** equivalent, minimal set — LHS reduced, no extraneous attributes on either side, no redundant FDs. Unique up to choice; used in 3NF synthesis.

## 8. Interview Q&A

**Q: What is a trivial FD?** Where dependent ⊆ determinant (always true, carries no info).

**Q: How do you check if an FD is in F⁺?** Compute LHS closure; dependent inside → implied.

**Q: How many candidate keys can a relation have?** Many, but one chosen PK. Bad design often has **many** candidate keys → likely violates BCNF.

## Exercises

1. R(A,B,C,D,E,G), F = { AB → C, C → A, BC → D, ACD → B, D → EG, BE → C, CG → BD, CE → AG }. Find the candidate keys (classic university problem).
2. Compute canonical cover for the above.
3. Given F = {A→B, B→C, C→D}, prove A→D and identify the key.