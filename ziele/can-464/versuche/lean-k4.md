# Lean K4: (M7) je Zeile und K4-fin `q³ < 9(N − q³)²`

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_K4.md` (06.12.2026),
Mathematik `R1_EXPONENT_32_CHATGPT.md` §5.1–§5.3 (Gegenlese `R1_EXPONENT_32_GEGENLESE_CLAUDE.md`, Urteil B,
für den Beweis nicht herangezogen). Übergeben von Justus im Chat. Ausführung 06.12.2026, etwa 19:38–20:05 UTC, eine Sitzung,
Runde 1 von höchstens 3, keine Subagenten, keine Fremdmodell-Anfragen. Aufgebaut auf Stufe A (`couplingBound`,
PR #66), Stufe B (`K3Fin…`, PR #67) und drei Hilfslemmata aus Stufe C (`K3LimitChain`, PR #68). Kein Prüfer;
nichts hier setzt einen Status.

## Ergebnis

Beide Aussagen des Auftrags sind in Lean ohne `sorry` bewiesen: (M7) `3·H_groß(r) ≤ S(r)·h_b(r)` für jedes
`CA(N; 3, q+2, q)`, jedes `b ≥ 0` und jede Zeile (`K4.rowLargeBound`), und K4-fin `q³ < 9(N − q³)²` für jedes
ungerade `q ≥ 101` und jedes `CA(N; 3, q+2, q)` mit wiederholten Zeilen (`K4.k4FinBound`). Axiome nur
`propext`, `Classical.choice`, `Quot.sound`; Actions-Lauf 32 grün (Endstand). Kein Schritt trägt nicht; keine
bestehende Aussage geändert. Die optionale Grenzwertform (§5.4) ist nicht gebaut.

## Dateien

| Datei | Inhalt | Zeilen | SHA-256 |
|---|---|---:|---|
| `lean/Can464/K4Challenge.lean` | Aussage-Datei, nur Mathlib-Import: Begriffe mit dem Text aus `K3FinChallenge.lean`, `RowLargeBound`, `K4FinBound` als `def … : Prop` | 101 | `f04a1251…193a` |
| `lean/Can464/K4Row.lean` | (M7): Dominanz Paar ≤ Spalte, Tripel ≤ Spalte, Dreiecke durch eine Spalte ≤ Kanten, `rowLargeBound_row` | 184 | `738ac1e1…82a7` |
| `lean/Can464/K4Chain.lean` | `d_pos`, uniforme Schranken (§5.3), `a_bound`, `g_bound`, `row_core`, `coupling_row`, `row_score` (§5.2), `average`, `k4FinBound`, `rowLargeBound` | 463 | `4bf3beea…4a13` |
| `lean/Can464/K4Checks.lean` | `Iff.rfl`/`rfl` gegen `Challenge.lean`, Stufe A, Stufe B; Bindungen; Positivkontrolle; Nicht-Leerheit; `#print axioms` | 98 | `7fe20cfb…ca7b` |

Alle `.lean`-Dateien im Repo zusammen 9 191 Zeilen; größte Datei weiterhin `B2Chain.lean` (1 410).

## Die Aussagen

```lean
def RowLargeBound : Prop :=
  ∀ (q N : ℕ),
    ∀ A : Fin N → Fin (q + 2) → Fin q, IsCoveringArray N 3 (q + 2) q A →
      ∀ (b : ℚ), 0 ≤ b → ∀ r : Fin N,
        3 * hLarge A b r ≤ ((rowS A r : ℤ) : ℚ) * (rowHb A b r : ℚ)

def K4FinBound : Prop :=
  ∀ (q N : ℕ), 101 ≤ q → Odd q →
    ∀ A : Fin N → Fin (q + 2) → Fin q, IsCoveringArray N 3 (q + 2) q A →
      (q : ℚ) ^ 3 < 9 * ((N : ℚ) - (q : ℚ) ^ 3) ^ 2
```

`hLarge`, `rowS`, `rowHb` mit dem Text aus `K3FinChallenge.lean` (`H_groß(r) = Σ_J (m_J(r) − b)_+`,
`S(r) = Σ_i e_i(r_i)`, `h_b(r) = #{e : δ_e(r) > b}`); `K4Checks` zeigt die Gleichheit mit `rfl`.
K4-fin wörtlich wie im Auftrag, `N − q³` in `ℚ`.

## Weg (§5.1–§5.3)

- **(M7)** (`K4Row.lean`, §5.1): Ist `(m_J − b)_+ > 0`, so liegen alle drei Paare von `J` im Graphen `G_b`, also
  `J` in einem Dreieck; dort `3(m_J − b)_+ ≤ Σ_{i∈J} e_i(r_i)` aus `m_J ≤ δ_e ≤ e_i`. Summen tauschen:
  `Σ_i e_i·t_i`, `t_i ≤ h_b` (Dreieck durch `i` ↦ gegenüberliegende Kante, injektiv).
- **`d > 0`** (`d_pos`): bei `d = 0` verschwinden alle Budgets und K3-fin (Stufe B, `ε = 1/4`, `b = 1`, `Y = 0`)
  gibt `0 < 9(1/4)³A_q² ≤ 0`.
- **Uniforme Schranken** (§5.3) für `q ≥ 101`, `b = 2q/3`, Annahme `9d² ≤ q³`: `30d ≤ q²`, `A_q ≥ A₀q²`,
  `B_S ≤ s₀d`, `B_R ≤ r₀d`, `B_b ≤ p₀d`, `C_b ≤ t₀d/q` mit den Konstanten der Prosa.
- **`a_bound`**: `2B_b³B_R ≤ 9(9/20)⁴A_q³`; **`g_bound`**: `B_S(C_b + 3/2) ≤ 3(53/100)²A_q`.
- **Je Zeile** (`row_score`, §5.2): mit `p = P_b/B_b`, `ρ = R/B_R`, `s = S/B_S`, `w = (h_b + 3/2)/(C_b + 3/2)`,
  `x = H_klein/A_q`, `y = (H_groß + S/2)/A_q`: `x³ ≤ (9/20)⁴p³ρ` aus (7.1) und `a_bound`, `y ≤ (53/100)²sw` aus
  (M7) und `g_bound`, `x + y ≥ 1` aus (4.1) und `H = H_klein + H_groß`. `row_core` (AM–GM für `p,p,p,ρ` und `s,w`)
  gibt `ū + v̄ ≥ 1`.
- **Mittelung** (`average`): die Zeilenungleichung in affiner Form mit den vier Koeffizienten aus §5.2, summiert
  und mit den Budgets (2.5)/(7.3) (Stufe B, `budgets`) abgeschätzt: `N ≤ (9/20 + 53/100)N`, Widerspruch.

## Stellen, an denen die Prosa für Lean präzisiert wurde

Keine ändert eine Aussage; keine ist eine Lücke.

1. **(M7) für `b ≥ 0`** (Prosa `b > 0`) und für jedes `q`, ohne `q` ungerade. Bei `q = 0` gibt es keine Zeile;
   Lean erledigt den Fall über `Fin 0`.
2. **Dominanz `δ_e ≤ e_i`** für `i ∈ e` (Prosa: „aus (2.1)–(2.3)“) ist eigenes Lemma `pair_le_col`
   (Faser über die zweite Spalte, jede Paarbelegung mindestens `q`-mal, `q_le_pairCount` aus Stufe A);
   `m_J ≤ e_i` dann über `triple_le_pair` (Stufe B).
3. **Wurzelfrei**: `a`, `g` werden nicht gebildet. Statt `a ≤ 9/20` steht `2B_b³B_R ≤ 9(9/20)⁴A³`, statt
   `g ≤ 53/100` steht `B_S(C_b + 3/2) ≤ 3(53/100)²A` (das ist `g² ≤ (53/100)²`, da `1/2 + h₀/3 = (h₀ + 3/2)/3`).
   Je Zeile `x³ ≤ ū⁴` statt `x ≤ ū^{4/3}`; aus `ū < 1` folgt `x³ ≤ ū⁴ ≤ ū³`, also `x ≤ ū`. Die Koeffizienten
   9/20, 53/100 stehen direkt in den Zeilenscores (wie in §5.3 vorgeschlagen).
4. **Rationale Vergleiche**: `2p₀³r₀/81 ≤ 9(9/20)⁴A₀³` und `s₀(t₀/9 + 1/20) ≤ 3(53/100)²A₀`, mit `norm_num`
   exakt. Gleichwertig zu den Prosa-Vergleichen (`/729`, `/27`, `/60`), nur anders normiert.
5. **`d/q² ≤ 1/30`** als `30d ≤ q²`, aus `900d² ≤ 100q³ ≤ q⁴`; `d²/q³ ≤ 1/9` als `81d⁴ ≤ q⁶` bzw.
   `d·(d/q) ≤ q²/9`.
6. **`D₀`**: `(q+2)(q+1) ≤ D₀q²` für `q ≥ 101` über `305q² − 30603q − 20402 = (q − 101)(305q + 202)`;
   `A_q ≥ A₀q²` über `101(q−1) ≥ 100q` und `10201(q²−1) ≥ 10200q²`.
7. **`d > 0`** über K3-fin bei `d = 0` statt direkt über (4.1) (K3-fin benutzt selbst (4.1)).
8. **Mittelung**: Lean summiert die affine Ungleichung direkt über die Zeilen (`Σ 1 ≤ Σ Score`), statt
   Erwartungswerte von `u`, `v` zu bilden; `E u ≤ a`, `E v ≤ g` stecken in den Budgets.
9. **Wo `q` ungerade gebraucht wird**: nur über (4.1) (`couplingBound`) und `d_pos`.

## Kontrollen

- **Positivkontrolle** (`K4Checks.no_index_one_array`, in Lean): aus `k4FinBound` mit `N = q³` folgt `q³ < 0`,
  also kein `OA(q³; 3, q+2, q)` für ungerades `q ≥ 101` (bekannt: Bush 1952).
- **Nicht-Leerheit** (`nonvacuous`): für `q = 101` gibt es ein Array, das die Annahme erfüllt (Array aller Wörter,
  Stufe A), und `k4FinBound` liefert dafür die Ungleichung.
- **Bindung**: `example : RowLargeBound := rowLargeBound`, `example : K4FinBound := k4FinBound`. Gegenprobe
  lokal: vertauschte Bindungen brechen je mit „Type mismatch“.
- **Wortgleichheit**: `Iff.rfl` für `IsCoveringArray` gegen `Challenge.lean`, Stufe A und Stufe B; `rfl` für
  `agreeCount`, `colCount`, `colExcess`, `tripleExcess`, `rowS`, `pairExcess`, `rowHb`, `hLarge` gegen Stufe B.

## Belege

- Commits `d962606` (Aussage-Datei), `b66aefd` ((M7)), `6bb3cb1` (Kette), `c3af630` (Checks), `2178d5a`
  ((M7) ohne Annahme `q ≥ 1`, Endstand).
- Actions-Lauf 32 auf `2178d5a`, Workflow `can-464-lean.yml`, `workflow_dispatch`:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47694030363.
  Auszug: `versuche/lean-k4-lauf32.txt`. Lauf 31 (runs/47693917090) auf `c3af630`, Zwischenstand mit Annahme `q ≥ 1`
  in (M7): grün.
- Axiome (Build-Log, `K4Checks.lean`): `rowLargeBound`, `k4FinBound`, `no_index_one_array`, `nonvacuous` je
  `[propext, Classical.choice, Quot.sound]`.
- Lokal: Lean 4.35.0 (GitHub-Release wie in Stufe C), voller `lake build` ohne Fehler; keine Warnungen aus den
  neuen Dateien.

## Abweichungen und eigene Fehler

- Zweigname `claude/keen-fermat-9xgk23` von der Plattform vorgegeben; nach dem Merge von PR #68 neu auf `main`
  gesetzt.
- `K4Chain` importiert neben Stufe A und B auch `K3LimitChain` (Stufe C) für drei Hilfslemmata
  (`choose_two_eq`, `choose_three_eq`, `N_ge`). Der Auftrag nennt nur A und B als Grundlage.
- Eigener Fehler: die erste Fassung von `RowLargeBound` hatte die Annahme `1 ≤ q`, die der Auftrag nicht
  verlangt; vor dem PR entfernt (Commit `2178d5a`). Lauf 31 lief noch auf dem Zwischenstand.
- Der Workflow bindet die neuen Aussagen nicht selbst; Ersatz wie in Stufen A–C über die Checks-Datei. Eine
  fremde Axiomquelle stünde im Log, würde den Lauf aber nicht rot machen.
- Die Gegenlese `R1_EXPONENT_32_GEGENLESE_CLAUDE.md` habe ich für den Beweis nicht herangezogen; gearbeitet wurde
  allein nach §5.1–§5.3.

## Offen

- Kein Prüfer nach Protokoll 5. Für eine Prüfung genügen `K4Challenge.lean` und die Kette A → B → K4
  (`K3CouplingChallenge`, `K3FinChallenge`, `K4Challenge`).
- Grenzwertform K4 (§5.4, `liminf Δ_q/q^{3/2} ≥ c_*`) nicht in Lean (optional laut Auftrag).
- K4-fin gilt in Lean für echte Arrays, nicht für das Profilmodell M der Prosa.
- Neuheit von K4 ungeklärt; kein Wort dazu nach außen.

## Empfehlung

Weiter mit der Abnahme. Der Lean-Teil von K4 ist ohne die optionale Grenzwertform vollständig.
