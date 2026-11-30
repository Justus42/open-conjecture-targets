# R16-02 Lean-Vortest B3 (Runde 16)

- **Datum:** 30.11.2026, 20:36–21:10 UTC (eine Sitzung, keine Subagenten, keine Fremdmodell-Anfragen).
- **Auftrag:** Entscheidung Justus 30.11.2026 (nach PR 53): Lean für B3, gestuft. Aussage-Datei nach Protokoll 10,
  zuerst allgemeines ungerades `q`; Reihenfolge nach Risiko (Glied 7 samt Gliedern 3 bis 6 zuerst); B2-Dateien
  unverändert wiederverwenden; Abbruch, wenn ein Glied in Lean eine andere Aussage braucht.
- **Ergebnis:** Die ganze Kette B3 (Glieder 0 bis 10) steht in Lean, **für allgemeines ungerades `q >= 3`**, ohne
  `sorry`, ohne `native_decide`. Bewiesen sind die fünf Aussagen der neuen Aussage-Datei: (B3), die Monotonie von `L`
  und die drei Zellen 11, 640, 117852. Die Abbruchregel (andere Aussage nötig) hat **nicht** gegriffen. Der Fall
  „nur `q = 5`“ wurde nicht gebraucht.
- **Was fehlt für „geprüft“:** Prüfer nach 5.1 Punkt 4 und Vergleichsprüfer nach `ZIEL.md` Nr. 7 (Aussage-Datei gegen
  Satz B3 und Glied 10); Axiom-Prüfung der B3-Sätze im Workflow (Entwurf liegt bei, Änderung unter `.github/` nur
  durch Justus). Bis dahin bleibt A7 „behauptet“ (Punkt 7 der Entscheidung).

## Dateien (alle neu, unter `lean/Can464/`)

| Datei | Inhalt | Zeilen |
|---|---|---:|
| `B3Challenge.lean` | Aussage-Datei: `IsCoveringArray` (wörtlich wie in `Challenge.lean`), `lhsB3`, `rhsB3`, Aussagen `B3Bound`, `B3StrictMono`, `B3Cell253`, `B3Cell475`, `B3Cell697`. Importiert nur Mathlib. SHA-256 `b8853fdd…83d4` | 82 |
| `B3Count.lean` | Zählung der Wörter nach ihren Abständen zu zwei Wörtern (Rekursion über die Spalten), Grundlage von Glied 4. Importiert nur Mathlib | 232 |
| `B3Chain.lean` | Glieder 0 bis 10 und Zusammenbau | ~1370 |

`Challenge.lean` (B2) unverändert, SHA-256 `2ba467f9…f0`. `Lemmas.lean`, `B2Chain.lean`, `Solution.lean`, Workflow
unverändert.

**Form der Aussage-Datei (Abweichung in der Form, nicht im Inhalt):** Die Aussagen stehen als `def … : Prop`, nicht
als `theorem … := sorry`. Grund: Der Workflow schlägt bei jedem `sorry` außerhalb von `Challenge.lean` fehl, und
`Challenge.lean` und der Workflow sind nicht zu ändern. Ein Prüfer muss also die fünf `def` gegen die Kette lesen und
prüfen, dass `b3Bound : B3Bound` usw. genau diese Typen tragen (der Workflow-Entwurf bindet sie per `example`).

## Glieder und Lean-Namen

| Glied | Aussage der Kette | Lean (`Can464.B3.…`) | Form |
|---|---|---|---|
| 0 | Begriffe | `Pd`, `Q3`, `Q2`, `sph2`, `Vset`, `d2`, `H2`, `H2_eq` | `P_δ` über Indexpaare `i < j` verschiedener Zeilen; `d_2` über Indizes (bei verschiedenen Zeilen dasselbe) |
| 1 | Symbolschnitt, (I.3) | `glied1` | wie Kette; Schnitt = `B2.cut` |
| 2 | (I.4) | `glied2` | wie Kette, wiederholte Zeilen erlaubt |
| 3 | (I.6), (I.7) | `glied3_identity`, `glied3_pointwise`, `glied3` | mit `q² − 1` multipliziert |
| 4 | Kugelgrößen, Tabelle | `glied4_sizes`, `glied4_B1B1`, `glied4_B1S2`, `glied4_S2S2` | alle Tabellenwerte als Gleichungen; Zählung über `cnt_eq` (`B3Count.lean`) |
| 5 | (I.8)–(I.10) | `glied5` | `q(q + 1)/2` als `C(q + 1, 2)` |
| 6 | (I.11), (I.12) | `glied6` | wie Kette |
| 7 | (I.13) `H_2 <= F(e)`, Differenz von `F` | `glied7` (aus (I.7)–(I.12)), `glied7_holes` (zusammengesetzt), `glied7_step`, `Fb3_eq` | Zertifikat der Algebra: siehe unten |
| 8 | wiederholte Zeilen | `glied8` | wie Kette (`B2.glied3_dedup`) |
| 9 | (I.15), (B3), `L` steigend | `glied9`, `lhsB3_strictMonoOn`, `b3StrictMono` | Monotonie gilt für alle `q >= 3` |
| 10 | drei Zellen | `cell…_of_bound`, `b3Cell253`, `b3Cell475`, `b3Cell697`; Werte `L(1) = 5`, `L(14) = 398`, `L(202) = 98386`, rechte Seiten 6, 500, 100842 per `decide` | wie Tabelle der Kette |
| Satz | (B3) | `b3Bound` | Spalte `0`, seltenstes Symbol |

**Glied 7, Rechenweg in Lean.** Die Kette gibt (I.14) als Zwischenschritt an; Lean geht direkt mit einer festen
Kombination: `(q² − 1)(F − H) = a7 + (q² − 1) a8 + 4(q − 1) a9 + 8 a10 + 48 b2 + 24(q − 1) b3 + q(3q − 5)(q − 1) P_1
+ 2(3q² − 8q + 1) P_2` plus Vielfache von (I.11), (I.12) (`a7 … a10`, `b2`, `b3` sind die Abstände in (I.7)–(I.10)
und in den Schranken für `Q_2`, `Q_3`). Vorab mit sympy geprüft; die Restkoeffizienten von `P_1`, `P_2` sind genau die
Differenzen aus der Kette (`(3q² − 5q)/(q + 1)` und `2(3q² − 8q + 1)/(q² − 1)`, mit `q² − 1` multipliziert). `P_4 >= 0`
wird nicht gebraucht, `P_3` fällt weg. Das ist ein anderer Rechenweg, keine andere Aussage.

**Glied 4, Rechenweg in Lean.** Statt Fallunterscheidungen je Tabellenzeile: Die Zahl der Wörter mit Abstand `a` zu
`u` und `b` zu `u'` hängt nur von der Zahl gleicher und ungleicher Spalten ab (`cnt_eq`, Induktion über die
Spaltenzahl); die Tabellenwerte ergeben sich daraus durch Auswerten (`fS_…`). Für `δ >= 4` bzw. `>= 5` Dreiecksungleichung.

## Belege

- Commits auf Zweig `claude/project-thread-msg3u5`: `5dd8f36` (Aussage-Datei, Glieder 3, 7), `d13e76a` (Glied 6),
  `5b5a2ff` (Glied 4), `1428ed4` (Glieder 5, 7 zusammengesetzt, 8), `bed0ef4` (Glieder 1, 2, 9, 10, Satz).
- Actions: Lauf 19 **grün** für `1428ed4` (20:59–21:01 UTC),
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46511870181. Lauf 20 **grün** für `bed0ef4`
  (21:05:15–21:07:50 UTC, frischer Checkout, Job 142180816107):
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46512938964. Im Log gebaut: `B3Challenge`, `B3Count`,
  `B3Chain`; `sorry`-Warnungen nur die 4 in `Challenge.lean`; B2-Prüfungen weiter grün.
  Der laufende Workflow baut alle Dateien unter `Can464/` und schlägt bei `sorry` außerhalb `Challenge.lean` und bei
  `native_decide` fehl; die Axiome der B3-Sätze prüft er **nicht** (nur die B2-Sätze).
- Lokal (zählt nicht): Lean 4.35.0 aus dem GitHub-Release `leanprover/lean4` `v4.35.0`, `lean-4.35.0-linux.zip`,
  SHA-256 `c8531faaa4a93d5a4dae0c742cbc1bd42a2993594d02f93a9d629ebf299fb2c8` (gleich Runden 5, 9); Mathlib-Cache
  `https://lakecache.blob.core.windows.net/mathlib4-master` (`cache.mathlib.org` von der Umgebung gesperrt), Mathlib
  `56a0058`. `lake build`: 9057 Jobs, `sorry` nur die 4 in `Challenge.lean`. `#print axioms` von `b3Bound`,
  `b3StrictMono`, `b3Cell253`, `b3Cell475`, `b3Cell697`, `glied7_holes`: je `[propext, Classical.choice, Quot.sound]`.
- Workflow-Entwurf `versuche/r16-vorbereitung/` (nicht aktiv): neuer Schritt bindet die fünf Aussagen per `example`,
  druckt die Definitionen und prüft die Axiome. Lokal getestet: echte Ausgabe grün; Negativkontrolle 1 (zusätzliches
  Axiom `fakeAx`) rot; Negativkontrolle 2 (falscher Beweis an `B3Cell475` gebunden) rot.

## Abweichungen und eigene Fehler

- Form der Aussage-Datei (`def … : Prop` statt `theorem … sorry`), Grund oben.
- Mehr als der Vortest: Nach Glied 7 habe ich die übrigen Glieder in derselben Sitzung gemacht (Reihenfolge nach
  Punkt 3 eingehalten). Das hat keine weitere Sitzung gekostet, aber die Runde ist größer als ein Vortest.
- Zweigname von der Plattform vorgegeben (`claude/project-thread-msg3u5`, nicht `can-464/R16-…`).
- Eigene Fehler unterwegs (behoben, ohne Folgen): Vorzeichen der Gleichungen im ersten Glied-7-Zertifikat,
  Faktor `2(q − 1)` statt `4(q − 1)` vor (I.9); beides vom Lean-Kern abgelehnt und korrigiert.

## Offen

1. Prüfer (5.1 Punkt 4) und Vergleichsprüfer für `B3Challenge.lean` (`ZIEL.md` Nr. 7 sinngemäß für B3). Nicht
   gestartet (keine Zusatz-Sitzungen ohne Rückfrage).
2. Workflow-Schritt für B3 (Entwurf `versuche/r16-vorbereitung/`) übernehmen: nur Justus.
3. Teil d) des Rechnertests bleibt als ungetestete Lücke im Vermerk (Entscheidung Justus); durch den Lean-Beweis
   wäre die Lochschranke für alle `e` abgedeckt, sobald er geprüft ist.
4. Zweites Programm nach 5.2 für die Zahlen von Glied 10: nicht nötig, wenn der Lean-Beweis geprüft ist (Werte per
   `decide` im Kern).

## Schätzung für den Rest

Lean-Arbeit an B3: keine mehr, außer Prüfer-Befunde. Rest: 1 Runde (Workflow-Übernahme durch Justus, Lauf, ein
Prüfer für 5.1 und Aussage-Vergleich). Damit 2 der 4 Runden des B3-Budgets.

## Bericht

**Ergebnis:** Satz B3 für alle ungeraden `q >= 3` und die drei Zellen (darunter `CAN(4, 7, 5) >= 640`) sind in Lean
ohne `sorry` bewiesen, lokal mit nur den drei erlaubten Axiomen; keine Aussage der Kette musste geändert werden.
**Belege:** Commits oben, Läufe 19 und 20 grün (Lauf 20 = Endstand `bed0ef4`). **Abweichungen:** Form der Aussage-Datei; Runde
größer als Vortest. **Offen:** Prüfer, Workflow-Schritt. **Empfehlung:** weiter mit einer Prüfrunde.
