# R8-02 Lean-Vortest für B2 (Stufe 3, Runde 8, Punkte 2 b bis d und f)

Datum: 30.11.2026, 01:12 UTC bis Commit dieses Berichts. Sitzung ohne Subagenten, ohne Fremdmodell.

## Ergebnis

Aussage-Datei auf B2 umgestellt, Gerüst mit einem Lean-Satz je Glied 1 bis 11 angelegt, B2 Fassung 2 (nur Form)
geschrieben. Der Build in GitHub Actions aus frischem Checkout ist **grün** (Lauf-Nummer im Status). Alle neuen
Beweise sind offen (`sorry`), nur die Verkettungen sind ausgeführt. Nichts davon ist geprüft; Prüfer E steht aus.

## Dateien

| Datei | Inhalt | SHA-256 (Stand Commit `331d8be`) |
|---|---|---|
| `lean/Can464/Challenge.lean` | Aussage-Datei, 121 Zeilen, importiert nur `Mathlib` | `6dfc2c1f…3672` |
| `lean/Can464/B2Chain.lean` | Gerüst Glieder 1 bis 11 und Verkettung, 291 Zeilen | `13554223…83e6` |
| `lean/Can464/B2Checks.lean` | Kontrollen, `#print`, `#print axioms`, 91 Zeilen | `e1797286…b919` |
| `behauptungen/b2-symbolschnitt-t-t2-q.md` | B2 Fassung 2 | `ef39fab1…e205` |

`Lemmas.lean`, `LemmaChecks.lean`, `DefinitionChecks.lean` und der Workflow sind unverändert.

## Aussage-Datei (Punkt 2 b)

| Vorgabe | Umsetzung |
|---|---|
| (1) aus B2 für `t >= q` | `b2_bound`: Voraussetzungen `2 <= q`, `q <= t`; Schluss `q^t <= N` und `dB2 t q <= q * lhsB2 t q (N − q^t)`. `lhsB2` ist die linke Seite von (1), `dB2` ist `D`. |
| ganze Zahlen | alles in `ℤ`; `y = x / q` und `r = y % s` sind `Int.ediv` und `Int.emod` (für `x >= 0`, `q, s > 0` gleich `⌊x/q⌋` und `y mod s`). |
| kein Infimum | `ca_4_6_4_ge_278`, `ca_5_7_5_ge_3295`: jedes `A` mit `IsCoveringArray N … A` hat `278 <= N` bzw. `3295 <= N`. `CAN` wird nicht definiert. |
| doppelte Zeilen erlaubt | Zeilen sind `A : Fin N → Fin k → Fin q`, wie in Runde 4; Definition `IsCoveringArray` unverändert. |
| 264 und 3150 folgen | `ca_4_6_4_ge_264` und `ca_5_7_5_ge_3150` sind **aus** 278 und 3295 bewiesen (`le_trans`, `norm_num`); offen nur über diese. |
| `count_bound` (F) | im Build belassen, im Docstring als **nicht verfolgt** gekennzeichnet. Grund: der Workflow (außerhalb des Zielordners) druckt ihn; Entfernen hätte eine Workflow-Änderung in dieser Runde verlangt. Wegnehmen zusammen mit der Workflow-Änderung in Runde 13. |
| Monotonie aus Satz B2 | eigener Satz `lhsB2_strictMonoOn` (streng steigend auf `x >= 0`). |

**Abweichung in der Form, nicht im Inhalt:** (1) lautet in B2 „`… >= D/q`“. In Lean steht „`D <= q * (…)`“, also mit
`q > 0` multipliziert, ohne Division. Das ist gleichwertig; Prüfer E soll es bestätigen.

## Gerüst (Punkt 2 c), `lean/Can464/B2Chain.lean`

| Glied | Lean-Satz | Inhalt |
|---|---|---|
| 0 | Definitionen `mult`, `IsFirst`, `holes`, `Line`, `OnLine`, `occ`, `Lsum`, `deg`, `Orient`, `Face`, `OnFace`, `faceRows`, `mF`, `aF`, `bF`, `Pfun`, `Gfun`, `holeRhs`, `symCount`, `cutRows`, `cut` | Gerade = freie Stelle `p` plus Werte an den übrigen Stellen (Σ-Typ); Fläche = Orientierung `p < h'` plus Werte an den übrigen `n − 2` Stellen |
| 1 | `glied1` | jedes Tupel kommt vor; `∑ (m − 1) = P − q^v`; genau `P − q^v` Nicht-Erstvorkommen; `q^v <= P` |
| 2 | `glied2_step`, `lhsB2_eq`, `glied2_lhs` | `G(u+1) − G(u) >= n(n − q) >= n`; `A(x) = t x + G(⌊x/q⌋)`; `A(x+1) − A(x) >= t` |
| 3 | `glied3_dedup`, `glied3_holes`, `glied3_lhs`, `holeRhs_eq`, `glied3_holeRhs` | verschiedene Zeilen mit gleicher Wortmenge und Stärke; `H` hängt nur von der Wortmenge ab; Übertragung von (1) und (2) |
| 4 | `glied4` | `ℓ = nM − L`, `∑ d = q(nM − L) − nM`, (3) |
| 5 | `glied5` | `m_F >= 1`, `∑ C(d, 2) = ∑ (a b − m)` |
| 6 | `glied6` | `∑ (2m − a − b) = (n − 1) L`, `qL <= (n − 1) L`, (4) |
| 7 | `glied7_faces`, `glied7_sq` | `∑ z_F = e` je Orientierung, `(a−1)(b−1) <= min(z, s)^2`; `∑ min(z, s)^2 <= se − P(e)` (reine Arithmetik) |
| 8 | `glied8` | (2) für jedes `CA(M; n − 2, n, q)`, `n − 1 >= q >= 2`, doppelte Zeilen erlaubt |
| 9 | `glied9` | Schnitt ist `CA(M; t − 1, t + 1, q)`, `M >= q^(t−1)`, bei seltenstem `α`: `e <= ⌊x/q⌋` |
| 10 | `glied10` | (S): `N − M − H <= (t + 1) x`, jede Spalte, jedes Symbol |
| 11 | `glied11_e`, `glied11_y` | `t x + G(e) >= D/q`; mit seltenstem `α` (1) |
| — | `b2_bound_of_glieder` | dieselbe Aussage wie `Can464.b2_bound`, **ausgeführt** aus `glied1` und `glied11_y` (Spalte 0, ein seltenstes Symbol über `Finite.exists_min`) |

Glieder 12 bis 14 stehen nicht im Gerüst: 12 und 13 sind die Aussagen 278 und 3295 der Aussage-Datei, 14 enthält
nur Vergleichsrechnungen (Runde 12).

Was das Gerüst **nicht** abbildet: das Belastungsverfahren von Glied 10 (nur dessen Ergebnis (S)) und das
Austauschverfahren von Glied 7 (nur dessen Ergebnis). Die Reihenfolge der Schnittzeilen ist die ursprüngliche
(`orderEmbOfFin`), die Restspalten sind über `c.succAbove` nummeriert. Ob die Aussagen der Glieder ihren
Prosa-Gliedern entsprechen, prüft Prüfer E.

## Kontrollen, `lean/Can464/B2Checks.lean`

Alle mit `decide +kernel` (kein `native_decide`):

- **Positiv:** `dB2 4 4 = 768`, `lhsB2 4 4 21 = 189`, `lhsB2 4 4 22 = 193` (Tabelle Glied 12);
  `dB2 5 5 = 12500`, `lhsB2 5 5 169 = 2483`, `lhsB2 5 5 170 = 2524` (Tabelle Glied 13);
  `Pfun 4 5 = 2`, `Gfun 5 4 5 = 105` (also `4·22 + 105 = 193`); `holes` der einen Zeile `000` hat 4 Wörter;
  im `CA(5; 2, 4, 2)` aus Runde 4 hat Symbol 0 in Spalte 0 genau 2 Zeilen.
- **Negativ:** `lhsB2 4 4 22 ≠ 192`, `lhsB2 5 5 170 ≠ 2500`, `Gfun 5 4 5 ≠ 104`, `holes … ≠ 3`, `cutRows … ≠ 3` – alle
  vom Kernel bestätigt, also unterscheidet die Kontrolle.
- Gegenproben mit falschem Wert als positive Behauptung wurden **nicht** in einem eigenen Lauf versucht (lokal kein
  Build möglich, siehe unten). Belegt ist nur, dass die richtigen Werte und die `≠`-Sätze bauen.

## B2 Fassung 2 (Punkt 2 d)

Zwei Sätze nach Prüfer D, Befund 2 (Glied 3: `x' >= 0`, `e' >= 0` aus Glied 1 am verkleinerten Array; Glied 5:
Geraden der beiden freien Richtungen durch Punkte von `F` liegen ganz in `F`). Korrekturtabelle im Kopf der Datei.
Der `diff` gegen den Entwurf zeigt genau diese zwei Zeilen.

## Build (Punkt 2 f)

- Workflow „can-464 Lean build“ unverändert, gestartet von Hand (`workflow_dispatch`) auf Zweig
  `claude/project-thread-ddne1w`.
- Lauf 6 (`46334823174`, Commit `dfe97ca`, 01:25:42–01:27:38 UTC): **grün**. `lake build` 9053 Jobs, `sorry` in
  Challenge (5: `b2_bound`, `lhsB2_strictMonoOn`, 278, 3295, `count_bound`) und B2Chain (19), sonst eine
  Linter-Warnung (`haveI` statt `have`), behoben in `331d8be`.
- Lauf 7 (`46335099935`, Commit `331d8be`, 01:28:30–01:30:24 UTC): **grün**, 9053 Jobs, nur die 24 `sorry`-Warnungen
  (5 Challenge, 19 B2Chain), keine weitere Warnung. https://github.com/Justus42/open-conjecture-targets/actions/runs/46335099935
- Lean 4.35.0 (`lean-toolchain` `leanprover/lean4:v4.35.0`), Mathlib `v4.35.0` = Commit `56a0058`
  (`lake-manifest.json`), Cache vom normalen Server (`lake exe cache get` im Lauf).
- Axiome laut Lauf: Kontrollen nur `propext`, `Classical.choice`, `Quot.sound` oder gar keine; alle offenen Sätze und
  `b2_bound_of_glieder` zusätzlich `sorryAx`, wie erwartet.
- **Lokal kein Build:** `cache.mathlib.org` aus der Sitzung gesperrt (403); der Ausweichweg über den Azure-Speicher
  aus Runde 4 wurde von der Umgebung abgelehnt und nicht weiter versucht. Lean selbst aus dem GitHub-Release
  `v4.35.0` geladen (SHA-256 `7289597a…68f6d`, wie Runde 4), aber ohne Mathlib nutzlos. Alle Builds also nur in Actions.

## Bericht

**Ergebnis:** Aussage-Datei für B2 (`b2_bound`, 278, 3295; 264 und 3150 daraus), Gerüst mit 19 offenen Sätzen zu den
Gliedern 1 bis 11 und B2 Fassung 2 liegen vor; der Build in Actions ist grün. Geprüft ist nichts davon.

**Belege:** Commits `a58f6e1` (Stand-Wache), `dfe97ca`, `331d8be`, `f9417cd`; Lauf 6
https://github.com/Justus42/open-conjecture-targets/actions/runs/46334823174, Lauf 7
https://github.com/Justus42/open-conjecture-targets/actions/runs/46335099935.

**Abweichungen und eigene Fehler:** (1) als `D <= q·(…)` statt `… >= D/q`; `count_bound` nicht entfernt, nur
gekennzeichnet; Zweigname `claude/project-thread-ddne1w` statt `can-464/R8-…` (Plattform); erster Lauf mit
Linter-Warnung; kein lokaler Build.

**Offen:** Prüfer E; Beweise ab Runde 9.

**Empfehlung:** weiter, wenn Prüfer E die Aussage-Datei und das Gerüst ohne Befund gegen B2 abgleicht.
