/-
Binding, axiom check and controls for `K3CouplingChallenge.lean` (stage A of K3: parity lemma,
(2.4), coupling inequality (4.1)).

The build workflow binds only the statements of `Challenge.lean` and `B3Challenge.lean`, and the
workflow lies outside the target folder. This file is built by `lake build` (glob `Can464.+`), so
the bindings below are checked in every build and the `#print axioms` lines appear in the build
log. A wrong type makes the build fail.

Negative controls for "`q` odd" (`AUFTRAG_LEAN_K3_STUFE_A.md`, Kontrollen): for `q = 2` both the
parity lemma and the coupling inequality are false, with all other hypotheses satisfied
(Fano plane; the even-weight array `OA(8; 3, 4, 2)`). In the proofs `q` odd is used at exactly one
place: `K3CouplingParity.outer_point` (`|X| = q + 2` odd).
-/
module

public import Can464.Challenge
public import Can464.K3CouplingChallenge
public import Can464.K3CouplingParity
public import Can464.K3CouplingChain

@[expose] public section

namespace Can464.K3Coupling.Checks

open Finset

/-- The predicate of the statement file is the one of `Challenge.lean`. -/
example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K3Coupling.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example : ParityLemma.{0, 0} := parityLemma
example : RowTripleIdentity := rowTripleIdentity
example : CouplingBound := couplingBound

/-! ### Negative control 1: the parity lemma needs `q` odd -/

/-- The lines of the Fano plane (projective plane of order 2). -/
def fano : Fin 7 → Finset (Fin 7) :=
  ![{0, 1, 2}, {0, 3, 4}, {0, 5, 6}, {1, 3, 5}, {1, 4, 6}, {2, 3, 6}, {2, 4, 5}]

/-- The complement of the line `{0, 1, 2}`: four points, no three on a line. -/
def fanoX : Finset (Fin 7) := {3, 4, 5, 6}

/-- With `q = 2` (even) all hypotheses of the parity lemma except `Odd q` hold for the Fano plane
and `X = fanoX`, but `4q T + 2q D = 0 < 3 = q² − 1`. -/
theorem parity_fails_for_q_two :
    Fintype.card (Fin 7) = 2 ^ 2 + 2 + 1 ∧ (∀ b, (fano b).card = 2 + 1) ∧
      (∀ p p' : Fin 7, p ≠ p' → ∃ b, p ∈ fano b ∧ p' ∈ fano b) ∧ fanoX.card = 2 + 2 ∧
      ¬ (((2 : ℕ) : ℤ) ^ 2 - 1
          ≤ 4 * ((2 : ℕ) : ℤ) * (transversalTriples fano fanoX : ℤ)
            + 2 * ((2 : ℕ) : ℤ) * transversalExcess 2 fano fanoX) := by
  refine ⟨by simp, by decide, by decide, by decide, ?_⟩
  have hT : transversalTriples fano fanoX = 0 := by decide
  have hD : transversalExcess 2 fano fanoX = 0 := by decide
  rw [hT, hD]
  norm_num

/-! ### Negative control 2: the coupling inequality needs `q` odd -/

/-- The even-weight words of length 4 over `Fin 2`: an `OA(8; 3, 4, 2)`. -/
def evenOA : Fin 8 → Fin 4 → Fin 2 :=
  ![![0, 0, 0, 0], ![0, 0, 1, 1], ![0, 1, 0, 1], ![0, 1, 1, 0],
    ![1, 0, 0, 1], ![1, 0, 1, 0], ![1, 1, 0, 0], ![1, 1, 1, 1]]

/-- Strength 3 of `evenOA`, column triple by column triple (checked by `decide`). -/
theorem evenOA_triples : ∀ c₁ c₂ c₃ : Fin 4, ∀ x₁ x₂ x₃ : Fin 2, c₁ ≠ c₂ → c₁ ≠ c₃ → c₂ ≠ c₃ →
    ∃ s, evenOA s c₁ = x₁ ∧ evenOA s c₂ = x₂ ∧ evenOA s c₃ = x₃ := by
  decide

theorem evenOA_isCoveringArray : IsCoveringArray 8 3 (2 + 2) 2 evenOA := by
  intro T hT u
  obtain ⟨c₁, c₂, c₃, h12, h13, h23, rfl⟩ := card_eq_three.mp hT
  obtain ⟨s, h1, h2, h3⟩ := evenOA_triples c₁ c₂ c₃
    (u ⟨c₁, by simp⟩) (u ⟨c₂, by simp⟩) (u ⟨c₃, by simp⟩) h12 h13 h23
  refine ⟨s, fun ⟨c, hc⟩ => ?_⟩
  simp only [mem_insert, mem_singleton] at hc
  rcases hc with rfl | rfl | rfl
  · exact h1
  · exact h2
  · exact h3

/-- With `q = 2` (even), `evenOA` is a `CA(8; 3, q + 2, q)`, but row `0` has
`4q H + 2q S = 0 < 3 = (q − 1)(q² − 1)`. -/
theorem coupling_fails_for_q_two :
    IsCoveringArray 8 3 (2 + 2) 2 evenOA ∧
      ¬ ((((2 : ℕ) : ℤ) - 1) * (((2 : ℕ) : ℤ) ^ 2 - 1)
          ≤ 4 * ((2 : ℕ) : ℤ) * rowH evenOA 0 + 2 * ((2 : ℕ) : ℤ) * rowS evenOA 0) := by
  refine ⟨evenOA_isCoveringArray, ?_⟩
  have hH : rowH evenOA 0 = 0 := by decide
  have hS : rowS evenOA 0 = 0 := by decide
  rw [hH, hS]
  norm_num

/-! ### Non-vacuity: the hypothesis of `CouplingBound` can be met for every `q ≥ 1` -/

/-- All `q^(q+2)` words, each once, form a `CA(N; 3, q + 2, q)`. -/
theorem exists_coveringArray (q : ℕ) (hq : 1 ≤ q) :
    ∃ (N : ℕ) (A : Fin N → Fin (q + 2) → Fin q), IsCoveringArray N 3 (q + 2) q A := by
  refine ⟨Fintype.card (Fin (q + 2) → Fin q), (Fintype.equivFin _).symm, ?_⟩
  intro T _ u
  refine ⟨Fintype.equivFin _ (fun c => if h : c ∈ T then u ⟨c, h⟩ else ⟨0, hq⟩), fun c => ?_⟩
  simp [c.2]

#print axioms parityLemma
#print axioms rowTripleIdentity
#print axioms couplingBound
#print axioms parity_fails_for_q_two
#print axioms coupling_fails_for_q_two

end Can464.K3Coupling.Checks
