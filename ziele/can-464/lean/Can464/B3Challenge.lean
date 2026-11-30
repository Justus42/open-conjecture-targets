/-
Statement file for claim B3 of the target `can-464` of `Justus42/open-conjecture-targets`
(round 16, decision of Justus 30.11.2026: Lean for B3, staged).

Source: `ziele/can-464/behauptungen/b3-radius2-q-ungerade.md`, Glied 0 (definitions), Satz B3
(inequality (B3) for odd `q ≥ 3`, its monotonicity claim) and Glied 10 (the bounds 11, 640,
117852). The statement is our own formalisation, not copied from formal-conjectures.

Form: the claims are stated as propositions (`def … : Prop`), not as theorems with `sorry`.
The build workflow fails on every `sorry` outside `Challenge.lean`, and the B2 files must not be
changed. A claim counts as proved only once a theorem of exactly this type exists without
`sorry`. Nothing here is claimed to be proved.

Imports: only Mathlib (protocol section 10). The covering-array predicate is restated here so
that this file does not import `Can464.Challenge`; `B3Chain.lean` checks that it is the same
predicate as `Can464.IsCoveringArray` (`Iff.rfl`).
-/
module

public import Mathlib

/-!
# Claim B3: lower bound for `CA(N; q − 1, q + 2, q)`, `q` odd

Conventions, following Glied 0 of B3:
* Rows are given as a function `A : Fin N → Fin k → Fin q`. Two different indices may carry the
  same word, so **repeated rows are allowed**; `N` counts indices.
* `t = q − 1`, `k = q + 2`, `n = k − 1 = q + 1`, `x = N − q ^ t`, `y = ⌊x / q⌋`.
* All quantities of (B3) are integers (`ℤ`); `x / q` is the integer floor division
  (`Int.ediv`), which agrees with `⌊x/q⌋` for `q > 0`.
* (B3) reads `L(x) = (C(n, 2) − 1) x + q (3q − 4) y² − (2q − 1) y ≥ q ^ (q − 2) (q − 1)`.
-/

@[expose] public section

namespace Can464.B3

/-- `IsCoveringArray N t k q A`: the `N × k` array `A` over the symbols `Fin q` is a covering
array of strength `t`, i.e. a `CA(N; t, k, q)`. Same text as `Can464.IsCoveringArray` in
`Challenge.lean`. -/
def IsCoveringArray (N t k q : ℕ) (A : Fin N → Fin k → Fin q) : Prop :=
  ∀ T : Finset (Fin k), T.card = t →
    ∀ u : T → Fin q, ∃ i : Fin N, ∀ c : T, A i c = u c

/-- The left-hand side `L(x)` of (B3): with `n = q + 1` and `y = ⌊x / q⌋`,

  `(C(n, 2) − 1) x + q (3q − 4) y² − (2q − 1) y`. -/
def lhsB3 (q : ℕ) (x : ℤ) : ℤ :=
  let y : ℤ := x / (q : ℤ)
  ((((q + 1).choose 2 : ℕ) : ℤ) - 1) * x + (q : ℤ) * (3 * (q : ℤ) - 4) * y ^ 2
    - (2 * (q : ℤ) - 1) * y

/-- The right-hand side `q ^ (q − 2) (q − 1)` of (B3). -/
def rhsB3 (q : ℕ) : ℤ :=
  (q : ℤ) ^ (q - 2) * ((q : ℤ) - 1)

/-- **Satz B3, inequality (B3).** Let `q ≥ 3` be odd. Every `CA(N; q − 1, q + 2, q)`,
repeated rows allowed, satisfies `q ^ (q − 1) ≤ N`, and with `x = N − q ^ (q − 1)`
(an integer `≥ 0`) `q ^ (q − 2) (q − 1) ≤ L(x)`. -/
def B3Bound : Prop :=
  ∀ (q N : ℕ), 3 ≤ q → Odd q →
    ∀ A : Fin N → Fin (q + 2) → Fin q, IsCoveringArray N (q - 1) (q + 2) q A →
      q ^ (q - 1) ≤ N ∧ rhsB3 q ≤ lhsB3 q ((N : ℤ) - (q : ℤ) ^ (q - 1))

/-- **Satz B3, monotonicity.** For odd `q ≥ 3` the left-hand side `L` is strictly increasing on
the integers `x ≥ 0`. -/
def B3StrictMono : Prop :=
  ∀ q : ℕ, 3 ≤ q → Odd q → StrictMonoOn (lhsB3 q) (Set.Ici 0)

/-- Satz B3 and Glied 10, cell `(2, 5, 3)`: every `CA(N; 2, 5, 3)` has at least 11 rows. -/
def B3Cell253 : Prop :=
  ∀ (N : ℕ) (A : Fin N → Fin 5 → Fin 3), IsCoveringArray N 2 5 3 A → 11 ≤ N

/-- Satz B3 and Glied 10, cell `(4, 7, 5)`: every `CA(N; 4, 7, 5)` has at least 640 rows. -/
def B3Cell475 : Prop :=
  ∀ (N : ℕ) (A : Fin N → Fin 7 → Fin 5), IsCoveringArray N 4 7 5 A → 640 ≤ N

/-- Satz B3 and Glied 10, cell `(6, 9, 7)`: every `CA(N; 6, 9, 7)` has at least 117852 rows. -/
def B3Cell697 : Prop :=
  ∀ (N : ℕ) (A : Fin N → Fin 9 → Fin 7), IsCoveringArray N 6 9 7 A → 117852 ≤ N

end Can464.B3
