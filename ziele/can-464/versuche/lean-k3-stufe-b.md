# Lean K3, Stufe B: (W), (6.1), (7.1)–(7.3) und K3-fin in Fassung (b)

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_K3_STUFE_B.md` (06.12.2026),
dazu `K3_LEAN_MACHBARKEIT.md` §1 Fassung (b), §2 Glieder 7–10; Mathematik
`R1_KOPPLUNG_SUPERLINEAR.md` §2, §6.1, §7. Übergeben von Justus im Chat. Ausführung 06.12.2026,
etwa 18:35–19:25 UTC, eine Sitzung, Runde 1 von höchstens 4, keine Subagenten, keine
Fremdmodell-Anfragen. Aufgebaut auf Stufe A (`K3Coupling…`, PR #66). Kein Prüfer; nichts hier setzt
einen Status.

## Ergebnis

Alle sieben Aussagen der Aussage-Datei `K3FinChallenge.lean` sind in Lean ohne `sorry` bewiesen:
(W), (6.1), die Zerlegung `H = H_klein + H_groß`, (7.1), (7.2), die Budgets (2.5)/(7.3) und K3-fin
in Fassung (b). Axiome nur `propext`, `Classical.choice`, `Quot.sound`; Actions-Lauf 29 grün (siehe
Belege). Kein Glied trägt nicht, keine Aussage als falsch erkannt, keine bestehende Aussage geändert.

## Dateien

| Datei | Inhalt | Zeilen | SHA-256 |
|---|---|---:|---|
| `lean/Can464/K3FinChallenge.lean` | Aussage-Datei, nur Mathlib-Import: Begriffe aus Stufe A wortgleich wiederholt, neue Begriffe aus §7, sieben `def … : Prop` | 210 | `522621e5…71ff` |
| `lean/Can464/K3FinTriangle.lean` | Glied 7: `weightedTriangle` (W), `triangleCount` (6.1) | 358 | `7c1bfc08…2d00` |
| `lean/Can464/K3FinChain.lean` | Glieder 8–10: (2.3) je Zeile, `splitIdentity`, `smallBound`, `largeBound`, `budgets`, `markov`, `k3FinBound` | 733 | `905551d7…4016` |
| `lean/Can464/K3FinChecks.lean` | `Iff.rfl`/`rfl` gegen Stufe A und `Challenge.lean`, Bindung aller sieben Aussagen, Positivkontrolle, `#print axioms` ins Build-Log | 117 | `71d97ee3…674f` |

Größte `.lean`-Datei im Repo bleibt `B2Chain.lean` (1 410 Zeilen); alle zusammen 7 919 Zeilen.

## Die Aussagen (Kurzform; wörtlich im PR-Text und in der Aussage-Datei)

Durchweg `A : Fin N → Fin (q + 2) → Fin q`, wiederholte Zeilen erlaubt, alle Größen in `ℚ`,
`d = excessD q N = N − q³`.

| Lean | Prosa | Form in Lean |
|---|---|---|
| `WeightedTriangle` | (W) §6.1 | `36 (Σ_{J∈𝒯} u_J)³ ≤ 8 P_w³ R`, `w ≥ 0` auf 2-Mengen, `𝒯` Menge von 3-Mengen, `0 ≤ u_J ≤ w_e` für alle 2-Mengen `e ⊆ J` |
| `TriangleCount` | (6.1) | `36 t² ≤ 8 h³`, `t` = Zahl der 3-Mengen, deren drei 2-Teilmengen alle in `E` liegen |
| `SplitIdentity` | §7.1 | `H(r) = H_klein(r) + H_groß(r)` (jedes Array, jedes `b`) |
| `SmallBound` | (7.1) | `36 H_klein³ ≤ 8 P_b³ R`, `q ≥ 1`, CA, `b ≥ 0` |
| `LargeBound` | (7.2) | `36 H_groß² ≤ 8 d² h_b³`, `q ≥ 1`, CA, `b ≥ 0` |
| `Budgets` | (2.5), (7.3) | `Σ_r S ≤ N B_S`, `Σ_r R ≤ N B_R`, `Σ_r P_b ≤ N B_b`, `Σ_r h_b ≤ N C_b`, `q ≥ 1`, CA, `b > 0` |
| `K3FinBound` | K3-fin §7.3, Fassung (b) | `q ≥ 3` ungerade, CA, `0 < ε < 1/3`, `b > 0`, `Y ≥ 0`, `2 B_b³ B_R ≤ 9 ε⁴ Y³`, `0 < L` ⇒ `9 (1 − 3ε)³ L² ≤ 2 d² C_b³` mit `L = A_q − B_S/(2ε) − Y` |

`A_q = (q − 1)(q² − 1)/(4q)`, `B_S = k d (q² + d)/N`, `B_R = 2 C(k,3) d/N`,
`B_b = (q + b) C(k,2) d/N`, `C_b = (1 + q/b) C(k,2) d/N`, `k = q + 2`, wie Prosa (2.5), (7.3), (4.1).

## Fassung (b) aus der Prosa-K3-fin, und warum sie nicht schwächer ist

Prosa (§7.3): Für `b > 0`, `0 < ε < 1/3`, `d > 0`, mit
`L* = A_q − B_S/(2ε) − Y*`, `Y* = c₀ B_b B_R^{1/3} ε^{−4/3}`, `c₀ = 2/6^{2/3}`:
`C_b ≥ ((1 − 3ε)/2)·(6 L*₊/d)^{2/3}`.

**Schritt 1: `c₀³ = 8/36 = 2/9`.** Also `Y*³ = (2/9)·B_b³ B_R/ε⁴`, d. h.
`9 ε⁴ Y*³ = 2 B_b³ B_R`. Für `Y ≥ 0` gilt daher (alle Budgets `≥ 0`, weil `d ≥ 0`):
`9 ε⁴ Y³ ≥ 2 B_b³ B_R ⟺ Y³ ≥ Y*³ ⟺ Y ≥ Y*`.

**Schritt 2: Prosa-Schluss gewürfelt.** Für `L* > 0`, `d > 0` sind beide Seiten der Prosa-Ungleichung
`≥ 0`; dritte Potenz:
`C_b³ ≥ ((1 − 3ε)³/8)·36 L*²/d²`, also `8 d² C_b³ ≥ 36 (1 − 3ε)³ L*²`, also
`2 d² C_b³ ≥ 9 (1 − 3ε)³ L*²`. Umgekehrt folgt aus dieser Form die Prosa-Form durch die dritte Wurzel
(`C_b ≥ 0`, `1 − 3ε > 0`). Beide Formen sind für `L* > 0`, `d > 0` gleichwertig.

**Schritt 3: Prosa ⇒ (b).** Seien `ε, b, Y` rational mit den Annahmen von (b) und `L = L_Y > 0`. Nach
Schritt 1 ist `Y ≥ Y*`, also `L* ≥ L > 0`. Ist `d > 0`, gibt Schritt 2
`2 d² C_b³ ≥ 9 (1 − 3ε)³ L*² ≥ 9 (1 − 3ε)³ L²`. (Der Fall `d = 0` liegt außerhalb der Prosa; siehe
Präzisierung 13: dort ist `L > 0` unmöglich, (b) also leer wahr.)

**Schritt 4: (b) ⇒ Prosa (nicht schwächer).** Seien `ε, b` rational, `d > 0`. Ist `L* ≤ 0`, ist die
Prosa-Aussage trivial (`L*₊ = 0`, `C_b ≥ 0`). Ist `L* > 0`: Wähle rationale `Y_n ≥ Y*` mit
`Y_n → Y*` (`Y*` ist im Allgemeinen irrational, deshalb der freie Parameter `Y`). Jedes `Y_n`
erfüllt `9 ε⁴ Y_n³ ≥ 2 B_b³ B_R`, und `L_{Y_n} → L* > 0`, also `L_{Y_n} > 0` für große `n`. (b) gibt
`2 d² C_b³ ≥ 9 (1 − 3ε)³ L_{Y_n}²`; im Grenzwert `2 d² C_b³ ≥ 9 (1 − 3ε)³ L*²`, nach Schritt 2 die
Prosa-Ungleichung. Für reelle `ε, b` folgt die Prosa-Aussage aus der für rationale durch Stetigkeit
beider Seiten in `(ε, b)` auf `0 < ε < 1/3`, `b > 0` (alle Größen sind dort stetig, `L*₊` auch).
Für die Anwendung in §7.4 und Fassung (c) genügen rationale Parameter (Machbarkeit §1: `ε = 1/M`,
`b = βq`).

Ergebnis: Fassung (b) und Prosa-K3-fin sind für `d > 0` gleichwertig; (b) deckt zusätzlich `d = 0` ab.
Diese Herleitung ist Prosa (von mir), nicht in Lean; in Lean steht nur (b).

## Weg

- **(W)** (`K3FinTriangle.lean`), ohne Spektralsatz, über `ℝ`: `y_J = √u_J`; Hölder in der Form
  `(Σ y²)³ ≤ |𝒯| (Σ y³)²` aus zweimal Cauchy–Schwarz; `y_J³ ≤ M_ab M_bc M_ac` mit `M_ij = √w_ij`
  (`i ≠ j`), `M_ii = 0`, also `6 Σ y³ ≤ tr M³`; `tr(M³)² ≤ ‖M‖_F⁶` (`tr M³ = Σ M_li (M²)_il`,
  zweimal Cauchy–Schwarz); `‖M‖_F² = 2 P_w`. Zusammen `36 (Σu)³ ≤ |𝒯|·tr(M³)² ≤ 8 P_w³ |𝒯|`;
  Rückweg nach `ℚ` per Cast. (6.1): (W) mit `w = 1_E`, `u = 1`, durch `t` geteilt (`t = 0` trivial).
- **(2.3) je Zeile** (`agree_insert_add_le`): für verschiedene Spalten `i, j, ℓ`
  `n_{ijℓ}(r) + q ≤ n_{ij}(r) + 1`: Zerlegung der Zeilen mit `s_i = r_i, s_j = r_j` nach `s_ℓ`; für
  jedes Symbol `c ≠ r_ℓ` gibt es nach Stärke 3 mindestens eine Zeile. Daraus `m_J(r) ≤ δ_e(r)` für
  `e ⊆ J` und `δ_e(r) ≥ 0`. `m_J(r) ≤ d`: die übrigen `q³ − 1` Symboltripel auf `J` brauchen je eine
  Zeile.
- **(7.1)**: (W) mit `w_e = min(δ_e(r), b)`, `𝒯 = {J : m_J(r) > 0}`, `u_J = min(m_J(r), b)`; die
  Summanden mit `m_J = 0` sind `0`.
- **(7.2)**: Summand `(m_J − b)_+ > 0` ⇒ `m_J > b` ⇒ alle drei `δ_e > b` ⇒ `J` Dreieck von
  `E_r = {e : δ_e(r) > b}`; Summand `≤ d`. Also `H_groß ≤ d·t(E_r)`, quadriert und (6.1).
- **Budgets**: jede Summe über Zeilen einer Funktion der Projektion auf eine Spaltenmenge ist eine
  Summe über die Symbole, gewichtet mit ihrer Vielfachheit (`sum_fiber`, `fiber_bound`); dann die
  punktweisen Ungleichungen aus §2.1 und §7.2 und `Σ_u (n_u − untere Schranke) = d`.
- **K3-fin**: Markov für die drei Ausnahmemengen, `|G| ≥ (1 − 3ε)N`; auf `G`: (4.1) aus Stufe A
  gibt `H ≥ A_q − S/2 ≥ A_q − B_S/(2ε)`; (7.1) mit `P_b ε ≤ B_b`, `R ε ≤ B_R` und der Annahme an `Y`
  gibt `36 ε⁴ H_klein³ ≤ 8 B_b³ B_R ≤ 36 ε⁴ Y³`, also `H_klein ≤ Y`; also `H_groß ≥ L > 0` und mit
  (7.2) `9 L² ≤ 2 d² h_b(r)³`. Mit dem Minimum `m` von `h_b` auf `G` (`G ≠ ∅`):
  `N C_b ≥ Σ_r h_b ≥ |G| m ≥ (1 − 3ε) N m`, also `(1 − 3ε) m ≤ C_b`; gewürfelt
  `9 (1 − 3ε)³ L² ≤ 2 d² ((1 − 3ε) m)³ ≤ 2 d² C_b³`.

## Stellen, an denen die Prosa für Lean präzisiert werden musste

Keine davon ändert eine Aussage der Prosa; keine ist eine Lücke.

1. **Indizes `i < j`, Dreiecke**: Paare und Dreiecke sind 2- bzw. 3-elementige Teilmengen
   (`powersetCard 2`, `powersetCard 3`); `w`, `δ` sind Funktionen auf 2-Mengen. `u_J ≤ min w` ist als
   `u_J ≤ w_e` für alle 2-Teilmengen `e ⊆ J` geschrieben.
2. **Wurzeln entfernt**: (W) gewürfelt, (6.1) und (7.2) quadriert, K3-fin gewürfelt, `Y` statt
   `c₀ B_b B_R^{1/3} ε^{−4/3}` (Fassung (b), oben hergeleitet). Nur der Beweis von (W) benutzt `ℝ` und
   `Real.sqrt`; alle Aussagen sind in `ℚ`.
3. **(W), Beweisweg**: Prosa benutzt `u_J ≤ (w w w)^{1/3}`, Hölder (3/2, 3) und Eigenwerte. Lean
   benutzt `u_J^{3/2} ≤ √(w w w)`, Hölder als `(Σy²)³ ≤ |𝒯|(Σy³)²` und `tr M³ ≤ ‖M‖_F³` über
   Cauchy–Schwarz (Vorschlag der Machbarkeit). Wegabweichung, nicht Aussage.
4. **(6.1)** ist in Lean eine Folgerung aus (W) (`w = 1_E`, `u = 1`, Division durch `t`), wie in der
   Prosa angedeutet; der Fall `t = 0` ist ein eigener Schritt.
5. **(2.3)** wird nicht aus den Marginalien (2.2) gewonnen, sondern je Zeile direkt aus Stärke 3:
   `n_{ijℓ}(r) + q ≤ n_{ij}(r) + 1`. `δ_e(r) ≥ 0` braucht dabei eine dritte Spalte (`k ≥ 3`).
   `m_J(r) ≤ d` ist ein eigener Schritt (Zählung der `q³ − 1` anderen Symboltripel).
6. **(7.1)**: `𝒯_r = {J : m_J(r) > 0}`; die Summe `H_klein` läuft über alle `J`, die Summanden mit
   `m_J = 0` sind `min(0, b) = 0` (braucht `b ≥ 0`). (7.1), (7.2) sind für `b ≥ 0` und jedes `q ≥ 1`
   formuliert, ohne „ungerade“; die Prosa nimmt `b > 0`.
7. **(7.2)**: „Jeder Summand ist höchstens `d`“ heißt `(m_J − b)_+ ≤ m_J ≤ d` und braucht `b ≥ 0`.
8. **Budgets als Summen**: `Σ_r X(r) ≤ N·B` statt `X̄ ≤ B` (gleichwertig für `N > 0`, ohne Division).
   `N > 0` und `d ≥ 0` sind eigene Schritte (`N_pos`, `excessD_nonneg`).
9. **Budget `R`**: „`m + 1 ≤ 2m` Zeileninzidenzen“ ist punktweise `n·[n ≥ 2] ≤ 2(n − 1)` für die
   Vielfachheit `n ≥ 1`. Budgets `P_b`, `h_b`: die Ungleichungen aus §7.2 werden für ganzzahlige
   `δ ≥ 0` benutzt, summiert über die `q²` Symbolpaare mit Gewicht `q + δ` (Zahl der Zeilen).
   Budget `S`: `Σ_a e_i(a)² ≤ (Σ_a e_i(a))²` aus `e ≥ 0`.
10. **Markov**: `#{r : x_r > B/ε} ≤ εN` für `x ≥ 0`, `Σ x ≤ N B`; `B ≥ 0` folgt aus `Σ x ≥ 0`; der
    Fall `B = 0` ist eigener Schritt (dann sind alle `x_r = 0`, die Menge leer).
11. **(4.1)** wird aus Stufe A in der Form `(q − 1)(q² − 1) ≤ 4q H + 2q S` (ℤ) übernommen und durch
    `4q` geteilt.
12. **Mittelung**: Prosa „`h_b ≥ ½(6L₊/d)^{2/3}` auf `G`, Mittelung und (7.3)“. Lean nimmt das Minimum
    `m` von `h_b` auf `G`; `G ≠ ∅` folgt aus `|G| ≥ (1 − 3ε)N > 0`. Dann `(1 − 3ε) m ≤ C_b` und
    `9 L² ≤ 2 d² m³` statt der Wurzelform.
13. **`d = 0`**: Die Prosa schließt `d = 0` aus (Division durch `d`). Lean braucht das nicht: bei
    `d = 0` gibt (7.2) `H_groß = 0`, im Widerspruch zu `H_groß ≥ L > 0` auf `G ≠ ∅`. Fassung (b)
    gilt also auch für `d = 0` und sagt dort: `L ≤ 0`. Daraus folgt die Positivkontrolle unten.
14. **`L > 0` statt `L₊`**: Fassung (b) setzt `L > 0` voraus; der Fall `L ≤ 0` ist in der Prosa
    trivial und fällt weg.

## Kontrollen

- **Positivkontrolle** (CLAUDE.md Nr. 8; `K3FinChecks.no_index_one_array`, in Lean bewiesen): aus
  `k3FinBound` folgt, dass es für ungerades `q ≥ 3` kein `CA(q³; 3, q + 2, q)` gibt (Bush 1952,
  Nichtexistenz des OA vom Index 1). Mit `d = 0` sind alle Budgets `0`, `L = A_q > 0`; mit
  `ε = 1/4`, `b = 1`, `Y = 0` gibt K3-fin `0 < 9 (1/4)³ A_q² ≤ 0`. Die Aussage findet damit einen
  bekannten Fall wieder, und ihre Annahmen sind nicht widersprüchlich.
- **Bindung**: `example : K3FinBound := k3FinBound` usw. für alle sieben. Gegenprobe lokal:
  `example : K3FinBound := budgets` bricht mit „Type mismatch“.
- **Wortgleichheit** der wiederholten Begriffe: `Iff.rfl` für `IsCoveringArray` gegen
  `Challenge.lean` und gegen `K3CouplingChallenge.lean`; `rfl` für `agreeCount`, `colCount`,
  `colExcess`, `tripleExcess`, `rowS`, `rowH` gegen Stufe A.
- **Wo `q` ungerade gebraucht wird**: nur über (4.1) aus Stufe A (`couplingBound`). (W), (6.1),
  (7.1), (7.2), Budgets gelten für jedes `q ≥ 1`.
- **Keine Negativkontrolle** für die neuen Aussagen: Die Ungleichungen sind für alle zulässigen
  Eingaben wahr; eine Abschwächung (etwa `37` statt `36` in (6.1)) wird erst für vollständige Graphen
  mit mehr als 110 Knoten falsch und ist mit `decide` nicht prüfbar. Nicht gemacht.

## Belege

- Commits `a3002c2` (Aussage-Datei), `5885c97` ((W), (6.1)), `f41cb1b` (Glieder 8–10, Checks),
  `3d4d3e4` (Positivkontrolle).
- Actions-Lauf 28 auf `f41cb1b` und Lauf 29 auf `3d4d3e4` (Endstand), Workflow `can-464-lean.yml`,
  `workflow_dispatch`: https://github.com/Justus42/open-conjecture-targets/actions/runs/47689246258,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47689507529.
  Auszug Lauf 29: `versuche/lean-k3-stufe-b-lauf29.txt`.
- Axiome (Build-Log, `K3FinChecks.lean`): `weightedTriangle`, `triangleCount`, `splitIdentity`,
  `smallBound`, `largeBound`, `budgets`, `k3FinBound`, `no_index_one_array` je
  `[propext, Classical.choice, Quot.sound]`.
- Lokal: Lean 4.35.0 aus GitHub-Release `lean-4.35.0-linux.zip`, SHA-256 `c8531faa…b2c8`; Mathlib-Cache
  über `lake exe cache get` (`MATHLIB_CACHE_DEBUG_USE_LEGACY=1`). Voller `lake build` lokal ohne
  Fehler; die einzigen Warnungen stammen aus `B3Count.lean` (veraltete Namen `if_pos`, `if_neg`,
  nicht von mir).

## Abweichungen und eigene Fehler

- Zweigname `claude/keen-fermat-9xgk23` von der Plattform vorgegeben, nicht `can-464/…`.
- Der Workflow (außerhalb des Zielordners) bindet die neuen Aussagen nicht und prüft ihre Axiome
  nicht. Ersatz wie in Stufe A: `K3FinChecks.lean` wird von `lake build` gebaut; eine falsche Bindung
  bricht den Build, die Axiomliste steht im Log. Eine fremde Axiomquelle würde den Lauf **nicht** rot
  machen; sie wäre nur im Log sichtbar.
- Die Aussage-Datei enthält mehr als K3-fin: (W), (6.1), Zerlegung, (7.1), (7.2), Budgets als eigene
  Aussagen, damit die Glieder einzeln gebunden und abgenommen werden können.
- Lauf 28 lief vor der Positivkontrolle; maßgeblich ist Lauf 29.
- Eigener Fehler beim Bauen: `excessD_nonneg` zuerst ohne `q ≥ 1` angesetzt (für `q = 0` ist
  `3 ≤ q + 2` falsch); Annahme ergänzt. Betrifft nur ein Hilfslemma, keine Aussage.

## Offen

- Kein Prüfer nach Protokoll 5. Abnahme laut Auftrag durch Claude (Opus). Für eine Prüfung genügen
  `K3FinChallenge.lean`, R1_KOPPLUNG §2, §6.1, §7 und die Herleitung von Fassung (b) oben; diese
  Herleitung ist ungeprüft.
- Stufe C (Glied 11, Asymptotik §7.4 als Fassung (c)) nicht begonnen.

## Empfehlung

Weiter mit der Abnahme. Im Lean-Teil von Stufe B ist nichts offen. Ob Stufe C folgt, entscheidet Justus.
