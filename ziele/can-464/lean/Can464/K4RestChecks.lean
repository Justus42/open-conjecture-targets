/-
Binding and axiom check for `K4RestChallenge.lean` (K4-fin from 81, corollary, limit form).

This file is built by `lake build` (glob `Can464.+`), so the bindings below are checked in every
build and the `#print axioms` lines appear in the build log (axiom gate of the workflow). A wrong
type makes the build fail.

The covering-array predicate repeated in `K4RestChallenge.lean` is checked against `Challenge.lean`,
stage A, stage B and `K4Challenge.lean` by `Iff.rfl`: the repetition is literal.
-/
module

public import Can464.Challenge
public import Can464.K3CouplingChallenge
public import Can464.K3CouplingChecks
public import Can464.K3FinChallenge
public import Can464.K4Challenge
public import Can464.K4Chain
public import Can464.K4RestChallenge
public import Can464.K4RestChain
public import Can464.K4RestCorollary
public import Can464.K4RestLimit

@[expose] public section

namespace Can464.K4Rest.Checks

/-! ### The repeated predicate is the one of `Challenge.lean`, stages A and B, and K4 -/

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4Rest.IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4Rest.IsCoveringArray N t k q A ↔ Can464.K3Coupling.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4Rest.IsCoveringArray N t k q A ↔ Can464.K3Fin.IsCoveringArray N t k q A :=
  Iff.rfl

example (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    Can464.K4Rest.IsCoveringArray N t k q A ↔ Can464.K4.IsCoveringArray N t k q A :=
  Iff.rfl

/-! ### Bindings -/

example : K4FinBound81 := k4FinBound81
example : K4Corollary := k4Corollary
example : K4LimitBound := k4LimitBound

/-! ### Relations to the existing statements

The threshold 81 contains the threshold 101 of `K4Challenge.lean`; the corollary at `t = 3`,
`k = q + 2` is K4-fin from 81. -/

theorem k4FinBound_of_81 : Can464.K4.K4FinBound := fun q N hq hodd A hA =>
  k4FinBound81 q N (by omega) hodd A hA

theorem k4FinBound81_of_corollary : K4FinBound81 := by
  intro q N hq hodd A hA
  have h := k4Corollary 3 q (q + 2) N le_rfl hq hodd (by omega) A hA
  simpa using h

/-- Control of the parametrisation: `k4_param` with the constants of `K4Chain.lean`
(`q ≥ 101`, `θ = 30`, `α = 9/20`, `γ = 53/100`) gives the existing `K4FinBound` again. -/
theorem k4FinBound_via_param : Can464.K4.K4FinBound := by
  intro q N hq hodd A hA
  have hq' : (101 : ℚ) ≤ q := by exact_mod_cast hq
  have h := k4_param (by omega) hodd hA (103 / 101) (10506 / 10201) (255000 / 1030301) 30 (1 / 9)
    (9 / 20) (53 / 100) (by linarith) (Can464.K4.D0_bound q hq') (by norm_num)
    (Can464.K4.aQ_ge q hq') (by norm_num) (by norm_num) (by norm_num; linarith) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  linarith

/-! ### Positive controls (known cases)

For `N = q³` K4-fin from 81 reads `q³ < 0`: no `OA(q³; 3, q + 2, q)` for odd `q ≥ 81`. For
`N = q^t` the corollary reads `q^(2t−3) < 0`: no `OA(q^t; t, k, q)` with `k ≥ q + t − 1`, odd
`q ≥ 81` (known: Bush 1952 for index one). -/

theorem no_index_one_array (q : ℕ) (hq : 81 ≤ q) (hodd : Odd q)
    (A : Fin (q ^ 3) → Fin (q + 2) → Fin q) : ¬ IsCoveringArray (q ^ 3) 3 (q + 2) q A := by
  intro hA
  have h := k4FinBound81 q (q ^ 3) hq hodd A hA
  push_cast at h
  simp at h
  have : (0 : ℚ) ≤ (q : ℚ) ^ 3 := by positivity
  linarith

theorem no_index_one_array_t (t q k : ℕ) (ht : 3 ≤ t) (hq : 81 ≤ q) (hodd : Odd q)
    (hk : q + t - 1 ≤ k) (A : Fin (q ^ t) → Fin k → Fin q) :
    ¬ IsCoveringArray (q ^ t) t k q A := by
  intro hA
  have h := k4Corollary t q k (q ^ t) ht hq hodd hk A hA
  push_cast at h
  simp at h
  have : (0 : ℚ) ≤ (q : ℚ) ^ (2 * t - 3) := by positivity
  linarith

/-! ### Non-vacuity

All `q^k` words, each once, form a `CA(N; t, k, q)` for every `t` (as `exists_coveringArray` of
stage A for `t = 3`, `k = q + 2`). With it the hypotheses of all three statements are met. -/

theorem exists_ca (t k q : ℕ) (hq : 1 ≤ q) :
    ∃ (N : ℕ) (A : Fin N → Fin k → Fin q), IsCoveringArray N t k q A := by
  refine ⟨Fintype.card (Fin k → Fin q), (Fintype.equivFin _).symm, ?_⟩
  intro T _ u
  refine ⟨Fintype.equivFin _ (fun c => if h : c ∈ T then u ⟨c, h⟩ else ⟨0, hq⟩), fun c => ?_⟩
  simp [c.2]

/-- Points 1 and 2: the instance `q = 81`, `t = 4`, `k = q + t − 1 = 84` of the hypotheses except
the covering property, and an existing array for which both statements give a real inequality. -/
theorem nonvacuous_81 :
    (3 ≤ 4 ∧ 81 ≤ 81 ∧ Odd 81 ∧ 81 + 4 - 1 ≤ 84) ∧
    (∃ (N : ℕ) (A : Fin N → Fin (81 + 2) → Fin 81), IsCoveringArray N 3 (81 + 2) 81 A ∧
      ((81 : ℕ) : ℚ) ^ 3 < 9 * ((N : ℚ) - ((81 : ℕ) : ℚ) ^ 3) ^ 2) ∧
    (∃ (N : ℕ) (A : Fin N → Fin 84 → Fin 81), IsCoveringArray N 4 84 81 A ∧
      ((81 : ℕ) : ℚ) ^ (2 * 4 - 3) < 9 * ((N : ℚ) - ((81 : ℕ) : ℚ) ^ 4) ^ 2) := by
  refine ⟨⟨by norm_num, le_rfl, by decide, by norm_num⟩, ?_, ?_⟩
  · obtain ⟨N, A, hA⟩ := exists_ca 3 (81 + 2) 81 (by norm_num)
    exact ⟨N, A, hA, k4FinBound81 81 N le_rfl (by decide) A hA⟩
  · obtain ⟨N, A, hA⟩ := exists_ca 4 84 81 (by norm_num)
    exact ⟨N, A, hA, k4Corollary 4 81 84 N (by norm_num) le_rfl (by decide) (by norm_num) A hA⟩

/-- Point 3: the hypotheses hold at `x = 3/8`, `α = γ = 49/100`. -/
theorem limit_hyps :
    (0 : ℚ) < 3 / 8 ∧ (0 : ℚ) < 49 / 100 ∧ (0 : ℚ) < 49 / 100 ∧
    2000 / 729 * (3 / 8 : ℚ) ^ 4 < (49 / 100) ^ 4 ∧ 5 / 3 * (3 / 8 : ℚ) ^ 2 < (49 / 100) ^ 2 ∧
    (49 / 100 : ℚ) + 49 / 100 < 1 := by
  norm_num

/-- Point 3, non-vacuity: at `x = 3/8`, `α = γ = 49/100` there is an odd `q ≥ q₀` and an array
for which `K4LimitBound` gives `(3/8)² q³ < (N − q³)²`. -/
theorem nonvacuous_limit : ∃ (q N : ℕ) (A : Fin N → Fin (q + 2) → Fin q),
    Odd q ∧ IsCoveringArray N 3 (q + 2) q A ∧
      (3 / 8 : ℚ) ^ 2 * (q : ℚ) ^ 3 < ((N : ℚ) - (q : ℚ) ^ 3) ^ 2 := by
  obtain ⟨h0, hα, hγ, ha, hg, hs⟩ := limit_hyps
  obtain ⟨q₀, hq₀⟩ := k4LimitBound (3 / 8) h0 (49 / 100) (49 / 100) hα hγ ha hg hs
  obtain ⟨N, A, hA⟩ := exists_ca 3 (2 * q₀ + 1 + 2) (2 * q₀ + 1) (by omega)
  exact ⟨2 * q₀ + 1, N, A, ⟨q₀, rfl⟩, hA, hq₀ (2 * q₀ + 1) N (by omega) ⟨q₀, rfl⟩ A hA⟩

/-! ### Axioms -/

#print axioms k4FinBound81
#print axioms k4Corollary
#print axioms k4LimitBound
#print axioms k4_param
#print axioms k4FinBound_of_81
#print axioms k4FinBound81_of_corollary
#print axioms k4FinBound_via_param
#print axioms no_index_one_array
#print axioms no_index_one_array_t
#print axioms nonvacuous_81
#print axioms limit_hyps
#print axioms nonvacuous_limit

end Can464.K4Rest.Checks
