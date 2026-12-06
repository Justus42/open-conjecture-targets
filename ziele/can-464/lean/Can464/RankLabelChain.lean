/-
Proofs of the statements of `RankLabelChallenge.lean` (labelled rank arrays), commissioned by
`Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_RL_RG.md`.

(RL1) covering (`labelCover`), route of `IDEEN_FABLE.md` §3.1, Satz RL, covering part:
`cover` applies `RangAllgemein.ra1` with `u i = rep (g i)`; on the free coordinates a label `a i`
with `rep (a i) = c i • u' i` is chosen (onto the lines); on the fixed coordinates the label is
kept (`c i = 1`). Dependence is unchanged under nonzero scaling
(`RangAllgemein.linearIndependent_rep_iff`). `cover` takes the number of columns `n` and the
target dimension `D` as variables with `n = t + r`, `D = t + 2r − 1`, so that it applies also to
the `n − 1` remaining columns in (RG) (`t − 2`, `r + 1`, same `D`).
-/
module

public import Mathlib
public import Can464.Challenge
public import Can464.RankLabelChallenge
public import Can464.RangAllgemein

@[expose] public section

namespace Can464.RankLabel

open Finset Can464.RangAllgemein

universe u

/-- The covering-array predicate of the statement file is the one of `Challenge.lean`. -/
theorem isCoveringArray_iff (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

section Cover

variable {K : Type*} [Field K] {q : ℕ}

/-- **Covering lemma (RL1, set form).** Let `rep` be nonzero and onto the lines, `r ≥ 1`,
`n = t + r`, `D = t + 2r − 1`, `T i : K² → K^D` arbitrary. For every set `F` of `t` columns and
every word `g`, some word `a` of the labelled rank array agrees with `g` on `F`. -/
theorem cover (rep : Fin q → Fin 2 → K) (hrep : ∀ a, rep a ≠ 0)
    (hsurj : ∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v)
    (t r n D : ℕ) (hr : 1 ≤ r) (hn : n = t + r) (hD : D = t + 2 * r - 1)
    (T : Fin n → (Fin 2 → K) →ₗ[K] (Fin D → K))
    (F : Finset (Fin n)) (hF : F.card = t) (g : Fin n → Fin q) :
    ∃ a : Fin n → Fin q, ¬ LinearIndependent K (fun i => T i (rep (a i))) ∧
      ∀ i ∈ F, a i = g i := by
  classical
  subst hn hD
  obtain ⟨u', hu'0, hu'F, hdep⟩ :=
    ra1 t r hr T F hF (fun i => rep (g i)) (fun i _ => hrep (g i))
  -- a label on the line of every `u' i`
  choose b c hc hb using fun i => hsurj (u' i) (hu'0 i)
  let a : Fin (t + r) → Fin q := fun i => if i ∈ F then g i else b i
  let c' : Fin (t + r) → K := fun i => if i ∈ F then 1 else c i
  have hc' : ∀ i, c' i ≠ 0 := by
    intro i
    by_cases hi : i ∈ F
    · simp [c', hi]
    · simpa [c', hi] using hc i
  have hrepa : ∀ i, rep (a i) = c' i • u' i := by
    intro i
    by_cases hi : i ∈ F
    · simp [a, c', hi, hu'F i hi]
    · simpa [a, c', hi] using hb i
  refine ⟨a, ?_, fun i hi => by simp [a, hi]⟩
  rwa [linearIndependent_rep_iff T u' (fun i => rep (a i)) c' hc' hrepa]

/-- (RL1) in the form of `Challenge.lean` for a listing `A` of the labelled rank array. -/
theorem isCoveringArray_of_range (rep : Fin q → Fin 2 → K) (hrep : ∀ a, rep a ≠ 0)
    (hsurj : ∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v)
    (t r : ℕ) (hr : 1 ≤ r) (T : Fin (t + r) → (Fin 2 → K) →ₗ[K] (Fin (t + 2 * r - 1) → K))
    (N : ℕ) (A : Fin N → Fin (t + r) → Fin q)
    (hA : Set.range A = {a | ¬ LinearIndependent K (fun i => T i (rep (a i)))}) :
    IsCoveringArray N t (t + r) q A := by
  classical
  -- a label exists (onto the lines, at the vector `e₀ ≠ 0`)
  have he : (Pi.single 0 1 : Fin 2 → K) ≠ 0 := fun h => by simpa using congrFun h 0
  obtain ⟨a₀, -⟩ := hsurj _ he
  intro F hF w
  let g : Fin (t + r) → Fin q := fun i => if h : i ∈ F then w ⟨i, h⟩ else a₀
  obtain ⟨a, hdep, haF⟩ := cover rep hrep hsurj t r (t + r) (t + 2 * r - 1) hr rfl rfl T F hF g
  have ha : a ∈ Set.range A := by rw [hA]; exact hdep
  obtain ⟨i, hi⟩ := ha
  refine ⟨i, fun c => ?_⟩
  rw [hi, haF c c.2]
  simp [g, c.2]

end Cover

/-- **(RL1)** proved. -/
theorem labelCover : LabelCover.{u} := by
  intro K _ _ s q t r rep _ _ hr hrep hsurj T N A hA
  exact isCoveringArray_of_range rep hrep hsurj t r hr T N A hA

/-- A listing of a set of words by `Fin (Nat.card _)` without repetitions: the labelled rank array
has listings, so (RL1) is not vacuous. -/
theorem exists_listing {α : Type*} [Finite α] (P : α → Prop) :
    ∃ A : Fin (Nat.card {a // P a}) → α, Function.Injective A ∧ Set.range A = {a | P a} := by
  let e : {a // P a} ≃ Fin (Nat.card {a // P a}) := Finite.equivFin _
  refine ⟨fun j => (e.symm j).1, fun j j' h => e.symm.injective (Subtype.ext h), ?_⟩
  ext a
  refine ⟨?_, fun ha => ⟨e ⟨a, ha⟩, by simp⟩⟩
  rintro ⟨j, rfl⟩
  exact (e.symm j).2

/-- **(RL2)** proved. `RangAllgemein.ra2_general` with the label type `Q = Fin q` gives a family
`T` whose labelled rank array satisfies the size bound; a listing of it without repetitions
(`exists_listing`, `N = |A_T|`) is a covering array by (RL1). -/
theorem labelSize : LabelSize.{u} := by
  intro K _ _ s q t r rep hs _ hr hrep hsurj
  obtain ⟨T, hT⟩ := ra2_general (K := K) (t + r) (t + 2 * r - 1) (by omega) rep hrep
  obtain ⟨A, -, hA⟩ := exists_listing (α := Fin (t + r) → Fin q)
    (fun a => ¬ LinearIndependent K (fun i => T i (rep (a i))))
  refine ⟨_, A, isCoveringArray_of_range rep hrep hsurj t r hr T _ A hA, ?_⟩
  simpa [hs] using hT

/-! ### (RG) bound of the rank class -/

section ClassBound

variable {K : Type*} [Field K] {q : ℕ}

/-- If every word `g` agrees with some word of `S` on the columns `f i` (`f` injective), then the
restriction of `S` to these columns is onto. -/
theorem univ_subset_image {m t : ℕ} (hq : 0 < q) (f : Fin t → Fin m) (hf : Function.Injective f)
    (S : Finset (Fin m → Fin q)) (h : ∀ g : Fin m → Fin q, ∃ a ∈ S, ∀ i, a (f i) = g (f i)) :
    (univ : Finset (Fin t → Fin q)) ⊆ S.image (fun a i => a (f i)) := by
  classical
  intro u _
  let g : Fin m → Fin q := fun k => if hk : ∃ i, f i = k then u hk.choose else ⟨0, hq⟩
  obtain ⟨a, ha, hag⟩ := h g
  refine mem_image.mpr ⟨a, ha, funext fun i => ?_⟩
  have hex : ∃ i', f i' = f i := ⟨i, rfl⟩
  rw [hag i]
  simp only [g, hex, ↓reduceDIte]
  rw [hf hex.choose_spec]

/-- Counting form: then `S` has at least `q^t` words. -/
theorem pow_le_card {m t : ℕ} (hq : 0 < q) (f : Fin t → Fin m) (hf : Function.Injective f)
    (S : Finset (Fin m → Fin q)) (h : ∀ g : Fin m → Fin q, ∃ a ∈ S, ∀ i, a (f i) = g (f i)) :
    q ^ t ≤ S.card := by
  classical
  calc q ^ t = (univ : Finset (Fin t → Fin q)).card := by simp
    _ ≤ (S.image (fun a i => a (f i))).card := card_le_card (univ_subset_image hq f hf S h)
    _ ≤ S.card := card_image_le

open scoped Classical in
/-- The covering lemma in the form needed for `pow_le_card`: the words of the labelled rank array
agree with every word `g` on the columns `f i`. -/
theorem cover_cols (rep : Fin q → Fin 2 → K) (hrep : ∀ a, rep a ≠ 0)
    (hsurj : ∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v)
    (t r n D : ℕ) (hr : 1 ≤ r) (hn : n = t + r) (hD : D = t + 2 * r - 1)
    (T : Fin n → (Fin 2 → K) →ₗ[K] (Fin D → K)) (f : Fin t → Fin n) (hf : Function.Injective f)
    (g : Fin n → Fin q) :
    ∃ a ∈ (univ.filter fun a : Fin n → Fin q => ¬ LinearIndependent K (fun i => T i (rep (a i)))),
      ∀ i, a (f i) = g (f i) := by
  classical
  obtain ⟨a, hdep, ha⟩ := cover rep hrep hsurj t r n D hr hn hD T (univ.map ⟨f, hf⟩)
    (by simp) g
  exact ⟨a, by simpa using hdep, fun i => ha (f i) (mem_map_of_mem _ (mem_univ i))⟩

open scoped Classical in
/-- **(RG) core.** Route of `IDEEN_FABLE.md` §3.2, (a) and (b), with `j = 0`:
* (a) `B` = words on the columns `1, …, n − 1` whose images under `T 1, …, T (n−1)` are dependent;
  with `t − 2`, `r + 1` and the same `D` this is the setting of (RL1), so `|B| ≥ q^(t−2)`.
* (b) for `b ∈ B` all `q` words `cons σ b` lie in `A_T` (more vectors stay dependent); they form
  the set `U ⊆ A_T` with `|U| = q |B|`. On the `t` columns `F = {1, …, t}` (`F ∌ 0`) the set `U`
  takes at most `|B|` values, while `A_T` takes all `q^t` values (RL1). So
  `q^t ≤ |B| + |A_T ∖ U|`, i.e. `|A_T| ≥ q^t + (q − 1)|B|`. (This is the cell count of the source:
  a cell with `m ≥ 1` lines has `≥ qm ≥ 1 + (q − 1)m` words.) -/
theorem classBound_core (rep : Fin q → Fin 2 → K) (hrep : ∀ a, rep a ≠ 0)
    (hsurj : ∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v)
    (hq : 0 < q) (t r n D : ℕ) (hr : 1 ≤ r) (ht : 2 ≤ t) (hn : n = t + r)
    (hD : D = t + 2 * r - 1) (T : Fin n → (Fin 2 → K) →ₗ[K] (Fin D → K)) :
    q ^ t + (q - 1) * q ^ (t - 2)
      ≤ (univ.filter fun a : Fin n → Fin q => ¬ LinearIndependent K (fun i => T i (rep (a i)))).card := by
  classical
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have htm : t ≤ m := by omega
  set S := univ.filter fun a : Fin (m + 1) → Fin q => ¬ LinearIndependent K (fun i => T i (rep (a i)))
    with hS
  set B := univ.filter fun b : Fin m → Fin q =>
    ¬ LinearIndependent K (fun i => T i.succ (rep (b i))) with hB
  -- (a) `|B| ≥ q^(t−2)`: (RL1) for the remaining `m` columns, strength `t − 2`, `r + 1`, same `D`
  have hBcard : q ^ (t - 2) ≤ B.card := by
    refine pow_le_card hq (Fin.castLE (by omega : t - 2 ≤ m)) (Fin.castLE_injective _) B ?_
    intro g
    exact cover_cols rep hrep hsurj (t - 2) (r + 1) m D (by omega) (by omega) (by omega)
      (fun i => T i.succ) _ (Fin.castLE_injective _) g
  -- (b) the lines: `U = {a | tail a ∈ B} ⊆ A_T`
  set U := univ.filter fun a : Fin (m + 1) → Fin q => Fin.tail a ∈ B with hU
  have hUS : U ⊆ S := by
    intro a ha
    simp only [hU, hB, mem_filter, mem_univ, true_and] at ha
    simp only [hS, mem_filter, mem_univ, true_and]
    intro hli
    exact ha (hli.comp Fin.succ (Fin.succ_injective _))
  have hUcard : U.card = q * B.card := by
    have hUim : U = (univ ×ˢ B).image (fun p : Fin q × (Fin m → Fin q) => Fin.cons p.1 p.2) := by
      ext a
      simp only [hU, mem_filter, mem_univ, true_and, mem_image, mem_product, Prod.exists]
      constructor
      · intro ha
        exact ⟨a 0, Fin.tail a, ha, Fin.cons_self_tail a⟩
      · rintro ⟨σ, b, hb, rfl⟩
        simpa using hb
    rw [hUim, card_image_of_injective _ (fun p p' h => by
      obtain ⟨h1, h2⟩ := Fin.cons_injective2 h
      exact Prod.ext h1 h2)]
    simp
  -- restriction to the columns `1, …, t`
  let f : Fin t → Fin (m + 1) := fun i => (Fin.castLE htm i).succ
  have hf : Function.Injective f := fun i i' h =>
    Fin.castLE_injective htm (Fin.succ_injective _ h)
  let ψ : (Fin (m + 1) → Fin q) → (Fin t → Fin q) := fun a i => a (f i)
  have honto : (univ : Finset (Fin t → Fin q)) ⊆ S.image ψ :=
    univ_subset_image hq f hf S
      (cover_cols rep hrep hsurj t r (m + 1) D hr hn hD T f hf)
  -- `U` takes at most `|B|` values on these columns
  have hUim : (U.image ψ).card ≤ B.card := by
    have hsub : U.image ψ ⊆ B.image (fun b i => b (Fin.castLE htm i)) := by
      intro x hx
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
      simp only [hU, mem_filter, mem_univ, true_and] at ha
      exact mem_image.mpr ⟨Fin.tail a, ha, rfl⟩
    exact (card_le_card hsub).trans card_image_le
  have hrest : ((S \ U).image ψ).card ≤ S.card - U.card := by
    rw [← card_sdiff_of_subset hUS]
    exact card_image_le
  have hall : q ^ t ≤ B.card + (S.card - U.card) := by
    calc q ^ t = (univ : Finset (Fin t → Fin q)).card := by simp
      _ ≤ (S.image ψ).card := card_le_card honto
      _ = ((U ∪ S \ U).image ψ).card := by rw [union_sdiff_of_subset hUS]
      _ ≤ (U.image ψ).card + ((S \ U).image ψ).card := by
        rw [image_union]; exact card_union_le _ _
      _ ≤ B.card + (S.card - U.card) := add_le_add hUim hrest
  have hUS' : U.card ≤ S.card := card_le_card hUS
  have h1 : (q - 1) * B.card = q * B.card - B.card := Nat.sub_one_mul q B.card
  have h2 : (q - 1) * q ^ (t - 2) ≤ (q - 1) * B.card := Nat.mul_le_mul_left _ hBcard
  have h3 : B.card ≤ q * B.card := Nat.le_mul_of_pos_left _ hq
  omega

end ClassBound

open scoped Classical in
/-- **(RG)** proved. -/
theorem classBound : ClassBound.{u} := by
  intro K _ _ s q t r rep hs hsq hr ht hrep hsurj T
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  exact classBound_core rep hrep hsurj (by omega) t r (t + r) (t + 2 * r - 1) hr ht rfl rfl T

end Can464.RankLabel
