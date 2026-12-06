/-
Binding and axiom check for `K4Challenge.lean` (K4: (M7) per row and K4-fin).

This file is built by `lake build` (glob `Can464.+`), so the bindings below are checked in every
build and the `#print axioms` lines appear in the build log. A wrong type makes the build fail.

The notions repeated in `K4Challenge.lean` are checked against stage B (`K3FinChallenge`), stage A
(`K3CouplingChallenge`) and `Challenge.lean` by `Iff.rfl` / `rfl`: the repetition is literal.
-/
module

public import Can464.Challenge
public import Can464.K3CouplingChallenge
public import Can464.K3CouplingChecks
public import Can464.K3FinChallenge
public import Can464.K4Challenge
public import Can464.K4Row
public import Can464.K4Chain

@[expose] public section

namespace Can464.K4.Checks

/-! ### The repeated notions are the ones of stage B, stage A and `Challenge.lean` -/

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4.IsCoveringArray N t k q A ↔ Can464.K3Fin.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4.IsCoveringArray N t k q A ↔ Can464.K3Coupling.IsCoveringArray N t k q A :=
  Iff.rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (J : Finset (Fin k)) (r : Fin N) :
    Can464.K4.agreeCount A J r = Can464.K3Fin.agreeCount A J r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (i : Fin k) (a : Fin q) :
    Can464.K4.colCount A i a = Can464.K3Fin.colCount A i a := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (i : Fin k) (a : Fin q) :
    Can464.K4.colExcess A i a = Can464.K3Fin.colExcess A i a := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (J : Finset (Fin k)) (r : Fin N) :
    Can464.K4.tripleExcess A J r = Can464.K3Fin.tripleExcess A J r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (r : Fin N) :
    Can464.K4.rowS A r = Can464.K3Fin.rowS A r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (e : Finset (Fin k)) (r : Fin N) :
    Can464.K4.pairExcess A e r = Can464.K3Fin.pairExcess A e r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (b : ℚ) (r : Fin N) :
    Can464.K4.rowHb A b r = Can464.K3Fin.rowHb A b r := rfl

example (N k q : ℕ) (A : Fin N → Fin k → Fin q) (b : ℚ) (r : Fin N) :
    Can464.K4.hLarge A b r = Can464.K3Fin.hLarge A b r := rfl

/-! ### Bindings -/

example : RowLargeBound := rowLargeBound
example : K4FinBound := k4FinBound

/-! ### Controls

Positive control (a known case): for `N = q³` the conclusion reads `q³ < 0`, so `K4FinBound`
reproduces the known non-existence of `OA(q³; 3, q + 2, q)` for odd `q ≥ 101` (Bush 1952).

Non-vacuity: for every `q ≥ 1` a covering array of strength 3 with `q + 2` columns exists (stage A,
`exists_coveringArray`), so the hypotheses of `K4FinBound` can be met; e.g. at `q = 101`
`K4FinBound` gives a real inequality for an existing array. -/

theorem no_index_one_array (q : ℕ) (hq : 101 ≤ q) (hodd : Odd q)
    (A : Fin (q ^ 3) → Fin (q + 2) → Fin q) : ¬ IsCoveringArray (q ^ 3) 3 (q + 2) q A := by
  intro hA
  have h := k4FinBound q (q ^ 3) hq hodd A hA
  push_cast at h
  simp at h
  have : (0 : ℚ) ≤ (q : ℚ) ^ 3 := by positivity
  linarith

theorem nonvacuous : ∃ (N : ℕ) (A : Fin N → Fin (101 + 2) → Fin 101),
    IsCoveringArray N 3 (101 + 2) 101 A ∧
      ((101 : ℕ) : ℚ) ^ 3 < 9 * ((N : ℚ) - ((101 : ℕ) : ℚ) ^ 3) ^ 2 := by
  obtain ⟨N, A, hA⟩ := Can464.K3Coupling.Checks.exists_coveringArray 101 (by norm_num)
  exact ⟨N, A, hA, k4FinBound 101 N le_rfl (by decide) A hA⟩

/-! ### Axioms -/

#print axioms rowLargeBound
#print axioms k4FinBound
#print axioms no_index_one_array
#print axioms nonvacuous

end Can464.K4.Checks
