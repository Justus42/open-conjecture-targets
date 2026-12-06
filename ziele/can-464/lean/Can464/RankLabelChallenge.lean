/-
Statement file for the labelled rank construction and the bound of the rank class (table R2 rows
"Obergrenze, Rang mit Labels" and "Konstruktionsgrenze, Rang-Klasse" of
`Justus42/covering-arrays-theory`), commissioned by `docs/fernziel/AUFTRAG_LEAN_RL_RG.md`
(06.12.2026).

Sources of the statements:
* (RL1), (RL2): `docs/fernziel/IDEEN_FABLE.md` §3.1, Satz RL (covering part and size part);
  manuscript `docs/manuskript/r3r4_manuskript.tex`, Theorem A′.
* (RG): `docs/fernziel/IDEEN_FABLE.md` §3.2, Satz RG (a), (b); manuscript, Theorem C.

Form: the claims are stated as propositions (`def … : Prop`), as in `B3Challenge.lean` and
`R3OrderChallenge.lean`; the build workflow fails on every `sorry` outside `Challenge.lean`. A claim
counts as proved only once a theorem of exactly this type exists without `sorry`. Nothing here is
claimed to be proved.

Imports: only Mathlib (protocol section 10). The covering-array predicate is restated with the same
text as `Can464.IsCoveringArray` in `Challenge.lean`; the check file shows that it is the same
predicate (`Iff.rfl`).
-/
module

public import Mathlib

/-!
# Labelled rank arrays: covering, size, and the bound of the rank class

Common setting of all three statements (`AUFTRAG_LEAN_RL_RG.md`, "Gemeinsamer Rahmen"):
* `K` a finite field with `s = |K|` elements, `q ≥ s + 1`;
* labels `Fin q` with representatives `rep : Fin q → K²`, `rep a ≠ 0` for every label, and
  **onto the lines**: for every `v ≠ 0` in `K²` there are a label `a` and `c ≠ 0` with
  `rep a = c • v` (in the source: a surjective labelling `π : Q → PG(1, s)`, `rep a = u_{π(a)}`;
  several labels may lie on the same line);
* `r ≥ 1`, `n = t + r` columns, `D = t + 2r − 1`;
* `T : Fin n → (K² →ₗ K^D)` arbitrary linear maps, and the labelled rank array
  `A_T = {a : Fin n → Fin q | (T i (rep (a i)))_i linearly dependent}`.

Conventions:
* Rows of an array are given as a function `A : Fin N → Fin k → Fin q` (definition of
  `Challenge.lean`); repeated rows are allowed, `N` counts indices.
* (RL1) says that every listing of `A_T` (every `A : Fin N → …` with range `A_T`, repetitions
  allowed) is a covering array of strength `t`; this is the set statement "`A_T` is a covering
  array" in the form of `Challenge.lean`.
* (RL2) is stated in `ℕ`, without division, as `RangBruecke.exists_coveringArray` and (L2) of
  `R3OrderChallenge.lean`; with `n = t + r`, `D = t + 2r − 1` every factor `s^D − s^j`, `j < n`,
  satisfies `j < D`, so the truncated subtraction of `ℕ` does not cut.
* (RG) is stated in `ℕ`; `|A_T|` is `Nat.card` of the subtype. With `t ≥ 2` and `q ≥ 1` the
  subtractions `t − 2` and `q − 1` do not cut.
-/

@[expose] public section

namespace Can464.RankLabel

universe u

/-- `IsCoveringArray N t k q A`: the `N × k` array `A` over the symbols `Fin q` is a covering
array of strength `t`, i.e. a `CA(N; t, k, q)`. Same text as `Can464.IsCoveringArray` in
`Challenge.lean`. -/
def IsCoveringArray (N t k q : ℕ) (A : Fin N → Fin k → Fin q) : Prop :=
  ∀ T : Finset (Fin k), T.card = t →
    ∀ u : T → Fin q, ∃ i : Fin N, ∀ c : T, A i c = u c

/-- **(RL1) Covering.** In the common setting, for every family `T` the labelled rank array
`A_T = {a : Fin (t + r) → Fin q | ¬ LinearIndependent K (fun i => T i (rep (a i)))}` is a
covering array of strength `t`: every `A : Fin N → Fin (t + r) → Fin q` with range `A_T` is a
`CA(N; t, t + r, q)`. -/
def LabelCover : Prop :=
  ∀ (K : Type u) [Field K] [Fintype K] (s q t r : ℕ) (rep : Fin q → Fin 2 → K),
    Fintype.card K = s → s + 1 ≤ q → 1 ≤ r →
    (∀ a, rep a ≠ 0) →
    (∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v) →
    ∀ T : Fin (t + r) → (Fin 2 → K) →ₗ[K] (Fin (t + 2 * r - 1) → K),
    ∀ (N : ℕ) (A : Fin N → Fin (t + r) → Fin q),
      Set.range A = {a | ¬ LinearIndependent K (fun i => T i (rep (a i)))} →
      IsCoveringArray N t (t + r) q A

/-- **(RL2) Size.** In the common setting there are `N` and a `CA(N; t, t + r, q)` with

  `N · s^(D n) + q^n · ∏_{j<n} (s^D − s^j) ≤ q^n · s^(D n)`,  `n = t + r`, `D = t + 2r − 1`. -/
def LabelSize : Prop :=
  ∀ (K : Type u) [Field K] [Fintype K] (s q t r : ℕ) (rep : Fin q → Fin 2 → K),
    Fintype.card K = s → s + 1 ≤ q → 1 ≤ r →
    (∀ a, rep a ≠ 0) →
    (∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v) →
    ∃ (N : ℕ) (A : Fin N → Fin (t + r) → Fin q), IsCoveringArray N t (t + r) q A ∧
      N * s ^ ((t + 2 * r - 1) * (t + r))
          + q ^ (t + r) * ∏ j : Fin (t + r), (s ^ (t + 2 * r - 1) - s ^ (j : ℕ))
        ≤ q ^ (t + r) * s ^ ((t + 2 * r - 1) * (t + r))

/-- **(RG) Bound of the rank class.** In the common setting with additionally `t ≥ 2`, for every
family `T` the labelled rank array `A_T` has at least `q^t + (q − 1) · q^(t−2)` words. -/
def ClassBound : Prop :=
  ∀ (K : Type u) [Field K] [Fintype K] (s q t r : ℕ) (rep : Fin q → Fin 2 → K),
    Fintype.card K = s → s + 1 ≤ q → 1 ≤ r → 2 ≤ t →
    (∀ a, rep a ≠ 0) →
    (∀ v : Fin 2 → K, v ≠ 0 → ∃ (a : Fin q) (c : K), c ≠ 0 ∧ rep a = c • v) →
    ∀ T : Fin (t + r) → (Fin 2 → K) →ₗ[K] (Fin (t + 2 * r - 1) → K),
      q ^ t + (q - 1) * q ^ (t - 2)
        ≤ Nat.card {a : Fin (t + r) → Fin q // ¬ LinearIndependent K (fun i => T i (rep (a i)))}

end Can464.RankLabel
