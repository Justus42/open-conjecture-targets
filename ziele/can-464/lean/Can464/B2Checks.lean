/-
Controls for the round-8 definitions (`Challenge.lean`, `B2Chain.lean`).

Positive controls: the values of the left-hand side of (1) and of `D` in the tables of Glied 12
and Glied 13 of B2, and small cases of the scaffold definitions, computed by the kernel
(`decide +kernel`, no native code evaluation). Negative controls: the same cases with a wrong
value are refuted by the kernel.

Since round 13 the statements are printed by the build workflow, not by this file.
Since the axiom gate (06.12.2026) the `#print axioms` lines below appear in the build log, and the
build workflow fails on any axiom other than `propext`, `Classical.choice`, `Quot.sound`.
-/
module

public import Can464.B2Chain

@[expose] public section

namespace Can464.B2Checks

open Can464 Can464.B2

/-! ### Glied 12, `(t, q) = (4, 4)`: `D = 768 = 4 * 192`, `A(21) = 189`, `A(22) = 193` -/

theorem d_4_4 : dB2 4 4 = 768 := by decide +kernel
theorem lhs_4_4_21 : lhsB2 4 4 21 = 189 := by decide +kernel
theorem lhs_4_4_22 : lhsB2 4 4 22 = 193 := by decide +kernel
/-- Negative control. -/
theorem lhs_4_4_22_ne : lhsB2 4 4 22 ≠ 192 := by decide +kernel

/-! ### Glied 13, `(t, q) = (5, 5)`: `D = 12500 = 5 * 2500`, `A(169) = 2483`, `A(170) = 2524` -/

theorem d_5_5 : dB2 5 5 = 12500 := by decide +kernel
theorem lhs_5_5_169 : lhsB2 5 5 169 = 2483 := by decide +kernel
theorem lhs_5_5_170 : lhsB2 5 5 170 = 2524 := by decide +kernel
/-- Negative control. -/
theorem lhs_5_5_170_ne : lhsB2 5 5 170 ≠ 2500 := by decide +kernel

/-! ### Glied 2: `P` and `G` at `n = 5`, `q = 4`, `u = 5`, and `A(22) = 4 * 22 + G(5)` -/

theorem pfun_4_5 : Pfun 4 5 = 2 := by decide +kernel
theorem gfun_5_4_5 : Gfun 5 4 5 = 105 := by decide +kernel
/-- Negative control. -/
theorem gfun_5_4_5_ne : Gfun 5 4 5 ≠ 104 := by decide +kernel

/-! ### Holes: the single row `000` (`n = 3`, `q = 2`) leaves the 4 holes `011, 101, 110, 111` -/

/-- One row `000`. -/
def row000 : Fin 1 → Fin 3 → Fin 2 := ![![0, 0, 0]]

theorem holes_row000 : (holes row000).card = 4 := by decide +kernel
/-- Negative control. -/
theorem holes_row000_ne : (holes row000).card ≠ 3 := by decide +kernel

/-! ### Symbol cut: in `0000, 0111, 1011, 1101, 1110` the symbol `0` occurs twice in column `0` -/

/-- The rows `0000, 0111, 1011, 1101, 1110`: a covering array `CA(5; 2, 4, 2)`. -/
def ca5 : Fin 5 → Fin 4 → Fin 2 :=
  ![![0, 0, 0, 0], ![0, 1, 1, 1], ![1, 0, 1, 1], ![1, 1, 0, 1], ![1, 1, 1, 0]]

theorem cutRows_ca5 : (cutRows ca5 0 0).card = 2 := by decide +kernel
/-- Negative control. -/
theorem cutRows_ca5_ne : (cutRows ca5 0 0).card ≠ 3 := by decide +kernel

/-! ### Axioms -/

#print axioms d_4_4
#print axioms lhs_4_4_21
#print axioms lhs_4_4_22
#print axioms lhs_4_4_22_ne
#print axioms d_5_5
#print axioms lhs_5_5_169
#print axioms lhs_5_5_170
#print axioms lhs_5_5_170_ne
#print axioms pfun_4_5
#print axioms gfun_5_4_5
#print axioms gfun_5_4_5_ne
#print axioms holes_row000
#print axioms holes_row000_ne
#print axioms cutRows_ca5
#print axioms cutRows_ca5_ne

end Can464.B2Checks
