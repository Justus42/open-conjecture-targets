/-
Binding and axiom check for `RankLabelChallenge.lean` (labelled rank arrays: (RL1), (RL2), (RG)).

The build workflow binds only the statements of `Challenge.lean` and `B3Challenge.lean`, and the
workflow lies outside the target folder. This file is built by `lake build` (glob `Can464.+`), so
the bindings below are checked in every build and the `#print axioms` lines appear in the build
log. A wrong type makes the build fail.
-/
module

public import Can464.RankLabelChallenge
public import Can464.RankLabelChain

namespace Can464.RankLabel.Checks

/-- The predicate of the statement file is the one of `Challenge.lean`. -/
example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.RankLabel.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example : LabelCover.{0} := labelCover
example : LabelSize.{0} := labelSize
example : ClassBound.{0} := classBound

/-- (RL1) is not vacuous: every finite set of words, in particular the labelled rank array, has a
listing `Fin N → …` without repetitions. -/
example {α : Type} [Finite α] (P : α → Prop) :
    ∃ A : Fin (Nat.card {a // P a}) → α, Function.Injective A ∧ Set.range A = {a | P a} :=
  exists_listing P

#print axioms labelCover
#print axioms labelSize
#print axioms classBound

end Can464.RankLabel.Checks
