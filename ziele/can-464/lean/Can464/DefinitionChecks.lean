/-
Sanity checks for the definition `Can464.IsCoveringArray` (round 4, item e).

Positive control: a known `CA(5; 2, 4, 2)` satisfies the definition.
Negative control: the same array with one row removed does not.
Both are decided by the kernel (`decide +kernel`); no native code evaluation is used.
Since the axiom gate (06.12.2026) the `#print axioms` lines below appear in the build log, and the
build workflow fails on any axiom other than `propext`, `Classical.choice`, `Quot.sound`.
-/
module

public import Can464.Challenge

@[expose] public section

namespace Can464.DefinitionChecks

open Can464

/-- The rows `0000, 0111, 1011, 1101, 1110`: a covering array `CA(5; 2, 4, 2)`. -/
def ca5 : Fin 5 → Fin 4 → Fin 2 :=
  ![![0, 0, 0, 0], ![0, 1, 1, 1], ![1, 0, 1, 1], ![1, 1, 0, 1], ![1, 1, 1, 0]]

/-- The same array without its first row `0000`. -/
def ca5Minus : Fin 4 → Fin 4 → Fin 2 :=
  ![![0, 1, 1, 1], ![1, 0, 1, 1], ![1, 1, 0, 1], ![1, 1, 1, 0]]

instance (N t k q : ℕ) (A : Fin N → Fin k → Fin q) : Decidable (IsCoveringArray N t k q A) := by
  unfold IsCoveringArray
  infer_instance

/-- Positive control: `ca5` is a `CA(5; 2, 4, 2)`. -/
theorem ca5_isCoveringArray : IsCoveringArray 5 2 4 2 ca5 := by
  decide +kernel

/-- Negative control: without the row `0000` the array is not a `CA(4; 2, 4, 2)`
(no row shows `0, 0` in columns `0` and `1`). -/
theorem ca5Minus_not_isCoveringArray : ¬ IsCoveringArray 4 2 4 2 ca5Minus := by
  decide +kernel

/-! ### Axioms -/

#print axioms ca5_isCoveringArray
#print axioms ca5Minus_not_isCoveringArray

end Can464.DefinitionChecks
