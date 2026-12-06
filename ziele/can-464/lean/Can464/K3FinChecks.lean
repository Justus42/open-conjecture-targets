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

/-! ### Axioms -/

#print axioms weightedTriangle
#print axioms triangleCount
#print axioms splitIdentity
#print axioms smallBound
#print axioms largeBound
#print axioms budgets
#print axioms k3FinBound

end Can464.K3Fin.Checks
