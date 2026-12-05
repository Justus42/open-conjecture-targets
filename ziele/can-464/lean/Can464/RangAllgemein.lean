/-
Claim RA1 of `Justus42/covering-arrays-theory`, `docs/fernziel/R3_RANG_ALLGEMEIN.md`, §1
(universal covering by the rank-loss set; Beleg B there).

Setting of the source: `K` a finite field, `t r : ℕ`, `r ≥ 1`, `n = t + r`, `D = t + 2r − 1`.
Symbols are the lines of `K²`, given by nonzero representatives. For arbitrary linear maps
`T i : K² → K^D` the set of words whose image vectors `T i (u i)` are linearly dependent meets
every `t`-fixing: whatever `t` coordinates `F` and nonzero representatives on `F` are fixed, the
free coordinates can be completed by nonzero vectors so that the family becomes dependent.

What is formalised here:
* `linearIndependent_smul_iff`, `linearIndependent_rep_iff`: linear independence does not change
  when single vectors (or single representatives) are scaled by nonzero scalars. So the rank-loss
  set depends only on the lines, not on the chosen representatives.
* `ra1`: RA1 in representative form, for every field `K` (finiteness of `K` is not used, so the
  statement is stated without it; it contains the finite case).

Proof route (deviates in form from the source, same dimension count): the source splits into
case I (fixed vectors dependent), case IIa (some reduced map not injective) and case IIb (the sum
map on `(K²)^r` into the quotient of dimension `2r − 1` has a kernel). Here the three cases are
handled at once by one kernel argument without a quotient: the linear map
`(a, x) ↦ ∑_{i ∈ F} a i • T i (u i) + ∑_{i ∉ F} T i (x i)` goes from a space of dimension
`t + 2r` to `K^D` of dimension `t + 2r − 1`, so it has a nonzero kernel vector `(a, x)`.
Free coordinates with `x i ≠ 0` take `x i`, free coordinates with `x i = 0` take an arbitrary
nonzero vector (coefficient `0`), fixed coordinates keep `u i` (coefficient `a i`). If `x = 0`
then `a ≠ 0` (this is case I of the source); otherwise some free coefficient is `1`.
-/
module

public import Mathlib

@[expose] public section

namespace Can464.RangAllgemein

open Module

variable {K : Type*} [Field K]

/-- Linear independence is unchanged when every vector is scaled by a nonzero scalar. -/
theorem linearIndependent_smul_iff {ι V : Type*} [AddCommGroup V] [Module K V]
    (v : ι → V) (c : ι → K) (hc : ∀ i, c i ≠ 0) :
    LinearIndependent K (fun i => c i • v i) ↔ LinearIndependent K v := by
  have h := LinearIndependent.units_smul_iff v (fun i => Units.mk0 (c i) (hc i))
  have he : ((fun i => Units.mk0 (c i) (hc i)) • v) = fun i => c i • v i := by
    funext i
    simp [Units.smul_def]
  rwa [he] at h

/-- Independence of the representatives: if `w i = c i • u i` with all `c i ≠ 0`, then the image
families `T i (w i)` and `T i (u i)` are linearly independent together or not at all. -/
theorem linearIndependent_rep_iff {ι V W : Type*} [AddCommGroup V] [Module K V]
    [AddCommGroup W] [Module K W] (T : ι → V →ₗ[K] W) (u w : ι → V) (c : ι → K)
    (hc : ∀ i, c i ≠ 0) (hw : ∀ i, w i = c i • u i) :
    LinearIndependent K (fun i => T i (w i)) ↔ LinearIndependent K (fun i => T i (u i)) := by
  have he : (fun i => T i (w i)) = fun i => c i • T i (u i) := by
    funext i
    rw [hw i, map_smul]
  rw [he]
  exact linearIndependent_smul_iff _ c hc

/-- **RA1** (representative form). Let `r ≥ 1`, `D = t + 2r − 1` and let
`T i : K² → K^D` (`i < t + r`) be arbitrary linear maps. For every set `F` of `t` coordinates and
every choice `u` with `u i ≠ 0` on `F`, there is `u'` with `u' i ≠ 0` for all `i`, `u' i = u i`
on `F`, and the family `T i (u' i)` linearly dependent. -/
theorem ra1 (t r : ℕ) (hr : 1 ≤ r)
    (T : Fin (t + r) → (Fin 2 → K) →ₗ[K] (Fin (t + 2 * r - 1) → K))
    (F : Finset (Fin (t + r))) (hF : F.card = t)
    (u : Fin (t + r) → Fin 2 → K) (hu : ∀ i ∈ F, u i ≠ 0) :
    ∃ u' : Fin (t + r) → Fin 2 → K, (∀ i, u' i ≠ 0) ∧ (∀ i ∈ F, u' i = u i) ∧
      ¬ LinearIndependent K (fun i => T i (u' i)) := by
  classical
  -- The map `(a, x) ↦ ∑_{j ∈ F} a j • T j (u j) + ∑_{j ∉ F} T j (x j)`.
  let L : ((F → K) × (↥(Fᶜ) → (Fin 2 → K))) →ₗ[K] (Fin (t + 2 * r - 1) → K) :=
    (∑ j : F, (LinearMap.proj (R := K) (φ := fun _ : F => K) j).smulRight (T j (u j)))
        ∘ₗ LinearMap.fst K _ _
      + (∑ j : ↥(Fᶜ), T j ∘ₗ LinearMap.proj (R := K) (φ := fun _ : ↥(Fᶜ) => Fin 2 → K) j)
        ∘ₗ LinearMap.snd K _ _
  have hL : ∀ a x, L (a, x) = ∑ j : F, a j • T j (u j) + ∑ j : ↥(Fᶜ), T j (x j) := by
    intro a x
    simp [L]
  -- Dimension count: `t + 2r − 1 < t + 2r`.
  have hdim : finrank K (Fin (t + 2 * r - 1) → K) < finrank K ((F → K) × (↥(Fᶜ) → (Fin 2 → K))) := by
    simp only [Module.finrank_prod, Module.finrank_pi,
      Module.finrank_pi_fintype, Fintype.card_coe, Finset.card_compl, hF, Fintype.card_fin,
      Finset.sum_const, Finset.card_univ, smul_eq_mul]
    omega
  obtain ⟨⟨a, x⟩, hker, hne⟩ := Submodule.ne_bot_iff _ |>.mp (LinearMap.ker_ne_bot_of_finrank_lt hdim)
  rw [LinearMap.mem_ker, hL] at hker
  -- Extend `x` to all coordinates (zero on `F`).
  let x' : Fin (t + r) → Fin 2 → K := fun i => if h : i ∈ Fᶜ then x ⟨i, h⟩ else 0
  let a' : Fin (t + r) → K := fun i => if h : i ∈ F then a ⟨i, h⟩ else 0
  let e : Fin 2 → K := Pi.single 0 1
  have he : e ≠ 0 := by
    intro h
    have := congrFun h 0
    simp [e] at this
  let u' : Fin (t + r) → Fin 2 → K := fun i => if i ∈ F then u i else if x' i = 0 then e else x' i
  let c : Fin (t + r) → K := fun i => if i ∈ F then a' i else if x' i = 0 then 0 else 1
  refine ⟨u', ?_, ?_, ?_⟩
  · intro i
    by_cases hi : i ∈ F
    · simp only [u', hi, ↓reduceIte]
      exact hu i hi
    · by_cases hx : x' i = 0
      · simp only [u', hi, hx, ↓reduceIte]
        exact he
      · simp only [u', hi, hx]
        exact hx
  · intro i hi
    simp [u', hi]
  · -- The relation `∑ c i • T i (u' i) = 0` with `c ≠ 0`.
    have h1 : ∑ i ∈ F, c i • T i (u' i) = ∑ j : F, a j • T j (u j) := by
      rw [← Finset.sum_coe_sort F]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      simp [c, u', a', j.2]
    have h2 : ∑ i ∈ Fᶜ, c i • T i (u' i) = ∑ j : ↥(Fᶜ), T j (x j) := by
      rw [← Finset.sum_coe_sort Fᶜ]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      have hj : (j : Fin (t + r)) ∉ F := Finset.mem_compl.mp j.2
      have hxj : x' j = x j := dite_eq_left j.2
      by_cases hx : x j = 0
      · simp [c, u', hj, hxj, hx]
      · simp [c, u', hj, hxj, hx]
    have hsum : ∑ i, c i • T i (u' i) = 0 := by
      rw [← Finset.sum_add_sum_compl F, h1, h2, hker]
    have hc0 : ∃ i, c i ≠ 0 := by
      by_cases hx : x = 0
      · have ha : a ≠ 0 := by
          intro ha
          exact hne (by rw [ha, hx]; rfl)
        obtain ⟨j, hj⟩ := Function.ne_iff.mp ha
        refine ⟨j, ?_⟩
        simpa [c, a', j.2] using hj
      · obtain ⟨j, hj⟩ := Function.ne_iff.mp hx
        have hjF : (j : Fin (t + r)) ∉ F := Finset.mem_compl.mp j.2
        have hxj : x' j = x j := dite_eq_left j.2
        have hj' : x j ≠ 0 := hj
        refine ⟨j, ?_⟩
        simp [c, hjF, hxj, hj']
    intro hli
    obtain ⟨i, hi⟩ := hc0
    exact hi (Fintype.linearIndependent_iff.mp hli c hsum i)

/-- Control for the dimension bound (RA1-max of the source, smallest case `t = 0`, `r = 1`):
with target dimension `t + 2r = 2` instead of `t + 2r − 1 = 1` the conclusion of `ra1` fails for
`T 0 = id`, because a single nonzero vector is linearly independent. So `ra1` really uses
`D = t + 2r − 1`. -/
theorem ra1_fails_for_dim_t_add_two_r :
    ¬ ∀ T : Fin (0 + 1) → (Fin 2 → K) →ₗ[K] (Fin (0 + 2 * 1) → K),
      ∃ u' : Fin (0 + 1) → Fin 2 → K, (∀ i, u' i ≠ 0) ∧
        ¬ LinearIndependent K (fun i => T i (u' i)) := by
  intro h
  obtain ⟨u', hu', hli⟩ := h (fun _ => LinearMap.id)
  have : Unique (Fin (0 + 1)) := inferInstanceAs (Unique (Fin 1))
  exact hli (linearIndependent_unique_iff.mpr (by rw [LinearMap.id_apply]; exact hu' _))

end Can464.RangAllgemein
