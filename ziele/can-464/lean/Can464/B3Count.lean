/-
Counting words by their distances to two given words (round 16, for Glied 4 of B3).

For words `u, v : Fin n → Fin q` let `cnt u v a b` be the number of words `w` with
`d(w, u) = a` and `d(w, v) = b`. It depends only on the number `s` of columns where `u` and `v`
agree and the number `d = d(u, v)` of columns where they differ: `cnt u v a b = fS q s d a b`,
where `fS` is given by a recursion over the columns (`cnt_eq`). Glied 4 reads its table off
`fS` (`B3Chain.lean`).
-/
module

public import Mathlib

@[expose] public section

namespace Can464.B3

open Finset

/-- Shift in the first distance: `pa h (a + 1) b = h a b`, `pa h 0 b = 0`. -/
def pa (h : ℕ → ℕ → ℕ) (a b : ℕ) : ℕ :=
  match a with
  | 0 => 0
  | a + 1 => h a b

/-- Shift in the second distance. -/
def pb (h : ℕ → ℕ → ℕ) (a b : ℕ) : ℕ :=
  match b with
  | 0 => 0
  | b + 1 => h a b

/-- Shift in both distances. -/
def pab (h : ℕ → ℕ → ℕ) (a b : ℕ) : ℕ :=
  match a, b with
  | a + 1, b + 1 => h a b
  | _, _ => 0

/-- Count for `s` agreeing columns only: a column where `u` and `v` agree adds `0` to both
distances (`w` equal there) or `1` to both (`q − 1` other symbols). -/
def gS (q : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0 => fun a b => if a = 0 ∧ b = 0 then 1 else 0
  | s + 1 => fun a b => gS q s a b + (q - 1) * pab (gS q s) a b

/-- Count for `s` agreeing and `d` differing columns: a differing column adds `(0, 1)`
(`w = u` there), `(1, 0)` (`w = v` there) or `(1, 1)` (`q − 2` other symbols). -/
def fS (q s : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0 => gS q s
  | d + 1 => fun a b => pa (fS q s d) a b + pb (fS q s d) a b + (q - 2) * pab (fS q s d) a b

/-- Adding an agreeing column also works after the differing ones. -/
theorem fS_succ_left (q s d : ℕ) (a b : ℕ) :
    fS q (s + 1) d a b = fS q s d a b + (q - 1) * pab (fS q s d) a b := by
  induction d generalizing a b with
  | zero => rfl
  | succ d ih =>
    simp only [fS]
    rcases a with _ | _ | a <;> rcases b with _ | _ | b <;>
      simp [pa, pb, pab, ih] <;> ring

/-- The number of words at distance `a` from `u` and `b` from `v`. -/
def cnt {n q : ℕ} (u v : Fin n → Fin q) (a b : ℕ) : ℕ :=
  (univ.filter fun w => hammingDist w u = a ∧ hammingDist w v = b).card

theorem hammingDist_cons {n q : ℕ} (x : Fin q) (w : Fin n → Fin q) (u : Fin (n + 1) → Fin q) :
    hammingDist (Fin.cons x w : Fin (n + 1) → Fin q) u
      = (if x = u 0 then 0 else 1) + hammingDist w (Fin.tail u) := by
  simp only [hammingDist, Finset.card_filter]
  rw [Fin.sum_univ_succ]
  simp only [Fin.cons_zero, Fin.cons_succ, Fin.tail, ite_not]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  by_cases h : w i = u i.succ <;> simp [h]

theorem hammingDist_cons_cons {n q : ℕ} (x y : Fin q) (w v : Fin n → Fin q) :
    hammingDist (Fin.cons x w : Fin (n + 1) → Fin q) (Fin.cons y v)
      = (if x = y then 0 else 1) + hammingDist w v := by
  rw [hammingDist_cons]; rfl

/-- The count with the first column split off, for shifts `c₁, c₂ ∈ {0, 1}`. -/
def shift (c₁ c₂ : Bool) (h : ℕ → ℕ → ℕ) : ℕ → ℕ → ℕ :=
  match c₁, c₂ with
  | false, false => h
  | true, false => pa h
  | false, true => pb h
  | true, true => pab h

theorem card_shift {n q : ℕ} (u v : Fin n → Fin q) (c₁ c₂ : Bool) (a b : ℕ) :
    (univ.filter fun w : Fin n → Fin q =>
        (if c₁ then 1 else 0) + hammingDist w u = a ∧
          (if c₂ then 1 else 0) + hammingDist w v = b).card
      = shift c₁ c₂ (cnt u v) a b := by
  cases c₁ <;> cases c₂ <;> rcases a with _ | a <;> rcases b with _ | b <;>
    simp [shift, pa, pb, pab, cnt, Nat.add_comm 1]

/-- **Counting by the recursion.** `cnt u v a b = fS q (n − d(u, v)) d(u, v) a b`. -/
theorem cnt_eq {q : ℕ} : ∀ {n : ℕ} (u v : Fin n → Fin q) (a b : ℕ),
    cnt u v a b = fS q (n - hammingDist u v) (hammingDist u v) a b := by
  intro n
  induction n with
  | zero =>
    intro u v a b
    have huv : hammingDist u v = 0 := by simp [hammingDist]
    rw [huv, Nat.sub_zero]
    simp only [fS, gS, cnt]
    have : ∀ w : Fin 0 → Fin q, hammingDist w u = 0 ∧ hammingDist w v = 0 := by
      intro w; simp [hammingDist]
    by_cases h : a = 0 ∧ b = 0
    · obtain ⟨rfl, rfl⟩ := h
      simp [this]
    · rw [if_neg h, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      intro w _ hw
      exact h ⟨(this w).1 ▸ hw.1 |>.symm, (this w).2 ▸ hw.2 |>.symm⟩
  | succ n ih =>
    intro u v a b
    -- split off the first column
    have hsplit : cnt u v a b = ∑ x : Fin q,
        (univ.filter fun w : Fin n → Fin q =>
          (if x = u 0 then 0 else 1) + hammingDist w (Fin.tail u) = a ∧
            (if x = v 0 then 0 else 1) + hammingDist w (Fin.tail v) = b).card := by
      unfold cnt
      rw [Finset.card_filter]
      rw [← Fintype.sum_equiv (Fin.consEquiv fun _ => Fin q) _ _ (fun _ => rfl)]
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl (fun x _ => ?_)
      rw [Finset.card_filter]
      refine Finset.sum_congr rfl (fun w _ => ?_)
      simp only [Fin.consEquiv, Equiv.coe_fn_mk, hammingDist_cons]
    have hx : ∀ x : Fin q,
        (univ.filter fun w : Fin n → Fin q =>
          (if x = u 0 then 0 else 1) + hammingDist w (Fin.tail u) = a ∧
            (if x = v 0 then 0 else 1) + hammingDist w (Fin.tail v) = b).card
        = shift (decide (x ≠ u 0)) (decide (x ≠ v 0)) (cnt (Fin.tail u) (Fin.tail v)) a b := by
      intro x
      rw [← card_shift]
      congr 1; ext w
      by_cases h1 : x = u 0 <;> by_cases h2 : x = v 0 <;> simp [h1, h2]
    rw [hsplit]
    simp_rw [hx]
    -- the distance of `u` and `v`
    have hd : hammingDist u v
        = (if u 0 = v 0 then 0 else 1) + hammingDist (Fin.tail u) (Fin.tail v) := by
      conv_lhs => rw [← Fin.cons_self_tail u]
      exact hammingDist_cons _ _ _
    have hle := hammingDist_le_card_fintype (x := Fin.tail u) (y := Fin.tail v)
    simp only [Fintype.card_fin] at hle
    have ih' : cnt (Fin.tail u) (Fin.tail v) = fS q (n - hammingDist (Fin.tail u) (Fin.tail v))
        (hammingDist (Fin.tail u) (Fin.tail v)) := by
      funext a b; exact ih _ _ a b
    rw [ih']
    set F := fS q (n - hammingDist (Fin.tail u) (Fin.tail v)) (hammingDist (Fin.tail u) (Fin.tail v))
      with hF
    by_cases huv : u 0 = v 0
    · -- agreeing first column
      rw [hd, if_pos huv, zero_add, show n + 1 - hammingDist (Fin.tail u) (Fin.tail v)
        = (n - hammingDist (Fin.tail u) (Fin.tail v)) + 1 by omega, fS_succ_left]
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (u 0))]
      have hrest : ∀ x ∈ (univ : Finset (Fin q)).erase (u 0),
          shift (decide (x ≠ u 0)) (decide (x ≠ v 0)) F a b = pab F a b := by
        intro x hx
        have h1 : x ≠ u 0 := Finset.ne_of_mem_erase hx
        have h2 : x ≠ v 0 := huv ▸ h1
        simp [shift, h1, h2]
      rw [Finset.sum_congr rfl hrest, Finset.sum_const, Finset.card_erase_of_mem (mem_univ _),
        card_univ, Fintype.card_fin, smul_eq_mul]
      simp [shift, ← huv]
      rfl
    · -- differing first column
      rw [hd, if_neg huv, show 1 + hammingDist (Fin.tail u) (Fin.tail v)
        = hammingDist (Fin.tail u) (Fin.tail v) + 1 by omega,
        show n + 1 - (hammingDist (Fin.tail u) (Fin.tail v) + 1)
        = n - hammingDist (Fin.tail u) (Fin.tail v) by omega]
      simp only [fS]
      rw [← hF]
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (u 0))]
      have hv : v 0 ∈ (univ : Finset (Fin q)).erase (u 0) :=
        Finset.mem_erase.mpr ⟨Ne.symm huv, mem_univ _⟩
      rw [← Finset.add_sum_erase _ _ hv]
      have hrest : ∀ x ∈ ((univ : Finset (Fin q)).erase (u 0)).erase (v 0),
          shift (decide (x ≠ u 0)) (decide (x ≠ v 0)) F a b = pab F a b := by
        intro x hx
        have h2 : x ≠ v 0 := Finset.ne_of_mem_erase hx
        have h1 : x ≠ u 0 := Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hx)
        simp [shift, h1, h2]
      rw [Finset.sum_congr rfl hrest, Finset.sum_const, Finset.card_erase_of_mem hv,
        Finset.card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin, smul_eq_mul]
      have hne : v 0 ≠ u 0 := Ne.symm huv
      simp [shift, huv, hne]
      rw [Nat.sub_sub]
      ring

/-- Closed form for agreeing columns: `gS q s a b = [a = b] C(s, a) (q − 1)^a`. -/
theorem gS_eq (q s a b : ℕ) :
    gS q s a b = if a = b then s.choose a * (q - 1) ^ a else 0 := by
  induction s generalizing a b with
  | zero =>
    simp only [gS]
    rcases a with _ | a <;> rcases b with _ | b <;> simp
  | succ s ih =>
    simp only [gS]
    rcases a with _ | a <;> rcases b with _ | b <;> simp [pab, ih, Nat.choose_succ_succ]
    split_ifs <;> ring

/-! Values used by Glied 4 (`s` agreeing columns, `d` differing columns). -/

theorem fS_0_22 (q s : ℕ) : fS q s 0 2 2 = s.choose 2 * (q - 1) ^ 2 := by
  simp [fS, gS_eq]

theorem fS_1_02 (q s : ℕ) : fS q s 1 0 2 + fS q s 1 1 2 = s * (q - 1) := by
  simp [fS, pa, pb, pab, gS_eq]

theorem fS_1_22 (q s : ℕ) : fS q s 1 2 2 = s * (q - 1) * (q - 2) := by
  simp [fS, pa, pb, pab, gS_eq]; ring

theorem fS_2_02 (q s : ℕ) : fS q s 2 0 2 + fS q s 2 1 2 = 1 + 2 * (q - 2) := by
  simp [fS, pa, pb, pab, gS_eq]; ring

theorem fS_2_22 (q s : ℕ) : fS q s 2 2 2 = 2 * (s * (q - 1)) + (q - 2) ^ 2 := by
  simp [fS, pa, pb, pab, gS_eq]; ring

theorem fS_3_02 (q s : ℕ) : fS q s 3 0 2 + fS q s 3 1 2 = 3 := by
  simp [fS, pa, pb, pab, gS_eq]

theorem fS_3_22 (q s : ℕ) : fS q s 3 2 2 = 6 * (q - 2) := by
  simp [fS, pa, pb, pab, gS_eq]; ring

theorem fS_4_02 (q s : ℕ) : fS q s 4 0 2 + fS q s 4 1 2 = 0 := by
  simp [fS, pa, pb, pab]

theorem fS_4_22 (q s : ℕ) : fS q s 4 2 2 = 6 := by
  simp [fS, pa, pb, pab, gS_eq]

end Can464.B3
