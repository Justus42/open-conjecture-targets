/-
Binding, axiom check and controls for `DSmallChallenge.lean` (stage 1 of LEAN-SATZ-D: Theorem D
with Füredi as hypothesis, supplement, Füredi-free version, Lemma `triples`).

The build workflow binds only the statements of `Challenge.lean` and `B3Challenge.lean`, and the
workflow lies outside the target folder. This file is built by `lake build` (glob `Can464.+`), so
the bindings below are checked in every build and the `#print axioms` lines appear in the build
log, where the axiom gate reads them. A wrong type makes the build fail.

Controls (`AUFTRAG_LEAN_SATZ_D.md`, Kontrollen, as amended by Justus on 07.12.2026):
* Non-vacuity: the hypotheses of `FurediOutstanding 2` are met by the Fano plane plus an eighth
  block, and its conclusion holds there; the hypotheses of `SatzD` except Füredi and the covering
  property hold at `q = 3` and `q = 25`; covering arrays `CA(N; 3, q + 2, q)` exist.
* Positive control: `dBound 3 = 6`, so `SatzD` gives `CAN(3, 5, 3) ≥ 33` (known value 33).
* `dBound` against the rational formula `min(2q, ⌈q²(q−1)⌈q/4⌉ / (C(q+1,3) − ⌈q/4⌉)⌉)` at
  `q = 3, 5, 7, 25`.
* Counter-check: the variant of Lemma `triples` with `L + 1` is false: a 5-set of `PG(2, 3)` with
  exactly one collinear triple.
-/
module

public import Mathlib
public import Can464.Challenge
public import Can464.K3CouplingChallenge
public import Can464.DSmallChallenge
public import Can464.DSmallTriples
public import Can464.DSmallCut
public import Can464.DSmallCount
public import Can464.DSmallPlane

@[expose] public section

namespace Can464.DSmall.Checks

open Finset

/-! ### Binding -/

/-- The predicate of the statement file is the one of `Challenge.lean`. -/
example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.DSmall.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

/-- `transversalTriples` is the one of the K3 statement file. -/
example {P ι : Type} [Fintype ι] [DecidableEq P] (B : ι → Finset P) (X : Finset P) :
    Can464.DSmall.transversalTriples B X = Can464.K3Coupling.transversalTriples B X :=
  rfl

example : TriplesLemma := triplesLemma
example : SatzD := satzD
example : SatzDNoPlane := satzDNoPlane
example : SatzDFree := satzDFree

/-! ### Non-vacuity of `FurediOutstanding 2`: Fano plane plus one block -/

/-- The seven lines of the Fano plane and an eighth block `{0, 3, 5}`. -/
def fanoPlus : Fin 8 → Finset (Fin 7) :=
  ![{0, 1, 2}, {0, 3, 4}, {0, 5, 6}, {1, 3, 5}, {1, 4, 6}, {2, 3, 6}, {2, 4, 5}, {0, 3, 5}]

theorem existsUnique_of_card {α : Type} [Fintype α] (p : α → Prop) [DecidablePred p]
    (h : (univ.filter p).card = 1) : ∃! a, p a := by
  obtain ⟨a, ha⟩ := card_eq_one.mp h
  refine ⟨a, (mem_filter.mp (ha ▸ mem_singleton_self a)).2, fun b hb => ?_⟩
  have : b ∈ univ.filter p := mem_filter.mpr ⟨mem_univ b, hb⟩
  rw [ha] at this
  exact mem_singleton.mp this

/-- All hypotheses of `FurediOutstanding 2` hold for `fanoPlus`, and its conclusion holds with
`b₀ = 7` (the added block). -/
theorem furedi_two_nonvacuous :
    Fintype.card (Fin 7) = 2 ^ 2 + 2 + 1 ∧ Fintype.card (Fin 8) = 2 ^ 2 + 2 + 2 ∧
      (∀ b, (fanoPlus b).card = 2 + 1) ∧ Function.Injective fanoPlus ∧
      (∀ p p' : Fin 7, p ≠ p' → ∃ b, p ∈ fanoPlus b ∧ p' ∈ fanoPlus b) ∧
      ∃ b₀ : Fin 8, ∀ p p' : Fin 7, p ≠ p' →
        ∃! b : Fin 8, b ≠ b₀ ∧ p ∈ fanoPlus b ∧ p' ∈ fanoPlus b := by
  refine ⟨by simp, by simp, by decide, by decide, by decide, 7, fun p p' h => ?_⟩
  apply existsUnique_of_card
  revert p p'
  decide

/-! ### Hypotheses of `SatzD` at `q = 3` and `q = 25`; existence of covering arrays -/

theorem hyps_3_25 : (Odd 3 ∧ 3 ≤ 3) ∧ (Odd 25 ∧ 3 ≤ 25) := by decide

/-- All `q^k` words, each once, form a `CA(N; t, k, q)`. -/
theorem exists_ca (t k q : ℕ) (hq : 1 ≤ q) :
    ∃ (N : ℕ) (A : Fin N → Fin k → Fin q), IsCoveringArray N t k q A := by
  refine ⟨Fintype.card (Fin k → Fin q), (Fintype.equivFin _).symm, ?_⟩
  intro T _ u
  refine ⟨Fintype.equivFin _ (fun c => if h : c ∈ T then u ⟨c, h⟩ else ⟨0, hq⟩), fun c => ?_⟩
  simp [c.2]

theorem nonvacuous_ca : (∃ (N : ℕ) (A : Fin N → Fin (3 + 2) → Fin 3), IsCoveringArray N 3 5 3 A) ∧
    (∃ (N : ℕ) (A : Fin N → Fin (25 + 2) → Fin 25), IsCoveringArray N 3 27 25 A) :=
  ⟨exists_ca 3 5 3 (by norm_num), exists_ca 3 27 25 (by norm_num)⟩

/-! ### Positive control: `CAN(3, 5, 3) ≥ 33` -/

theorem dBound_three : dBound 3 = 6 := by decide

/-- With Füredi for `q = 3`, every `CA(N; 3, 5, 3)` has `N ≥ 33` (known value `CAN(3, 5, 3) = 33`).
Without Füredi, `N ≥ 30`. -/
theorem can_3_5_3 (N : ℕ) (A : Fin N → Fin (3 + 2) → Fin 3) (hA : IsCoveringArray N 3 5 3 A) :
    (FurediOutstanding 3 → 33 ≤ N) ∧ 30 ≤ N := by
  refine ⟨fun hF => ?_, ?_⟩
  · have h := satzD 3 N A hF (by decide) le_rfl hA
    rw [dBound_three] at h
    simpa using h
  · have h := satzDFree 3 N A (by decide) le_rfl hA
    simpa using h

/-! ### `dBound` against the rational formula -/

/-- The rational formula `min(2q, ⌈q²(q − 1) L / (C(q+1, 3) − L)⌉)`, `L = ⌈q/4⌉`, in `ℤ`. -/
noncomputable def dRat (q : ℕ) : ℤ :=
  min (2 * q) ⌈(q : ℚ) ^ 2 * ((q : ℚ) - 1) * (⌈(q : ℚ) / 4⌉ : ℚ)
    / (((q + 1).choose 3 : ℕ) - (⌈(q : ℚ) / 4⌉ : ℚ))⌉

theorem dRat_eq (q : ℕ) (L c : ℤ) (hL : ⌈(q : ℚ) / 4⌉ = L)
    (hc : ⌈(q : ℚ) ^ 2 * ((q : ℚ) - 1) * (L : ℚ) / (((q + 1).choose 3 : ℕ) - (L : ℚ))⌉ = c) :
    dRat q = min (2 * (q : ℤ)) c := by
  unfold dRat
  rw [hL, hc]

theorem dBound_eq_dRat_3 : (dBound 3 : ℤ) = dRat 3 := by
  rw [dRat_eq 3 1 6 (by rw [Int.ceil_eq_iff]; norm_num)
    (by rw [Int.ceil_eq_iff]; norm_num [Nat.choose]), show dBound 3 = 6 by decide]
  norm_num

theorem dBound_eq_dRat_5 : (dBound 5 : ℤ) = dRat 5 := by
  rw [dRat_eq 5 2 12 (by rw [Int.ceil_eq_iff]; norm_num)
    (by rw [Int.ceil_eq_iff]; norm_num [Nat.choose]), show dBound 5 = 10 by decide]
  norm_num

theorem dBound_eq_dRat_7 : (dBound 7 : ℤ) = dRat 7 := by
  rw [dRat_eq 7 2 11 (by rw [Int.ceil_eq_iff]; norm_num)
    (by rw [Int.ceil_eq_iff]; norm_num [Nat.choose]), show dBound 7 = 11 by decide]
  norm_num

theorem dBound_eq_dRat_25 : (dBound 25 : ℤ) = dRat 25 := by
  rw [dRat_eq 25 7 41 (by rw [Int.ceil_eq_iff]; norm_num)
    (by rw [Int.ceil_eq_iff]; norm_num [Nat.choose]), show dBound 25 = 41 by decide]
  norm_num

/-! ### Counter-check: Lemma `triples` with `L + 1` is false (`PG(2, 3)`) -/

/-- The 13 lines of `PG(2, 3)` (points `Fin 13`; computed by a throw-away script, checked here by
`decide`: every pair of points on exactly one line). -/
def pg3 : Fin 13 → Finset (Fin 13) :=
  ![{1, 4, 7, 10}, {0, 4, 5, 6}, {3, 4, 9, 11}, {2, 4, 8, 12}, {0, 1, 2, 3}, {1, 6, 9, 12},
    {1, 5, 8, 11}, {0, 10, 11, 12}, {3, 6, 8, 10}, {2, 5, 9, 10}, {0, 7, 8, 9}, {2, 6, 7, 11},
    {3, 5, 7, 12}]

/-- A 5-set with exactly one collinear triple (`{0, 1, 2}` on the line `{0, 1, 2, 3}`). -/
def pg3X : Finset (Fin 13) := {0, 1, 2, 4, 9}

theorem pg3_exact : ∀ p p' : Fin 13, p ≠ p' → ∃! b, p ∈ pg3 b ∧ p' ∈ pg3 b := by
  intro p p' h
  apply existsUnique_of_card
  revert p p'
  decide

theorem pg3X_triples : transversalTriples pg3 pg3X = 1 := by decide

/-- Lemma `triples` with `L + 1` in place of `L`. -/
def TriplesLemmaPlusOne : Prop :=
  ∀ (P ι : Type) [Fintype P] [DecidableEq P] [Fintype ι] (q : ℕ) (B : ι → Finset P)
    (X : Finset P),
    Odd q → 3 ≤ q → Fintype.card P = q ^ 2 + q + 1 → (∀ b, (B b).card = q + 1) →
    (∀ p p' : P, p ≠ p' → ∃! b, p ∈ B b ∧ p' ∈ B b) → X.card = q + 2 →
      tripleL q + 1 ≤ transversalTriples B X

/-- **Counter-check**: the variant with `L + 1` is false, since `PG(2, 3)` has a 5-set with only
one collinear triple, while `tripleL 3 + 1 = 2`. -/
theorem not_triplesLemmaPlusOne : ¬ TriplesLemmaPlusOne := by
  intro h
  have := h (Fin 13) (Fin 13) 3 pg3 pg3X (by decide) le_rfl (by simp) (by decide) pg3_exact
    (by decide)
  rw [pg3X_triples] at this
  exact absurd this (by decide)

/-- The same instance meets Lemma `triples` itself: `tripleL 3 = 1 ≤ 1`. -/
theorem pg3_triplesLemma : tripleL 3 ≤ transversalTriples pg3 pg3X :=
  triplesLemma (Fin 13) (Fin 13) 3 pg3 pg3X (by decide) le_rfl (by simp) (by decide) pg3_exact
    (by decide)

/-! ### Axioms -/

#print axioms triplesLemma
#print axioms satzD
#print axioms satzDNoPlane
#print axioms satzDFree
#print axioms furedi_two_nonvacuous
#print axioms hyps_3_25
#print axioms nonvacuous_ca
#print axioms can_3_5_3
#print axioms dBound_eq_dRat_3
#print axioms dBound_eq_dRat_5
#print axioms dBound_eq_dRat_7
#print axioms dBound_eq_dRat_25
#print axioms not_triplesLemmaPlusOne
#print axioms pg3_triplesLemma

end Can464.DSmall.Checks
