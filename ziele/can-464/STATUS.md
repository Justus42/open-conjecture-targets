# Status: `CAN(4, 6, 4)`

Zuletzt geändert: 30.11.2026 (nach Runde 14, Rechenrunde Astra-LP; Entscheidung Justus 30.11.2026). Ältere Fassungen:
`archiv/STATUS-nach-R1.md`, `archiv/STATUS-bis-R13.md` (Runden 1–13, Stand-Wachen, Korrekturen, Verbrauch im Einzelnen).

- **Stufe 3 abgeschlossen**, Budget verbraucht (6 von 6 Runden, 8 bis 13). Stufe 1 beendet. Stufe 2: Runde 14 = Runde 3
  von 6 (Entscheidung Justus).
- **Runde 14** (`versuche/r14-02-astra-lp-rechnung.md`): LP-Entwurf von GPT 6.2 Astra umgesetzt, Kontrollen bestanden.
  Für `(4, 6, 4)` liefert das Programm nicht mehr als 278 (LP allein 275, mit (1) als Vorfilter 278; IP
  in 30 Minuten bis 276 ausgeschlossen, 277 offen). Nach der vorab festgelegten Regel (unter 285)
  endet Stufe 2; es folgt der Meldeweg mit 278. Keine neue Aussage.
- **Nächster Schritt:** wartet auf Justus. Nichts nach außen, keine Einreichung.
- **Letzte Stand-Wache:** 30.11.2026, 11:51–11:58 UTC (`versuche/r14-01-stand-wache.md`): ca-tools `main @ 7f522b4`
  unverändert; covering-arrays-theory `@ 71eab59` ohne Bezug; arXiv ohne Neues. Bush 1952 gibt nur `q^t + 1`;
  coveringarraytools.org gesperrt (403). 278 und 3295 nirgends gefunden (Belegart Suche).

## Aussagen

| Nr. | Aussage | Status | Beleg | Fundstelle |
|---|---|---|---|---|
| A4 | `CAN(4, 6, 4) >= 278` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** | Lean, Protokoll 5.1 Punkte 1, 2, 4; Punkt 3 ersetzt nach `ZIEL.md` Nr. 7 (Entscheidung Justus 29.11.2026, Punkt 2, bestätigt 30.11.2026) | `lean/Can464/Solution.lean`, `ca_4_6_4_ge_278` |
| A5 | `CAN(5, 7, 5) >= 3295` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** | wie A4 | ebenda, `ca_5_7_5_ge_3295` |
| A6 | Ungleichung (1) von B2 für `CAN(t, t + 2, q)`, `t >= q >= 2`, mit Monotonie | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** (in der Fassung von `b2_bound`: alle Größen in `ℤ`, (1) mit `q` multipliziert, doppelte Zeilen erlaubt) | wie A4 | ebenda, `b2_bound`, `lhsB2_strictMonoOn` |
| A1 | `CAN(4, 6, 4) >= 264` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** (als Folgerung aus A4) | wie A4; die Prosa-Kette B1 ist nicht formalisiert | ebenda, `ca_4_6_4_ge_264` |
| A2 | `CAN(5, 7, 5) >= 3150` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** (als Folgerung aus A5) | wie A1 | ebenda, `ca_5_7_5_ge_3150` |
| A3 | Formel (F) aus B1 für `CAN(t, t + 2, q)` | behauptet | Prosa (Prüfer A, B); in Lean nicht bewiesen, `count_bound` in Runde 13 entfernt | `behauptungen/b1-zaehlschranke-t-t2-q.md` |

**Belege für „geprüft“:**
- Aussage-Datei `lean/Can464/Challenge.lean` (SHA-256 `2ba467f9…f0`), eigene Formalisierung (nicht aus
  formal-conjectures). Beweise in `lean/Can464/Solution.lean`, an die Aussagen per `rfl` gebunden, Kette in `B2Chain.lean`.
- Lauf 18 grün, frischer Checkout, Commit `719427f`, Lean 4.35.0, Mathlib `56a0058`, Cache
  `https://cache.mathlib.org/mathlib4-master`: https://github.com/Justus42/open-conjecture-targets/actions/runs/46381670382.
  Log `versuche/r13-lauf18-log.txt`. Kein `sorry` außer 4 in `Challenge.lean` (Aussagen), Axiome nur `propext`,
  `Classical.choice`, `Quot.sound`. Der Workflow schlägt seither bei `sorry`, fremden Axiomen und fehlender Bindung fehl.
- Prüfer: C (Aussage, `pruefvermerke/pc-aussage.md`), D (Prosa B2, `pd-b2.md`), E (Lean-Gerüst und Aussage, `pe-b2-lean.md`),
  F (Abschluss a–f, `pf-b2-lean-abschluss.md`). Fremdmodell-Lesung der Aussage: G (`pg-aussage-gpt-6.2-sol.md`, kein
  Befund, ändert keinen Status).
- Berichte: `versuche/r12-02-lean-verbindung.md`, `versuche/r13-02-aussage-und-workflow.md`.

## Offen

- Ob eine äußere Prüfstelle die Aufteilung `Challenge.lean` / `Solution.lean` annimmt, ist unbelegt (keine Einreichung).
- A3 bleibt behauptet.

## Verbrauch gesamt

| Bereich | Subagenten | Fremdmodell-Anfragen |
|---|---|---|
| Runden 1–14 und Prüfer A–F | 0 | 0 |
| Begleit-Chat | 0 | 6 abgerechnet: GPT 6.2 Sol 0,03 und 0,04 US-$, GPT 6.2 Astra 0,29, 0,21, 0,31 (Ideen B3) und 0,25 US-$ (LP-Entwurf) (zusammen 1,13 US-$); dazu 2 fehlgeschlagene Versuche (Berechnung unbekannt). Sol 0,04 stand schon hier, nicht doppelt gezählt |
| Runde 14 | 0 | 0; Dauer 11:51–12:35 UTC, LP unter 2 s je Zelle, IP `(4,6,4)` 30 Minuten |

Einzelheiten je Runde: `archiv/STATUS-bis-R13.md`, Abschnitt „Verbrauch“.
