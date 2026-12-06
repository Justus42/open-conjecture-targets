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

end Can464.RankLabel
