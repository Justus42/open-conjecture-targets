/-
Binding and axiom check for `R3OrderChallenge.lean` (order `Θ(q^(t−1))` for `k = t + r`).

The build workflow binds only the statements of `Challenge.lean` and `B3Challenge.lean`, and the
workflow lies outside the target folder. This file is built by `lake build` (glob `Can464.+`), so
the bindings below are checked in every build and the `#print axioms` lines appear in the build
log. A wrong type makes the build fail.
-/
module

public import Can464.R3OrderChallenge
public import Can464.R3OrderChain

namespace Can464.R3Order.Checks

/-- The predicate of the statement file is the one of `Challenge.lean`. -/
example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.R3Order.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example : LowerBound := lowerBound
example : UpperBound.{0} := upperBound
example : UpperBoundExplicit.{0} := upperBoundExplicit

#print axioms lowerBound
#print axioms upperBound
#print axioms upperBoundExplicit

end Can464.R3Order.Checks
