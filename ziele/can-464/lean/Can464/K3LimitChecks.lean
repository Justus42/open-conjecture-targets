/-
Binding and axiom check for `K3LimitChallenge.lean` (stage C of K3: version (c), the polynomial
form of the superlinear lower bound).

The build workflow binds only the statements of `Challenge.lean` and `B3Challenge.lean`, and the
workflow lies outside the target folder. This file is built by `lake build` (glob `Can464.+`), so
the binding below is checked in every build and the `#print axioms` lines appear in the build log.
A wrong type makes the build fail.
-/
module

public import Can464.Challenge
public import Can464.K3CouplingChallenge
public import Can464.K3CouplingChecks
public import Can464.K3FinChallenge
public import Can464.K3LimitChallenge
public import Can464.K3LimitChain

@[expose] public section

namespace Can464.K3Limit.Checks

/-! ### The repeated predicate is the one of `Challenge.lean` and of stages A, B -/

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K3Limit.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K3Limit.IsCoveringArray N t k q A ↔ Can464.K3Fin.IsCoveringArray N t k q A :=
  Iff.rfl

/-! ### Binding -/

example : K3Bound := k3Bound

/-! ### Non-vacuity and a known case -/

/-- The hypothesis of `K3Bound` can be met for every `q ≥ 1` (the array of all words, stage A). -/
theorem hypothesis_satisfiable (q : ℕ) (hq : 1 ≤ q) :
    ∃ (N : ℕ) (A : Fin N → Fin (q + 2) → Fin q), IsCoveringArray N 3 (q + 2) q A :=
  Can464.K3Coupling.Checks.exists_coveringArray q hq

/-- Positive control: `K3Bound` with `c = 1` gives, for all large odd `q`, that no
`CA(q³; 3, q + 2, q)` exists (known: Bush 1952, for every odd `q ≥ 3`). -/
theorem no_index_one_array_eventually :
    ∃ q₀ : ℕ, ∀ q : ℕ, q₀ ≤ q → Odd q → 1 ≤ q →
      ∀ A : Fin (q ^ 3) → Fin (q + 2) → Fin q, ¬ IsCoveringArray (q ^ 3) 3 (q + 2) q A := by
  obtain ⟨q₀, h⟩ := k3Bound 1 (by norm_num)
  refine ⟨q₀, fun q hq hodd hq1 A hA => ?_⟩
  have h1 := h q hq hodd (q ^ 3) A hA
  push_cast at h1
  have hq0 : (0 : ℚ) < (q : ℚ) ^ 7 := by
    have : (1 : ℚ) ≤ q := by exact_mod_cast hq1
    positivity
  simp at h1
  linarith

/-! ### Axioms -/

#print axioms k3Bound
#print axioms no_index_one_array_eventually

end Can464.K3Limit.Checks
