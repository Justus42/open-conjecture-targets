/-
Scaffold for the prose chain B2 (round 8 of stage 3).

Source: `ziele/can-464/behauptungen/b2-symbolschnitt-t-t2-q.md` (version 2). One Lean statement
per Glied 1 to 11 (some Glieder have several parts), with the proof left open (`sorry`), so that
later rounds only fill in proofs. The theorem `b2_bound_of_glieder` at the end shows that Glied 1
and Glied 11 together give the statement `Can464.b2_bound` of `Challenge.lean`; its own proof is
complete, it only uses the open Glieder.

Conventions as in `Challenge.lean`: rows are indexed (`Fin N`), repeated rows are allowed unless a
statement assumes `Function.Injective`, all inequalities are over `ℤ`.

Notation of B2 used below: the cut has `n` columns, `s = q − 1`, `J = C(n, 2)`,
`ρ(u) = u mod s`, `P(u) = ρ(u) (s − ρ(u))`, `G(u) = (q J − n s) u − J P(u)`.
-/
module

public import Can464.Challenge

@[expose] public section

namespace Can464.B2

open Finset

/-! ### Glied 0 and 1: projections -/

/-- `m_{T,u}` (Glied 1): the number of row indices `i` with `w_i|_T = u`. -/
def mult {P h q : ℕ} (A : Fin P → Fin h → Fin q) (T : Finset (Fin h)) (u : T → Fin q) : ℕ :=
  (univ.filter fun i => ∀ c : T, A i c = u c).card

/-- Row index `i` is the first occurrence of its `T`-tuple (in the order of `Fin P`). -/
abbrev IsFirst {P h q : ℕ} (A : Fin P → Fin h → Fin q) (T : Finset (Fin h)) (i : Fin P) :
    Prop :=
  ∀ j : Fin P, j < i → ¬ ∀ c : T, A j c = A i c

/-- **Glied 1.** In a `CA(P; v, h, q)` and for a fixed `v`-set `T`: every `T`-tuple occurs,
the excess `∑ (m_{T,u} − 1)` is `P − q ^ v`, exactly `P − q ^ v` indices are not the first
occurrence of their `T`-tuple, and `q ^ v ≤ P`. -/
theorem glied1 {P v h q : ℕ} (A : Fin P → Fin h → Fin q) (hA : IsCoveringArray P v h q A)
    (T : Finset (Fin h)) (hT : T.card = v) :
    (∀ u : T → Fin q, 1 ≤ mult A T u) ∧
      ∑ u : T → Fin q, ((mult A T u : ℤ) - 1) = (P : ℤ) - (q : ℤ) ^ v ∧
      ((univ.filter fun i => ¬ IsFirst A T i).card : ℤ) = (P : ℤ) - (q : ℤ) ^ v ∧
      q ^ v ≤ P := by
  sorry

/-! ### Glied 2: monotonicity -/

/-- `P(u) = ρ(u) (s − ρ(u))` with `s = q − 1`, `ρ(u) = u mod s` (Glied 2). -/
def Pfun (q : ℕ) (u : ℤ) : ℤ :=
  let s : ℤ := (q : ℤ) - 1
  (u % s) * (s - u % s)

/-- `G(u) = (q J − n s) u − J P(u)` with `s = q − 1`, `J = C(n, 2)` (Glied 2). -/
def Gfun (n q : ℕ) (u : ℤ) : ℤ :=
  let s : ℤ := (q : ℤ) - 1
  let J : ℤ := (n.choose 2 : ℕ)
  ((q : ℤ) * J - (n : ℤ) * s) * u - J * Pfun q u

/-- **Glied 2**, first part. For `n − 1 ≥ q ≥ 2` and `u ≥ 0`:
`G(u + 1) − G(u) ≥ 2J − ns = n (n − q) ≥ n`. -/
theorem glied2_step (n q : ℕ) (hq : 2 ≤ q) (hqn : q + 1 ≤ n) (u : ℤ) (hu : 0 ≤ u) :
    (n : ℤ) * ((n : ℤ) - q) ≤ Gfun n q (u + 1) - Gfun n q u ∧
      (n : ℤ) ≤ (n : ℤ) * ((n : ℤ) - q) := by
  sorry

/-- **Glied 2**, link to (1): the left-hand side of (1) is `A(x) = t x + G(⌊x / q⌋)` with
`n = t + 1`. -/
theorem lhsB2_eq (t q : ℕ) (x : ℤ) :
    lhsB2 t q x = (t : ℤ) * x + Gfun (t + 1) q (x / (q : ℤ)) := by
  sorry

/-- **Glied 2**, second part. For `t ≥ q ≥ 2` and `x ≥ 0`: `A(x + 1) − A(x) ≥ t`. -/
theorem glied2_lhs (t q : ℕ) (hq : 2 ≤ q) (hqt : q ≤ t) (x : ℤ) (hx : 0 ≤ x) :
    (t : ℤ) ≤ lhsB2 t q (x + 1) - lhsB2 t q x := by
  sorry

/-! ### Glied 0: holes, axis lines, faces (array of the face computation, `n` columns) -/

/-- The holes: words of `Q^n` at Hamming distance `≥ 2` from every row (Glied 0, `H` is the
number of holes). Depends only on the set of row words. -/
def holes {M n q : ℕ} (B : Fin M → Fin n → Fin q) : Finset (Fin n → Fin q) :=
  univ.filter fun w => ∀ i : Fin M, 1 < hammingDist w (B i)

/-- An axis line: a free position `p` and fixed values at all other positions (Glied 0). -/
abbrev Line (n q : ℕ) := Σ p : Fin n, ({i : Fin n // i ≠ p} → Fin q)

/-- The word `v` lies on the line `g`. -/
abbrev OnLine {n q : ℕ} (g : Line n q) (v : Fin n → Fin q) : Prop :=
  ∀ i : {i : Fin n // i ≠ g.1}, v i = g.2 i

/-- The occupancy `c_g`: number of row indices whose word lies on `g`. -/
def occ {M n q : ℕ} (B : Fin M → Fin n → Fin q) (g : Line n q) : ℕ :=
  (univ.filter fun i => OnLine g (B i)).card

/-- `L = ∑_{g, c_g > 0} (c_g − 1)` (Glied 0). -/
def Lsum {M n q : ℕ} (B : Fin M → Fin n → Fin q) : ℤ :=
  ∑ g ∈ univ.filter (fun g : Line n q => 0 < occ B g), ((occ B g : ℤ) - 1)

/-- `d(w)`: number of occupied lines through `w` (Glied 0). -/
def deg {M n q : ℕ} (B : Fin M → Fin n → Fin q) (w : Fin n → Fin q) : ℕ :=
  (univ.filter fun g : Line n q => OnLine g w ∧ 0 < occ B g).card

/-- An orientation: a pair of free positions `p < h'` (Glied 0). -/
abbrev Orient (n : ℕ) := {pr : Fin n × Fin n // pr.1 < pr.2}

/-- A face: an orientation and fixed values at all other `n − 2` positions (Glied 0). -/
abbrev Face (n q : ℕ) := Σ o : Orient n, ({i : Fin n // i ≠ o.1.1 ∧ i ≠ o.1.2} → Fin q)

/-- The word `v` lies in the face `F`. -/
abbrev OnFace {n q : ℕ} (F : Face n q) (v : Fin n → Fin q) : Prop :=
  ∀ i : {i : Fin n // i ≠ F.1.1.1 ∧ i ≠ F.1.1.2}, v i = F.2 i

/-- The row indices in the face `F`. -/
def faceRows {M n q : ℕ} (B : Fin M → Fin n → Fin q) (F : Face n q) : Finset (Fin M) :=
  univ.filter fun i => OnFace F (B i)

/-- `m_F`: number of row indices in `F`. -/
def mF {M n q : ℕ} (B : Fin M → Fin n → Fin q) (F : Face n q) : ℕ :=
  (faceRows B F).card

/-- `a_F`: number of values used at the first free position `p` by the rows in `F`. -/
def aF {M n q : ℕ} (B : Fin M → Fin n → Fin q) (F : Face n q) : ℕ :=
  ((faceRows B F).image fun i => B i F.1.1.1).card

/-- `b_F`: number of values used at the second free position `h'` by the rows in `F`. -/
def bF {M n q : ℕ} (B : Fin M → Fin n → Fin q) (F : Face n q) : ℕ :=
  ((faceRows B F).image fun i => B i F.1.1.2).card

/-- The right-hand side of (2) as a function of `e = M − q ^ (n − 2)`:
`q ^ n − (1 + n s) M + J (q e − P(e))`. -/
def holeRhs (n q : ℕ) (e : ℤ) : ℤ :=
  let s : ℤ := (q : ℤ) - 1
  let J : ℤ := (n.choose 2 : ℕ)
  (q : ℤ) ^ n - (1 + (n : ℤ) * s) * ((q : ℤ) ^ (n - 2) + e) + J * ((q : ℤ) * e - Pfun q e)

/-! ### Glied 3: reduction to distinct rows -/

/-- **Glied 3**, deleting repeated rows: there is an array with distinct rows, the same set of
row words, at most as many rows and the same strength. -/
theorem glied3_dedup {N v h q : ℕ} (A : Fin N → Fin h → Fin q)
    (hA : IsCoveringArray N v h q A) :
    ∃ (N' : ℕ) (B : Fin N' → Fin h → Fin q), Function.Injective B ∧
      Set.range B = Set.range A ∧ N' ≤ N ∧ IsCoveringArray N' v h q B := by
  sorry

/-- **Glied 3**, the holes depend only on the set of row words (`U` and `H` unchanged). -/
theorem glied3_holes {M M' n q : ℕ} (A : Fin M → Fin n → Fin q) (B : Fin M' → Fin n → Fin q)
    (h : Set.range B = Set.range A) : holes B = holes A := by
  sorry

/-- **Glied 3**, transfer of (1): if `0 ≤ x' ≤ x` and (1) holds at `x'`, then at `x`. -/
theorem glied3_lhs (t q : ℕ) (hq : 2 ≤ q) (hqt : q ≤ t) (x x' : ℤ) (h0 : 0 ≤ x')
    (hle : x' ≤ x) (h : dB2 t q ≤ (q : ℤ) * lhsB2 t q x') :
    dB2 t q ≤ (q : ℤ) * lhsB2 t q x := by
  sorry

/-- **Glied 3**, the right-hand side of (2) equals `q^n − (1 + ns) q^(n−2) + G(e) − e`. -/
theorem holeRhs_eq (n q : ℕ) (e : ℤ) :
    holeRhs n q e =
      (q : ℤ) ^ n - (1 + (n : ℤ) * ((q : ℤ) - 1)) * (q : ℤ) ^ (n - 2) + Gfun n q e - e := by
  sorry

/-- **Glied 3**, transfer of (2): the right-hand side of (2) increases in `e ≥ 0`. -/
theorem glied3_holeRhs (n q : ℕ) (hq : 2 ≤ q) (hqn : q + 1 ≤ n) (e e' : ℤ) (h0 : 0 ≤ e')
    (hle : e' ≤ e) : holeRhs n q e' ≤ holeRhs n q e := by
  sorry

/-! ### Glieder 4 to 8: hole bound (2) -/

/-- **Glied 4** (distinct rows). `ℓ = n M − L`, `∑_{w ∉ U} d(w) = q (n M − L) − n M`, and (3):
`H ≤ q^n − (1 + n s) M + q L + ∑_{w ∉ U} C(d(w), 2)`. -/
theorem glied4 {M n q : ℕ} (B : Fin M → Fin n → Fin q) (hB : Function.Injective B) :
    ((univ.filter fun g : Line n q => 0 < occ B g).card : ℤ) = (n : ℤ) * M - Lsum B ∧
      ∑ w ∈ (univ.image B)ᶜ, (deg B w : ℤ) =
        (q : ℤ) * ((n : ℤ) * M - Lsum B) - (n : ℤ) * M ∧
      ((holes B).card : ℤ) ≤ (q : ℤ) ^ n - (1 + (n : ℤ) * ((q : ℤ) - 1)) * M +
        (q : ℤ) * Lsum B + ∑ w ∈ (univ.image B)ᶜ, ((deg B w).choose 2 : ℤ) := by
  sorry

/-- **Glied 5** (distinct rows, strength `n − 2`). Every face is occupied, and
`∑_{w ∉ U} C(d(w), 2) = ∑_F (a_F b_F − m_F)`. -/
theorem glied5 {M n q : ℕ} (B : Fin M → Fin n → Fin q) (hB : Function.Injective B)
    (hCA : IsCoveringArray M (n - 2) n q B) :
    (∀ F : Face n q, 1 ≤ mF B F) ∧
      ∑ w ∈ (univ.image B)ᶜ, ((deg B w).choose 2 : ℤ) =
        ∑ F : Face n q, ((aF B F : ℤ) * bF B F - mF B F) := by
  sorry

/-- **Glied 6** (distinct rows, strength `n − 2`, `n − 1 ≥ q`).
`∑_F (2 m_F − a_F − b_F) = (n − 1) L ≥ q L`, and (4):
`H ≤ q^n − (1 + n s) M + ∑_F [(a_F − 1)(b_F − 1) + m_F − 1]`. -/
theorem glied6 {M n q : ℕ} (B : Fin M → Fin n → Fin q) (hB : Function.Injective B)
    (hCA : IsCoveringArray M (n - 2) n q B) (hqn : q + 1 ≤ n) :
    ∑ F : Face n q, (2 * (mF B F : ℤ) - aF B F - bF B F) = ((n : ℤ) - 1) * Lsum B ∧
      (q : ℤ) * Lsum B ≤ ((n : ℤ) - 1) * Lsum B ∧
      ((holes B).card : ℤ) ≤ (q : ℤ) ^ n - (1 + (n : ℤ) * ((q : ℤ) - 1)) * M +
        ∑ F : Face n q, (((aF B F : ℤ) - 1) * ((bF B F : ℤ) - 1) + mF B F - 1) := by
  sorry

/-- **Glied 7**, first two parts (strength `n − 2`). For a fixed orientation `o`:
`∑_{F of o} z_F = e` with `z_F = m_F − 1`, `e = M − q^(n−2)`, and
`(a_F − 1)(b_F − 1) ≤ min(z_F, s)^2` for every face. -/
theorem glied7_faces {M n q : ℕ} (B : Fin M → Fin n → Fin q)
    (hCA : IsCoveringArray M (n - 2) n q B) (o : Orient n) :
    ∑ F ∈ univ.filter (fun F : Face n q => F.1 = o), ((mF B F : ℤ) - 1) =
        (M : ℤ) - (q : ℤ) ^ (n - 2) ∧
      ∀ F : Face n q, ((aF B F : ℤ) - 1) * ((bF B F : ℤ) - 1) ≤
        (min ((mF B F : ℤ) - 1) ((q : ℤ) - 1)) ^ 2 := by
  sorry

/-- **Glied 7**, third part (pure arithmetic). For natural numbers `z_i` with sum `e` and
`s = q − 1 ≥ 1`: `∑ min(z_i, s)^2 ≤ s e − P(e)`. -/
theorem glied7_sq {ι : Type*} (q : ℕ) (hq : 2 ≤ q) (S : Finset ι) (z : ι → ℕ) :
    ∑ i ∈ S, (min (z i : ℤ) ((q : ℤ) - 1)) ^ 2 ≤
      ((q : ℤ) - 1) * (∑ i ∈ S, (z i : ℤ)) - Pfun q (∑ i ∈ S, (z i : ℤ)) := by
  sorry

/-- **Glied 8**, hole bound (2). For every `CA(M; n − 2, n, q)` (repeated rows allowed) with
`n − 1 ≥ q ≥ 2`: `H ≤ q^n − (1 + n s) M + J (q e − P(e))`, `e = M − q^(n−2)`. -/
theorem glied8 {M n q : ℕ} (B : Fin M → Fin n → Fin q) (hCA : IsCoveringArray M (n - 2) n q B)
    (hq : 2 ≤ q) (hqn : q + 1 ≤ n) :
    ((holes B).card : ℤ) ≤ holeRhs n q ((M : ℤ) - (q : ℤ) ^ (n - 2)) := by
  sorry

/-! ### Glieder 9 to 11: symbol cut -/

/-- The frequency of the symbol `α` in column `c`. -/
def symCount {N k q : ℕ} (A : Fin N → Fin k → Fin q) (c : Fin k) (α : Fin q) : ℕ :=
  (univ.filter fun i => A i c = α).card

/-- The row indices of the symbol cut: rows with entry `α` in column `c` (Glied 9). -/
def cutRows {N k q : ℕ} (A : Fin N → Fin k → Fin q) (c : Fin k) (α : Fin q) : Finset (Fin N) :=
  univ.filter fun i => A i c = α

/-- The symbol cut (Glied 9): the rows with entry `α` in column `c`, in their original order,
with column `c` deleted. The remaining columns `R` are numbered by `c.succAbove`. -/
noncomputable def cut {N t q : ℕ} (A : Fin N → Fin (t + 2) → Fin q) (c : Fin (t + 2)) (α : Fin q) :
    Fin (cutRows A c α).card → Fin (t + 1) → Fin q :=
  fun j col => A ((cutRows A c α).orderEmbOfFin rfl j) (c.succAbove col)

/-- **Glied 9.** For a `CA(N; t, t + 2, q)` with `t ≥ 1`, any column `c` and any symbol `α`, the
cut is a `CA(M; t − 1, t + 1, q)` with `M ≥ q^(t−1)`. If `α` has least frequency in `c`, then
`e = M − q^(t−1) ≤ ⌊x / q⌋`. -/
theorem glied9 {N t q : ℕ} (ht : 1 ≤ t) (A : Fin N → Fin (t + 2) → Fin q)
    (hA : IsCoveringArray N t (t + 2) q A) (c : Fin (t + 2)) (α : Fin q) :
    IsCoveringArray (cutRows A c α).card (t - 1) (t + 1) q (cut A c α) ∧
      q ^ (t - 1) ≤ (cutRows A c α).card ∧
      ((∀ β : Fin q, symCount A c α ≤ symCount A c β) →
        ((cutRows A c α).card : ℤ) - (q : ℤ) ^ (t - 1) ≤ ((N : ℤ) - (q : ℤ) ^ t) / (q : ℤ)) := by
  sorry

/-- **Glied 10**, inequality (S). For a `CA(N; t, t + 2, q)`, any column `c` and any symbol `α`:
`N − M − H ≤ n x` with `n = t + 1`, `M` the size and `H` the number of holes of the cut. -/
theorem glied10 {N t q : ℕ} (A : Fin N → Fin (t + 2) → Fin q)
    (hA : IsCoveringArray N t (t + 2) q A) (c : Fin (t + 2)) (α : Fin q) :
    (N : ℤ) - (cutRows A c α).card - (holes (cut A c α)).card ≤
      ((t : ℤ) + 1) * ((N : ℤ) - (q : ℤ) ^ t) := by
  sorry

/-- **Glied 11**, first part: `t x + G(e) ≥ D / q` for the actual excess `e` of the cut
(written as `D ≤ q (t x + G(e))`). -/
theorem glied11_e {N t q : ℕ} (hq : 2 ≤ q) (hqt : q ≤ t) (A : Fin N → Fin (t + 2) → Fin q)
    (hA : IsCoveringArray N t (t + 2) q A) (c : Fin (t + 2)) (α : Fin q) :
    dB2 t q ≤ (q : ℤ) * ((t : ℤ) * ((N : ℤ) - (q : ℤ) ^ t) +
      Gfun (t + 1) q (((cutRows A c α).card : ℤ) - (q : ℤ) ^ (t - 1))) := by
  sorry

/-- **Glied 11**, second part: with `α` of least frequency, `t x + G(y) ≥ D / q`, i.e. (1). -/
theorem glied11_y {N t q : ℕ} (hq : 2 ≤ q) (hqt : q ≤ t) (A : Fin N → Fin (t + 2) → Fin q)
    (hA : IsCoveringArray N t (t + 2) q A) (c : Fin (t + 2)) (α : Fin q)
    (hmin : ∀ β : Fin q, symCount A c α ≤ symCount A c β) :
    dB2 t q ≤ (q : ℤ) * lhsB2 t q ((N : ℤ) - (q : ℤ) ^ t) := by
  sorry

/-! ### Assembly -/

/-- `Can464.b2_bound` from Glied 1 and Glied 11 (column `c = 0`, a least frequent symbol). The
proof is complete; it depends on the open proofs of `glied1` and `glied11_y`. -/
theorem b2_bound_of_glieder (t q N : ℕ) (hq : 2 ≤ q) (hqt : q ≤ t)
    (A : Fin N → Fin (t + 2) → Fin q) (hA : IsCoveringArray N t (t + 2) q A) :
    q ^ t ≤ N ∧ dB2 t q ≤ (q : ℤ) * lhsB2 t q ((N : ℤ) - (q : ℤ) ^ t) := by
  obtain ⟨T, -, hT⟩ :=
    (univ : Finset (Fin (t + 2))).exists_subset_card_eq (n := t) (by simp)
  refine ⟨(glied1 A hA T hT).2.2.2, ?_⟩
  haveI : Nonempty (Fin q) := ⟨⟨0, by omega⟩⟩
  obtain ⟨α, hα⟩ := Finite.exists_min (symCount A ⟨0, by omega⟩)
  exact glied11_y hq hqt A hA ⟨0, by omega⟩ α hα

end Can464.B2
