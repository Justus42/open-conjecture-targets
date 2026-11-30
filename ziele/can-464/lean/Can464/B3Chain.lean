/-
Lean chain for claim B3 (round 16, Lean pre-test for B3).

Source: `ziele/can-464/behauptungen/b3-radius2-q-ungerade.md`. Order of work after the decision
of Justus (30.11.2026): first Glied 7 (hole bound `H_2 ≤ F(e)`) with what it needs, Glied 3
included; the other Glieder afterwards.

Each Glied is stated in the form of the prose chain. Where the prose has fractions, the Lean
statement is the same inequality multiplied by the (positive) denominator; this is said at each
statement. All inequalities are over `ℤ`.

Only proved statements stand in this file (no `sorry`); Glieder that are not yet proved are
listed in the report `versuche/r16-02-lean-b3-vortest.md`, not stated here.
-/
module

public import Can464.B3Challenge
public import Can464.Challenge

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

end Can464.B3
