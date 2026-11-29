/-
Controls for the definitions in `Can464.Lemmas` (round 5), and the axioms of the round-5 lemmas.

Positive controls: small cases computed by the kernel (`decide +kernel`, no native code evaluation)
agree with the formulas of Glied 1, 4 and 5. Negative controls: the same small cases with a
wrong value are refuted by the kernel.

The `#print axioms` commands at the end write the axioms of every lemma into the build log.
-/
module

public import Can464.Lemmas

@[expose] public section

namespace Can464.LemmaChecks

open Can464.Lemmas

/-- Glied 1, `k = 2`, `q = 3`: the ball around `00` has `1 + 2 * 2 = 5` words. -/
theorem ball1_two_three : (ball1 (![0, 0] : Fin 2 → Fin 3)).card = 5 := by
  decide +kernel

/-- Negative control for Glied 1: it does not have 4 words. -/
theorem ball1_two_three_ne : (ball1 (![0, 0] : Fin 2 → Fin 3)).card ≠ 4 := by
  decide +kernel

/-- Glied 4, `d = 2`, `k = 3`, `q = 3`: the balls around `000` and `012` share 2 words. -/
theorem inter_dist_two : (ball1 (![0, 0, 0] : Fin 3 → Fin 3) ∩ ball1 ![0, 1, 2]).card = 2 := by
  decide +kernel

/-- Glied 4, `d = 1`, `k = 3`, `q = 3`: the balls around `000` and `001` share `q = 3` words. -/
theorem inter_dist_one : (ball1 (![0, 0, 0] : Fin 3 → Fin 3) ∩ ball1 ![0, 0, 1]).card = 3 := by
  decide +kernel

/-- Glied 5, `t = 1`, `k = 3`, `d = 1`: the words `000` and `001` agree on `t + 1 = 2` single
columns. -/
theorem agree_dist_one : (agreeSets 1 (![0, 0, 0] : Fin 3 → Fin 3) ![0, 0, 1]).card = 2 := by
  decide +kernel

/-- Negative control for Glied 5: they do not agree on 3 single columns. -/
theorem agree_dist_one_ne : (agreeSets 1 (![0, 0, 0] : Fin 3 → Fin 3) ![0, 0, 1]).card ≠ 3 := by
  decide +kernel

end Can464.LemmaChecks

#print axioms Can464.Lemmas.card_pairs_filter
#print axioms Can464.Lemmas.card_ball1
#print axioms Can464.Lemmas.bonferroni
#print axioms Can464.Lemmas.bonferroni_int
#print axioms Can464.Lemmas.card_biUnion_le_card
#print axioms Can464.Lemmas.card_ball1_inter_of_dist_eq_zero
#print axioms Can464.Lemmas.card_ball1_inter_of_dist_eq_one
#print axioms Can464.Lemmas.card_ball1_inter_of_dist_eq_two
#print axioms Can464.Lemmas.card_ball1_inter_of_three_le_dist
#print axioms Can464.Lemmas.agree_add_dist
#print axioms Can464.Lemmas.card_agreeSets
#print axioms Can464.Lemmas.card_agreeSets_of_dist_eq_zero
#print axioms Can464.Lemmas.card_agreeSets_of_dist_eq_one
#print axioms Can464.Lemmas.card_agreeSets_of_dist_eq_two
#print axioms Can464.Lemmas.card_agreeSets_of_three_le_dist
#print axioms Can464.Lemmas.double_count
#print axioms Can464.LemmaChecks.ball1_two_three
#print axioms Can464.LemmaChecks.ball1_two_three_ne
#print axioms Can464.LemmaChecks.inter_dist_two
#print axioms Can464.LemmaChecks.inter_dist_one
#print axioms Can464.LemmaChecks.agree_dist_one
#print axioms Can464.LemmaChecks.agree_dist_one_ne
