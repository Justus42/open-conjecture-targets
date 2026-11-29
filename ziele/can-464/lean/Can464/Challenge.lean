/-
Statement file for the target `can-464` of `Justus42/open-conjecture-targets`.

Source of the statements: the prose chain B1, file
`ziele/can-464/behauptungen/b1-zaehlschranke-t-t2-q.md` (version 2), Glied 0 (definitions),
Folgerung 1 (inequality (F)), Folgerung 2 (264) and Folgerung 3 (3150).
This file is not copied from formal-conjectures; the statement is our own formalisation.

Proofs are intentionally left open (`sorry`) in this file. Nothing here is claimed to be proved.
-/
module

public import Mathlib

/-!
# A counting lower bound for covering arrays `CA(N; t, t + 2, q)`

A covering array `CA(N; t, k, q)` is a list of `N` rows, each a word of length `k` over the
alphabet `Fin q`, such that for every set `T` of exactly `t` columns and every assignment
`u : T → Fin q` of symbols to these columns, some row agrees with `u` on all columns of `T`.

Conventions, following Glied 0 of B1:
* Rows are given as a function `A : Fin N → Fin k → Fin q`. Two different indices may carry
  the same word, so **repeated rows are allowed**.
* The condition is required for **all** `t`-element subsets `T` of the columns.
* The value `CAN(t, k, q)` (least `N` for which a `CA(N; t, k, q)` exists) is not used.
  The corollaries are stated as "every `CA(N; t, k, q)` has `N ≥ …`".
* The inequality (F) is stated over `ℤ`, so no subtraction is truncated at `0`.
-/

@[expose] public section

namespace Can464

/-- `IsCoveringArray N t k q A`: the `N × k` array `A` over the symbols `Fin q` is a covering
array of strength `t`, i.e. a `CA(N; t, k, q)`. For every set `T` of `t` columns and every
`u : T → Fin q` there is a row `i` with `A i c = u c` for all columns `c ∈ T`. -/
def IsCoveringArray (N t k q : ℕ) (A : Fin N → Fin k → Fin q) : Prop :=
  ∀ T : Finset (Fin k), T.card = t →
    ∀ u : T → Fin q, ∃ i : Fin N, ∀ c : T, A i c = u c

/-- B1, Satz together with Folgerung 1, inequality (F).

Let `t ≥ 1`, `2 ≤ q ≤ t + 1`, `k = t + 2`, `b = 1 + k (q - 1)` and `C = (t + 2).choose t`.
Every `CA(N; t, t + 2, q)` satisfies `q ^ t ≤ N`, and with `x = N - q ^ t`

  `b * (q ^ t + x) - q ^ (t + 2) ≤ C * x * (x + 1)`.

All quantities in the inequality are integers (`ℤ`). -/
theorem count_bound (t q N : ℕ) (ht : 1 ≤ t) (hq : 2 ≤ q) (hqt : q ≤ t + 1)
    (A : Fin N → Fin (t + 2) → Fin q) (hA : IsCoveringArray N t (t + 2) q A) :
    q ^ t ≤ N ∧
      let b : ℤ := 1 + ((t : ℤ) + 2) * ((q : ℤ) - 1)
      let C : ℤ := ((t + 2).choose t : ℕ)
      let x : ℤ := (N : ℤ) - (q : ℤ) ^ t
      b * ((q : ℤ) ^ t + x) - (q : ℤ) ^ (t + 2) ≤ C * x * (x + 1) := by
  sorry

/-- B1, Folgerung 2: every `CA(N; 4, 6, 4)` has at least 264 rows. -/
theorem ca_4_6_4_ge_264 (N : ℕ) (A : Fin N → Fin 6 → Fin 4)
    (hA : IsCoveringArray N 4 6 4 A) : 264 ≤ N := by
  sorry

/-- B1, Folgerung 3: every `CA(N; 5, 7, 5)` has at least 3150 rows. -/
theorem ca_5_7_5_ge_3150 (N : ℕ) (A : Fin N → Fin 7 → Fin 5)
    (hA : IsCoveringArray N 5 7 5 A) : 3150 ≤ N := by
  sorry

end Can464
