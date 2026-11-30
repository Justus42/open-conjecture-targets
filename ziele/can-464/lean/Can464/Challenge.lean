/-
Statement file for the target `can-464` of `Justus42/open-conjecture-targets`.

Since round 8 (decision of Justus, 30.11.2026) the statements follow the prose chain B2, file
`ziele/can-464/behauptungen/b2-symbolschnitt-t-t2-q.md` (version 2): Glied 0 (definitions),
Satz B2 with inequality (1) for `t ≥ q ≥ 2`, its monotonicity claim, and the bounds 278 (Glied 12)
and 3295 (Glied 13). The old bounds 264 and 3150 of B1 follow from 278 and 3295.
The inequality (F) of B1 (`count_bound`) is kept only so that the existing build workflow keeps
working; it is **not pursued** any more (see its docstring).
This file is not copied from formal-conjectures; the statement is our own formalisation.

Proofs of the B2 statements are intentionally left open (`sorry`). Nothing here is claimed to be
proved.
-/
module

public import Mathlib

/-!
# Lower bounds for covering arrays `CA(N; t, t + 2, q)`

A covering array `CA(N; t, k, q)` is a list of `N` rows, each a word of length `k` over the
alphabet `Fin q`, such that for every set `T` of exactly `t` columns and every assignment
`u : T → Fin q` of symbols to these columns, some row agrees with `u` on all columns of `T`.

Conventions, following Glied 0 of B2:
* Rows are given as a function `A : Fin N → Fin k → Fin q`. Two different indices may carry
  the same word, so **repeated rows are allowed**; `N` counts indices.
* The condition is required for **all** `t`-element subsets `T` of the columns.
* The value `CAN(t, k, q)` (least `N` for which a `CA(N; t, k, q)` exists) is not used.
  The bounds are stated as "every `CA(N; t, k, q)` has `N ≥ …`".
* All quantities of inequality (1) are integers (`ℤ`), so no subtraction is truncated at `0`.
  `x / q` and `y % s` are the integer floor division and the non-negative remainder (`Int.ediv`,
  `Int.emod`); for `x ≥ 0` and `q, s > 0` they agree with `⌊x/q⌋` and `y mod s` of B2.
* (1) reads `t x + (qJ − ns) y − J r (s − r) ≥ D / q`. Since `q > 0`, it is stated in the
  equivalent form `D ≤ q * (t x + (qJ − ns) y − J r (s − r))`, without a division.
-/

@[expose] public section

namespace Can464

/-- `IsCoveringArray N t k q A`: the `N × k` array `A` over the symbols `Fin q` is a covering
array of strength `t`, i.e. a `CA(N; t, k, q)`. For every set `T` of `t` columns and every
`u : T → Fin q` there is a row `i` with `A i c = u c` for all columns `c ∈ T`. -/
def IsCoveringArray (N t k q : ℕ) (A : Fin N → Fin k → Fin q) : Prop :=
  ∀ T : Finset (Fin k), T.card = t →
    ∀ u : T → Fin q, ∃ i : Fin N, ∀ c : T, A i c = u c

/-- The left-hand side of inequality (1) of B2, as a function of the integer `x`:
with `n = t + 1`, `s = q − 1`, `J = C(n, 2)`, `y = ⌊x / q⌋`, `r = y mod s`,

  `t x + (q J − n s) y − J r (s − r)`. -/
def lhsB2 (t q : ℕ) (x : ℤ) : ℤ :=
  let n : ℤ := (t : ℤ) + 1
  let s : ℤ := (q : ℤ) - 1
  let J : ℤ := ((t + 1).choose 2 : ℕ)
  let y : ℤ := x / (q : ℤ)
  let r : ℤ := y % s
  (t : ℤ) * x + ((q : ℤ) * J - n * s) * y - J * r * (s - r)

/-- The number `D = q ^ t s (n − q)` of B2, with `n = t + 1`, `s = q − 1`. -/
def dB2 (t q : ℕ) : ℤ :=
  (q : ℤ) ^ t * ((q : ℤ) - 1) * (((t : ℤ) + 1) - (q : ℤ))

/-- **Satz B2, inequality (1).** Let `t ≥ q ≥ 2` and `k = t + 2`. Every `CA(N; t, t + 2, q)`,
repeated rows allowed, satisfies `q ^ t ≤ N`, and with `x = N − q ^ t` (an integer `≥ 0`)

  `D ≤ q * (t x + (q J − n s) y − J r (s − r))`,

which is (1) `t x + (q J − n s) y − J r (s − r) ≥ D / q` multiplied by `q > 0`. -/
theorem b2_bound (t q N : ℕ) (hq : 2 ≤ q) (hqt : q ≤ t)
    (A : Fin N → Fin (t + 2) → Fin q) (hA : IsCoveringArray N t (t + 2) q A) :
    q ^ t ≤ N ∧ dB2 t q ≤ (q : ℤ) * lhsB2 t q ((N : ℤ) - (q : ℤ) ^ t) := by
  sorry

/-- **Satz B2, monotonicity.** For `t ≥ q ≥ 2` the left-hand side of (1) is strictly increasing
on the integers `x ≥ 0`. -/
theorem lhsB2_strictMonoOn (t q : ℕ) (hq : 2 ≤ q) (hqt : q ≤ t) :
    StrictMonoOn (lhsB2 t q) (Set.Ici 0) := by
  sorry

/-- B2, Satz and Glied 12: every `CA(N; 4, 6, 4)` has at least 278 rows. -/
theorem ca_4_6_4_ge_278 (N : ℕ) (A : Fin N → Fin 6 → Fin 4)
    (hA : IsCoveringArray N 4 6 4 A) : 278 ≤ N := by
  sorry

/-- B2, Satz and Glied 13: every `CA(N; 5, 7, 5)` has at least 3295 rows. -/
theorem ca_5_7_5_ge_3295 (N : ℕ) (A : Fin N → Fin 7 → Fin 5)
    (hA : IsCoveringArray N 5 7 5 A) : 3295 ≤ N := by
  sorry

/-- B1, Folgerung 2 (old statement): every `CA(N; 4, 6, 4)` has at least 264 rows.
Follows from `ca_4_6_4_ge_278`. -/
theorem ca_4_6_4_ge_264 (N : ℕ) (A : Fin N → Fin 6 → Fin 4)
    (hA : IsCoveringArray N 4 6 4 A) : 264 ≤ N :=
  le_trans (by norm_num) (ca_4_6_4_ge_278 N A hA)

/-- B1, Folgerung 3 (old statement): every `CA(N; 5, 7, 5)` has at least 3150 rows.
Follows from `ca_5_7_5_ge_3295`. -/
theorem ca_5_7_5_ge_3150 (N : ℕ) (A : Fin N → Fin 7 → Fin 5)
    (hA : IsCoveringArray N 5 7 5 A) : 3150 ≤ N :=
  le_trans (by norm_num) (ca_5_7_5_ge_3295 N A hA)

/-- **Not pursued** (decision of Justus, 30.11.2026: stage 3 switched from B1 to B2).
Kept only because the build workflow prints it; it is not part of the B2 statements and will
not be proved. To be removed together with the workflow change of round 13.

B1, Satz together with Folgerung 1, inequality (F): for `t ≥ 1`, `2 ≤ q ≤ t + 1`,
`b = 1 + (t + 2)(q − 1)`, `C = C(t + 2, t)`, `x = N − q ^ t`:
`q ^ t ≤ N` and `b (q ^ t + x) − q ^ (t + 2) ≤ C x (x + 1)`, all in `ℤ`. -/
theorem count_bound (t q N : ℕ) (ht : 1 ≤ t) (hq : 2 ≤ q) (hqt : q ≤ t + 1)
    (A : Fin N → Fin (t + 2) → Fin q) (hA : IsCoveringArray N t (t + 2) q A) :
    q ^ t ≤ N ∧
      let b : ℤ := 1 + ((t : ℤ) + 2) * ((q : ℤ) - 1)
      let C : ℤ := ((t + 2).choose t : ℕ)
      let x : ℤ := (N : ℤ) - (q : ℤ) ^ t
      b * ((q : ℤ) ^ t + x) - (q : ℤ) ^ (t + 2) ≤ C * x * (x + 1) := by
  sorry

end Can464
