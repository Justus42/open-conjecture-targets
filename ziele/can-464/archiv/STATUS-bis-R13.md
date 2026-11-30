# Status: `CAN(4, 6, 4)` (archiviert am 30.11.2026, Stand bis Runde 13; aktuell: `../STATUS.md`)

Zuletzt geändert: 30.11.2026 (Runde 13, Stufe 3 beendet: Abschluss, Prüfer F). Fassung nach Runde 1: `archiv/STATUS-nach-R1.md`.

- **Stufe:** 3 (Lean) seit 29.11.2026 vor Stufe 2 (Entscheidung Justus 29.11.2026, Punkt 1). **Seit 30.11.2026 auf B2
  umgestellt** (Entscheidung Justus 30.11.2026): Budget Stufe 3 höchstens 6 Runden (8 bis 13), Plan und Rückfallregel in
  `ZIEL.md`. Schluss von B1 nicht formalisiert, Hilfssätze aus Runde 5 bleiben liegen. Stufe 1 beendet (2 von 2 Runden).
- **Runde 4 (Vortest):** Stand-Wache ohne Fund; B1 Fassung 2 (nur Form); Lean-Projekt `lean/` baut lokal; Aussage-Datei
  `lean/Can464/Challenge.lean` mit offenen Beweisen; Kontrollen der Definition gelingen
  (`versuche/r4-02-lean-vortest.md`). Prüfer C: `pruefvermerke/pc-aussage.md`.
- **Build in Actions (Entscheidung Justus 29.11.2026, Punkt 3):** Lauf 3 von „can-464 Lean build“ **grün**,
  frischer Checkout von Zweig `claude/project-thread-pwe4wf-r4b` @ `f518234` (PR #27; Lean-Dateien gleich `main`
  bis auf einen Kommentar in `DefinitionChecks.lean`), 22:33–22:35 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46318469301. Lean 4.35.0 (`eb6cafb`),
  Mathlib `56a0058` (`v4.35.0`), Cache von `https://cache.mathlib.org/mathlib4-master` (normaler Server).
  Drei `sorry` (Challenge Z. 50, 60, 65), sonst keine Warnung. Axiome der Kontrollen: `propext`,
  `Classical.choice`, `Quot.sound`. `#print`: `q ^ t ≤ N ∧ have b … ; have C … ; have x … ; Ungleichung`, alle
  drei in `ℤ`; die Bindungen gehören nur zum zweiten Glied der Konjunktion. Das ist die Lesart von Prüfer C
  (`pc-aussage.md`, Befund 7). Lauf 1 rot (eigener Fehler: Kommentar traf die `native_decide`-Sperre), Lauf 2
  grün, aber die `sorry`-Liste meldete fälschlich „no sorry“; beides behoben.
- **Runde 5 (Hilfssätze):** Stand-Wache ohne Fund (`versuche/r5-01-stand-wache.md`). Glieder 1, 2, 4, 5, 9 in
  `lean/Can464/Lemmas.lean` ohne `sorry`, Kontrollen in `LemmaChecks.lean` (`versuche/r5-02-lean-hilfssaetze.md`).
  Lauf 5 **grün**, Zweig `claude/project-thread-ojghik` @ `c2f5db9`, 22:47:57–22:49:49 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46319771501; Lean 4.35.0 (`eb6cafb`), Mathlib
  `56a0058`, Cache `https://cache.mathlib.org/mathlib4-master`. `sorry` nur Challenge Z. 50, 60, 65; Axiome aller
  22 neuen Sätze: `propext`, `Classical.choice`, `Quot.sound`. Lauf 4 rot (`native_decide`-Sperre traf Kommentare;
  behoben durch Einmischen von PR #27 und Umformulieren). Kein Prüfer für die Hilfssätze. Schluss (10–16) offen.
- **Runde 7 (Stufe 2, Runde 2 von 6; Entscheidung Justus 30.11.2026):** Stand-Wache ohne Fund (`versuche/r7-01-stand-wache.md`).
  Entwurf B2 (Fremdmodell als Autor, Abweichung von Protokoll 5.6, entschieden von Justus) unverändert übernommen:
  `behauptungen/b2-symbolschnitt-t-t2-q.md` @ `297e032`, SHA-256 `220a5a5e…1e64` (PR #33). Prüfer D: alle Glieder 0–14 gelten
  (`pruefvermerke/pd-b2.md`, PR #34, Commit `6c7bb55`). Glied-Kontrolle 1–11 ohne Verstoß, Glieder 12–14 gleich Programm 2 aus R6
  (`versuche/r7-03-glied-kontrolle.md`). Runden 7 und 8 der Stufe 3 (Lean-Schluss für 264) bleiben aufgespart.
- **Runde 8 (Stufe 3, Runde 1 von 6, Vortest B2):** Stand-Wache ohne Fund (`versuche/r8-01-stand-wache.md`, Commit `a58f6e1`).
  B2 Fassung 2 (nur Form, zwei Sätze nach Prüfer D). Aussage-Datei `lean/Can464/Challenge.lean` auf B2 umgestellt
  (`b2_bound`, `lhsB2_strictMonoOn`, 278, 3295; 264 und 3150 daraus; `count_bound` als nicht verfolgt gekennzeichnet);
  Gerüst `lean/Can464/B2Chain.lean` (19 offene Sätze zu Gliedern 1–11, Verkettung `b2_bound_of_glieder` ausgeführt);
  Kontrollen `B2Checks.lean` (`versuche/r8-02-lean-vortest-b2.md`). Build in Actions: Lauf 6 grün (`dfe97ca`, mit
  Linter-Warnung), **Lauf 7 grün** (Zweig `claude/project-thread-ddne1w` @ `331d8be`, 01:28:30–01:30:24 UTC, ohne Linter-Warnung, nur `sorry`-Warnungen: 5 in Challenge, 19 in B2Chain; https://github.com/Justus42/open-conjecture-targets/actions/runs/46335099935). Lean 4.35.0, Mathlib `56a0058` (`v4.35.0`), Cache vom normalen Server. Prüfer E steht aus.
- **Runde 8, Prüfer E:** `pruefvermerke/pe-b2-lean.md` (PR #37), Abweichungen A1–A7, Formfehler F1. PR #35–#37 gemergt.
- **Runde 9 (Stufe 3, Runde 2 von 6, Glieder 1–3; Go Justus 30.11.2026):** Stand-Wache ohne Fund
  (`versuche/r9-01-stand-wache.md`). Glieder 1–3 ohne `sorry` (9 Sätze), Aussagen und `Challenge.lean` unverändert
  (`versuche/r9-02-lean-glieder-1-3.md`). **Lauf 8 grün** (`e23ac15`, https://github.com/Justus42/open-conjecture-targets/actions/runs/46358306548).
  Offen: 10 Sätze in B2Chain, 5 in Challenge. Bedingungen für Runde 10 (Punkt 2) erfüllt.
- **Runde 10 (Stufe 3, Runde 3 von 6, Glieder 4–8; bedingtes Go Justus 30.11.2026, Punkt 2):** Stand-Wache ohne Fund
  (`versuche/r10-01-stand-wache.md`). Glieder 4–8 ohne `sorry` (7 Sätze, darunter Lochschranke `glied8`), keine Aussage
  geändert, Punkt 3 nicht gebraucht (`versuche/r10-02-lean-glieder-4-8.md`). **Lauf 9 grün** (`7701082`,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46359653046), Axiome nur `propext`, `Classical.choice`,
  `Quot.sound`. **Rückfallregel greift nicht.** Offen: 4 Sätze in B2Chain (Glieder 9–11), 5 in Challenge. Kein Prüfer.
- **Runde 11 (Stufe 3, Runde 4 von 6, Glieder 9–11; Go Justus 30.11.2026 nach PR #38):** Stand-Wache ohne Fund
  (`versuche/r11-01-stand-wache.md`). Glieder 9–11 ohne `sorry` (`versuche/r11-02-lean-glieder-9-11.md`). **Lauf 10 grün**
  (`63ece96`, https://github.com/Justus42/open-conjecture-targets/actions/runs/46372932927). Offen: 0 Sätze in B2Chain,
  5 in Challenge. Bedingungen für Runde 12 erfüllt.
- **Runde 12 (Stufe 3, Runde 5 von 6, Verbindung; bedingtes Go Justus 30.11.2026, Punkt 2):** Stand-Wache ohne Fund
  (`versuche/r12-01-stand-wache.md`). `b2_bound`, `lhsB2_strictMonoOn`, 278, 3295, 264, 3150 und Glied 14 in neuer Datei
  `lean/Can464/Solution.lean` ohne `sorry`, je per `rfl` gleich der Aussage in `Challenge.lean` (`versuche/r12-02-lean-verbindung.md`).
  **Lauf 12 grün** (`aec9daf`, https://github.com/Justus42/open-conjecture-targets/actions/runs/46373772292), Axiome nur
  `propext`, `Classical.choice`, `Quot.sound`. Lauf 11 rot (eigener Fehler, gesperrtes Wort im Kommentar). `sorry`: 5 in
  `Challenge.lean` (mit Absicht), sonst 0. Kein Prüfer. Anhalten und berichten (Punkt 4).
- **Runde 13 (Stufe 3, Runde 6 von 6, Abschluss; Go Justus 30.11.2026 nach PR #39):** Stand-Wache ohne Fund
  (`versuche/r13-01-stand-wache.md`). `count_bound` aus `Challenge.lean` entfernt (PR #40); Workflow schlägt fehl bei `sorry`
  außerhalb von `Challenge.lean`, bei fremden Axiomen und bei fehlender `rfl`-Bindung (PR #41, Merge durch Justus);
  Negativkontrollen N1–N4 in Actions rot wie erwartet (`versuche/r13-02-aussage-und-workflow.md`). **Lauf 18 grün** am
  endgültigen Commit `719427f` (https://github.com/Justus42/open-conjecture-targets/actions/runs/46381670382; Lean 4.35.0,
  Mathlib `56a0058`, Cache `https://cache.mathlib.org/mathlib4-master`), Log `versuche/r13-lauf18-log.txt`.
  **Prüfer F** (`pruefvermerke/pf-b2-lean-abschluss.md`, PR #42): Punkte a–f bestätigt. Sein Befund B2 (5.1 Punkt 3 nicht
  erfüllt) ist für dieses Ziel durch `ZIEL.md` Nr. 7 ersetzt (Entscheidung Justus 29.11.2026, Punkt 2: eigener
  Vergleichsprüfer); diesen Vergleich haben Prüfer E und F (Punkt f) geleistet. Sein Befund B1 (Log fehlte im Commit)
  ist behoben (siehe Korrekturen). Damit 5.1 Punkte 1, 2, 4 und Ersatz für 3 erfüllt.
- **Stufe 3 beendet, Budget verbraucht.** Anhalten (Entscheidung Justus, Punkt 5). Nichts nach außen, keine Einreichung.

## Stand-Wache

| Datum | Ergebnis | nicht erreicht |
|---|---|---|
| 29.11.2026 (R1-01) | ca-tools `@ 1ca212f`: 257 (Bush) / 340; Zählargument nicht gefunden; keine Schranke `> q^t + 1` für `CAN(t, t + 2, q)` mit `t >= q >= 4` (CKRS Satz 8.1 gibt für `t = 3` mehr, z. B. 135 für `(3, 7, 5)`); niemand sichtbar dran | Palomar, Text von Issues/PRs |
| 29.11.2026, 18:09–18:15 UTC (R2-01, allein und zuerst, Commit `15ebff0`) | ca-tools `@ f5af2d9` unverändert (257 / 340, 3126 / 4250); Hiess–Kampel und Choi–Kim–Oh im Volltext: nur binär, kein Zählargument; „surjective codes“-Suche (Positivkontrolle bestanden) ohne Fund; 264 und Argument nicht gefunden; niemand sichtbar dran | Quistorff–Schlage-Puchta zunächst gesperrt, nach Upload gelesen (§7, nichts gefunden); Kostochka, Kounias–Petros (kein Volltext), Text von Issues/PRs |
| 29.11.2026, 19:39–19:41 UTC (R3-01, allein und zuerst, Commit `f1e7500`) | ca-tools `main @ f5af2d9` unverändert (per `git ls-remote` 19:39 UTC); Positivkontrolle: `lower_bounds.csv` liefert 257 (R13 Bush) für `(4, 6, 4)` und 3126 für `(5, 7, 5)`, `ca_table.csv` 340 und 4250; offene PR-Köpfe #106–#112 und 7 Nebenzweige: nur `submissions/`, keine dieser Zellen, keine Schrankendatei. arXiv-API (Positivkontrolle: 2510.13122 und 2510.17596 gefunden): neueste Treffer zu „covering array(s)“ vom 17.11. und 03.11.2026, beide ohne Bezug; zu „surjective code“ nichts Neues, zu „covering array number“ zuletzt 21.07.2026, zu „orthogonal array“ mit „lower bound“ zuletzt 12.11.2026 (MOLS), alle ohne Bezug. 264 und das Argument nicht gefunden | Palomar, Websuche (nicht gemacht, nur arXiv), Text von Issues/PRs; arXiv-Index für math.CO reicht bis 25.11.2026 |

| 29.11.2026, 21:45–21:48 UTC (R4-01, allein und zuerst, Commit `c9bc9e7`) | ca-tools `main @ f5af2d9` unverändert, Positivkontrolle 257 / 3126 bestanden; neuer PR-Kopf nur #113 (nur `submissions/`, keine dieser Zellen); covering-arrays-theory `@ 5821cff` nur obere Schranken; arXiv (Positivkontrolle 2510.17596) und 4 Websuchen ohne Neues; fremdes Lean-Repo `florath/covering-codes-lean` betrifft Überdeckungscodes, nicht CA. 264 und Argument nicht gefunden | Palomar, Text von Issues/PRs |
| 29.11.2026, 22:37–22:39 UTC (R5-01, allein und zuerst, Commit `9111db2`) | ca-tools `main @ 6e43245` **neu** (ein Commit, Einreichung `smolen-2026-11-cyclo-2`, `t = 3, 4`); `lower_bounds.csv` unverändert, Positivkontrolle 257 / 3126, beste Werte 340 / 4250 unverändert; PR-Köpfe wie R4; covering-arrays-theory `5821cff` unverändert; arXiv (Positivkontrolle 2510.17596) und 3 Websuchen ohne Neues. 264 und Argument nicht gefunden | Palomar, Text von Issues/PRs |
| 29.11.2026, 23:07–23:11 UTC (R6-01, allein und zuerst, Commits `73b362a`, `4649d81`) | ca-tools `main @ 6e43245` unverändert, Positivkontrolle 257 / 3126, beste Werte 340 / 4250; PR-Köpfe #106–#113 wie R5; covering-arrays-theory `5821cff` unverändert; arXiv (Positivkontrolle 2510.17596, 1111.0587) ohne Neues; `2611.05433` ohne Bezug (Kanten-Turánzahl im `k`-ären Torus). Zusätzlich gesucht: Ungleichungen (1)/(2) der Ideenanfrage (`versuche/openrouter/`) unter „surjective codes“, „partition matrices“, besetzte Geraden: nicht gefunden (Belegart Suche). 264 und Argument nicht gefunden | Palomar, Text von Issues/PRs; `combinatorics.org`, `uni-rostock.de` (Haas–Schlage-Puchta, „Codes via Partitions“) gesperrt, ungelesen. FQ 28-2 und Johnson–Entringer erst gesperrt, nach Upload gelesen (`versuche/r6-02-lesen.md`) |
| 30.11.2026, 00:33–00:37 UTC (R7-01, allein und zuerst, Commit `a2cfbf2`) | ca-tools `main @ 7b924c6` **neu** (11 Merges, nur `submissions/` und Website), `table/` und `tools/lower_bounds.py` unverändert, Positivkontrolle 257 / 3126, beste Werte 340 / 4250; covering-arrays-theory `5821cff` unverändert; arXiv (Positivkontrolle 2510.17596) und 2 Websuchen ohne Neues. EJC 16 R133 (Haas–Halupczok–Schlage-Puchta) und „Codes via Partitions“ (Haas–Schlage-Puchta–Quistorff) nach Upload ganz gelesen: nur Überdeckungscodes mit großem Radius. (1), (2), Zählung besetzter Geraden, 264, 278 nicht gefunden | Palomar, Text von Issues/PRs |
| 30.11.2026, 01:08–01:12 UTC (R8-01, allein und zuerst, Commit `a58f6e1`) | ca-tools `main @ 7b924c6` unverändert, Positivkontrolle 257 / 3126, beste Werte 340 / 4250; neue PR-Köpfe #116, #117 nur `submissions/`, andere Zellen; covering-arrays-theory `@ 39789da` **neu** (nur Einreichung Paket 3); arXiv (Positivkontrolle 2510.17596) und 2 Websuchen ohne Neues, kein fremdes Lean-Projekt | Palomar, Text von Issues/PRs |

## Aussagen

| Nr. | Aussage | Status | Belegart | Fundstelle |
|---|---|---|---|---|
| A1 | `CAN(4, 6, 4) >= 264` | geprüft | Folgerung aus A4 in Lean (`Solution.ca_4_6_4_ge_264`, `le_trans`); Lauf 18, Prüfer F. Die Prosa-Kette B1 dafür ist nicht formalisiert | `lean/Can464/Solution.lean`; früher `behauptungen/b1-zaehlschranke-t-t2-q.md`, Folgerung 2 |
| A2 | `CAN(5, 7, 5) >= 3150` | geprüft | Folgerung aus A5 in Lean (`Solution.ca_5_7_5_ge_3150`), sonst wie A1 | ebenda; früher B1, Folgerung 3 |
| A3 | allgemeine Fassung für `CAN(t, t + 2, q)`, nichttrivial für `t >= q` (Formel (F) aus B1) | behauptet | Prosa wie bisher (Prüfer A, B); in Lean nicht bewiesen, `count_bound` in Runde 13 entfernt | `behauptungen/b1-zaehlschranke-t-t2-q.md`, Satz und Folgerung 1 |
| A4 | `CAN(4, 6, 4) >= 278` | geprüft | Lean nach 5.1 mit Ersatz für Punkt 3 (`ZIEL.md` Nr. 7): `Solution.ca_4_6_4_ge_278` ohne `sorry`, per `rfl` an `Challenge.lean` gebunden, Axiome nur `propext`, `Classical.choice`, `Quot.sound`; Lauf 18 an `719427f`; Prüfer E und F (`pruefvermerke/pf-b2-lean-abschluss.md`) | `lean/Can464/Challenge.lean` (SHA-256 `2ba467f9…f0`), `lean/Can464/Solution.lean` |
| A5 | `CAN(5, 7, 5) >= 3295` | geprüft | wie A4, `Solution.ca_5_7_5_ge_3295` | ebenda |
| A6 | allgemeine Fassung (1) für `CAN(t, t + 2, q)`, `t >= q >= 2` | geprüft (in der Fassung von `b2_bound`) | wie A4, `Solution.b2_bound` und `Solution.lhsB2_strictMonoOn`. Gilt in der Lean-Fassung: alle Größen in `ℤ`, (1) mit `q` multipliziert, doppelte Zeilen erlaubt | ebenda |

Status A1, A2, A4–A6 „geprüft“ seit 30.11.2026 (Entscheidung Justus, Runde 13, Punkt 4: nur bei Bestätigung aller Punkte a–f durch Prüfer F). Gilt erst als belegt, wenn PR #40, #41 und #42 gemergt sind.

Kontrollen der Runde 2 (vom Autor der Kette selbst, keine Prüfung): Programm 1 an 124 Zellen von ca-tools
und 39 Literaturwerten nie über dem wahren Wert; Glied-Kontrolle an 5 optimalen Arrays und dem 340er:
alle Glieder gelten (`rechnung/ERGEBNIS-R2.md`). Programm 2 aus getrennter Sitzung: `r2-p2/`.
Status „behauptet“ seit 29.11.2026 (Entscheidung Justus, Runde 3, Punkt 5). A4–A6 „behauptet“ seit 30.11.2026 (Entscheidung
Justus, Runde 7, Punkt 5: nur weil Prüfer D alle Glieder bestätigt). Gilt erst als belegt, wenn PR #33 und #34 gemergt sind. Geprüfter Stand der Kette:
`main @ be1a586`. Gilt erst als belegt, wenn PR #19 und #20 gemergt sind.

## Korrekturen

| früher | später | Quelle |
|---|---|---|
| R1-01 und älter: siehe `archiv/STATUS-nach-R1.md` | unverändert gültig | — |
| Stand-Wache R1-01: „keine Schranke > `q^t + 1` für `q >= 4`“ | „keine Schranke > `q^t + 1` für `CAN(t, t + 2, q)` mit `t >= q >= 4`“; CKRS Satz 8.1 gibt für `t = 3` mehr (z. B. 135 für `(3, 7, 5)`) | Entscheidung Justus 29.11.2026, Punkt 5 |
| R1-01 §5: CKRS gelesen „S. 11–15, 22–24, 29–30“ | S. 11–15, 22–28 gelesen; S. 29/30 nur die Zeilen der Zellen; S. 29–36 nach „v“ durchsucht | R1-01 §8, §9.1; vereinheitlicht in Runde 2 |
| R2-01 Kopf: „etwa 18:10–18:40 UTC“ | 18:09–18:15 UTC (Commits `9d1a90a`, `15ebff0`) | Gegenprüfung Justus 29.11.2026 |
| Status nach Runde 2: „Vor dem Prüfer: Abgleich … Bis dahin ist ‚beide Programme stimmen überein‘ unbelegt.“ | Abgleich liegt vor: `rechnung/r2-abgleich/`, Commit `019cad2` (18:51 UTC), PR #17, 73 Zellen gleich | Entscheidung Justus 29.11.2026, Punkt 1 |
| B1 Fassung 1, Glied 2: „einer Menge `W`“ | Fassung 2: „einer endlichen Menge `W`“ | Vermerk F (`pruefvermerke/pf-b1-gpt-6.2-sol.md`), Entscheidung Justus 29.11.2026, Punkt 3 b |
| B1 Fassung 1, Glied 0: `CAN` nicht definiert | Fassung 2, neu 0.6: `CAN` als kleinstes `N`; Folgerungen 2 und 3 gelesen als „jedes CA hat `N >= …`“ | H1 (`pruefvermerke/pa-b1.md`), Punkt 3 b |
| B1 Fassung 1, Glied 7: „die beiden Bedingungen aus der Startlinie“ | Fassung 2: Bezug auf `ZIEL.md`, Abschnitt „Startlinie“, Punkt 3 | H2 (`pruefvermerke/pa-b1.md`), Punkt 3 b |
| R4-02: „Build in Actions steht aus“; lokaler Build als Beleg genannt | lokale Builds sind kein Beleg; Beleg ist Lauf 3 in Actions (oben) | Entscheidung Justus 29.11.2026, Punkt 1 |
| Workflow-Schritt „List open proofs“ meldete in Lauf 2 „no sorry“ | Suchmuster falsch (Lean schreibt `` `sorry` ``); ab Lauf 3 richtig, drei `sorry` | Lauf 2 und 3 |
| Status nach Runde 3: „Beide PRs [#19, #20] noch nicht gemergt“ | beide gemergt (`f026b5d`, `64bb0b7`) | `git log main` |
| B2 Fassung 1 (`297e032`), Glieder 3 und 5: zwei Kleinschritte stillschweigend | Fassung 2: zwei Sätze eingefügt, nur Form | Prüfer D, Befund 2; Entscheidung Justus 30.11.2026, Punkt 2 d |
| B2 Fassung 2, Zeile 31: verwaistes Bruchstück ``<!-- Beginn Entwurf -->$/,$p' … (keine Ausgabe).`` | entfernt (mit Leerzeile), sonst unverändert; SHA-256 jetzt `25350f77…74c` | Prüfer E, F1; Entscheidung Justus 30.11.2026, Punkt 6 |
| R13-02: Log von Lauf 18 als `versuche/r13-lauf18.log` (Commit `728723b`) | Datei war wegen `*.log` in `.gitignore` nicht committet; nachgereicht als `versuche/r13-lauf18-log.txt`, gleicher Inhalt (SHA-256 `b7349d4a…0413`) | Prüfer F, Befund B1 |
| Bericht Runde 2 an Justus: „etwa 30 Minuten“ | erster Teil 18:08–18:19 UTC, etwa 11 Minuten; Nachtrag siehe Verbrauch | Commit-Zeiten |

## Verbrauch

| Runde | Subagenten | Dauer | Fremdmodell-Anfragen |
|---|---|---|---|
| 1 | 0 (eine Sitzung) | etwa 60 Minuten mit zwei Nachträgen | 0 |
| 2, Sitzung Kette | 0 | 18:08–18:19 UTC und Nachtrag ab 18:47 UTC (Ende: Commit dieses Status) | 0 |
| 2, Sitzung Programm 2 | Angaben in `r2-p2/BERICHT.md` (dort zu berichtigen, siehe Gegenprüfung) | — | — |
| 3, Sitzung Stand-Wache und Status | 0 | 19:39–19:41 UTC (Commit `f1e7500`), Status ab 19:45 UTC bis Commit dieses Eintrags | 0 |
| 3, Prüfer A | 0 | Start nicht belegt; Läufe 19:43:58–19:44:12 UTC, Commit `b74afbf` 19:44:57 UTC | 0 |
| 3, Prüfer B | 0 | Auftrag 19:42:07 UTC (eigene Angabe), Commit `bc7e94a` 19:44:44 UTC | 0 |
| 3, gesamt | 0 (drei Thread-Sitzungen) | 19:39 UTC bis Commit dieses Eintrags | 0 |
| zwischen 3 und 4, Begleit-Chat | 0 | 29.11.2026, 21:06–21:12 MEZ | 1 (GPT 6.2 Sol über OpenRouter, 0,03 US-$; `pruefvermerke/pf-b1-gpt-6.2-sol.md`) |
| 4, Sitzung Vortest | 0 | 21:45 UTC bis Commit dieses Eintrags (Commits `c9bc9e7` 21:47, `a05af09` 21:50, `9c7b81e` 22:04 UTC); Nachtrag Actions 22:27–22:37 UTC (Commits `1a906a3`, `635c395`, `f518234`; Läufe 1–3, je etwa 2 Minuten) | 0 |
| 5, Sitzung Hilfssätze | 0 | 22:37 UTC bis Commit dieses Eintrags (Commits `9111db2` 22:39, `1b2862a` 22:46, `c2f5db9` 22:47 UTC; Läufe 4 und 5, je etwa 2 Minuten) | 0 |
| zwischen 5 und 6, Begleit-Chat | 0 | 29.11.2026, 23:46–23:52 MEZ (Batch) | 1 (GPT 6.2 Astra über OpenRouter, Ideenanfrage, 0,29 US-$; `versuche/openrouter/r5-astra-ideen-auftrag.md`), dazu 2 fehlgeschlagene Sofort-Versuche (HTTP 402 Monatslimit; Abbruch nach 230 s, Berechnung unbekannt). Abweichung von Protokoll 5.6, von Justus entschieden |
| 6, Sitzung Stand-Wache, Lesen, Programm 1 | 0 | 23:07 UTC bis Commit dieses Eintrags (Commits `73b362a` 23:11, `4649d81` 23:11 UTC, Läufe 23:15–23:36 UTC) | 0 |
| zwischen 6 und 7, Begleit-Chat | 0 | 30.11.2026, 00:58–01:11 MEZ (Batch) | 1 (GPT 6.2 Astra über OpenRouter, Entwurf B2, 0,21 US-$; `versuche/openrouter/r6-astra-b2-entwurf.md`). Abweichung von Protokoll 5.6, von Justus entschieden |
| 7, Sitzung Stand-Wache, Übernahme, Glied-Kontrolle, Status | 0 | 00:33 UTC bis Commit dieses Eintrags (Commits `a2cfbf2` 00:37:12, `297e032` 00:37:38 UTC; Läufe 00:40–Ende siehe `versuche/r7-03-glied-kontrolle.md`) | 0 |
| 7, Prüfer D (eigene Sitzung) | 0 | Läufe 00:40:50–00:41:08 UTC, Commit `6c7bb55` 00:42:17 UTC (eigene Angaben in `pd-b2.md`) | 0 |
| 8, Sitzung Stand-Wache, Vortest B2 | 0 | 01:08 UTC bis Commit dieses Eintrags (Commits `a58f6e1` 01:11, `dfe97ca` 01:25, `331d8be` 01:28 UTC; Läufe 6 und 7, je etwa 2 Minuten) | 0 |
| 9, Sitzung Stand-Wache, Glieder 1–3 | 0 | 05:04 UTC bis Commit dieses Eintrags (Commits `57a0f45` 05:09, `e23ac15` 05:14 UTC; Lauf 8 etwa 2 Minuten) | 0 |
| 10, Sitzung Stand-Wache, Glieder 4–8 | 0 (dieselbe Sitzung wie Runde 9) | 05:17 UTC bis Commit dieses Eintrags (Commits `6b3d2c2` 05:19, `7701082` 05:27 UTC; Lauf 9 etwa 2 Minuten) | 0 |
| 11, Sitzung Stand-Wache, Glieder 9–11 | 0 | 07:04 UTC bis Commit dieses Eintrags (Commits `e49cc03` 07:08, `bb4f814` 07:19, `63ece96` 07:20 UTC; Lauf 10 etwa 2 Minuten) | 0 |
| 12, Sitzung Stand-Wache, Verbindung, Vorbereitung 13 | 0 | 07:22 UTC bis Commit dieses Eintrags (Commits `7d56637` 07:24, `9bbaa36` 07:25, `aec9daf` 07:26 UTC; Läufe 11 und 12) | 0 |
| 13, Sitzung Stand-Wache, Aussage-Datei, Workflow | 0 | 08:11 UTC bis Commit dieses Eintrags (Commits `91302af` 08:12, `5329602`, Workflow-Zweig bis `719427f`; Läufe 13–18, je etwa 2 Minuten) | 0 |
| 13, Prüfer F (eigene Sitzung) | 0 | Angaben in `pruefvermerke/pf-b2-lean-abschluss.md` | 0 |
| Fremdmodell-Anfragen gesamt bis Runde 7 | — | — | 3 abgerechnet: GPT 6.2 Sol 0,03 US-$; GPT 6.2 Astra 0,29 und 0,21 US-$ (zusammen 0,53 US-$); dazu 2 fehlgeschlagene Sofort-Versuche (HTTP 402; Abbruch nach 230 s, Berechnung unbekannt) |
