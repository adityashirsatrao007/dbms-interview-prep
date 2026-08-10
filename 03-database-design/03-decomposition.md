# Decomposition — Lossless Join & Dependency Preservation

When you normalize by splitting `R` into `R1, R2, ..., Rk`, the split must meet two properties or you've *made things worse*.

## 1. The two required properties

| Property | Meaning | Test |
|---|---|---|
| **Lossless-join (lossless, non-additive)** | Joining R1..Rk returns exact original rows — no spurious/garbage tuples | shared candidate key (or the given algorithm) |
| **Dependency preservation** | Every FD of R is still enforceable within a single Ri (without cross-table joins) | union of FDs of each Ri ⊇ F |

A decomposition that loses either property is a failed decomposition.

## 2. Lossless-join condition (binary rule)

A decomposition of R into R1, R2 is lossless **iff** the common attribute set `R1 ∩ R2` is a **candidate key** of R1 or R2.

```text
R(A,B,C) → R1(A,B), R2(B,C)   : A∩B = B. Is B a key of R1 or R2? Only if B→A or B→C. Else LOSSLESS? 
```
If neither, you can get spurious rows on join (Cartesian blowups).

**Multi-way (Chase algorithm):** tableau + FD firing; if a row of all "a" values is achievable → lossless. (High value, asked less often.)

## 3. Dependency preservation (formal)

Let F be R's FDs and F1..Fk the projected FDs of R1..Rk. Decomposition preserves dependencies iff `(F1 ∪ ... ∪ Fk)⁺ = F⁺`.

Intuition: if an FD's LHS attrs are split across tables, validating that FD requires a join every time — not "preserved."

## 4. 3NF synthesis → guarantees BOTH properties

Algorithm:
1. Compute a **minimal cover / canonical cover** F_c of F.
2. For each FD `X → A` in F_c, create a relation `XA`.
3. If none of the created relations contains a **candidate key** of R, add one relation that is a candidate key (fixes losslessness).
4. Merge relations with identical keys.
5. Result: **lossless + dependency-preserving, always in 3NF.**

## 5. BCNF decomposition via FDs (lossless only)

Algorithm:
1. While R not in BCNF: pick a violating FD `X → Y` (X not a superkey).
2. Split R into `XY` and `R − Y`.
3. Repeat on both parts.

**Downside (the famous fact):** BCNF decomposition is always lossless but may **not be dependency-preserving**. Example below.

## 6. Illustrative walk-through

**R(A, B, C, D), F = { A → B, B → C, C → D }**, candidate key = {A}.

- Not 3NF (transitive B→C, C→D). Not BCNF.
- 3NF synthesis (canonical cover = same 3 FDs): R1(AB), R2(BC), R3(CD). Each has the key? R1 key A ok. Lossless (chain of shared keys). Preserves all—yes. 3NF. 

**The BCNF-not-preserved classic:**
R(A,B,C), F = { AB → C, C → B }.
- Candidate keys: {A,B} (AB→C, C→B... AB⁺ = {A,B,C} yes) and {A,C} (AC → AB? AC→C trivial; C→B gives A,C→B so AC⁺ = all → key {A,C}).
- Is it BCNF? FD C→B: C not a superkey (C⁺ = {B,C}) → violates BCNF.
- Decompose: take violating FD C→B: R1(C,B), R2 = R − B = (A,C) → R2(A,C).
- Lossless? R1∩R2 = C, C is key of R1(C,B). Yes lossless.
- Dependency preserved? F1 = {C→B}, F2 = {none from AB→C — AB split}. Expected F = {AB→C, C→B}. AB→C is **LOST** — can't be checked in R1 or R2 alone. So BCNF here sacrifices dependency preservation.
- Could we instead enforce AB→C with a join or a CHECK? Yes — this is the trade-off stated aloud in interviews.

## 7. When to stop

| Goal | Target | Property |
|---|---|---|
| Always dependency-preserving + lossless | **3NF** | always achievable |
| Zero redundancy, minimal guarantees | **BCNF** | lossless only; may drop FDs |

Practical call: prefer 3NF/BCNF designs; if BCNF cannot preserve a critical FD, accept 3NF and enforce the FD with DB triggers or app constraints — don't sacrifice correctness for uber-normalization.

## 8. Interview one-liners

**Q: What makes a decomposition lossless?** The original relation can be reconstructed by natural joins without adding spurious tuples — guaranteed when a shared attribute is a key (binary case).

**Q: Which is more important?** Lossless is *mandatory* (no data loss/garbage). Dependency preservation is *highly desirable* (enforceable integrity). You can live with 3NF if BCNF breaks dependencies.

**Q: Difference between normalized and denormalized storage?** Normalized = split to kill redundancy; denormalized = deliberately merge/cache duplicates (reports, read-heavy apps) trading writes/integrity for read speed.

## Exercises

1. Chase-check a 3-way decomposition of `R(A,B,C,D,E,G)` — implement ordering to test if it's lossless.
2. Verify `R(A,B,C), F={AB→C, C→B}` decomposition example by hand (both properties).
3. Design a read-heavy reporting table that deliberately denormalizes; defend the redundancy vs join cost.