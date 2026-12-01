/-
Lean chain for claim B3 (round 16, Lean pre-test for B3).

Source: `ziele/can-464/behauptungen/b3-radius2-q-ungerade.md`. Order of work after the decision
of Justus (30.11.2026): first Glied 7 (hole bound `H_2 ≤ F(e)`) with what it needs (Glieder 3 to
6), then Glieder 8, 9, 10, 1, 2. One Lean statement per Glied (some Glieder have several parts);
at the end `b3Bound`, `b3StrictMono`, `b3Cell253`, `b3Cell475`, `b3Cell697` prove the
propositions of `B3Challenge.lean`.

Each Glied is stated in the form of the prose chain. Where the prose has fractions, the Lean
statement is the same inequality multiplied by the (positive) denominator; this is said at each
statement. All inequalities are over `ℤ` unless they are equalities of natural numbers.
Glied 4 uses the counting recursion of `B3Count.lean`. Reused from the B2 files (unchanged):
`Lemmas` (balls of radius 1, Bonferroni, double counting), `B2.glied1`, `B2.glied3_dedup`,
`B2.cut`, `B2.mono_of_step`, `B2.ediv_succ`, `B2.Orient`, `B2.card_orient`.
-/
module

public import Can464.B3Challenge
public import Can464.Challenge
public import Can464.Lemmas
public import Can464.B2Chain
public import Can464.B3Count

@[expose] public section

namespace Can464.B3

open Finset

/-- The covering-array predicate of `B3Challenge.lean` is literally the one of `Challenge.lean`. -/
theorem isCoveringArray_iff (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
    IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
  Iff.rfl

/-! ### Binomial coefficients as polynomials -/

theorem choose_two_mul (n : ℕ) : ((n.choose 2 : ℕ) : ℤ) * 2 = n * ((n : ℤ) - 1) := by
  have h := Nat.descFactorial_eq_factorial_mul_choose n 2
  rcases n with _ | n
  · simp
  · simp [Nat.descFactorial_succ, Nat.factorial] at h
    have h' := congrArg (fun m : ℕ => (m : ℤ)) h
    push_cast at h' ⊢
    linarith

theorem choose_three_mul (n : ℕ) (hn : 2 ≤ n) :
    ((n.choose 3 : ℕ) : ℤ) * 6 = n * ((n : ℤ) - 1) * ((n : ℤ) - 2) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  have h := Nat.descFactorial_eq_factorial_mul_choose (m + 2) 3
  simp [Nat.descFactorial_succ, Nat.factorial] at h
  have h' := congrArg (fun m : ℕ => (m : ℤ)) h
  push_cast at h' ⊢
  linear_combination -h'

theorem choose_four_mul (n : ℕ) (hn : 3 ≤ n) :
    ((n.choose 4 : ℕ) : ℤ) * 24 = n * ((n : ℤ) - 1) * ((n : ℤ) - 2) * ((n : ℤ) - 3) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 3 := ⟨n - 3, by omega⟩
  have h := Nat.descFactorial_eq_factorial_mul_choose (m + 3) 4
  simp [Nat.descFactorial_succ, Nat.factorial] at h
  have h' := congrArg (fun m : ℕ => (m : ℤ)) h
  push_cast at h' ⊢
  linear_combination -h'

/-! ### Glied 3: the shifted square polynomial (needs `q` odd) -/

/-- **Glied 3, (I.6), identity.** With `q = 2m + 1`, the right-hand side of (I.6) multiplied by
`q² − 1 = 4 m (m + 1)` equals `4 (d − m)(d − m − 1)`. -/
theorem glied3_identity (m : ℕ) (d : ℤ) :
    (((2 * m + 1 : ℕ) : ℤ) ^ 2 - 1) - 4 * (((2 * m + 1 : ℕ) : ℤ) - 1) * d + 4 * (d * (d - 1))
      = 4 * ((d - m) * (d - m - 1)) := by
  push_cast; ring

/-- **Glied 3, (I.6).** For odd `q ≥ 3` and every integer `d ≥ 0`:
`[d = 0] ≤ 1 − (4/(q + 1)) d + (8/(q² − 1)) C(d, 2)`, stated multiplied by `q² − 1 > 0`. -/
theorem glied3_pointwise (q : ℕ) (hq : 3 ≤ q) (hodd : Odd q) (d : ℕ) :
    (if d = 0 then (1 : ℤ) else 0) * ((q : ℤ) ^ 2 - 1)
      ≤ ((q : ℤ) ^ 2 - 1) - 4 * ((q : ℤ) - 1) * d + 8 * ((d.choose 2 : ℕ) : ℤ) := by
  obtain ⟨m, rfl⟩ := hodd
  have hc := choose_two_mul d
  have hid := glied3_identity m (d : ℤ)
  have hprod : 0 ≤ ((d : ℤ) - m) * ((d : ℤ) - m - 1) := by
    rcases le_or_gt ((d : ℤ) - m) 0 with h | h
    · exact mul_nonneg_of_nonpos_of_nonpos h (by linarith)
    · exact mul_nonneg h.le (by linarith)
  split_ifs with hd
  · subst hd; simp
  · simp only [zero_mul]
    linarith

/-- **Glied 3, (I.7).** For odd `q ≥ 3`, any finite set `V` and any `d : V → ℕ`, the number of
`w ∈ V` with `d w = 0` satisfies
`#{d = 0} ≤ |V| − (4/(q + 1)) Σ d + (8/(q² − 1)) Σ C(d, 2)`, stated multiplied by `q² − 1`.
With `V` and `d = d_2` of Glied 0 the left side is `H_2`. -/
theorem glied3 {W : Type*} (q : ℕ) (hq : 3 ≤ q) (hodd : Odd q) (V : Finset W) (d : W → ℕ) :
    ((q : ℤ) ^ 2 - 1) * ((V.filter fun w => d w = 0).card : ℤ)
      ≤ ((q : ℤ) ^ 2 - 1) * (V.card : ℤ) - 4 * ((q : ℤ) - 1) * ∑ w ∈ V, (d w : ℤ)
        + 8 * ∑ w ∈ V, (((d w).choose 2 : ℕ) : ℤ) := by
  classical
  have hcard : ((V.filter fun w => d w = 0).card : ℤ)
      = ∑ w ∈ V, (if d w = 0 then (1 : ℤ) else 0) := by
    rw [Finset.card_filter]; push_cast; rfl
  have hV : (V.card : ℤ) = ∑ w ∈ V, (1 : ℤ) := by simp
  rw [hcard, hV, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum,
    ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro w _
  have := glied3_pointwise q hq hodd (d w)
  linarith

/-! ### Glied 7: the hole bound -/

/-- `F(e) = q (3q − 4) e² − 2 q e` (Glied 7). -/
def Fb3 (q : ℕ) (e : ℤ) : ℤ :=
  (q : ℤ) * (3 * (q : ℤ) - 4) * e ^ 2 - 2 * (q : ℤ) * e

/-- `F(e) = 3q(q − 2) e + 2q(3q − 4) C(e, 2)` (Glied 7, first form of `F`). -/
theorem Fb3_eq (q e : ℕ) :
    Fb3 q e = 3 * (q : ℤ) * ((q : ℤ) - 2) * e + 2 * (q : ℤ) * (3 * (q : ℤ) - 4) *
      ((e.choose 2 : ℕ) : ℤ) := by
  have hc := choose_two_mul e
  unfold Fb3
  linear_combination (-(q : ℤ) * (3 * (q : ℤ) - 4)) * hc

/-- **Glied 7, second part.** `F(e + 1) − F(e) = 3q(q − 2) + 2q(3q − 4) e ≥ 9` for `q ≥ 3`,
`e ≥ 0`. -/
theorem glied7_step (q : ℕ) (hq : 3 ≤ q) (e : ℤ) (he : 0 ≤ e) :
    Fb3 q (e + 1) - Fb3 q e = 3 * (q : ℤ) * ((q : ℤ) - 2) + 2 * (q : ℤ) * (3 * (q : ℤ) - 4) * e
      ∧ 9 ≤ Fb3 q (e + 1) - Fb3 q e := by
  have hq' : (3 : ℤ) ≤ q := by exact_mod_cast hq
  have hid : Fb3 q (e + 1) - Fb3 q e
      = 3 * (q : ℤ) * ((q : ℤ) - 2) + 2 * (q : ℤ) * (3 * (q : ℤ) - 4) * e := by
    unfold Fb3; ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have h1 : 9 ≤ 3 * (q : ℤ) * ((q : ℤ) - 2) := by nlinarith
  have h2 : 0 ≤ 2 * (q : ℤ) * (3 * (q : ℤ) - 4) * e := by
    apply mul_nonneg _ he; nlinarith
  linarith

/-- Core of Glied 7 over `ℚ`, with the binomial coefficients already written as polynomials in
`Q = q`, `Z = q ^ (q − 3)` and `E = e`. Certificate (checked with sympy, see the report):
`(q² − 1)(F − H) = a7 + (q² − 1) a8 + 4(q − 1) a9 + 8 a10 + 48 b2 + 24 (q − 1) b3
  + q (3q − 5)(q − 1) P1 + 2 (3q² − 8q + 1) P2`, modulo 48 (I.12) and 24 (q − 1) (I.11),
where `a7 … a10`, `b2`, `b3` are the slacks of (I.7) … (I.10) and of the two bounds on `Q_2`, `Q_3`. -/
theorem glied7_core (Q E Z H V D1 D2 P1 P2 P3 P4 Q2 Q3 : ℚ) (hQ : 3 ≤ Q)
    (hP1 : 0 ≤ P1) (hP2 : 0 ≤ P2)
    (h7 : (Q ^ 2 - 1) * H ≤ (Q ^ 2 - 1) * V - 4 * (Q - 1) * D1 + 8 * D2)
    (h8 : V ≤ Q ^ 3 * Z * (Q - 1) - Q ^ 2 * E + Q * P1 + 2 * P2)
    (h9 : (Q + 1) * Q / 2 * (Q - 1) ^ 2 * (Q * Z + E)
        - 2 * Q * (Q - 1) * P1 - 2 * (2 * Q - 3) * P2 - 6 * P3 ≤ D1)
    (h10 : D2 ≤ Q * (Q - 1) * (Q - 2) * P1 + (3 * Q ^ 2 - 8 * Q + 6) * P2
        + 6 * (Q - 2) * P3 + 6 * P4)
    (h11 : Q * (Q - 1) / 2 * P1 + (Q - 1) * P2 + P3 = (Q + 1) * Q * (Q - 1) / 6 * E + Q3)
    (h11b : Q3 ≤ (Q + 1) * Q * (Q - 1) / 6 * (E * (E - 1) / 2))
    (h12 : Q * (Q - 1) * (Q - 2) / 6 * P1 + (Q - 1) * (Q - 2) / 2 * P2 + (Q - 2) * P3 + P4
        = (Q + 1) * Q * (Q - 1) * (Q - 2) / 24 * (Z * (Q * (Q - 1) / 2) + Q * E) + Q2)
    (h12b : Q2 ≤ (Q + 1) * Q * (Q - 1) * (Q - 2) / 24 * (E * (E - 1) / 2)) :
    H ≤ Q * (3 * Q - 4) * E ^ 2 - 2 * Q * E := by
  have qpos : (0 : ℚ) < Q ^ 2 - 1 := by nlinarith
  have k1 := mul_le_mul_of_nonneg_left h8 qpos.le
  have k2 := mul_le_mul_of_nonneg_left h9 (show (0 : ℚ) ≤ 4 * (Q - 1) by linarith)
  have k5 := mul_le_mul_of_nonneg_left h11b (show (0 : ℚ) ≤ 24 * (Q - 1) by linarith)
  have k6 : (0 : ℚ) ≤ Q * (3 * Q - 5) * (Q - 1) * P1 := by
    apply mul_nonneg _ hP1
    apply mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
  have k7 : (0 : ℚ) ≤ 2 * (3 * Q ^ 2 - 8 * Q + 1) * P2 := by
    apply mul_nonneg _ hP2; nlinarith
  have key : (0 : ℚ) ≤ (Q ^ 2 - 1) * ((Q * (3 * Q - 4) * E ^ 2 - 2 * Q * E) - H) := by
    linear_combination h7 + k1 + k2 + 8 * h10 + 48 * h12b + k5 + k6 + k7
      + (48 : ℚ) * h12 + (24 * (Q - 1)) * h11
  have := (mul_nonneg_iff_of_pos_left qpos).mp key
  linarith

/-- **Glied 7, (I.13), from (I.7) to (I.12).** The numbers of Glieder 3, 5, 6 enter as integers:
`H = H_2`, `V = |V|`, `D1 = Σ d_2`, `D2 = Σ C(d_2, 2)`, `P1 … P4`, `Q2`, `Q3`, and `e ≥ 0`.
Hypotheses, in the order of the chain:
* `h7`: (I.7) multiplied by `q² − 1` (the form of `glied3`);
* `h8`, `h9`, `h10`: (I.8), (I.9), (I.10) (in (I.9), `q (q + 1)/2` is written `C(q + 1, 2)`);
* `h11`, `h11b`: (I.11) and `Q_3 ≤ C(q + 1, 3) C(e, 2)`;
* `h12`, `h12b`: (I.12) and `Q_2 ≤ C(q + 1, 4) C(e, 2)`;
* `P_1, P_2 ≥ 0` (the chain uses `P_δ ≥ 0`).
Conclusion: `H_2 ≤ F(e)`. -/
theorem glied7 (q : ℕ) (hq : 3 ≤ q) (e : ℕ) (H V D1 D2 P1 P2 P3 P4 Q2 Q3 : ℤ)
    (hP1 : 0 ≤ P1) (hP2 : 0 ≤ P2)
    (h7 : ((q : ℤ) ^ 2 - 1) * H ≤ ((q : ℤ) ^ 2 - 1) * V - 4 * ((q : ℤ) - 1) * D1 + 8 * D2)
    (h8 : V ≤ (q : ℤ) ^ q * ((q : ℤ) - 1) - (q : ℤ) ^ 2 * e + (q : ℤ) * P1 + 2 * P2)
    (h9 : ((((q + 1).choose 2 : ℕ) : ℤ)) * ((q : ℤ) - 1) ^ 2 * ((q : ℤ) ^ (q - 2) + e)
        - 2 * (q : ℤ) * ((q : ℤ) - 1) * P1 - 2 * (2 * (q : ℤ) - 3) * P2 - 6 * P3 ≤ D1)
    (h10 : D2 ≤ (q : ℤ) * ((q : ℤ) - 1) * ((q : ℤ) - 2) * P1
        + (3 * (q : ℤ) ^ 2 - 8 * (q : ℤ) + 6) * P2 + 6 * ((q : ℤ) - 2) * P3 + 6 * P4)
    (h11 : ((q.choose 2 : ℕ) : ℤ) * P1 + ((q : ℤ) - 1) * P2 + P3
        = (((q + 1).choose 3 : ℕ) : ℤ) * e + Q3)
    (h11b : Q3 ≤ (((q + 1).choose 3 : ℕ) : ℤ) * ((e.choose 2 : ℕ) : ℤ))
    (h12 : ((q.choose 3 : ℕ) : ℤ) * P1 + (((q - 1).choose 2 : ℕ) : ℤ) * P2
        + ((q : ℤ) - 2) * P3 + P4
        = (((q + 1).choose 4 : ℕ) : ℤ) * ((q : ℤ) ^ (q - 3) * ((q.choose 2 : ℕ) : ℤ)
            + (q : ℤ) * e) + Q2)
    (h12b : Q2 ≤ (((q + 1).choose 4 : ℕ) : ℤ) * ((e.choose 2 : ℕ) : ℤ)) :
    H ≤ Fb3 q e := by
  -- polynomial forms of the binomial coefficients, over `ℚ`
  have c2q := choose_two_mul q
  have c2q1 := choose_two_mul (q + 1)
  have c2q' := choose_two_mul (q - 1)
  have c3q := choose_three_mul q (by omega)
  have c3q1 := choose_three_mul (q + 1) (by omega)
  have c4q1 := choose_four_mul (q + 1) (by omega)
  have c2e := choose_two_mul e
  have hsub : (((q - 1 : ℕ) : ℤ)) = (q : ℤ) - 1 := by push_cast [show 1 ≤ q by omega]; ring
  rw [hsub] at c2q'
  push_cast at c2q1 c3q1 c4q1
  have hp2 : (q : ℤ) ^ (q - 2) = (q : ℤ) * (q : ℤ) ^ (q - 3) := by
    rw [← pow_succ']; congr 1; omega
  have hpq : (q : ℤ) ^ q = (q : ℤ) ^ 3 * (q : ℤ) ^ (q - 3) := by
    rw [← pow_add]; congr 1; omega
  rw [hp2] at h9
  rw [hpq] at h8
  have hQ : (3 : ℚ) ≤ (q : ℚ) := by exact_mod_cast hq
  have r : ∀ a b : ℤ, ((a : ℚ) = b) → a = b := fun a b h => by exact_mod_cast h
  have rl : ∀ a b : ℤ, a ≤ b → (a : ℚ) ≤ b := fun a b h => by exact_mod_cast h
  have re : ∀ a b : ℤ, a = b → (a : ℚ) = b := fun a b h => by exact_mod_cast h
  have q2 : ((((q.choose 2 : ℕ) : ℤ)) : ℚ) = (q : ℚ) * ((q : ℚ) - 1) / 2 := by
    have := re _ _ c2q; push_cast at this ⊢; linarith
  have q21 : (((((q + 1).choose 2 : ℕ) : ℤ)) : ℚ) = ((q : ℚ) + 1) * (q : ℚ) / 2 := by
    have := re _ _ c2q1; push_cast at this ⊢; linarith
  have q2' : (((((q - 1).choose 2 : ℕ) : ℤ)) : ℚ) = ((q : ℚ) - 1) * ((q : ℚ) - 2) / 2 := by
    have := re _ _ c2q'; push_cast at this ⊢; linarith
  have q3 : ((((q.choose 3 : ℕ) : ℤ)) : ℚ) = (q : ℚ) * ((q : ℚ) - 1) * ((q : ℚ) - 2) / 6 := by
    have := re _ _ c3q; push_cast at this ⊢; linarith
  have q31 : (((((q + 1).choose 3 : ℕ) : ℤ)) : ℚ)
      = ((q : ℚ) + 1) * (q : ℚ) * ((q : ℚ) - 1) / 6 := by
    have := re _ _ c3q1; push_cast at this ⊢; linarith
  have q41 : (((((q + 1).choose 4 : ℕ) : ℤ)) : ℚ)
      = ((q : ℚ) + 1) * (q : ℚ) * ((q : ℚ) - 1) * ((q : ℚ) - 2) / 24 := by
    have := re _ _ c4q1; push_cast at this ⊢; linarith
  have qe : ((((e.choose 2 : ℕ) : ℤ)) : ℚ) = (e : ℚ) * ((e : ℚ) - 1) / 2 := by
    have := re _ _ c2e; push_cast at this ⊢; linarith
  have g7 := rl _ _ h7
  have g8 := rl _ _ h8
  have g9 := rl _ _ h9
  have g10 := rl _ _ h10
  have g11 := re _ _ h11
  have g11b := rl _ _ h11b
  have g12 := re _ _ h12
  have g12b := rl _ _ h12b
  push_cast at g7 g8 g9 g10 g11 g11b g12 g12b q2 q21 q2' q3 q31 q41 qe
  rw [q2, q31] at g11
  rw [q31, qe] at g11b
  rw [q3, q2', q41, q2] at g12
  rw [q41, qe] at g12b
  rw [q21] at g9
  have hP1' : (0 : ℚ) ≤ P1 := by exact_mod_cast hP1
  have hP2' : (0 : ℚ) ≤ P2 := by exact_mod_cast hP2
  have := glied7_core (q : ℚ) (e : ℚ) (((q : ℤ) ^ (q - 3) : ℤ) : ℚ) H V D1 D2 P1 P2 P3 P4 Q2 Q3
    hQ hP1' hP2' g7 (by push_cast; linarith) (by push_cast; linarith) g10 g11 g11b
    (by push_cast; linarith) g12b
  have hF : ((Fb3 q e : ℤ) : ℚ) = (q : ℚ) * (3 * (q : ℚ) - 4) * (e : ℚ) ^ 2 - 2 * (q : ℚ) * e := by
    unfold Fb3; push_cast; ring
  have : (H : ℚ) ≤ ((Fb3 q e : ℤ) : ℚ) := by rw [hF]; exact this
  exact_mod_cast this

/-! ### Glied 0: the numbers of the cut

The cut is given by its rows `B : Fin M → Fin n → Fin q`; where the chain asks for distinct rows,
the statements assume `Function.Injective B`, and then the set `U` of the chain is the image of
`B`. Unordered pairs `{u, u'}` of distinct rows are the index pairs `i < j` (`Lemmas.pairs`). -/

/-- `P_δ` (Glied 0): the number of pairs of rows `i < j` at Hamming distance `δ`. -/
def Pd {M n q : ℕ} (B : Fin M → Fin n → Fin q) (δ : ℕ) : ℕ :=
  ((Lemmas.pairs M).filter fun p => hammingDist (B p.1) (B p.2) = δ).card

/-- `Q_3` (Glied 0): `Σ_B Σ_z C(m_{B,z} − 1, 2)` over the `(n − 3)`-sets `B` of columns. -/
def Q3 {M n q : ℕ} (B : Fin M → Fin n → Fin q) : ℕ :=
  ∑ T ∈ (univ : Finset (Finset (Fin n))).filter (fun T => T.card = n - 3),
    ∑ z : T → Fin q, (Lemmas.mult B T z - 1).choose 2

/-- `Q_2` (Glied 0): `Σ_A Σ_z C(m_{A,z} − q, 2)` over the `(n − 4)`-sets `A` of columns. -/
def Q2 {M n q : ℕ} (B : Fin M → Fin n → Fin q) : ℕ :=
  ∑ T ∈ (univ : Finset (Finset (Fin n))).filter (fun T => T.card = n - 4),
    ∑ z : T → Fin q, (Lemmas.mult B T z - q).choose 2

/-! ### Glied 6: projection equations -/

/-- A sum over the pairs `i < j` of a function of the distance, sorted by the distance. -/
theorem sum_pairs_dist {M n q : ℕ} (B : Fin M → Fin n → Fin q) (g : ℕ → ℕ) :
    ∑ p ∈ Lemmas.pairs M, g (hammingDist (B p.1) (B p.2))
      = ∑ d ∈ range (n + 1), g d * Pd B d := by
  rw [← Finset.sum_fiberwise_of_maps_to' (t := range (n + 1))
    (g := fun p : Fin M × Fin M => hammingDist (B p.1) (B p.2))]
  · refine Finset.sum_congr rfl (fun d _ => ?_)
    rw [Finset.sum_const, smul_eq_mul, Pd, mul_comm]
  · intro p _
    have := hammingDist_le_card_fintype (x := B p.1) (y := B p.2)
    simp only [Fintype.card_fin] at this
    exact mem_range.mpr (by omega)

theorem Pd_zero {M n q : ℕ} (B : Fin M → Fin n → Fin q) (hB : Function.Injective B) :
    Pd B 0 = 0 := by
  rw [Pd, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro p hp h
  simp only [Lemmas.pairs, mem_filter, mem_univ, true_and] at hp
  exact hp.ne (hB (hammingDist_eq_zero.mp h))

/-- The number of `t`-sets of columns. -/
theorem card_tsets (n t : ℕ) :
    ((univ : Finset (Finset (Fin n))).filter (fun T => T.card = t)).card = n.choose t := by
  have : (univ : Finset (Finset (Fin n))).filter (fun T => T.card = t) =
      (univ : Finset (Fin n)).powersetCard t := by
    ext T; simp
  rw [this, Finset.card_powersetCard, card_univ, Fintype.card_fin]

/-- Every row has exactly one restriction to `T`: `Σ_z m_{T,z} = M`. -/
theorem sum_mult {M n q : ℕ} (B : Fin M → Fin n → Fin q) (T : Finset (Fin n)) :
    ∑ z : T → Fin q, Lemmas.mult B T z = M := by
  classical
  have h := Finset.card_eq_sum_card_fiberwise (s := (univ : Finset (Fin M))) (t := univ)
    (f := fun i (c : T) => B i c) (by intro i _; simp)
  rw [card_univ, Fintype.card_fin] at h
  refine Eq.trans ?_ h.symm
  refine Finset.sum_congr rfl (fun z _ => ?_)
  unfold Lemmas.mult
  congr 1

/-- `C(a + b, 2) = C(a, 2) + a b + C(b, 2)`. -/
theorem choose_two_add (a b : ℕ) : (a + b).choose 2 = a.choose 2 + a * b + b.choose 2 := by
  have h1 := choose_two_mul (a + b)
  have h2 := choose_two_mul a
  have h3 := choose_two_mul b
  have : (((a + b).choose 2 : ℕ) : ℤ) = ((a.choose 2 + a * b + b.choose 2 : ℕ) : ℤ) := by
    push_cast at h1 ⊢; linarith
  exact_mod_cast this

/-- Superadditivity: `Σ C(z_i, 2) ≤ C(Σ z_i, 2)`. -/
theorem sum_choose_two_le {ι : Type*} (S : Finset ι) (z : ι → ℕ) :
    ∑ i ∈ S, (z i).choose 2 ≤ (∑ i ∈ S, z i).choose 2 := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert a S ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, choose_two_add]
    omega

/-- In a `CA(M; v, n, q)` every tuple on a `(v − 1)`-set `T` with a column outside `T` occurs at
least `q` times. -/
theorem q_le_mult {M n q v : ℕ} (B : Fin M → Fin n → Fin q)
    (hCA : Can464.IsCoveringArray M v n q B) (T : Finset (Fin n)) (hT : T.card + 1 = v)
    (c : Fin n) (hc : c ∉ T) (z : T → Fin q) : q ≤ Lemmas.mult B T z := by
  classical
  have hT' : (insert c T).card = v := by rw [Finset.card_insert_of_notMem hc, hT]
  let u : Fin q → {x // x ∈ insert c T} → Fin q := fun a x =>
    if h : x.1 = c then a else z ⟨x.1, by
      rcases Finset.mem_insert.mp x.2 with h' | h'
      · exact absurd h' h
      · exact h'⟩
  have hex : ∀ a, ∃ i : Fin M, ∀ x : {x // x ∈ insert c T}, B i x = u a x :=
    fun a => hCA _ hT' (u a)
  choose f hf using hex
  have hfc : ∀ a, B (f a) c = a := by
    intro a
    have := hf a ⟨c, Finset.mem_insert_self c T⟩
    simpa [u] using this
  have hinj : Function.Injective f := by
    intro a b hab
    rw [← hfc a, ← hfc b, hab]
  have hmem : ∀ a, f a ∈ (univ.filter fun i => ∀ x : T, B i x = z x) := by
    intro a
    simp only [mem_filter, mem_univ, true_and]
    intro x
    have hx : x.1 ≠ c := fun h => hc (h ▸ x.2)
    have := hf a ⟨x.1, Finset.mem_insert_of_mem x.2⟩
    simpa [u, hx] using this
  unfold Lemmas.mult
  calc q = (univ.image f).card := by
          rw [Finset.card_image_of_injective _ hinj, card_univ, Fintype.card_fin]
    _ ≤ _ := Finset.card_le_card (by
          intro i hi
          obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hi
          exact hmem a)

/-- **Glied 6.** For a `CA(M; n − 3, n, q)` with distinct rows, `n = q + 1`, `q ≥ 3`,
`M = q ^ (q − 2) + e`:
(I.11) `C(q, 2) P_1 + (q − 1) P_2 + P_3 = C(q + 1, 3) e + Q_3`, `Q_3 ≤ C(q + 1, 3) C(e, 2)`,
(I.12) `C(q, 3) P_1 + C(q − 1, 2) P_2 + (q − 2) P_3 + P_4
  = C(q + 1, 4) (q ^ (q − 3) C(q, 2) + q e) + Q_2`, `Q_2 ≤ C(q + 1, 4) C(e, 2)`. -/
theorem glied6 {M q : ℕ} (hq : 3 ≤ q) (B : Fin M → Fin (q + 1) → Fin q)
    (hB : Function.Injective B) (hCA : Can464.IsCoveringArray M (q + 1 - 3) (q + 1) q B)
    (e : ℕ) (hM : M = q ^ (q - 2) + e) :
    q.choose 2 * Pd B 1 + (q - 1) * Pd B 2 + Pd B 3 = (q + 1).choose 3 * e + Q3 B ∧
    Q3 B ≤ (q + 1).choose 3 * e.choose 2 ∧
    q.choose 3 * Pd B 1 + (q - 1).choose 2 * Pd B 2 + (q - 2) * Pd B 3 + Pd B 4
      = (q + 1).choose 4 * (q ^ (q - 3) * q.choose 2 + q * e) + Q2 B ∧
    Q2 B ≤ (q + 1).choose 4 * e.choose 2 := by
  classical
  have hv3 : q + 1 - 3 = q - 2 := by omega
  have hv4 : q + 1 - 4 = q - 3 := by omega
  -- left-hand sides: pairs sorted by distance
  have hagree : ∀ t, ∑ p ∈ Lemmas.pairs M, (Lemmas.agreeSets t (B p.1) (B p.2)).card
      = ∑ d ∈ range (q + 2), (q + 1 - d).choose t * Pd B d := by
    intro t
    simp_rw [Lemmas.card_agreeSets]
    exact sum_pairs_dist B (fun d => (q + 1 - d).choose t)
  have hP0 := Pd_zero B hB
  have hL3 : ∑ d ∈ range (q + 2), (q + 1 - d).choose (q - 2) * Pd B d
      = q.choose 2 * Pd B 1 + (q - 1) * Pd B 2 + Pd B 3 := by
    rw [← Finset.sum_range_add_sum_Ico _ (show 4 ≤ q + 2 by omega)]
    rw [Finset.sum_eq_zero (s := Ico 4 (q + 2)) (fun d hd => by
      rw [Finset.mem_Ico] at hd
      rw [Nat.choose_eq_zero_of_lt (by omega), zero_mul])]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, hP0]
    rw [show q + 1 - 1 = (q - 2) + 2 by omega, show q + 1 - 2 = (q - 2) + 1 by omega,
      show q + 1 - 3 = q - 2 by omega, Nat.choose_symm_add, Nat.choose_succ_self_right,
      Nat.choose_self, show (q - 2) + 2 = q by omega, show q - 2 + 1 = q - 1 by omega]
    ring
  have hL4 : ∑ d ∈ range (q + 2), (q + 1 - d).choose (q - 3) * Pd B d
      = q.choose 3 * Pd B 1 + (q - 1).choose 2 * Pd B 2 + (q - 2) * Pd B 3 + Pd B 4 := by
    rw [← Finset.sum_range_add_sum_Ico _ (show 5 ≤ q + 2 by omega)]
    rw [Finset.sum_eq_zero (s := Ico 5 (q + 2)) (fun d hd => by
      rw [Finset.mem_Ico] at hd
      rw [Nat.choose_eq_zero_of_lt (by omega), zero_mul])]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, hP0]
    rw [show q + 1 - 1 = (q - 3) + 3 by omega, show q + 1 - 2 = (q - 3) + 2 by omega,
      show q + 1 - 3 = (q - 3) + 1 by omega, show q + 1 - 4 = q - 3 by omega,
      Nat.choose_symm_add, Nat.choose_symm_add, Nat.choose_succ_self_right,
      Nat.choose_self, show (q - 3) + 3 = q by omega, show q - 3 + 2 = q - 1 by omega,
      show q - 3 + 1 = q - 2 by omega]
    ring
  -- right-hand sides: tuples on the column sets
  have hdc : ∀ t, ∑ p ∈ Lemmas.pairs M, (Lemmas.agreeSets t (B p.1) (B p.2)).card
      = ∑ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = t),
          ∑ z : T → Fin q, (Lemmas.mult B T z).choose 2 :=
    fun t => Lemmas.double_count t B
  -- sets of size q − 2
  have hR3 : ∀ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = q - 2),
      ∑ z : T → Fin q, (Lemmas.mult B T z).choose 2
        = e + ∑ z : T → Fin q, (Lemmas.mult B T z - 1).choose 2 ∧
      ∑ z : T → Fin q, (Lemmas.mult B T z - 1).choose 2 ≤ e.choose 2 := by
    intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    obtain ⟨hpos, hsum, -, -⟩ := B2.glied1 B hCA T (by rw [hT, hv3])
    have hpos' : ∀ z, 1 ≤ Lemmas.mult B T z := hpos
    have hz : ∑ z : T → Fin q, (Lemmas.mult B T z - 1) = e := by
      have : ((∑ z : T → Fin q, (Lemmas.mult B T z - 1) : ℕ) : ℤ) = e := by
        push_cast [hpos']
        have h' : ∑ u : T → Fin q, ((B2.mult B T u : ℤ) - 1) = (M : ℤ) - (q : ℤ) ^ (q + 1 - 3) :=
          hsum
        rw [hv3] at h'
        simp only [B2.mult] at h'
        simp only [Lemmas.mult]
        rw [h', hM]; push_cast; ring
      exact_mod_cast this
    refine ⟨?_, ?_⟩
    · rw [← hz, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun z _ => ?_)
      obtain ⟨m, hm⟩ : ∃ m, Lemmas.mult B T z = m + 1 := ⟨_, (Nat.sub_add_cancel (hpos' z)).symm⟩
      rw [hm, Nat.add_sub_cancel, Nat.choose_succ_succ, Nat.choose_one_right]
    · rw [← hz]; exact sum_choose_two_le _ _
  -- sets of size q − 3
  have hR4 : ∀ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = q - 3),
      ∑ z : T → Fin q, (Lemmas.mult B T z).choose 2
        = (q ^ (q - 3) * q.choose 2 + q * e) + ∑ z : T → Fin q, (Lemmas.mult B T z - q).choose 2 ∧
      ∑ z : T → Fin q, (Lemmas.mult B T z - q).choose 2 ≤ e.choose 2 := by
    intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    obtain ⟨c, hc⟩ : ∃ c, c ∉ T := by
      by_contra h
      push Not at h
      have : T = univ := Finset.eq_univ_iff_forall.mpr h
      rw [this, card_univ, Fintype.card_fin] at hT; omega
    have hge : ∀ z, q ≤ Lemmas.mult B T z :=
      fun z => q_le_mult B hCA T (by rw [hT]; omega) c hc z
    have hcardz : Fintype.card (T → Fin q) = q ^ (q - 3) := by
      rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_coe, hT]
    have hz : ∑ z : T → Fin q, (Lemmas.mult B T z - q) = e := by
      have h1 := sum_mult B T
      have h2 : ∑ z : T → Fin q, (Lemmas.mult B T z - q) + ∑ _z : T → Fin q, q = M := by
        rw [← Finset.sum_add_distrib]
        exact Eq.trans (Finset.sum_congr rfl (fun z _ => Nat.sub_add_cancel (hge z))) h1
      rw [Finset.sum_const, card_univ, hcardz, smul_eq_mul] at h2
      have : q ^ (q - 3) * q = q ^ (q - 2) := by
        rw [← pow_succ]; congr 1; omega
      rw [this] at h2
      generalize q ^ (q - 2) = X at h2 hM
      omega
    refine ⟨?_, ?_⟩
    · have hsplit : ∀ z : T → Fin q, (Lemmas.mult B T z).choose 2
          = q.choose 2 + q * (Lemmas.mult B T z - q) + (Lemmas.mult B T z - q).choose 2 := by
        intro z
        rw [← choose_two_add, Nat.add_sub_cancel' (hge z)]
      simp_rw [hsplit]
      rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, hz, Finset.sum_const,
        card_univ, hcardz, smul_eq_mul]
    · rw [← hz]; exact sum_choose_two_le _ _
  -- assemble
  have hc3 : (q + 1).choose (q - 2) = (q + 1).choose 3 :=
    Nat.choose_symm_of_eq_add (by omega)
  have hc4 : (q + 1).choose (q - 3) = (q + 1).choose 4 :=
    Nat.choose_symm_of_eq_add (by omega)
  have hQ3 : Q3 B = ∑ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = q - 2),
      ∑ z : T → Fin q, (Lemmas.mult B T z - 1).choose 2 := by
    rw [Q3, hv3]
  have hQ2 : Q2 B = ∑ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = q - 3),
      ∑ z : T → Fin q, (Lemmas.mult B T z - q).choose 2 := by
    rw [Q2, hv4]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← hL3, ← hagree, hdc, Finset.sum_congr rfl (fun T hT => (hR3 T hT).1),
      Finset.sum_add_distrib, Finset.sum_const, card_tsets, hc3, smul_eq_mul, hQ3]
  · rw [hQ3]
    calc _ ≤ ∑ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = q - 2),
          e.choose 2 := Finset.sum_le_sum (fun T hT => (hR3 T hT).2)
      _ = _ := by rw [Finset.sum_const, card_tsets, hc3, smul_eq_mul]
  · rw [← hL4, ← hagree, hdc, Finset.sum_congr rfl (fun T hT => (hR4 T hT).1),
      Finset.sum_add_distrib, Finset.sum_const, card_tsets, hc4, smul_eq_mul, hQ2]
  · rw [hQ2]
    calc _ ≤ ∑ T ∈ (univ : Finset (Finset (Fin (q + 1)))).filter (fun T => T.card = q - 3),
          e.choose 2 := Finset.sum_le_sum (fun T hT => (hR4 T hT).2)
      _ = _ := by rw [Finset.sum_const, card_tsets, hc4, smul_eq_mul]

/-! ### Glied 4: sizes of spheres and of their intersections -/

/-- The sphere `S_2(u)` of radius `2` (Glied 0). -/
def sph2 {n q : ℕ} (u : Fin n → Fin q) : Finset (Fin n → Fin q) :=
  univ.filter fun w => hammingDist w u = 2

theorem card_sph2_eq_cnt {n q : ℕ} (u : Fin n → Fin q) : (sph2 u).card = cnt u u 2 2 := by
  unfold sph2 cnt; congr 1; ext w; simp

theorem card_sph2_inter_eq_cnt {n q : ℕ} (u v : Fin n → Fin q) :
    (sph2 u ∩ sph2 v).card = cnt u v 2 2 := by
  unfold sph2 cnt; congr 1; ext w; simp

theorem card_ball1_inter_sph2_eq_cnt {n q : ℕ} (u v : Fin n → Fin q) :
    (Lemmas.ball1 u ∩ sph2 v).card = cnt u v 0 2 + cnt u v 1 2 := by
  unfold sph2 cnt Lemmas.ball1
  rw [← Finset.card_union_of_disjoint]
  · congr 1; ext w; simp only [mem_inter, mem_filter, mem_univ, true_and, mem_union]; omega
  · rw [Finset.disjoint_filter]; intro w _ h1 h2; omega

theorem cnt_of_dist {q : ℕ} {u v : Fin (q + 1) → Fin q} {d : ℕ} (h : hammingDist u v = d)
    (a b : ℕ) : cnt u v a b = fS q (q + 1 - d) d a b := by
  rw [cnt_eq, h]

/-- **Glied 4**, sizes: `|B_1(u)| = 1 + n s = q²` and `|S_2(u)| = C(n, 2) s²` for `n = q + 1`. -/
theorem glied4_sizes {q : ℕ} (hq : 1 ≤ q) (u : Fin (q + 1) → Fin q) :
    (Lemmas.ball1 u).card = q ^ 2 ∧ (sph2 u).card = (q + 1).choose 2 * (q - 1) ^ 2 := by
  refine ⟨?_, ?_⟩
  · rw [Lemmas.card_ball1]
    obtain ⟨m, rfl⟩ : ∃ m, q = m + 1 := ⟨q - 1, by omega⟩
    simp only [Nat.add_sub_cancel]; ring
  · rw [card_sph2_eq_cnt, cnt_of_dist (hammingDist_self u), Nat.sub_zero, fS_0_22]

/-- **Glied 4**, column `|B_1(u) ∩ B_1(u')|` (from `Lemmas`, B1 Glied 4): `q`, `2`, `0` for
`δ = 1`, `2`, `≥ 3`. -/
theorem glied4_B1B1 {q : ℕ} (u v : Fin (q + 1) → Fin q) :
    (hammingDist u v = 1 → (Lemmas.ball1 u ∩ Lemmas.ball1 v).card = q) ∧
    (hammingDist u v = 2 → (Lemmas.ball1 u ∩ Lemmas.ball1 v).card = 2) ∧
    (3 ≤ hammingDist u v → (Lemmas.ball1 u ∩ Lemmas.ball1 v).card = 0) :=
  ⟨Lemmas.card_ball1_inter_of_dist_eq_one, Lemmas.card_ball1_inter_of_dist_eq_two,
    Lemmas.card_ball1_inter_of_three_le_dist⟩

/-- **Glied 4**, column `|B_1(u) ∩ S_2(u')|`: `q (q − 1)`, `2q − 3`, `3`, `0` for
`δ = 1`, `2`, `3`, `≥ 4`. -/
theorem glied4_B1S2 {q : ℕ} (hq : 3 ≤ q) (u v : Fin (q + 1) → Fin q) :
    (hammingDist u v = 1 → (Lemmas.ball1 u ∩ sph2 v).card = q * (q - 1)) ∧
    (hammingDist u v = 2 → (Lemmas.ball1 u ∩ sph2 v).card = 2 * q - 3) ∧
    (hammingDist u v = 3 → (Lemmas.ball1 u ∩ sph2 v).card = 3) ∧
    (4 ≤ hammingDist u v → (Lemmas.ball1 u ∩ sph2 v).card = 0) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [card_ball1_inter_sph2_eq_cnt, cnt_of_dist h, cnt_of_dist h, fS_1_02,
      show q + 1 - 1 = q by omega]
  · rw [card_ball1_inter_sph2_eq_cnt, cnt_of_dist h, cnt_of_dist h, fS_2_02]; omega
  · rw [card_ball1_inter_sph2_eq_cnt, cnt_of_dist h, cnt_of_dist h, fS_3_02]
  · rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
    intro w hw
    simp only [Lemmas.ball1, sph2, mem_inter, mem_filter, mem_univ, true_and] at hw
    have := hammingDist_triangle u w v
    rw [hammingDist_comm u w] at this
    omega

/-- **Glied 4**, column `|S_2(u) ∩ S_2(u')|`: `q (q − 1)(q − 2)`, `3q² − 8q + 6`, `6(q − 2)`, `6`,
`0` for `δ = 1`, `2`, `3`, `4`, `≥ 5`. -/
theorem glied4_S2S2 {q : ℕ} (hq : 3 ≤ q) (u v : Fin (q + 1) → Fin q) :
    (hammingDist u v = 1 → (sph2 u ∩ sph2 v).card = q * (q - 1) * (q - 2)) ∧
    (hammingDist u v = 2 → (sph2 u ∩ sph2 v).card = 3 * q ^ 2 - 8 * q + 6) ∧
    (hammingDist u v = 3 → (sph2 u ∩ sph2 v).card = 6 * (q - 2)) ∧
    (hammingDist u v = 4 → (sph2 u ∩ sph2 v).card = 6) ∧
    (5 ≤ hammingDist u v → (sph2 u ∩ sph2 v).card = 0) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [card_sph2_inter_eq_cnt, cnt_of_dist h, fS_1_22, show q + 1 - 1 = q by omega]
  · rw [card_sph2_inter_eq_cnt, cnt_of_dist h, fS_2_22]
    obtain ⟨k, rfl⟩ : ∃ k, q = k + 3 := ⟨q - 3, by omega⟩
    rw [show k + 3 + 1 - 2 = k + 2 by omega, show k + 3 - 1 = k + 2 by omega,
      show k + 3 - 2 = k + 1 by omega]
    have e1 : (k + 3) ^ 2 = k ^ 2 + 6 * k + 9 := by ring
    have e2 : (k + 1) ^ 2 = k ^ 2 + 2 * k + 1 := by ring
    have e3 : (k + 2) * (k + 2) = k ^ 2 + 4 * k + 4 := by ring
    rw [e1, e2, e3]; omega
  · rw [card_sph2_inter_eq_cnt, cnt_of_dist h, fS_3_22]
  · rw [card_sph2_inter_eq_cnt, cnt_of_dist h, fS_4_22]
  · rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
    intro w hw
    simp only [sph2, mem_inter, mem_filter, mem_univ, true_and] at hw
    have := hammingDist_triangle u w v
    rw [hammingDist_comm u w] at this
    omega

/-! ### Glied 5: three sums over `V` -/

/-- `V` (Glied 0): the words at distance `≥ 2` from every row of the cut. -/
def Vset {M n q : ℕ} (B : Fin M → Fin n → Fin q) : Finset (Fin n → Fin q) :=
  univ.filter fun w => ∀ i, 2 ≤ hammingDist w (B i)

/-- `d_2(w)` (Glied 0): the number of rows at distance exactly `2` from `w`. For distinct rows
this is the number of `u ∈ U` with `δ(w, u) = 2`. -/
def d2 {M n q : ℕ} (B : Fin M → Fin n → Fin q) (w : Fin n → Fin q) : ℕ :=
  (univ.filter fun i => hammingDist w (B i) = 2).card

/-- `H_2` (Glied 0): the number of words at distance `≥ 3` from every row. -/
def H2 {M n q : ℕ} (B : Fin M → Fin n → Fin q) : ℕ :=
  (univ.filter fun w => ∀ i, 3 ≤ hammingDist w (B i)).card

/-- `H_2 = |{w ∈ V : d_2(w) = 0}|` (Glied 0). -/
theorem H2_eq {M n q : ℕ} (B : Fin M → Fin n → Fin q) :
    H2 B = ((Vset B).filter fun w => d2 B w = 0).card := by
  unfold H2 Vset d2
  congr 1; ext w
  simp only [mem_filter, mem_univ, true_and, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  constructor
  · intro h; exact ⟨fun i => by have := h i; omega, fun {i} _ => by have := h i; omega⟩
  · intro ⟨h1, h2⟩ i
    have a1 := h1 i
    have a2 : ¬ hammingDist w (B i) = 2 := h2 trivial
    omega

/-- A sum over the pairs `i < j` of a function of the distance that vanishes from `5` on. -/
theorem sum_pairs_eval {M q : ℕ} (hq : 3 ≤ q) (B : Fin M → Fin (q + 1) → Fin q)
    (hB : Function.Injective B) (g : ℕ → ℕ) (hg : ∀ d, 5 ≤ d → g d = 0) :
    ∑ p ∈ Lemmas.pairs M, g (hammingDist (B p.1) (B p.2))
      = g 1 * Pd B 1 + g 2 * Pd B 2 + g 3 * Pd B 3 + g 4 * Pd B 4 := by
  rw [sum_pairs_dist, ← Finset.sum_range_add_sum_Ico _ (show 5 ≤ q + 1 + 1 by omega)]
  rw [Finset.sum_eq_zero (s := Ico 5 (q + 1 + 1)) (fun d hd => by
    rw [Finset.mem_Ico] at hd; rw [hg d hd.1, zero_mul])]
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, Pd_zero B hB]
  ring

/-- A double sum over all ordered pairs of rows, split into the diagonal and the pairs `i < j`. -/
theorem sum_ordered {M : ℕ} (f : Fin M → Fin M → ℕ) :
    ∑ i, ∑ j, f i j = ∑ i, f i i + ∑ p ∈ Lemmas.pairs M, (f p.1 p.2 + f p.2 p.1) := by
  rw [← Finset.sum_product', Finset.sum_add_distrib]
  have hsplit : (univ : Finset (Fin M × Fin M)) = univ.filter (fun p => p.1 = p.2) ∪
      (Lemmas.pairs M ∪ univ.filter (fun p => p.2 < p.1)) := by
    ext p; simp only [Lemmas.pairs, mem_univ, mem_union, mem_filter, true_and, true_iff]
    rcases lt_trichotomy p.1 p.2 with h | h | h <;> simp [h]
  rw [Finset.univ_product_univ, hsplit, Finset.sum_union, Finset.sum_union]
  · have hdiag : ∑ p ∈ univ.filter (fun p : Fin M × Fin M => p.1 = p.2), f p.1 p.2
        = ∑ i, f i i := by
      refine Finset.sum_nbij' (fun p => p.1) (fun i => (i, i)) ?_ ?_ ?_ ?_ ?_ <;>
        simp (config := { contextual := true })
    have hswap : ∑ p ∈ univ.filter (fun p : Fin M × Fin M => p.2 < p.1), f p.1 p.2
        = ∑ p ∈ Lemmas.pairs M, f p.2 p.1 := by
      refine Finset.sum_nbij' (fun p => (p.2, p.1)) (fun p => (p.2, p.1)) ?_ ?_ ?_ ?_ ?_ <;>
        simp [Lemmas.pairs]
    rw [hdiag, hswap]
  · rw [Finset.disjoint_left]
    intro p h1 h2
    simp only [Lemmas.pairs, mem_filter, mem_univ, true_and] at h1 h2
    exact lt_asymm h1 h2
  · rw [Finset.disjoint_left]
    intro p h1 h2
    simp only [Lemmas.pairs, mem_filter, mem_univ, true_and, mem_union] at h1 h2
    rcases h2 with h2 | h2
    · exact (ne_of_lt h2) h1
    · exact (ne_of_lt h2) h1.symm

/-- Value table of `|B_1(u) ∩ B_1(u')|` by distance (Glied 4). -/
def gB1B1 (q d : ℕ) : ℕ := if d = 1 then q else if d = 2 then 2 else 0

/-- Value table of `|B_1(u) ∩ S_2(u')|` by distance (Glied 4). -/
def gB1S2 (q d : ℕ) : ℕ := if d = 1 then q * (q - 1) else if d = 2 then 2 * q - 3
  else if d = 3 then 3 else 0

/-- Value table of `|S_2(u) ∩ S_2(u')|` by distance (Glied 4). -/
def gS2S2 (q d : ℕ) : ℕ := if d = 1 then q * (q - 1) * (q - 2) else if d = 2 then 3 * q ^ 2 - 8 * q + 6
  else if d = 3 then 6 * (q - 2) else if d = 4 then 6 else 0

theorem card_B1B1_eq {q : ℕ} (u v : Fin (q + 1) → Fin q) (h : u ≠ v) :
    (Lemmas.ball1 u ∩ Lemmas.ball1 v).card = gB1B1 q (hammingDist u v) := by
  obtain ⟨h1, h2, h3⟩ := glied4_B1B1 u v
  have h0 : hammingDist u v ≠ 0 := fun h0 => h (hammingDist_eq_zero.mp h0)
  unfold gB1B1
  split_ifs with ha hb
  · exact h1 ha
  · exact h2 hb
  · exact h3 (by omega)

theorem card_B1S2_eq {q : ℕ} (hq : 3 ≤ q) (u v : Fin (q + 1) → Fin q) :
    (Lemmas.ball1 u ∩ sph2 v).card = gB1S2 q (hammingDist u v) := by
  obtain ⟨h1, h2, h3, h4⟩ := glied4_B1S2 hq u v
  unfold gB1S2
  split_ifs with ha hb hc
  · exact h1 ha
  · exact h2 hb
  · exact h3 hc
  · by_cases h0 : hammingDist u v = 0
    · rw [hammingDist_eq_zero.mp h0, Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
      intro w hw
      simp only [Lemmas.ball1, sph2, mem_inter, mem_filter, mem_univ, true_and] at hw
      omega
    · exact h4 (by omega)

theorem card_S2S2_eq {q : ℕ} (hq : 3 ≤ q) (u v : Fin (q + 1) → Fin q) (h : u ≠ v) :
    (sph2 u ∩ sph2 v).card = gS2S2 q (hammingDist u v) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := glied4_S2S2 hq u v
  have h0 : hammingDist u v ≠ 0 := fun h0 => h (hammingDist_eq_zero.mp h0)
  unfold gS2S2
  split_ifs with ha hb hc hd
  · exact h1 ha
  · exact h2 hb
  · exact h3 hc
  · exact h4 hd
  · exact h5 (by omega)

/-- **Glied 5.** For distinct rows `B` of the cut (`n = q + 1`, `q ≥ 3`, `M = q^(q−2) + e`):
(I.8) `|V| ≤ q^q s − q² e + q P_1 + 2 P_2`,
(I.9) `Σ_{w∈V} d_2(w) ≥ C(q + 1, 2) s² (q^(q−2) + e) − 2q(q − 1) P_1 − 2(2q − 3) P_2 − 6 P_3`,
(I.10) `Σ_{w∈V} C(d_2(w), 2) ≤ q(q − 1)(q − 2) P_1 + (3q² − 8q + 6) P_2 + 6(q − 2) P_3 + 6 P_4`.
(`C(q + 1, 2) = q(q + 1)/2` as in the chain.) -/
theorem glied5 {M q : ℕ} (hq : 3 ≤ q) (B : Fin M → Fin (q + 1) → Fin q)
    (hB : Function.Injective B) (e : ℕ) (hM : M = q ^ (q - 2) + e) :
    ((Vset B).card : ℤ) ≤ (q : ℤ) ^ q * ((q : ℤ) - 1) - (q : ℤ) ^ 2 * e
        + (q : ℤ) * Pd B 1 + 2 * Pd B 2 ∧
    ((((q + 1).choose 2 : ℕ) : ℤ)) * ((q : ℤ) - 1) ^ 2 * ((q : ℤ) ^ (q - 2) + e)
        - 2 * (q : ℤ) * ((q : ℤ) - 1) * Pd B 1 - 2 * (2 * (q : ℤ) - 3) * Pd B 2 - 6 * Pd B 3
        ≤ ∑ w ∈ Vset B, (d2 B w : ℤ) ∧
    ∑ w ∈ Vset B, (((d2 B w).choose 2 : ℕ) : ℤ) ≤ (q : ℤ) * ((q : ℤ) - 1) * ((q : ℤ) - 2) * Pd B 1
        + (3 * (q : ℤ) ^ 2 - 8 * (q : ℤ) + 6) * Pd B 2 + 6 * ((q : ℤ) - 2) * Pd B 3
        + 6 * Pd B 4 := by
  classical
  subst hM
  have hq1 : (1 : ℤ) ≤ q := by exact_mod_cast (show 1 ≤ q by omega)
  have hne : ∀ p ∈ Lemmas.pairs (q ^ (q - 2) + e), B p.1 ≠ B p.2 := by
    intro p hp h
    simp only [Lemmas.pairs, mem_filter, mem_univ, true_and] at hp
    exact hp.ne (hB h)
  refine ⟨?_, ?_, ?_⟩
  · -- (I.8): complement of the union of the balls, Bonferroni
    set Un := univ.biUnion fun i => Lemmas.ball1 (B i) with hUn
    have hV : Vset B = univ \ Un := by
      ext w
      simp only [Vset, hUn, Lemmas.ball1, mem_filter, mem_univ, true_and, mem_sdiff,
        mem_biUnion, not_exists]
      constructor
      · intro h i; have := h i; omega
      · intro h i; have := h i; omega
    have hcardV : ((Vset B).card : ℤ) = (q : ℤ) ^ (q + 1) - (Un.card : ℤ) := by
      rw [hV, Finset.card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fun,
        Fintype.card_fin, Fintype.card_fin]
      have : Un.card ≤ q ^ (q + 1) := by
        have := Finset.card_le_univ Un
        rwa [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin] at this
      push_cast [this]; ring
    have hbon := Lemmas.bonferroni_int (fun i => Lemmas.ball1 (B i))
    have hballs : (∑ i, ((Lemmas.ball1 (B i)).card : ℤ)) = ((q ^ (q - 2) + e : ℕ) : ℤ) * (q : ℤ) ^ 2 := by
      have hs : ∀ i, (Lemmas.ball1 (B i)).card = q ^ 2 :=
        fun i => (glied4_sizes (by omega) (B i)).1
      simp_rw [hs]
      simp
    have hpairs : ∑ p ∈ Lemmas.pairs (q ^ (q - 2) + e), ((Lemmas.ball1 (B p.1) ∩ Lemmas.ball1 (B p.2)).card : ℤ)
        = (q : ℤ) * Pd B 1 + 2 * Pd B 2 := by
      have : ∑ p ∈ Lemmas.pairs (q ^ (q - 2) + e), (Lemmas.ball1 (B p.1) ∩ Lemmas.ball1 (B p.2)).card
          = q * Pd B 1 + 2 * Pd B 2 := by
        rw [Finset.sum_congr rfl (fun p hp => card_B1B1_eq _ _ (hne p hp)),
          sum_pairs_eval hq B hB (gB1B1 q) (fun d hd => by unfold gB1B1; split_ifs <;> omega)]
        simp [gB1B1]
      exact_mod_cast this
    rw [hballs, hpairs] at hbon
    rw [hcardV]
    have hp1 : (q : ℤ) ^ (q + 1) = (q : ℤ) ^ q * q := pow_succ _ _
    have hp2 : (q : ℤ) ^ q = (q : ℤ) ^ (q - 2) * (q : ℤ) ^ 2 := by
      rw [← pow_add]; congr 1; omega
    push_cast at hbon
    rw [hp1, hp2]
    nlinarith
  · -- (I.9)
    set S : Fin (q ^ (q - 2) + e) → Finset (Fin (q + 1) → Fin q) := fun i => sph2 (B i) with hS
    have hsum : ∑ w ∈ Vset B, (d2 B w : ℤ) = ∑ i, ((S i ∩ Vset B).card : ℤ) := by
      have : ∑ w ∈ Vset B, d2 B w = ∑ i, (S i ∩ Vset B).card := by
        unfold d2
        simp_rw [Finset.card_filter]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl (fun i _ => ?_)
        rw [← Finset.card_filter]
        congr 1; ext w; simp [hS, sph2, and_comm]
      exact_mod_cast this
    have hlow : ∀ i, (S i).card ≤ (S i ∩ Vset B).card +
        ∑ j, (Lemmas.ball1 (B j) ∩ S i).card := by
      intro i
      have hsub : S i \ Vset B ⊆ univ.biUnion (fun j => Lemmas.ball1 (B j) ∩ S i) := by
        intro w hw
        simp only [mem_sdiff, Vset, mem_filter, mem_univ, true_and, not_forall, not_le] at hw
        obtain ⟨hwS, j, hj⟩ := hw
        simp only [mem_biUnion, mem_univ, true_and, mem_inter, Lemmas.ball1, mem_filter]
        exact ⟨j, by omega, hwS⟩
      have h1 := Finset.card_le_card hsub
      have h2 := Finset.card_biUnion_le (s := univ) (t := fun j => Lemmas.ball1 (B j) ∩ S i)
      have h3 := Finset.card_inter_add_card_sdiff (S i) (Vset B)
      omega
    have hsizes : ∀ i, (S i).card = (q + 1).choose 2 * (q - 1) ^ 2 :=
      fun i => (glied4_sizes (by omega) (B i)).2
    have hcross : ∑ i, ∑ j, (Lemmas.ball1 (B j) ∩ S i).card
        = 2 * (q * (q - 1) * Pd B 1 + (2 * q - 3) * Pd B 2 + 3 * Pd B 3) := by
      have hf : ∀ i j, (Lemmas.ball1 (B j) ∩ S i).card = gB1S2 q (hammingDist (B i) (B j)) := by
        intro i j; rw [hS, card_B1S2_eq hq, hammingDist_comm]
      simp_rw [hf]
      rw [sum_ordered]
      simp only [hammingDist_self]
      simp_rw [hammingDist_comm (B _) (B _)]
      have h0 : gB1S2 q 0 = 0 := by simp [gB1S2]
      rw [h0, Finset.sum_const_zero, zero_add]
      have : ∀ p ∈ Lemmas.pairs (q ^ (q - 2) + e), gB1S2 q (hammingDist (B p.1) (B p.2))
          + gB1S2 q (hammingDist (B p.1) (B p.2)) = 2 * gB1S2 q (hammingDist (B p.1) (B p.2)) := by
        intro p _; ring
      rw [Finset.sum_congr rfl this, ← Finset.mul_sum,
        sum_pairs_eval hq B hB (gB1S2 q) (fun d hd => by unfold gB1S2; split_ifs <;> omega)]
      simp [gB1S2]
    have hsumlow := Finset.sum_le_sum (s := (univ : Finset (Fin (q ^ (q - 2) + e)))) (fun i _ => hlow i)
    rw [Finset.sum_add_distrib, hcross] at hsumlow
    simp_rw [hsizes] at hsumlow
    rw [Finset.sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at hsumlow
    rw [hsum]
    have hz : ((∑ i, (S i ∩ Vset B).card : ℕ) : ℤ) = ∑ i, ((S i ∩ Vset B).card : ℤ) := by
      push_cast; rfl
    rw [← hz]
    have hcast := (Nat.cast_le (α := ℤ)).mpr hsumlow
    have h2q : (((2 * q - 3 : ℕ)) : ℤ) = 2 * (q : ℤ) - 3 := by push_cast [show 3 ≤ 2 * q by omega]; ring
    have hq1' : (((q - 1 : ℕ)) : ℤ) = (q : ℤ) - 1 := by push_cast [show 1 ≤ q by omega]; ring
    push_cast at hcast
    rw [h2q, hq1'] at hcast
    linarith
  · -- (I.10)
    have hle : ∑ w ∈ Vset B, (d2 B w).choose 2 ≤ ∑ w, (d2 B w).choose 2 :=
      Finset.sum_le_sum_of_subset (subset_univ _)
    have hpairs : ∑ w, (d2 B w).choose 2
        = ∑ p ∈ Lemmas.pairs (q ^ (q - 2) + e), (sph2 (B p.1) ∩ sph2 (B p.2)).card := by
      have : ∀ w, (d2 B w).choose 2 = ∑ p ∈ Lemmas.pairs (q ^ (q - 2) + e),
          (if hammingDist w (B p.1) = 2 ∧ hammingDist w (B p.2) = 2 then 1 else 0) := by
        intro w
        rw [d2, ← Lemmas.card_pairs_filter, Finset.card_filter]
        refine Finset.sum_congr rfl (fun p _ => ?_)
        simp
      simp_rw [this]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl (fun p _ => ?_)
      rw [← Finset.card_filter]
      congr 1; ext w; simp [sph2]
    have heval : ∑ p ∈ Lemmas.pairs (q ^ (q - 2) + e), (sph2 (B p.1) ∩ sph2 (B p.2)).card
        = q * (q - 1) * (q - 2) * Pd B 1 + (3 * q ^ 2 - 8 * q + 6) * Pd B 2
          + 6 * (q - 2) * Pd B 3 + 6 * Pd B 4 := by
      rw [Finset.sum_congr rfl (fun p hp => card_S2S2_eq hq _ _ (hne p hp)),
        sum_pairs_eval hq B hB (gS2S2 q) (fun d hd => by unfold gS2S2; split_ifs <;> omega)]
      simp [gS2S2]
    have htot := hle.trans (le_of_eq (hpairs.trans heval))
    have hcast := (Nat.cast_le (α := ℤ)).mpr htot
    have h3 : (((3 * q ^ 2 - 8 * q : ℕ)) : ℤ) = 3 * (q : ℤ) ^ 2 - 8 * q := by
      have : 8 * q ≤ 3 * q ^ 2 := by nlinarith
      push_cast [this]; ring
    have hq1' : (((q - 1 : ℕ)) : ℤ) = (q : ℤ) - 1 := by push_cast [show 1 ≤ q by omega]; ring
    have hq2' : (((q - 2 : ℕ)) : ℤ) = (q : ℤ) - 2 := by push_cast [show 2 ≤ q by omega]; ring
    push_cast at hcast
    rw [h3, hq1', hq2'] at hcast
    exact_mod_cast hcast

/-! ### Glied 7 assembled: the hole bound for distinct rows -/

/-- **Glied 7**, (I.13) for the cut: for a `CA(M; n − 3, n, q)` with distinct rows, `n = q + 1`,
odd `q ≥ 3` and `M = q^(q−2) + e`: `H_2 ≤ F(e)`. Glieder 3 to 6 are put into `glied7`. -/
theorem glied7_holes {M q : ℕ} (hq : 3 ≤ q) (hodd : Odd q) (B : Fin M → Fin (q + 1) → Fin q)
    (hB : Function.Injective B) (hCA : Can464.IsCoveringArray M (q + 1 - 3) (q + 1) q B)
    (e : ℕ) (hM : M = q ^ (q - 2) + e) :
    (H2 B : ℤ) ≤ Fb3 q e := by
  obtain ⟨g11, g11b, g12, g12b⟩ := glied6 hq B hB hCA e hM
  obtain ⟨g8, g9, g10⟩ := glied5 hq B hB e hM
  have g3 := glied3 q hq hodd (Vset B) (d2 B)
  rw [← H2_eq] at g3
  have c11 := congrArg (Nat.cast : ℕ → ℤ) g11
  have c11b := (Nat.cast_le (α := ℤ)).mpr g11b
  have c12 := congrArg (Nat.cast : ℕ → ℤ) g12
  have c12b := (Nat.cast_le (α := ℤ)).mpr g12b
  push_cast [Nat.cast_sub (show 1 ≤ q by omega), Nat.cast_sub (show 2 ≤ q by omega)] at c11 c11b c12 c12b
  exact glied7 q hq e (H2 B) (Vset B).card (∑ w ∈ Vset B, (d2 B w : ℤ))
    (∑ w ∈ Vset B, (((d2 B w).choose 2 : ℕ) : ℤ)) (Pd B 1) (Pd B 2) (Pd B 3) (Pd B 4)
    (Q2 B) (Q3 B) (by positivity) (by positivity) g3 g8 g9 g10 c11 c11b c12 c12b

/-! ### Glied 8: repeated rows in the cut -/

/-- `H_2` depends only on the set of row words. -/
theorem H2_range {M M' n q : ℕ} (A : Fin M → Fin n → Fin q) (B : Fin M' → Fin n → Fin q)
    (h : Set.range B = Set.range A) : H2 B = H2 A := by
  unfold H2
  congr 1; ext w
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · intro hw i
    obtain ⟨j, hj⟩ : A i ∈ Set.range B := h ▸ ⟨i, rfl⟩
    rw [← hj]; exact hw j
  · intro hw j
    obtain ⟨i, hi⟩ : B j ∈ Set.range A := h ▸ ⟨j, rfl⟩
    rw [← hi]; exact hw i

/-- `F` is monotone on `e ≥ 0` (second part of Glied 7). -/
theorem Fb3_mono (q : ℕ) (hq : 3 ≤ q) (e e' : ℤ) (h0 : 0 ≤ e') (hle : e' ≤ e) :
    Fb3 q e' ≤ Fb3 q e :=
  B2.mono_of_step (fun x hx => by have := (glied7_step q hq x hx).2; linarith) e e' h0 hle

/-- **Glied 8.** Also with repeated rows in the cut, `H_2 ≤ F(e)` for a `CA(M; n − 3, n, q)`,
`n = q + 1`, odd `q ≥ 3`, `M = q^(q−2) + e`. -/
theorem glied8 {M q : ℕ} (hq : 3 ≤ q) (hodd : Odd q) (B : Fin M → Fin (q + 1) → Fin q)
    (hCA : Can464.IsCoveringArray M (q + 1 - 3) (q + 1) q B) (e : ℕ) (hM : M = q ^ (q - 2) + e) :
    (H2 B : ℤ) ≤ Fb3 q e := by
  obtain ⟨M', B', hinj, hrange, hle, hCA'⟩ := B2.glied3_dedup B hCA
  rw [← H2_range B B' hrange]
  obtain ⟨T, -, hT⟩ := (univ : Finset (Fin (q + 1))).exists_subset_card_eq (n := q + 1 - 3)
    (by simp only [card_univ, Fintype.card_fin]; omega)
  have hM' := (B2.glied1 B' hCA' T hT).2.2.2
  rw [show q + 1 - 3 = q - 2 by omega] at hM'
  obtain ⟨e', he'⟩ : ∃ e', M' = q ^ (q - 2) + e' := ⟨M' - q ^ (q - 2), by omega⟩
  have h1 := glied7_holes hq hodd B' hinj hCA' e' he'
  refine h1.trans (Fb3_mono q hq e e' (by positivity) ?_)
  have : e' ≤ e := by omega
  exact_mod_cast this

/-! ### Glied 1: symbol cut (adapted from `B2.glied9`, strength `q − 1` instead of `t`) -/

/-- **Glied 1.** For a `CA(N; q − 1, q + 2, q)`, `q ≥ 3`, any column `c` and any symbol `α`, the
cut (`B2.cut`: rows with `α` in column `c`, column `c` deleted, `n = q + 1` columns) is a
`CA(M; n − 3, n, q)` with `M ≥ q^(q−2)`. If `α` has least frequency in `c`, then
`e = M − q^(q−2) ≤ ⌊x / q⌋` with `x = N − q^(q−1)`. -/
theorem glied1 {N q : ℕ} (hq : 3 ≤ q) (A : Fin N → Fin (q + 2) → Fin q)
    (hA : Can464.IsCoveringArray N (q - 1) (q + 2) q A) (c : Fin (q + 2)) (α : Fin q) :
    Can464.IsCoveringArray (B2.cutRows A c α).card (q + 1 - 3) (q + 1) q (B2.cut A c α) ∧
      q ^ (q - 2) ≤ (B2.cutRows A c α).card ∧
      ((∀ β : Fin q, B2.symCount A c α ≤ B2.symCount A c β) →
        ((B2.cutRows A c α).card : ℤ) - (q : ℤ) ^ (q - 2)
          ≤ ((N : ℤ) - (q : ℤ) ^ (q - 1)) / (q : ℤ)) := by
  classical
  have hcut : Can464.IsCoveringArray (B2.cutRows A c α).card (q + 1 - 3) (q + 1) q
      (B2.cut A c α) := by
    intro T' hT' u
    let T : Finset (Fin (q + 2)) := insert c (T'.map ⟨c.succAbove, Fin.succAbove_right_injective⟩)
    have hcT : c ∉ T'.map ⟨c.succAbove, Fin.succAbove_right_injective⟩ := by
      simp [Fin.succAbove_ne]
    have hT : T.card = q - 1 := by
      rw [card_insert_of_notMem hcT, card_map, hT']; omega
    let u' : T → Fin q := fun x =>
      if h : ∃ y ∈ T', c.succAbove y = x.1 then u ⟨h.choose, h.choose_spec.1⟩ else α
    obtain ⟨i, hi⟩ := hA T hT u'
    have hic : A i c = α := by
      have := hi ⟨c, mem_insert_self _ _⟩
      have hn : ¬ ∃ y ∈ T', c.succAbove y = c := by
        rintro ⟨y, -, hy⟩; exact Fin.succAbove_ne c y hy
      rw [this]; simp only [u']; exact dite_eq_right hn
    obtain ⟨j, hj⟩ := B2.exists_cut_index A c α i hic
    refine ⟨j, fun y => ?_⟩
    rw [B2.cut_apply, hj]
    have hyT : c.succAbove y.1 ∈ T := mem_insert_of_mem (mem_map_of_mem _ y.2)
    rw [hi ⟨_, hyT⟩]
    simp only [u']
    have hex : ∃ y' ∈ T', c.succAbove y' = c.succAbove y.1 := ⟨y.1, y.2, rfl⟩
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    congr 1
    exact Subtype.ext (Fin.succAbove_right_injective hex.choose_spec.2)
  have hM : q ^ (q - 2) ≤ (B2.cutRows A c α).card := by
    obtain ⟨T, -, hT⟩ := (univ : Finset (Fin (q + 1))).exists_subset_card_eq (n := q + 1 - 3)
      (by simp only [card_univ, Fintype.card_fin]; omega)
    have := (B2.glied1 (B2.cut A c α) hcut T hT).2.2.2
    rwa [show q + 1 - 3 = q - 2 by omega] at this
  refine ⟨hcut, hM, fun hmin => ?_⟩
  have hsum : ∑ β : Fin q, B2.symCount A c β = N := by
    unfold B2.symCount
    rw [← card_eq_sum_card_fiberwise (f := fun i => A i c) (by intro i _; simp)]
    simp
  have hqM : q * (B2.cutRows A c α).card ≤ N := by
    refine le_of_le_of_eq ?_ hsum
    have : ∑ _β : Fin q, B2.symCount A c α ≤ ∑ β : Fin q, B2.symCount A c β :=
      Finset.sum_le_sum (fun β _ => hmin β)
    simpa [B2.symCount, B2.cutRows, mul_comm] using this
  have hq0 : 0 < q := by omega
  rw [Int.le_ediv_iff_mul_le (by exact_mod_cast hq0)]
  have hpow : (q : ℤ) ^ (q - 1) = (q : ℤ) ^ (q - 2) * q := by
    rw [← pow_succ]; congr 1; omega
  have : ((q * (B2.cutRows A c α).card : ℕ) : ℤ) ≤ N := by exact_mod_cast hqM
  push_cast at this
  rw [hpow]; nlinarith

/-! ### Glied 2: radius-2 accounting (adapted from `B2.glied10`, pairs `E` instead of positions) -/

/-- The `(q − 1)`-set of columns `T_E = R \ E = {c, c.succAbove E₁, c.succAbove E₂}ᶜ`. -/
def TE {q : ℕ} (c : Fin (q + 2)) (E : B2.Orient (q + 1)) : Finset (Fin (q + 2)) :=
  ((univ.erase c).erase (c.succAbove E.1.1)).erase (c.succAbove E.1.2)

theorem card_TE {q : ℕ} (c : Fin (q + 2)) (E : B2.Orient (q + 1)) : (TE c E).card = q - 1 := by
  unfold TE
  have h12 : c.succAbove E.1.1 ≠ c.succAbove E.1.2 :=
    fun h => (ne_of_lt E.2) (Fin.succAbove_right_injective h)
  rw [card_erase_of_mem (by simp [Fin.succAbove_ne, Ne.symm h12]),
    card_erase_of_mem (by simp [Fin.succAbove_ne]), card_erase_of_mem (mem_univ _)]
  simp

theorem agreeE_iff {N q : ℕ} (A : Fin N → Fin (q + 2) → Fin q) (c : Fin (q + 2))
    (E : B2.Orient (q + 1)) (i s : Fin N) :
    (∀ k, k ≠ E.1.1 → k ≠ E.1.2 → A i (c.succAbove k) = A s (c.succAbove k)) ↔
      (fun x : TE c E => A i x) = (fun x : TE c E => A s x) := by
  constructor
  · intro h; funext x
    have hx := x.2
    simp only [TE, mem_erase, mem_univ, and_true] at hx
    obtain ⟨k, hk⟩ := Fin.exists_succAbove_eq hx.2.2
    rw [← hk]
    apply h
    · rintro rfl; exact hx.2.1 hk.symm
    · rintro rfl; exact hx.1 hk.symm
  · intro h k hk1 hk2
    have hx : c.succAbove k ∈ TE c E := by
      simp only [TE, mem_erase, mem_univ, and_true]
      exact ⟨fun h' => hk2 (Fin.succAbove_right_injective h'),
        fun h' => hk1 (Fin.succAbove_right_injective h'), Fin.succAbove_ne c k⟩
    exact congrFun h ⟨_, hx⟩

/-- Counting lemma behind Glied 2: if every index of `X` has a partner outside `X` with the same
`T_E`-tuple, then `|X| ≤ N − q^(q−1)`. -/
theorem card_chargedE {N q : ℕ} (A : Fin N → Fin (q + 2) → Fin q)
    (hA : Can464.IsCoveringArray N (q - 1) (q + 2) q A) (c : Fin (q + 2)) (E : B2.Orient (q + 1))
    (X : Finset (Fin N))
    (hX : ∀ i ∈ X, ∃ i' ∉ X, (fun x : TE c E => A i' x) = (fun x : TE c E => A i x)) :
    X.card + q ^ (q - 1) ≤ N := by
  classical
  let f : Fin N → (TE c E → Fin q) := fun i x => A i x
  have himg : univ.image f = Xᶜ.image f := by
    apply le_antisymm
    · intro u hu
      obtain ⟨i, -, rfl⟩ := mem_image.1 hu
      by_cases hi : i ∈ X
      · obtain ⟨i', hi', he⟩ := hX i hi
        exact mem_image.2 ⟨i', by simpa using hi', he⟩
      · exact mem_image.2 ⟨i, by simpa using hi, rfl⟩
    · exact image_subset_image (subset_univ _)
  have hsurj : univ.image f = univ := by
    apply eq_univ_of_forall; intro u
    obtain ⟨i, hi⟩ := hA (TE c E) (card_TE c E) u
    exact mem_image.2 ⟨i, mem_univ _, funext hi⟩
  have h1 : (univ.image f).card = q ^ (q - 1) := by
    rw [hsurj, card_univ, Fintype.card_fun, Fintype.card_coe, card_TE, Fintype.card_fin]
  have h2 : (Xᶜ.image f).card ≤ N - X.card := by
    refine (card_image_le).trans ?_
    rw [card_compl, Fintype.card_fin]
  have hXN : X.card ≤ N := by simpa using card_le_univ X
  have h3 : (univ.image f).card = (Xᶜ.image f).card := by rw [himg]
  omega

/-- Words at distance `≤ 2` agree off some pair `E` of positions, and conversely. -/
theorem dist_le_two_iff {n q : ℕ} (hn : 2 ≤ n) (v w : Fin n → Fin q) :
    hammingDist v w ≤ 2 ↔ ∃ E : B2.Orient n, ∀ k, k ≠ E.1.1 → k ≠ E.1.2 → v k = w k := by
  classical
  constructor
  · intro h
    set D := univ.filter fun k => v k ≠ w k with hD
    have hDc : D.card ≤ 2 := h
    -- a pair `a < b` containing `D`
    have hex : ∃ a b : Fin n, a < b ∧ D ⊆ {a, b} := by
      rcases Nat.lt_or_ge D.card 2 with hlt | hge
      · rcases Nat.lt_or_ge D.card 1 with h0 | h1
        · have : D = ∅ := Finset.card_eq_zero.mp (by omega)
          refine ⟨⟨0, by omega⟩, ⟨1, by omega⟩, by simp [Fin.lt_def], by simp [this]⟩
        · obtain ⟨a, ha⟩ := Finset.card_eq_one.mp (by omega : D.card = 1)
          by_cases ha0 : a.1 = 0
          · refine ⟨a, ⟨1, by omega⟩, by simp [Fin.lt_def, ha0], by simp [ha]⟩
          · refine ⟨⟨0, by omega⟩, a, by simp [Fin.lt_def]; omega, by simp [ha]⟩
      · obtain ⟨a, b, hab, hDab⟩ := Finset.card_eq_two.mp (by omega : D.card = 2)
        rcases lt_or_gt_of_ne hab with h' | h'
        · exact ⟨a, b, h', by simp [hDab]⟩
        · exact ⟨b, a, h', by rw [hDab, Finset.pair_comm]⟩
    obtain ⟨a, b, hab, hsub⟩ := hex
    refine ⟨⟨(a, b), hab⟩, fun k hk1 hk2 => ?_⟩
    by_contra hne
    have : k ∈ D := by simp [hD, hne]
    have := hsub this
    simp only [mem_insert, mem_singleton] at this
    rcases this with h' | h'
    · exact hk1 h'
    · exact hk2 h'
  · rintro ⟨E, hE⟩
    unfold hammingDist
    calc (univ.filter fun k => v k ≠ w k).card ≤ ({E.1.1, E.1.2} : Finset (Fin n)).card := by
          apply card_le_card; intro k hk
          simp only [mem_filter, mem_univ, true_and] at hk
          simp only [mem_insert, mem_singleton]
          by_contra h; push Not at h; exact hk (hE k h.1 h.2)
      _ ≤ 2 := card_le_two

theorem mem_H2_cut {N q : ℕ} (A : Fin N → Fin (q + 2) → Fin q) (c : Fin (q + 2)) (α : Fin q)
    (w : Fin (q + 1) → Fin q) :
    (∀ j, 3 ≤ hammingDist w (B2.cut A c α j)) ↔
      ∀ s ∈ B2.cutRows A c α, 3 ≤ hammingDist w (fun k => A s (c.succAbove k)) := by
  constructor
  · intro h s hs
    obtain ⟨j, hj⟩ := B2.exists_cut_index A c α s ((B2.cutRows_iff A c α s).1 hs)
    have := h j; rw [show B2.cut A c α j = fun k => A s (c.succAbove k) by
      funext k; rw [B2.cut_apply, hj]] at this; exact this
  · intro h j
    exact h _ (orderEmbOfFin_mem (B2.cutRows A c α) rfl j)

/-- **Glied 2**, (I.4). For a `CA(N; q − 1, q + 2, q)`, `q ≥ 3`, any column `c` and any symbol
`α`: `N − M − H_2 ≤ C(n, 2) x` with `n = q + 1`, `M` the size of the cut and `H_2` its number of
radius-2 holes. Repeated rows are allowed. -/
theorem glied2 {N q : ℕ} (hq : 3 ≤ q) (A : Fin N → Fin (q + 2) → Fin q)
    (hA : Can464.IsCoveringArray N (q - 1) (q + 2) q A) (c : Fin (q + 2)) (α : Fin q) :
    (N : ℤ) - (B2.cutRows A c α).card - (H2 (B2.cut A c α)) ≤
      (((q + 1).choose 2 : ℕ) : ℤ) * ((N : ℤ) - (q : ℤ) ^ (q - 1)) := by
  classical
  set S := B2.cutRows A c α with hS
  let r : Fin N → Fin (q + 1) → Fin q := fun i k => A i (c.succAbove k)
  let E0 : B2.Orient (q + 1) := ⟨(⟨0, by omega⟩, ⟨1, by omega⟩), by simp [Fin.lt_def]⟩
  let H := univ.filter fun w : Fin (q + 1) → Fin q => ∀ j, 3 ≤ hammingDist w (B2.cut A c α j)
  have hHr : ∀ i, r i ∈ H ↔ ∀ s ∈ S, 3 ≤ hammingDist (r i) (r s) := by
    intro i
    simp only [H, mem_filter, mem_univ, true_and]
    exact mem_H2_cut A c α (r i)
  -- charged indices for each projection
  let X : B2.Orient (q + 1) → Finset (Fin N) := fun E => Sᶜ.filter fun i =>
    (∃ s ∈ S, ∀ k, k ≠ E.1.1 → k ≠ E.1.2 → r i k = r s k) ∨
      (E = E0 ∧ r i ∈ H ∧ ∃ i' ∈ Sᶜ, i' < i ∧ r i' = r i)
  let Y : Finset (Fin N) := Sᶜ.filter fun i => r i ∈ H ∧ ∀ i' ∈ Sᶜ, r i' = r i → i ≤ i'
  -- a radius-2 hole agrees with no cut row off any pair
  have hnoagree : ∀ i, r i ∈ H → ∀ E : B2.Orient (q + 1), ∀ s ∈ S,
      ¬ ∀ k, k ≠ E.1.1 → k ≠ E.1.2 → r i k = r s k := by
    intro i hi E s hs hag
    have := (hHr i).1 hi s hs
    have := (dist_le_two_iff (by omega) (r i) (r s)).2 ⟨E, hag⟩
    omega
  have hXcard : ∀ E, (X E).card + q ^ (q - 1) ≤ N := by
    intro E
    refine card_chargedE A hA c E (X E) (fun i hi => ?_)
    simp only [X, mem_filter, mem_compl] at hi
    obtain ⟨hiS, hcase⟩ := hi
    rcases hcase with ⟨s, hs, hag⟩ | ⟨hE, hH, i', hi'S, -, hr⟩
    · refine ⟨s, ?_, ((agreeE_iff A c E i s).1 hag).symm⟩
      simp only [X, mem_filter, mem_compl, not_and]; intro h; exact absurd hs h
    · have hne : (Sᶜ.filter fun i' => r i' = r i).Nonempty := ⟨i', by simp [hi'S, hr]⟩
      set i0 := (Sᶜ.filter fun i' => r i' = r i).min' hne
      have hi0 := min'_mem _ hne
      simp only [mem_filter, mem_compl] at hi0
      refine ⟨i0, ?_, (agreeE_iff A c E i0 i).1 (fun k _ _ => by
        have := congrFun hi0.2 k; exact this)⟩
      intro h
      rw [mem_filter] at h
      rcases h.2 with ⟨s, hs, hag⟩ | ⟨-, -, i'', hi''S, hlt, hr''⟩
      · exact hnoagree i0 (hi0.2 ▸ hH) E s hs hag
      · have : i0 ≤ i'' := min'_le _ _ (by
          simp only [mem_filter]; exact ⟨hi''S, hr''.trans hi0.2⟩)
        exact absurd hlt (not_lt.2 this)
  have hYcard : Y.card ≤ H.card := by
    refine card_le_card_of_injOn r (fun i hi => ?_) (fun i hi i' hi' he => ?_)
    · simp only [Y, coe_filter, Set.mem_ofPred_eq] at hi; exact hi.2.1
    · simp only [Y, coe_filter, Set.mem_ofPred_eq, mem_compl] at hi hi'
      exact le_antisymm (hi.2.2 i' (by simpa using hi'.1) he.symm)
        (hi'.2.2 i (by simpa using hi.1) he)
  have hcover : Sᶜ ⊆ (univ.biUnion X) ∪ Y := by
    intro i hi
    have hiS : i ∉ S := by simpa using hi
    by_cases hag : ∃ E : B2.Orient (q + 1), ∃ s ∈ S, ∀ k, k ≠ E.1.1 → k ≠ E.1.2 → r i k = r s k
    · obtain ⟨E, hE⟩ := hag
      exact mem_union_left _ (mem_biUnion.2 ⟨E, mem_univ _,
        mem_filter.2 ⟨mem_compl.2 hiS, Or.inl hE⟩⟩)
    · push Not at hag
      have hH : r i ∈ H := by
        rw [hHr]; intro s hs
        by_contra hle; push Not at hle
        obtain ⟨E, hE⟩ := (dist_le_two_iff (by omega) (r i) (r s)).1 (by omega)
        obtain ⟨k, hk1, hk2, hne⟩ := hag E s hs
        exact hne (hE k hk1 hk2)
      by_cases hmin : ∃ i' ∈ Sᶜ, i' < i ∧ r i' = r i
      · exact mem_union_left _ (mem_biUnion.2 ⟨E0, mem_univ _,
          mem_filter.2 ⟨mem_compl.2 hiS, Or.inr ⟨rfl, hH, hmin⟩⟩⟩)
      · push Not at hmin
        refine mem_union_right _ ?_
        simp only [Y, mem_filter, mem_compl]
        exact ⟨hiS, hH, fun i' hi' he => not_lt.1 (fun h => hmin i' (mem_compl.2 hi') h he)⟩
  have hc := card_le_card hcover
  have hc1 := card_union_le (univ.biUnion X) Y
  have hc2 := card_biUnion_le (s := (univ : Finset (B2.Orient (q + 1)))) (t := X)
  have hsum : ∑ E, (X E).card ≤ (q + 1).choose 2 * (N - q ^ (q - 1)) := by
    have : ∀ E ∈ (univ : Finset (B2.Orient (q + 1))), (X E).card ≤ N - q ^ (q - 1) := by
      intro E _; have := hXcard E; omega
    have := Finset.sum_le_sum this
    simpa [mul_comm, B2.card_orient] using this
  have hSc : Sᶜ.card = N - S.card := by rw [card_compl, Fintype.card_fin]
  have hSN : S.card ≤ N := by simpa using card_le_univ S
  have hqN : q ^ (q - 1) ≤ N := by have := hXcard E0; omega
  have hH2 : H2 (B2.cut A c α) = H.card := rfl
  rw [hH2]
  have : (N - S.card : ℕ) ≤ (q + 1).choose 2 * (N - q ^ (q - 1)) + H.card := by omega
  have h' : ((N - S.card : ℕ) : ℤ) ≤ (((q + 1).choose 2 * (N - q ^ (q - 1)) + H.card : ℕ) : ℤ) := by
    exact_mod_cast this
  push_cast [hSN, hqN] at h'
  linarith

/-! ### Glied 9: final inequality, and the monotonicity of `L` -/

/-- `G(y) = q (3q − 4) y² − (2q − 1) y`, so that `L(x) = (C(n, 2) − 1) x + G(⌊x/q⌋)` and
`F(e) + e = G(e)`. -/
def Gb3 (q : ℕ) (y : ℤ) : ℤ :=
  (q : ℤ) * (3 * (q : ℤ) - 4) * y ^ 2 - (2 * (q : ℤ) - 1) * y

theorem lhsB3_eq (q : ℕ) (x : ℤ) :
    lhsB3 q x = ((((q + 1).choose 2 : ℕ) : ℤ) - 1) * x + Gb3 q (x / (q : ℤ)) := by
  unfold lhsB3 Gb3; ring

theorem Fb3_add (q : ℕ) (e : ℤ) : Fb3 q e + e = Gb3 q e := by
  unfold Fb3 Gb3; ring

/-- `G(y + 1) − G(y) = q (3q − 4)(2y + 1) − (2q − 1) > 0` for `q ≥ 3`, `y ≥ 0`. -/
theorem Gb3_step (q : ℕ) (hq : 3 ≤ q) (y : ℤ) (hy : 0 ≤ y) : Gb3 q y < Gb3 q (y + 1) := by
  have hq' : (3 : ℤ) ≤ q := by exact_mod_cast hq
  have : Gb3 q (y + 1) - Gb3 q y
      = (q : ℤ) * (3 * (q : ℤ) - 4) * (2 * y + 1) - (2 * (q : ℤ) - 1) := by
    unfold Gb3; ring
  have h1 : (q : ℤ) * (3 * (q : ℤ) - 4) * (2 * y + 1) ≥ (q : ℤ) * (3 * (q : ℤ) - 4) := by
    have : 0 ≤ (q : ℤ) * (3 * (q : ℤ) - 4) := by nlinarith
    nlinarith
  nlinarith

theorem Gb3_mono (q : ℕ) (hq : 3 ≤ q) (y y' : ℤ) (h0 : 0 ≤ y') (hle : y' ≤ y) :
    Gb3 q y' ≤ Gb3 q y :=
  B2.mono_of_step (fun z hz => (Gb3_step q hq z hz).le) y y' h0 hle

/-- **Glied 9.** From (I.4) of Glied 2, the hole bound `H_2 ≤ F(e)` of Glied 8 and
`0 ≤ e ≤ ⌊x/q⌋` of Glied 1 follows (B3): `q^(q−2)(q − 1) ≤ L(x)`. All numbers are integers:
`N = q^(q−1) + x`, `M = q^(q−2) + e`, `H = H_2`. -/
theorem glied9 (q : ℕ) (hq : 3 ≤ q) (N M H x e : ℤ)
    (hN : N = (q : ℤ) ^ (q - 1) + x) (hMe : M = (q : ℤ) ^ (q - 2) + e)
    (h2 : N - M - H ≤ (((q + 1).choose 2 : ℕ) : ℤ) * x) (h8 : H ≤ Fb3 q e)
    (he0 : 0 ≤ e) (hey : e ≤ x / (q : ℤ)) :
    rhsB3 q ≤ lhsB3 q x := by
  have hp : (q : ℤ) ^ (q - 1) = (q : ℤ) ^ (q - 2) * q := by
    rw [← pow_succ]; congr 1; omega
  -- (I.15)
  have h15 : (q : ℤ) ^ (q - 2) * ((q : ℤ) - 1) ≤
      ((((q + 1).choose 2 : ℕ) : ℤ) - 1) * x + (Fb3 q e + e) := by
    rw [hN, hMe, hp] at h2; nlinarith
  rw [Fb3_add] at h15
  have hG := Gb3_mono q hq (x / (q : ℤ)) e he0 hey
  rw [lhsB3_eq]; unfold rhsB3
  linarith

/-- For every `q ≥ 3`, `L` is strictly increasing on the integers `x ≥ 0`. -/
theorem lhsB3_strictMonoOn (q : ℕ) (hq : 3 ≤ q) : StrictMonoOn (lhsB3 q) (Set.Ici 0) := by
  have hq' : (3 : ℤ) ≤ q := by exact_mod_cast hq
  have hC : (1 : ℤ) ≤ (((q + 1).choose 2 : ℕ) : ℤ) - 1 := by
    have := choose_two_mul (q + 1); push_cast at this; nlinarith
  -- `L(x + 1) ≥ L(x) + 1`
  have hstep : ∀ x : ℤ, 0 ≤ x → lhsB3 q x + 1 ≤ lhsB3 q (x + 1) := by
    intro x hx
    rw [lhsB3_eq, lhsB3_eq]
    rcases B2.ediv_succ q (by omega) x with h | h
    · rw [h]; nlinarith
    · rw [h]
      have := Gb3_step q hq (x / (q : ℤ)) (Int.ediv_nonneg hx (by positivity))
      nlinarith
  -- `x ↦ L(x) − x` is monotone from `0` on
  have hmono : ∀ a b : ℤ, 0 ≤ a → a ≤ b → lhsB3 q a - a ≤ lhsB3 q b - b :=
    fun a b ha hab => B2.mono_of_step (f := fun x => lhsB3 q x - x)
      (fun x hx => by
        have := hstep x hx
        show lhsB3 q x - x ≤ lhsB3 q (x + 1) - (x + 1)
        linarith) b a ha hab
  intro a ha b hb hab
  simp only [Set.mem_Ici] at ha hb
  have := hmono a b ha hab.le
  linarith

/-- **Satz B3, monotonicity** (`B3StrictMono` of `B3Challenge.lean`). -/
theorem b3StrictMono : B3StrictMono :=
  fun q hq _ => lhsB3_strictMonoOn q hq

/-! ### Glied 10: the three cells, from (B3) -/

theorem lhsB3_mono (q : ℕ) (hq : 3 ≤ q) (x x' : ℤ) (h0 : 0 ≤ x') (hle : x' ≤ x) :
    lhsB3 q x' ≤ lhsB3 q x :=
  (lhsB3_strictMonoOn q hq).monotoneOn h0 (show (0 : ℤ) ≤ x from le_trans h0 hle) hle

theorem lhsB3_3_1 : lhsB3 3 1 = 5 := by decide
theorem lhsB3_5_14 : lhsB3 5 14 = 398 := by decide
theorem lhsB3_7_202 : lhsB3 7 202 = 98386 := by decide
theorem rhsB3_3 : rhsB3 3 = 6 := by decide
theorem rhsB3_5 : rhsB3 5 = 500 := by decide
theorem rhsB3_7 : rhsB3 7 = 100842 := by decide


/-- **Glied 10**, `(2, 5, 3)`: (B3) gives `CAN(2, 5, 3) ≥ 11` (`L(1) = 5 < 6`). -/
theorem cell253_of_bound (h : B3Bound) : B3Cell253 := by
  intro N A hA
  obtain ⟨hN, hL⟩ := h 3 N (le_refl 3) (by decide) A hA
  norm_num at hN
  rw [rhsB3_3] at hL
  by_contra hlt
  have hx : (N : ℤ) - (3 : ℤ) ^ (3 - 1) ≤ 1 := by norm_num; omega
  have hx0 : (0 : ℤ) ≤ (N : ℤ) - (3 : ℤ) ^ (3 - 1) := by norm_num; omega
  have := lhsB3_mono 3 (le_refl 3) 1 _ hx0 hx
  rw [lhsB3_3_1] at this
  push_cast at hL this
  linarith

/-- **Glied 10**, `(4, 7, 5)`: (B3) gives `CAN(4, 7, 5) ≥ 640` (`L(14) = 398 < 500`). -/
theorem cell475_of_bound (h : B3Bound) : B3Cell475 := by
  intro N A hA
  obtain ⟨hN, hL⟩ := h 5 N (by norm_num) (by decide) A hA
  norm_num at hN
  rw [rhsB3_5] at hL
  by_contra hlt
  have hx : (N : ℤ) - (5 : ℤ) ^ (5 - 1) ≤ 14 := by norm_num; omega
  have hx0 : (0 : ℤ) ≤ (N : ℤ) - (5 : ℤ) ^ (5 - 1) := by norm_num; omega
  have := lhsB3_mono 5 (by norm_num) 14 _ hx0 hx
  rw [lhsB3_5_14] at this
  push_cast at hL this
  linarith

/-- **Glied 10**, `(6, 9, 7)`: (B3) gives `CAN(6, 9, 7) ≥ 117852` (`L(202) = 98386 < 100842`). -/
theorem cell697_of_bound (h : B3Bound) : B3Cell697 := by
  intro N A hA
  obtain ⟨hN, hL⟩ := h 7 N (by norm_num) (by decide) A hA
  norm_num at hN
  rw [rhsB3_7] at hL
  by_contra hlt
  have hx : (N : ℤ) - (7 : ℤ) ^ (7 - 1) ≤ 202 := by norm_num; omega
  have hx0 : (0 : ℤ) ≤ (N : ℤ) - (7 : ℤ) ^ (7 - 1) := by norm_num; omega
  have := lhsB3_mono 7 (by norm_num) 202 _ hx0 hx
  rw [lhsB3_7_202] at this
  push_cast at hL this
  linarith

/-! ### Satz B3: assembly of Glieder 1, 2, 8 and 9, and the three cells -/

/-- **Satz B3, inequality (B3)** (`B3Bound` of `B3Challenge.lean`). Column `0` and a symbol of
least frequency in it are used for the cut. -/
theorem b3Bound : B3Bound := by
  classical
  intro q N hq hodd A hA
  have hA' : Can464.IsCoveringArray N (q - 1) (q + 2) q A := hA
  obtain ⟨α, -, hα⟩ := Finset.exists_min_image (univ : Finset (Fin q))
    (fun β => B2.symCount A 0 β) ⟨⟨0, by omega⟩, mem_univ _⟩
  obtain ⟨hcut, hM, hey⟩ := glied1 hq A hA' 0 α
  have hey' := hey (fun β => hα β (mem_univ _))
  obtain ⟨e, he⟩ : ∃ e, (B2.cutRows A 0 α).card = q ^ (q - 2) + e :=
    ⟨(B2.cutRows A 0 α).card - q ^ (q - 2), by omega⟩
  have h8 := glied8 hq hodd (B2.cut A 0 α) hcut e he
  have h2 := glied2 hq A hA' 0 α
  obtain ⟨T, -, hT⟩ := (univ : Finset (Fin (q + 2))).exists_subset_card_eq (n := q - 1)
    (by simp only [card_univ, Fintype.card_fin]; omega)
  have hN := (B2.glied1 A hA' T hT).2.2.2
  refine ⟨hN, ?_⟩
  rw [he] at hey'
  push_cast at hey'
  exact glied9 q hq N (B2.cutRows A 0 α).card (H2 (B2.cut A 0 α)) ((N : ℤ) - (q : ℤ) ^ (q - 1)) e
    (by ring) (by rw [he]; push_cast; ring) h2 h8 (by positivity) (by linarith)

/-- **Glied 10**, `CAN(2, 5, 3) ≥ 11` (`B3Cell253`). -/
theorem b3Cell253 : B3Cell253 := cell253_of_bound b3Bound

/-- **Glied 10**, `CAN(4, 7, 5) ≥ 640` (`B3Cell475`). -/
theorem b3Cell475 : B3Cell475 := cell475_of_bound b3Bound

/-- **Glied 10**, `CAN(6, 9, 7) ≥ 117852` (`B3Cell697`). -/
theorem b3Cell697 : B3Cell697 := cell697_of_bound b3Bound

end Can464.B3
