/-
Negative control for the axiom gate (throwaway branch, not for main).
`usesOwnAxiom` depends on the own axiom `bogus`; `usesSorry` depends on `sorryAx`.
The axiom gate of the build workflow must fail on both lines.
-/
module

@[expose] public section

namespace Can464.GateNegative

axiom bogus : (1 : Nat) = 2

theorem usesOwnAxiom : (1 : Nat) = 2 := bogus

theorem usesSorry : (2 : Nat) = 3 := sorry

#print axioms usesOwnAxiom
#print axioms usesSorry

end Can464.GateNegative
