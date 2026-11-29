# R5-02 Lean-Hilfssätze zu den Gliedern 1, 2, 4, 5 und 9 von B1 (Stufe 3, Runde 5)

Datum: 29.11.2026, 22:40 UTC bis Commit dieses Berichts. Eine Sitzung, ohne Subagenten, ohne
Fremdmodell. Grundlage: B1 Fassung 2 (`behauptungen/b1-zaehlschranke-t-t2-q.md`), `main @ d0316ee`.

## Ergebnis

Die formelunabhängigen Glieder 1, 2, 4, 5 und 9 sind in `lean/Can464/Lemmas.lean` bewiesen, ohne
`sorry`, ohne `native_decide`; `#print axioms` zeigt für jeden Satz nur `propext`, `Classical.choice`,
`Quot.sound`. Beleg ist allein der Actions-Lauf (siehe unten). Der Schluss (Glieder 10 bis 16) und
die Glieder 3, 6, 7, 8 sind nicht formalisiert; `Challenge.lean` ist unverändert.

## Was genau bewiesen ist (Lean-Namen im Namensraum `Can464.Lemmas`)

Wörter sind Funktionen `Fin k → Fin q`, Zeilen `A : Fin N → Fin k → Fin q` (doppelte Zeilen erlaubt).
`hammingDist` ist der Hamming-Abstand aus Mathlib. Ungeordnete Paare `{i, j}` sind als `(i, j)` mit
`i < j` geschrieben (`pairs N`).

| Glied | Lean | Aussage |
|---|---|---|
| 1 | `card_ball1` | Kugel `ball1 r = {w : d(w, r) <= 1}` hat `1 + k * (q - 1)` Elemente, für jedes `r`. |
| 2 | `bonferroni` | `Σ_i |A_i| <= |A_1 ∪ … ∪ A_N| + Σ_{i<j} |A_i ∩ A_j|` für Teilmengen `A_i` einer endlichen Menge `W` (in ℕ, ohne Subtraktion). |
| 2 | `bonferroni_int` | dieselbe Ungleichung in der Form von B1, `Σ − Σ <= |∪|`, in ℤ. |
| 2 | `card_biUnion_le_card` | `|A_1 ∪ … ∪ A_N| <= |W|`. |
| 4 | `card_ball1_inter_of_dist_eq_zero`, `…_one`, `…_two`, `card_ball1_inter_of_three_le_dist` | `|B_i ∩ B_j|` ist `1 + k(q − 1)`, `q`, `2`, `0` für `d = 0, 1, 2, >= 3`. Für beliebiges `k`. |
| 5 | `card_agreeSets`, `agree_add_dist` | Zahl der `t`-Mengen, auf denen `r` und `s` übereinstimmen, ist `C(k − d, t)`; zusätzlich ohne Subtraktion: (Zahl gleicher Stellen) `+ d = k`. |
| 5 | `card_agreeSets_of_dist_eq_zero`, `…_one`, `…_two`, `card_agreeSets_of_three_le_dist` | für `k = t + 2`: `C(t + 2, t)`, `t + 1`, `1`, `0` bei `d = 0, 1, 2, >= 3`. |
| 9 | `double_count` | `Σ_{i<j} a_ij = Σ_{T, |T| = t} Σ_{u : T → Fin q} C(m_{T,u}, 2)`, mit `m_{T,u}` = Zahl der Indizes `i` mit `r_i|T = u` (`mult`). |
| Hilfssatz | `card_pairs_filter` | Zahl der Paare `i < j` mit beiden Indizes in `S` ist `C(|S|, 2)`. In Glied 2 und 9 benutzt. |

Abweichungen von der Prosa, alle nur Form:

- Glied 2 ist zuerst additiv in ℕ bewiesen (keine Subtraktion), die Fassung mit Minus folgt in ℤ.
  Der Beweis geht über `n <= [n >= 1] + C(n, 2)` statt über `n − C(n, 2) <= 1`; das ist dasselbe.
- Glied 4 und 5 sind je Abstand ein eigener Satz statt einer Fallunterscheidung in einem Satz.
- Glied 4, `d = 2`: Der Beweis zeigt `B_i ∩ B_j = {u1, u2}` mit `u1 = r_i` mit `r_j` an `p`,
  `u2 = r_i` mit `r_j` an `p'`, wie in B1.
- In `card_ball1` steht `q - 1` in ℕ. Das schneidet nur bei `q = 0` ab; dann gibt es für `k >= 1`
  kein Wort und für `k = 0` ist der Term `k * (q - 1) = 0`. Die Aussage ist also in allen Fällen wahr.
- In `card_agreeSets` steht `k − d` in ℕ; `d <= k` gilt immer, `agree_add_dist` sagt dasselbe ohne
  Subtraktion.

## Kontrollen (`lean/Can464/LemmaChecks.lean`)

Damit die Definitionen `ball1` und `agreeSets` das Gemeinte zählen, rechnet der Kern kleine Fälle aus
(`decide +kernel`, kein `native_decide`):

- Positiv: Kugel um `00` über 3 Symbolen hat 5 Wörter (Glied 1: `1 + 2 · 2`); Kugeln um `000` und
  `012` teilen 2 Wörter (Glied 4, `d = 2`); um `000` und `001` teilen 3 = `q` (Glied 4, `d = 1`);
  `000` und `001` stimmen auf 2 = `t + 1` einzelnen Spalten überein (Glied 5, `t = 1`, `d = 1`).
- Negativ: Der Kern beweist, dass falsche Werte falsch sind (`≠ 4` statt 5 bei Glied 1, `≠ 3` statt 2
  bei Glied 5). Die Kontrollen unterscheiden also.

Am Ende der Datei stehen `#print axioms` für alle 16 Sätze aus `Lemmas.lean` und alle 6 Kontrollen.
Die Ausgabe erscheint im Build-Log, weil der Workflow auf `main` nur die Sätze aus Runde 4 abfragt.

## Build

- **Beleg (zählt):** Actions-Lauf „can-464 Lean build“ Nr. 5, **grün**, frischer Checkout von Zweig
  `claude/project-thread-ojghik` @ `c2f5db9`, 22:47:57–22:49:49 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46319771501. Lean 4.35.0 (`eb6cafb`),
  Mathlib `56a0058`, Cache von `https://cache.mathlib.org/mathlib4-master` (normaler Server, 9031 Dateien).
  Log: `Build completed successfully (9051 jobs)`; `declaration uses sorry` nur Challenge Z. 50, 60, 65;
  alle 22 neuen Sätze: `[propext, Classical.choice, Quot.sound]`. Lauf 4 rot, siehe unten.
- Lokal (zählt nicht, nur Entwicklung), 22:46 UTC: `Build completed successfully (9051 jobs)`, nur die drei
  bekannten `sorry`-Warnungen in `Challenge.lean` (Zeilen 50, 60, 65).
- Lokale Quellen wie in Runde 4 (Entscheidung Justus 29.11.2026, Punkt 1): Lean aus dem GitHub-Release
  `leanprover/lean4` `v4.35.0`, Datei `lean-4.35.0-linux.zip`, SHA-256
  `c8531faaa4a93d5a4dae0c742cbc1bd42a2993594d02f93a9d629ebf299fb2c8` (die `.tar.zst` aus Runde 4 ließ sich
  hier nicht entpacken, `zstd` fehlt); Mathlib-Cache aus `https://lakecache.blob.core.windows.net/mathlib4-master`.
  Mathlib-Commit `56a005855ea17e0b0958f73ec801ae140b0a1679` (Tag `v4.35.0`, aus `lake-manifest.json`).

| Datei | Zeilen | SHA-256 |
|---|---|---|
| `lean/Can464/Lemmas.lean` | 470 | `fdc22efc99345d19080a2af09e1ea21a55e0c0eaf6c1a926cf52d2f06500e47c` |
| `lean/Can464/LemmaChecks.lean` | 68 | `9f836545f1762b99e33206e897234a5eaa040a5ea41f03ba124f26b54c1597d6` |

## Bericht

**Ergebnis:** Glieder 1, 2, 4, 5 und 9 sind in Lean ohne `sorry` bewiesen, Axiome nur die drei
erlaubten. Belegt erst durch den Actions-Lauf Nr. 5.

**Belege:** Commits `9111db2` (Stand-Wache), `1b2862a` (Lean), `4fb62d3` (#27 eingemischt); Läufe Nr. 4 (rot) und 5.

**Abweichungen und eigene Fehler:**
- Lauf 4 (auf `1b2862a`, Zweig nur auf `main` aufgebaut) war **rot**: Die `native_decide`-Sperre im Workflow
  sucht das Wort auch in Kommentaren und traf den Kommentar in `DefinitionChecks.lean` (auf `main`) und
  einen eigenen Kommentar in `LemmaChecks.lean`. Behoben: Zweig `claude/project-thread-pwe4wf-r4b`
  (PR #27, offen) eingemischt (Commit `4fb62d3`), der den Kommentar in `DefinitionChecks.lean`, das
  `sorry`-Suchmuster und die `#print`-Ausgabe der Aussagen bringt; eigener Kommentar umformuliert.
  Folge: Dieser PR enthält die Änderungen von #27, bis #27 gemergt ist. Nach dem Merge von #27 bleibt
  nur der eigene Teil.
- `#print axioms` steht in einer Bibliotheksdatei (`LemmaChecks.lean`). Ob Palomar das in einer
  Einreichung duldet, ist ungeprüft; vor Runde 8 in den Workflow verlegen.

**Offene Punkte:** Glieder 3, 6, 7, 8 (formelabhängig, kurz) und der Schluss 10 bis 16; ein Prüfer, der
diesen Code nicht geschrieben hat, hat die Aussagen nicht mit B1 verglichen.

**Empfehlung:** weiter, wie geplant mit Runde 6 (Lesesitzung).
