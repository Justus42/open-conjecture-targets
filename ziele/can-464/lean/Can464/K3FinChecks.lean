/-
Binding and axiom check for `K3FinChallenge.lean` (stage B of K3: (W), (6.1), decomposition,
(7.1), (7.2), budgets (2.5)/(7.3), K3-fin in version (b)).

The build workflow binds only the statements of `Challenge.lean` and `B3Challenge.lean`, and the
workflow lies outside the target folder. This file is built by `lake build` (glob `Can464.+`), so
the bindings below are checked in every build and the `#print axioms` lines appear in the build
log. A wrong type makes the build fail.

The notions repeated in `K3FinChallenge.lean` are checked against stage A (`K3CouplingChallenge`)
and against `Challenge.lean` by `Iff.rfl` / `rfl`: the repetition is literal, not only similar.
-/
module

public import Can464.Challenge
public import Can464.K3CouplingChallenge
public import Can464.K3FinChallenge
public import Can464.K3FinTriangle
public import Can464.K3FinChain

@[expose] public section

namespace Can464.K3Fin.Checks

/-! ### The repeated notions are the ones of stage A and of `Challenge.lean` -/

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K3Fin.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K3Fin.IsCoveringArray N t k q A ↔ Can464.K3Coupling.IsCoveringArray N t k q A :=
  Iff.rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (J : Finset (Fin k)) (r : Fin N) :
    Can464.K3Fin.agreeCount A J r = Can464.K3Coupling.agreeCount A J r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (i : Fin k) (a : Fin q) :
    Can464.K3Fin.colCount A i a = Can464.K3Coupling.colCount A i a := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (i : Fin k) (a : Fin q) :
    Can464.K3Fin.colExcess A i a = Can464.K3Coupling.colExcess A i a := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (J : Finset (Fin k)) (r : Fin N) :
    Can464.K3Fin.tripleExcess A J r = Can464.K3Coupling.tripleExcess A J r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (r : Fin N) :
    Can464.K3Fin.rowS A r = Can464.K3Coupling.rowS A r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (r : Fin N) :
    Can464.K3Fin.rowH A r = Can464.K3Coupling.rowH A r := rfl

/-! ### Bindings -/

example : WeightedTriangle := weightedTriangle
example : TriangleCount := triangleCount
example : SplitIdentity := splitIdentity
example : SmallBound := smallBound
example : LargeBound := largeBound
example : Budgets := budgets
example : K3FinBound := k3FinBound

/-! ### Positive control: a known case

For `d = 0` (an orthogonal array of index 1, `N = q³`) all budgets vanish, `L = A_q > 0`, and
`K3FinBound` with `ε = 1/4`, `b = 1`, `Y = 0` gives `0 < 9 (1/4)³ A_q² ≤ 0`. So the statement
reproduces the known non-existence of `OA(q³; 3, q + 2, q)` for odd `q ≥ 3` (Bush 1952). This
checks that the hypotheses of `K3FinBound` are not contradictory in a way that would make the
statement useless, and that the conclusion has content at `d = 0`. -/

theorem no_index_one_array (q : ℕ) (hq : 3 ≤ q) (hodd : Odd q)
    (A : Fin (q ^ 3) → Fin (q + 2) → Fin q) : ¬ IsCoveringArray (q ^ 3) 3 (q + 2) q A := by
  intro hA
  have hd : excessD q (q ^ 3) = 0 := by
    unfold excessD
    push_cast
    ring
  have hB : budgetB q (q ^ 3) 1 = 0 := by
    unfold budgetB
    rw [hd]
    ring
  have hR : budgetR q (q ^ 3) = 0 := by
    unfold budgetR
    rw [hd]
    ring
  have hS : budgetS q (q ^ 3) = 0 := by
    unfold budgetS
    rw [hd]
    ring
  have hq' : (3 : ℚ) ≤ q := by exact_mod_cast hq
  have hA_pos : 0 < aQ q := by
    unfold aQ
    apply div_pos
    · nlinarith
    · linarith
  have hL : marginL q (q ^ 3) (1 / 4) 0 = aQ q := by
    unfold marginL
    rw [hS]
    ring
  have h := k3FinBound q (q ^ 3) hq hodd A hA (1 / 4) 1 0 (by norm_num) (by norm_num) one_pos
    le_rfl (by rw [hB, hR]; norm_num) (by rw [hL]; exact hA_pos)
  rw [hL, hd] at h
  have : 0 < 9 * (1 - 3 * (1 / 4 : ℚ)) ^ 3 * aQ q ^ 2 := by positivity
  linarith

/-! ### Axioms -/

#print axioms weightedTriangle
#print axioms triangleCount
#print axioms splitIdentity
#print axioms smallBound
#print axioms largeBound
#print axioms budgets
#print axioms k3FinBound
#print axioms no_index_one_array

end Can464.K3Fin.Checks
