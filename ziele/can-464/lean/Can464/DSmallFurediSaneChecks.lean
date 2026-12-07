/-
Binding, axiom check and controls for stage 2 of LEAN-SATZ-D (`DSmallFurediSaneChallenge.lean`):
Theorem D and its supplement without the hypothesis `FurediOutstanding q`.

As `DSmallChecks.lean`, this file is built by `lake build` (glob `Can464.+`), so the bindings are
checked in every build and the `#print axioms` lines appear in the build log for the axiom gate.

Controls:
* The new statements imply the old ones (`SatzD`, `SatzDNoPlane`), so nothing was weakened.
* Positive control: `furediOutstanding 2` applied to the Fano plane plus one block
  (`fanoPlus` of `DSmallChecks.lean`, hypotheses checked there by `decide`) gives a block `b₀`;
  `b₀ = 7` is the only correct choice there (`fanoPlus_b0_unique`), and the theorem finds it.
* Negative control: the conclusion of `FurediOutstanding 2` is false for `fanoPlus` with `b₀ = 0`
  (`fanoPlus_b0_zero_fails`), so the conclusion is not trivially true.
* `CAN(3, 5, 3) ≥ 33` now without hypothesis (known value 33).
-/
module

public import Mathlib
public import Can464.DSmallChallenge
public import Can464.DSmallFurediSaneChallenge
public import Can464.DSmallFurediSane
public import Can464.DSmallFurediSaneBridge
public import Can464.DSmallChecks

@[expose] public section

namespace Can464.DSmall.FurediSaneChecks

open Finset Can464.DSmall.Checks

/-! ### Binding -/

example (q : ℕ) (hq : 2 ≤ q) : FurediOutstanding q := furediOutstanding q hq
example : SatzDUnconditional := satzDUnconditional
example : SatzDNoPlaneUnconditional := satzDNoPlaneUnconditional

/-- The new statements are at least as strong as those of stage 1. -/
theorem unconditional_implies : (SatzDUnconditional → SatzD) ∧
    (SatzDNoPlaneUnconditional → SatzDNoPlane) :=
  ⟨fun h q N A _ => h q N A, fun h q N A _ => h q N A⟩

/-- Gardiner's theorem, as copied, with the hypotheses that the bridge uses. -/
example {α ι : Type} [Fintype α] [DecidableEq α] [Fintype ι] {q : ℕ} (hq : 2 ≤ q)
    {B : ι → Finset α} (hv : Fintype.card α = FurediSane.pointCount q)
    (hB : FurediSane.Multicover.IsCover B (q + 1) 2 1)
    (hn : Fintype.card ι = FurediSane.pointCount q + 1) :
    ∃ J : Finset ι, J.card = FurediSane.pointCount q ∧
      FurediSane.ExactDesign.IsDesign (fun j : J => B j.val) (q + 1) 2 1 :=
  FurediSane.furedi_sane_deletion hq hv hB hn

/-! ### Positive and negative control on the Fano plane plus one block -/

/-- `∃!` over a finite type as a cardinality, so that `decide` applies. -/
theorem existsUnique_iff_card {α : Type} [Fintype α] (p : α → Prop) [DecidablePred p] :
    (∃! a, p a) ↔ (univ.filter p).card = 1 := by
  refine ⟨fun ⟨a, ha, hu⟩ => card_eq_one.mpr ⟨a, ?_⟩, existsUnique_of_card p⟩
  ext b
  simp only [mem_filter, mem_univ, true_and, mem_singleton]
  exact ⟨hu b, fun h => h ▸ ha⟩

/-- In `fanoPlus`, `7` is the only block whose removal leaves every pair in exactly one block. -/
theorem fanoPlus_b0_unique (b₀ : Fin 8)
    (h : ∀ p p' : Fin 7, p ≠ p' →
      ∃! b : Fin 8, b ≠ b₀ ∧ p ∈ fanoPlus b ∧ p' ∈ fanoPlus b) :
    b₀ = 7 := by
  simp only [existsUnique_iff_card] at h
  revert h
  revert b₀
  decide

/-- Negative control: with `b₀ = 0` the conclusion fails. -/
theorem fanoPlus_b0_zero_fails :
    ¬ ∀ p p' : Fin 7, p ≠ p' →
      ∃! b : Fin 8, b ≠ 0 ∧ p ∈ fanoPlus b ∧ p' ∈ fanoPlus b := by
  simp only [existsUnique_iff_card]
  decide

/-- Positive control: the proved Füredi theorem, applied to `fanoPlus`, yields `b₀ = 7`. -/
theorem furediOutstanding_fanoPlus : ∃ b₀ : Fin 8, b₀ = 7 ∧
    ∀ p p' : Fin 7, p ≠ p' →
      ∃! b : Fin 8, b ≠ b₀ ∧ p ∈ fanoPlus b ∧ p' ∈ fanoPlus b := by
  obtain ⟨h7, h8, hB, hinj, hcov, -⟩ := furedi_two_nonvacuous
  obtain ⟨b₀, hb₀⟩ := furediOutstanding 2 le_rfl (Fin 7) (Fin 8) fanoPlus h7 h8 hB hinj hcov
  exact ⟨b₀, fanoPlus_b0_unique b₀ hb₀, hb₀⟩

/-! ### Positive control: `CAN(3, 5, 3) ≥ 33` without hypothesis -/

theorem can_3_5_3_unconditional (N : ℕ) (A : Fin N → Fin (3 + 2) → Fin 3)
    (hA : IsCoveringArray N 3 5 3 A) : 33 ≤ N := by
  have h := satzDUnconditional 3 N A (by decide) le_rfl hA
  rw [dBound_three] at h
  simpa using h

/-! ### Axioms -/

#print axioms FurediSane.furedi_sane_deletion
#print axioms furediOutstanding
#print axioms satzDUnconditional
#print axioms satzDNoPlaneUnconditional
#print axioms unconditional_implies
#print axioms fanoPlus_b0_unique
#print axioms fanoPlus_b0_zero_fails
#print axioms furediOutstanding_fanoPlus
#print axioms can_3_5_3_unconditional

end Can464.DSmall.FurediSaneChecks
