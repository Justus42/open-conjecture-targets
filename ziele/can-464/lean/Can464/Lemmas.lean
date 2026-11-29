/-
Auxiliary lemmas for the target `can-464` (round 5 of stage 3).

These are the formula-independent links of the prose chain B1
(`ziele/can-464/behauptungen/b1-zaehlschranke-t-t2-q.md`, version 2):

* Glied 1 (ball size): `card_ball1`.
* Glied 2 (Bonferroni, second order): `bonferroni`, `bonferroni_int`, `card_biUnion_le_card`.
* Glied 4 (intersection sizes of two balls): `card_ball1_inter_of_dist_eq_zero`,
  `card_ball1_inter_of_dist_eq_one`, `card_ball1_inter_of_dist_eq_two`,
  `card_ball1_inter_of_three_le_dist`.
* Glied 5 (agreements of two rows): `card_agreeSets`, and for `k = t + 2` the four cases
  `card_agreeSets_of_dist_eq_zero` ... `card_agreeSets_of_three_le_dist`.
* Glied 9 (double counting): `double_count`.

The conclusion of B1 (Glieder 10 to 16) is not formalised here, and `Challenge.lean` is not used.
Words of length `k` over `Fin q` are functions `Fin k → Fin q`; repeated rows are allowed
everywhere (rows are indexed by `Fin N`, and all counts run over indices).
-/
module

public import Mathlib

@[expose] public section

namespace Can464.Lemmas

open Finset

/-! ### Basic definitions -/

/-- The Hamming ball of radius `1` around the word `r` (B1, 0.3). -/
def ball1 {k q : ℕ} (r : Fin k → Fin q) : Finset (Fin k → Fin q) :=
  univ.filter fun w => hammingDist w r ≤ 1

/-- Unordered pairs of distinct indices `{i, j}`, written as ordered pairs with `i < j`. -/
def pairs (N : ℕ) : Finset (Fin N × Fin N) :=
  univ.filter fun p => p.1 < p.2

/-- The `t`-sets of columns on which the words `r` and `s` agree (B1, 0.4: `a_ij` is its size). -/
def agreeSets {k q : ℕ} (t : ℕ) (r s : Fin k → Fin q) : Finset (Finset (Fin k)) :=
  univ.filter fun T => T.card = t ∧ ∀ c ∈ T, r c = s c

/-- `m_{T,u}` of B1, Glied 9: the number of row indices `i` with `r_i|T = u`. -/
def mult {N k q : ℕ} (A : Fin N → Fin k → Fin q) (T : Finset (Fin k)) (u : T → Fin q) : ℕ :=
  (univ.filter fun i => ∀ c : T, A i c = u c).card

/-! ### Pairs inside a set -/

/-- The number of pairs `i < j` with both indices in `S` is `C(|S|, 2)`. -/
theorem card_pairs_filter {N : ℕ} (S : Finset (Fin N)) :
    ((pairs N).filter fun p => p.1 ∈ S ∧ p.2 ∈ S).card = S.card.choose 2 := by
  set L := (pairs N).filter fun p => p.1 ∈ S ∧ p.2 ∈ S with hL
  have hL' : L = S.offDiag.filter fun p => p.1 < p.2 := by
    ext p
    simp only [hL, pairs, mem_filter, mem_univ, true_and, mem_offDiag]
    constructor
    · rintro ⟨h, h1, h2⟩; exact ⟨⟨h1, h2, h.ne⟩, h⟩
    · rintro ⟨⟨h1, h2, -⟩, h⟩; exact ⟨h, h1, h2⟩
  have hswap : (S.offDiag.filter fun p => ¬ p.1 < p.2).card =
      (S.offDiag.filter fun p => p.1 < p.2).card := by
    refine card_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_
    · intro p hp
      simp only [coe_filter, Set.mem_ofPred_eq, mem_offDiag] at hp ⊢
      obtain ⟨⟨h1, h2, hne⟩, hlt⟩ := hp
      exact ⟨⟨h2, h1, Ne.symm hne⟩, lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne)⟩
    · intro p hp
      simp only [coe_filter, Set.mem_ofPred_eq, mem_offDiag] at hp ⊢
      obtain ⟨⟨h1, h2, hne⟩, hlt⟩ := hp
      exact ⟨⟨h2, h1, Ne.symm hne⟩, not_lt.mpr hlt.le⟩
    · intro p _; simp
    · intro p _; simp
  have hsum := card_filter_add_card_filter_not
    (s := S.offDiag) (p := fun p : Fin N × Fin N => p.1 < p.2)
  rw [hswap, offDiag_card] at hsum
  rw [hL', Nat.choose_two_right]
  have h2 : S.card * S.card - S.card = S.card * (S.card - 1) := by
    rw [Nat.mul_sub_one]
  omega

/-! ### Glied 1: the ball has `b = 1 + k (q - 1)` elements -/

/-- Two words that agree outside the column `p` have Hamming distance at most `1`. -/
theorem hammingDist_le_one_of_eq_off {k q : ℕ} {w v : Fin k → Fin q} (p : Fin k)
    (h : ∀ i, i ≠ p → w i = v i) : hammingDist w v ≤ 1 := by
  unfold hammingDist
  calc (univ.filter fun i => w i ≠ v i).card ≤ ({p} : Finset (Fin k)).card := by
        apply card_le_card
        intro i hi
        simp only [mem_filter, mem_univ, true_and] at hi
        simp only [mem_singleton]
        by_contra hip
        exact hi (h i hip)
    _ = 1 := card_singleton p

/-- If `w` is within distance `1` of `r` and differs from `r` at column `i`, then `w` agrees
with `r` at every other column. -/
theorem eq_of_hammingDist_le_one {k q : ℕ} {w r : Fin k → Fin q} (h : hammingDist w r ≤ 1)
    {i : Fin k} (hi : w i ≠ r i) {j : Fin k} (hji : j ≠ i) : w j = r j := by
  by_contra hj
  have hsub : ({i, j} : Finset (Fin k)) ⊆ univ.filter fun c => w c ≠ r c := by
    intro c hc
    simp only [mem_insert, mem_singleton] at hc
    simp only [mem_filter, mem_univ, true_and]
    rcases hc with rfl | rfl
    · exact hi
    · exact hj
  have h2 := card_le_card hsub
  rw [card_pair (Ne.symm hji)] at h2
  unfold hammingDist at h
  omega

/-- The words at distance exactly `1` from `r` are the words `update r p a` with `a ≠ r p`. -/
theorem sphere1_eq_image {k q : ℕ} (r : Fin k → Fin q) :
    (univ.filter fun w : Fin k → Fin q => hammingDist w r = 1) =
      (univ.sigma fun p : Fin k => univ.erase (r p)).image
        (fun x => Function.update r x.1 x.2) := by
  ext w
  simp only [mem_filter, mem_univ, true_and, mem_image, mem_sigma, mem_erase, ne_eq]
  constructor
  · intro hw
    unfold hammingDist at hw
    obtain ⟨p, hp⟩ := card_eq_one.mp hw
    have hpw : w p ≠ r p := by
      have : p ∈ univ.filter fun i => w i ≠ r i := by rw [hp]; exact mem_singleton_self p
      simpa using this
    refine ⟨⟨p, w p⟩, ⟨hpw, trivial⟩, ?_⟩
    funext i
    by_cases hip : i = p
    · subst hip; simp
    · rw [Function.update_of_ne hip]
      by_contra hne
      have : i ∈ univ.filter fun i => w i ≠ r i := by simpa using Ne.symm hne
      rw [hp, mem_singleton] at this
      exact hip this
  · rintro ⟨⟨p, a⟩, ⟨ha, -⟩, rfl⟩
    unfold hammingDist
    rw [card_eq_one]
    refine ⟨p, ?_⟩
    ext i
    simp only [mem_filter, mem_univ, true_and, mem_singleton]
    constructor
    · intro h
      by_contra hip
      exact h (Function.update_of_ne hip _ _)
    · rintro rfl
      simpa using ha

/-- **Glied 1.** The Hamming ball of radius `1` around any word of length `k` over `q` symbols
has `1 + k (q - 1)` elements. -/
theorem card_ball1 {k q : ℕ} (r : Fin k → Fin q) : (ball1 r).card = 1 + k * (q - 1) := by
  have hsplit : ball1 r = insert r (univ.filter fun w : Fin k → Fin q => hammingDist w r = 1) := by
    ext w
    simp only [ball1, mem_filter, mem_univ, true_and, mem_insert]
    constructor
    · intro h
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp h with h0 | h1
      · exact Or.inl (hammingDist_eq_zero.mp h0)
      · exact Or.inr h1
    · rintro (rfl | h)
      · simp
      · exact h.le
  have hnot : r ∉ (univ.filter fun w : Fin k → Fin q => hammingDist w r = 1) := by simp
  rw [hsplit, card_insert_of_notMem hnot, sphere1_eq_image, card_image_of_injOn, card_sigma]
  · simp only [mem_univ, card_erase_of_mem, card_univ, Fintype.card_fin, sum_const, smul_eq_mul]
    ring
  · rintro ⟨p, a⟩ hx ⟨p', a'⟩ hx' heq
    simp only [coe_sigma, coe_univ, Set.mem_sigma_iff, Set.mem_univ, true_and, coe_erase,
      Set.mem_sdiff, Set.mem_singleton_iff] at hx hx'
    simp only at heq
    by_cases hpp : p = p'
    · subst hpp
      have := congrFun heq p
      simp only [Function.update_self] at this
      subst this
      rfl
    · have := congrFun heq p
      rw [Function.update_self, Function.update_of_ne hpp] at this
      exact absurd this hx

/-! ### Glied 2: Bonferroni inequality of second order -/

/-- `n ≤ [n ≥ 1] + C(n, 2)` for every natural number `n`. -/
theorem le_ite_add_choose_two (n : ℕ) : n ≤ (if 0 < n then 1 else 0) + n.choose 2 := by
  rcases n with _ | m
  · simp
  · simp only [Nat.succ_pos, ite_true]
    have : m ≤ (m + 1).choose 2 := by
      rw [Nat.choose_succ_succ, Nat.choose_one_right]
      omega
    omega

/-- **Glied 2.** For a finite family `A_1, …, A_N` of subsets of a finite set `W` (members may
coincide): `Σ_i |A_i| ≤ |A_1 ∪ … ∪ A_N| + Σ_{i<j} |A_i ∩ A_j|`. -/
theorem bonferroni {W : Type*} [Fintype W] [DecidableEq W] {N : ℕ} (A : Fin N → Finset W) :
    ∑ i, (A i).card ≤ (univ.biUnion A).card + ∑ p ∈ pairs N, (A p.1 ∩ A p.2).card := by
  -- write every cardinality as a sum over the points `w` of `W`
  have h1 : ∑ i, (A i).card = ∑ w : W, (univ.filter fun i => w ∈ A i).card := by
    have : ∀ i, (A i).card = ∑ w : W, if w ∈ A i then 1 else 0 := by
      intro i
      rw [← card_filter]; congr 1; ext w; simp
    simp_rw [this, card_filter]
    exact sum_comm
  have h2 : ∑ p ∈ pairs N, (A p.1 ∩ A p.2).card =
      ∑ w : W, ((pairs N).filter fun p => w ∈ A p.1 ∧ w ∈ A p.2).card := by
    have : ∀ p : Fin N × Fin N, (A p.1 ∩ A p.2).card =
        ∑ w : W, if w ∈ A p.1 ∧ w ∈ A p.2 then 1 else 0 := by
      intro p
      rw [← card_filter]; congr 1; ext w; simp
    simp_rw [this, card_filter]
    exact sum_comm
  have h3 : (univ.biUnion A).card =
      ∑ w : W, if 0 < (univ.filter fun i => w ∈ A i).card then 1 else 0 := by
    rw [← card_filter]; congr 1; ext w
    simp [card_pos, Finset.Nonempty]
  rw [h1, h2, h3, ← sum_add_distrib]
  apply sum_le_sum
  intro w _
  have hp : ((pairs N).filter fun p => w ∈ A p.1 ∧ w ∈ A p.2) =
      (pairs N).filter fun p => p.1 ∈ (univ.filter fun i => w ∈ A i) ∧
        p.2 ∈ (univ.filter fun i => w ∈ A i) := by
    ext p; simp
  rw [hp, card_pairs_filter]
  exact le_ite_add_choose_two _

/-- **Glied 2**, form of B1: `Σ_i |A_i| − Σ_{i<j} |A_i ∩ A_j| ≤ |A_1 ∪ … ∪ A_N|`, in `ℤ`. -/
theorem bonferroni_int {W : Type*} [Fintype W] [DecidableEq W] {N : ℕ} (A : Fin N → Finset W) :
    (∑ i, (A i).card : ℤ) - ∑ p ∈ pairs N, ((A p.1 ∩ A p.2).card : ℤ) ≤
      ((univ.biUnion A).card : ℤ) := by
  have := bonferroni A
  have h : ((∑ i, (A i).card : ℕ) : ℤ) ≤
      (((univ.biUnion A).card + ∑ p ∈ pairs N, (A p.1 ∩ A p.2).card : ℕ) : ℤ) := by
    exact_mod_cast this
  push_cast at h
  linarith

/-- **Glied 2**, second inequality: the union has at most `|W|` elements. -/
theorem card_biUnion_le_card {W : Type*} [Fintype W] [DecidableEq W] {N : ℕ}
    (A : Fin N → Finset W) : (univ.biUnion A).card ≤ Fintype.card W :=
  card_le_univ _

/-! ### Glied 4: the intersection of two balls depends only on the distance -/

/-- A word in both balls agrees with both centres at every column where the centres agree,
provided the centres are different (B1, Glied 4, Vorbemerkung). -/
theorem eq_of_mem_ball1_inter {k q : ℕ} {r s w : Fin k → Fin q} (hr : w ∈ ball1 r)
    (hs : w ∈ ball1 s) (hrs : r ≠ s) {i : Fin k} (hi : r i = s i) : w i = r i := by
  simp only [ball1, mem_filter, mem_univ, true_and] at hr hs
  by_contra hwi
  have hwi' : w i ≠ s i := hi ▸ hwi
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hrs
  have hji : j ≠ i := by rintro rfl; exact hj hi
  have h1 := eq_of_hammingDist_le_one hr hwi hji
  have h2 := eq_of_hammingDist_le_one hs hwi' hji
  exact hj (h1.symm.trans h2)

/-- **Glied 4**, `d = 0`: `I_ij = b`. -/
theorem card_ball1_inter_of_dist_eq_zero {k q : ℕ} {r s : Fin k → Fin q}
    (h : hammingDist r s = 0) : (ball1 r ∩ ball1 s).card = 1 + k * (q - 1) := by
  rw [hammingDist_eq_zero.mp h, inter_self, card_ball1]

/-- **Glied 4**, `d = 1`: `I_ij = q`. -/
theorem card_ball1_inter_of_dist_eq_one {k q : ℕ} {r s : Fin k → Fin q}
    (h : hammingDist r s = 1) : (ball1 r ∩ ball1 s).card = q := by
  unfold hammingDist at h
  obtain ⟨p, hp⟩ := card_eq_one.mp h
  have hD : ∀ i, r i ≠ s i ↔ i = p := by
    intro i
    have : i ∈ (univ.filter fun i => r i ≠ s i) ↔ i ∈ ({p} : Finset (Fin k)) := by rw [hp]
    simpa using this
  have hrs : r ≠ s := fun e => (hD p).mpr rfl (congrFun e p)
  have heq : ball1 r ∩ ball1 s = univ.image (fun a : Fin q => Function.update r p a) := by
    ext w
    simp only [mem_inter, mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨hr, hs⟩
      refine ⟨w p, ?_⟩
      funext i
      by_cases hip : i = p
      · subst hip; simp
      · rw [Function.update_of_ne hip]
        have hi : r i = s i := by
          by_contra hne; exact hip ((hD i).mp hne)
        exact (eq_of_mem_ball1_inter hr hs hrs hi).symm
    · rintro ⟨a, rfl⟩
      simp only [ball1, mem_filter, mem_univ, true_and]
      constructor
      · exact hammingDist_le_one_of_eq_off p fun i hip => Function.update_of_ne hip _ _
      · refine hammingDist_le_one_of_eq_off p fun i hip => ?_
        rw [Function.update_of_ne hip]
        by_contra hne; exact hip ((hD i).mp hne)
  rw [heq, card_image_of_injective, card_univ, Fintype.card_fin]
  intro a a' haa
  have := congrFun haa p
  simpa using this

/-- **Glied 4**, `d = 2`: `I_ij = 2`. -/
theorem card_ball1_inter_of_dist_eq_two {k q : ℕ} {r s : Fin k → Fin q}
    (h : hammingDist r s = 2) : (ball1 r ∩ ball1 s).card = 2 := by
  unfold hammingDist at h
  obtain ⟨p, p', hpp, hp⟩ := card_eq_two.mp h
  have hD : ∀ i, r i ≠ s i ↔ i = p ∨ i = p' := by
    intro i
    have : i ∈ (univ.filter fun i => r i ≠ s i) ↔ i ∈ ({p, p'} : Finset (Fin k)) := by rw [hp]
    simpa using this
  have hDp : r p ≠ s p := (hD p).mpr (Or.inl rfl)
  have hDp' : r p' ≠ s p' := (hD p').mpr (Or.inr rfl)
  have hoff : ∀ i, i ≠ p → i ≠ p' → r i = s i := by
    intro i h1 h2
    by_contra hne
    rcases (hD i).mp hne with h | h
    · exact h1 h
    · exact h2 h
  have hrs : r ≠ s := fun e => hDp (congrFun e p)
  set u1 := Function.update r p (s p) with hu1
  set u2 := Function.update r p' (s p') with hu2
  have hu12 : u1 ≠ u2 := by
    intro e
    have := congrFun e p
    rw [hu1, hu2, Function.update_self, Function.update_of_ne hpp] at this
    exact hDp this.symm
  have heq : ball1 r ∩ ball1 s = {u1, u2} := by
    ext w
    simp only [mem_inter, mem_insert, mem_singleton]
    constructor
    · rintro ⟨hr, hs⟩
      have hr' := hr
      have hs' := hs
      simp only [ball1, mem_filter, mem_univ, true_and] at hr' hs'
      have hout : ∀ i, i ≠ p → i ≠ p' → w i = r i := fun i h1 h2 =>
        eq_of_mem_ball1_inter hr hs hrs (hoff i h1 h2)
      by_cases hwp : w p = r p
      · -- then `w` differs from `s` at `p`, so it agrees with `s` at `p'`
        have hws : w p ≠ s p := hwp ▸ hDp
        have hwp' : w p' = s p' := eq_of_hammingDist_le_one hs' hws (Ne.symm hpp)
        right
        funext i
        by_cases hi' : i = p'
        · subst hi'; rw [hu2, Function.update_self]; exact hwp'
        · rw [hu2, Function.update_of_ne hi']
          by_cases hi : i = p
          · subst hi; exact hwp
          · exact hout i hi hi'
      · -- then `w` agrees with `r` at `p'`, hence differs from `s` there, so `w p = s p`
        have hwp' : w p' = r p' := eq_of_hammingDist_le_one hr' hwp (Ne.symm hpp)
        have hws' : w p' ≠ s p' := hwp' ▸ hDp'
        have hwps : w p = s p := eq_of_hammingDist_le_one hs' hws' hpp
        left
        funext i
        by_cases hi : i = p
        · subst hi; rw [hu1, Function.update_self]; exact hwps
        · rw [hu1, Function.update_of_ne hi]
          by_cases hi' : i = p'
          · subst hi'; exact hwp'
          · exact hout i hi hi'
    · rintro (rfl | rfl)
      · simp only [ball1, mem_filter, mem_univ, true_and]
        constructor
        · exact hammingDist_le_one_of_eq_off p fun i hip => by
            rw [hu1, Function.update_of_ne hip]
        · refine hammingDist_le_one_of_eq_off p' fun i hip' => ?_
          by_cases hip : i = p
          · subst hip; rw [hu1, Function.update_self]
          · rw [hu1, Function.update_of_ne hip]; exact hoff i hip hip'
      · simp only [ball1, mem_filter, mem_univ, true_and]
        constructor
        · exact hammingDist_le_one_of_eq_off p' fun i hip => by
            rw [hu2, Function.update_of_ne hip]
        · refine hammingDist_le_one_of_eq_off p fun i hip => ?_
          by_cases hip' : i = p'
          · subst hip'; rw [hu2, Function.update_self]
          · rw [hu2, Function.update_of_ne hip']; exact hoff i hip hip'
  rw [heq, card_pair hu12]

/-- **Glied 4**, `d ≥ 3`: `I_ij = 0`. -/
theorem card_ball1_inter_of_three_le_dist {k q : ℕ} {r s : Fin k → Fin q}
    (h : 3 ≤ hammingDist r s) : (ball1 r ∩ ball1 s).card = 0 := by
  rw [card_eq_zero, eq_empty_iff_forall_notMem]
  intro w hw
  simp only [ball1, mem_inter, mem_filter, mem_univ, true_and] at hw
  have := hammingDist_triangle r w s
  rw [hammingDist_comm r w] at this
  omega

/-! ### Glied 5: the agreements of two rows depend only on the distance -/

/-- The number of columns where two words agree plus their distance is `k`. -/
theorem agree_add_dist {k q : ℕ} (r s : Fin k → Fin q) :
    (univ.filter fun c => r c = s c).card + hammingDist r s = k := by
  have hcard := card_filter_add_card_filter_not
    (s := (univ : Finset (Fin k))) (p := fun c => r c = s c)
  simpa [card_univ, Fintype.card_fin, hammingDist] using hcard

/-- **Glied 5.** Two words agree on exactly `C(k - d, t)` sets of `t` columns, where `d` is their
Hamming distance. (`d ≤ k` always, see `hammingDist_le_card_fintype`, so the subtraction does not
truncate; `agree_add_dist` states this without subtraction.) -/
theorem card_agreeSets {k q : ℕ} (t : ℕ) (r s : Fin k → Fin q) :
    (agreeSets t r s).card = (k - hammingDist r s).choose t := by
  have hset : agreeSets t r s = (univ.filter fun c => r c = s c).powersetCard t := by
    ext T
    simp only [agreeSets, mem_filter, mem_univ, true_and, mem_powersetCard, subset_iff]
    tauto
  have hcard := agree_add_dist r s
  rw [hset, card_powersetCard]
  congr 1
  omega

/-- **Glied 5**, `k = t + 2`, `d = 0`: `a_ij = C(t + 2, t)`. -/
theorem card_agreeSets_of_dist_eq_zero {t q : ℕ} {r s : Fin (t + 2) → Fin q}
    (h : hammingDist r s = 0) : (agreeSets t r s).card = (t + 2).choose t := by
  rw [card_agreeSets, h, Nat.sub_zero]

/-- **Glied 5**, `k = t + 2`, `d = 1`: `a_ij = t + 1`. -/
theorem card_agreeSets_of_dist_eq_one {t q : ℕ} {r s : Fin (t + 2) → Fin q}
    (h : hammingDist r s = 1) : (agreeSets t r s).card = t + 1 := by
  rw [card_agreeSets, h, show t + 2 - 1 = t + 1 by omega, Nat.choose_succ_self_right]

/-- **Glied 5**, `k = t + 2`, `d = 2`: `a_ij = 1`. -/
theorem card_agreeSets_of_dist_eq_two {t q : ℕ} {r s : Fin (t + 2) → Fin q}
    (h : hammingDist r s = 2) : (agreeSets t r s).card = 1 := by
  rw [card_agreeSets, h, Nat.add_sub_cancel, Nat.choose_self]

/-- **Glied 5**, `k = t + 2`, `d ≥ 3`: `a_ij = 0`. -/
theorem card_agreeSets_of_three_le_dist {t q : ℕ} {r s : Fin (t + 2) → Fin q}
    (h : 3 ≤ hammingDist r s) : (agreeSets t r s).card = 0 := by
  have hk : hammingDist r s ≤ t + 2 := by
    simpa using hammingDist_le_card_fintype (x := r) (y := s)
  rw [card_agreeSets]
  exact Nat.choose_eq_zero_of_lt (by omega)

/-! ### Glied 9: double counting -/

/-- **Glied 9.** For rows `A : Fin N → Fin k → Fin q` (repeated rows allowed):
`Σ_{i<j} a_ij = Σ_T Σ_u C(m_{T,u}, 2)`, the outer sum over all `t`-sets `T` of columns and the
inner sum over all `u : T → Fin q`. -/
theorem double_count {N k q : ℕ} (t : ℕ) (A : Fin N → Fin k → Fin q) :
    ∑ p ∈ pairs N, (agreeSets t (A p.1) (A p.2)).card =
      ∑ T ∈ (univ : Finset (Finset (Fin k))).filter (fun T => T.card = t),
        ∑ u : T → Fin q, (mult A T u).choose 2 := by
  -- Step 1: exchange the order of summation.
  have h1 : ∀ p : Fin N × Fin N, (agreeSets t (A p.1) (A p.2)).card =
      ∑ T ∈ (univ : Finset (Finset (Fin k))).filter (fun T => T.card = t),
        if (∀ c ∈ T, A p.1 c = A p.2 c) then 1 else 0 := by
    intro p
    rw [← card_filter, agreeSets, filter_filter]
  simp_rw [h1]
  rw [sum_comm]
  apply sum_congr rfl
  intro T _
  -- Step 2: for fixed `T`, sort the agreeing pairs by the common restriction `u`.
  rw [← card_filter]
  rw [card_eq_sum_card_fiberwise (f := fun p : Fin N × Fin N => fun c : T => A p.1 c)
    (t := univ) (fun _ _ => mem_coe.mpr (mem_univ _))]
  apply sum_congr rfl
  intro u _
  rw [mult, ← card_pairs_filter]
  congr 1
  ext p
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · rintro ⟨⟨hp, hagree⟩, hu⟩
    refine ⟨hp, fun c => ?_, fun c => ?_⟩
    · rw [← hu]
    · rw [← hu]; exact (hagree c c.2).symm
  · rintro ⟨hp, h1, h2⟩
    refine ⟨⟨hp, fun c hc => ?_⟩, ?_⟩
    · rw [h1 ⟨c, hc⟩, h2 ⟨c, hc⟩]
    · funext c; exact h1 c

end Can464.Lemmas
