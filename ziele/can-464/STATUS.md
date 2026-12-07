# Status: `CAN(4, 6, 4)`

Zuletzt geändert: 07.12.2026 (Auftrag LEAN-SATZ-D, Stufen 1 und 2); davor 06.12.2026 (LEAN-K4-REST, LEAN-AXIOM-GATE, LEAN-K4, LEAN-K3-C, LEAN-K3-B, LEAN-K3-A, LEAN-RL-RG, LEAN-R3-ORDNUNG), 01.12.2026 (nach Runde 17). Ältere Fassungen:
`archiv/STATUS-nach-R1.md`, `archiv/STATUS-bis-R13.md` (Runden 1–13, Stand-Wachen, Korrekturen, Verbrauch im Einzelnen).

- **Ziel ruht seit 01.12.2026 (Entscheidung Justus). LP-/Tripel-Linie geschlossen, 280 für (4,6,4) vermutet und geparkt.**
- **Stufe 3 abgeschlossen**, Budget verbraucht (6 von 6 Runden, 8 bis 13). Stufe 1 beendet. Stufe 2: Runde 14 = Runde 3
  von 6 (Entscheidung Justus).
- **Runde 14** (`versuche/r14-02-astra-lp-rechnung.md`): LP-Entwurf von GPT 6.2 Astra umgesetzt, Kontrollen bestanden.
  Für `(4, 6, 4)` liefert das Programm nicht mehr als 278 (LP allein 275, mit (1) als Vorfilter 278; IP
  in 30 Minuten bis 276 ausgeschlossen, 277 offen). Nach der vorab festgelegten Regel (unter 285)
  endet Stufe 2; es folgt der Meldeweg mit 278. Keine neue Aussage.
- **Runde 15** (Entscheidung Justus 30.11.2026; Fremdmodell Gemini als Autor, Abweichung von Protokoll 5.6 von Justus
  zugelassen): B3 als Kette (`behauptungen/b3-radius2-q-ungerade.md`, Glieder 0–10, nur mit `F(e)`), Rechnertest
  (`versuche/r15-02-b3-rechnertest.md`, a–e ohne Verletzung; Negativkontrolle `q = 4` trifft genau Glied 3; d) schwach,
  Lochschranke `q = 5`, `e > 0` fern vom RS-Array ungetestet), Prüfer H (`pruefvermerke/ph-b3.md`: alle 11 Glieder
  gelten, Belegart Herleitung plus Suche). +1 für ungerades q bekannt (Bespalov, arXiv 2008.13260,
  Korollar 1). Überschuss dort und in arXiv 2012.02183 nicht gefunden. JCTA-Fassung ungelesen. Kein Wort zu Neuheit.
  Kounias–Petros liefert nur das +1 und wird nicht besorgt (`versuche/r15-03-literaturabgleich-bespalov.md`).
- **Runde 15b, 15c** (`versuche/r15b-01-nachtrag.md`, `versuche/r15c-01-vermerke.md`): Teil d) lokale Suche; Lochschranke
  `q = 5`, `e > 0` bleibt ungetestete Lücke. A3 geparkt, Paar-LP nicht weiter, SDP über Tripel nicht begonnen. Zelle `(6,9,7)`:
  117650 folgt aus der Literatur (Bespalov) und fehlt in ca-tools (dort 117649), nicht gemeldet.
- **Runde 16** (Lean für B3, Runde 1 von höchstens 4; `versuche/r16-02-lean-b3.md`): Aussage-Datei
  `lean/Can464/B3Challenge.lean` für allgemeines ungerades `q` (Aussagen als `def … : Prop`, da der Workflow `sorry`
  außerhalb `Challenge.lean` verbietet). Ganze Kette B3 (Glieder 0–10) in `B3Chain.lean`, `B3Count.lean` ohne `sorry`;
  zuerst Glied 7 mit Gliedern 3–6, dann der Rest. Keine Aussage der Kette geändert (Abbruchregel nicht ausgelöst).
  Lokal Axiome nur `propext`, `Classical.choice`, `Quot.sound`; Actions-Läufe 19 und 20 grün (Lauf 20 = Endstand `bed0ef4`,
  runs/46512938964). Workflow prüft die B3-Axiome noch nicht (Entwurf `versuche/r16-vorbereitung/`, nur Justus).
  Kein Prüfer. Teil d) bleibt ungetestete Lücke im Vermerk.
- **Runde 17** (Auftrag Justus 01.12.2026, nach Merge PR 54–56): Lauf 21 auf `main @ 2cb8e99` grün, frischer Checkout,
  B3-Schritt bindet alle fünf Aussagen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`; kein `sorry` außer den 4 in
  `Challenge.lean` (runs/46581925351, Ausgabe `versuche/r17-lauf21-b3-schritt.txt`). **Prüfer I**
  (`pruefvermerke/pi-b3-lean-aussage.md`, nur Positivliste): alle fünf Lean-Aussagen und drei Definitionen sagen dasselbe wie
  Satz B3, Glied 0, Glied 10; nur harmlose Formabweichungen; Zahlen von Glied 10 nachgerechnet; 5.1 Punkt 1 „gestützt, soweit
  die Abschrift reicht“, Punkt 2 erfüllt, Punkt 3 nicht (eigene Formalisierung) und durch `ZIEL.md` Nr. 7, sinngemäß für B3,
  ersetzt. Daraufhin A7 **geprüft** (siehe Tabelle). Entscheidung Justus 01.12.2026: Ersatz für Punkt 3 gilt auch für B3
  (`ZIEL.md` Nr. 7 ergänzt), A7 bleibt geprüft. Schritte von Lauf 21 auf `main @ 2cb8e99` alle grün (vom Begleit-Chat über
  die GitHub-API nachgesehen, kein Prüfvermerk).
- **Auftrag LEAN-R3-ORDNUNG** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der
  Runden, kein Statuswechsel): `lean/Can464/R3OrderChallenge.lean` mit (L1) Untergrenze, (L2) Obergrenze, (L3) explizite
  Obergrenze für `k = t + r`; Beweise in `R3OrderChain.lean` ohne `sorry`, Axiome nur Standard, Lauf 25 grün
  (runs/47662487279). Kein Prüfer. Bericht `versuche/lean-r3-ordnung.md`.
- **Auftrag LEAN-RL-RG** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der Runden,
  kein Statuswechsel): `lean/Can464/RankLabelChallenge.lean` mit (RL1) Überdeckung und (RL2) Größe des Rang-Arrays mit
  Labels, (RG) Klassengrenze `|A_T| ≥ q^t + (q − 1) q^(t−2)`; Beweise in `RankLabelChain.lean` ohne `sorry`, Axiome nur
  Standard, Lauf 26 grün (runs/47670114320). Kein Prüfer. Bericht `versuche/lean-rl-rg.md`.
- **Auftrag LEAN-K3-A** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der
  Runden, kein Statuswechsel; Runde 1 von höchstens 3): `lean/Can464/K3CouplingChallenge.lean` mit abstraktem
  Paritätslemma, (2.4) und Kopplungsungleichung (4.1) `4q·H(r) + 2q·S(r) ≥ (q − 1)(q² − 1)`; Beweise in
  `K3CouplingParity.lean`, `K3CouplingChain.lean` ohne `sorry`, Axiome nur Standard, Lauf 27 grün
  (runs/47674961371). Negativkontrollen `q = 2` in Lean. Zeilengrenze Protokoll §10 laut Palomar je Datei. Kein
  Prüfer. Bericht `versuche/lean-k3-stufe-a.md`.
- **Auftrag LEAN-K3-B** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der
  Runden, kein Statuswechsel; Runde 1 von höchstens 4): `lean/Can464/K3FinChallenge.lean` mit (W), (6.1), Zerlegung
  `H = H_klein + H_groß`, (7.1), (7.2), Budgets (2.5)/(7.3) und K3-fin in Fassung (b) (polynomial, `ℚ`); Beweise in
  `K3FinTriangle.lean`, `K3FinChain.lean` ohne `sorry`, Axiome nur Standard, Lauf 29 grün (runs/47689507529).
  Positivkontrolle in Lean: kein `OA(q³; 3, q+2, q)` für ungerades `q ≥ 3` folgt aus K3-fin. Herleitung von
  Fassung (b) aus der Prosa ungeprüft. Kein Prüfer. Bericht `versuche/lean-k3-stufe-b.md`.
- **Auftrag LEAN-K3-C** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der
  Runden, kein Statuswechsel; Runde 1 von höchstens 2): `lean/Can464/K3LimitChallenge.lean` mit K3 in Fassung (c)
  `∀ c < 9/4, ∃ q₀, ∀ q ≥ q₀ ungerade, ∀ CA(N; 3, q+2, q): c·q⁷ ≤ (N − q³)⁵`; Beweis in `K3LimitChain.lean` aus
  `K3FinBound` nach K3_POLYNOM §3, ohne `sorry`, Axiome nur Standard, Lauf 30 grün (runs/47691251245). `liminf`-Form
  nicht gebaut (optional). Kein Prüfer. Bericht `versuche/lean-k3-stufe-c.md`.
- **Auftrag LEAN-K4** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der Runden,
  kein Statuswechsel; Runde 1 von höchstens 3): `lean/Can464/K4Challenge.lean` mit (M7) `3·H_groß(r) ≤ S(r)·h_b(r)`
  je Zeile und K4-fin `q³ < 9(N − q³)²` für ungerades `q ≥ 101`; Beweise in `K4Row.lean`, `K4Chain.lean` nach
  R1_EXPONENT_32 §5.1–§5.3 (wurzelfrei, `b = 2q/3`), ohne `sorry`, Axiome nur Standard, Lauf 32 grün
  (runs/47694030363). Grenzwertform (§5.4) nicht gebaut (optional). Kein Prüfer. Bericht `versuche/lean-k4.md`.
- **Auftrag LEAN-AXIOM-GATE** (06.12.2026, Auftrag aus covering-arrays-theory, Workflow-Änderung von Justus freigegeben;
  kein Beweis geändert, kein Statuswechsel): Workflow-Schritt direkt nach „Build“ lässt den Lauf scheitern, wenn eine
  `#print axioms`-Liste in `build.txt` etwas anderes als `propext`, `Classical.choice`, `Quot.sound` nennt oder 0 Zeilen
  gelesen werden; `build.txt` wird als Artefakt hochgeladen. `B2Checks`, `DefinitionChecks`, `LemmaChecks` drucken ihre
  Axiome jetzt selbst. Lauf 33 grün, 48 Zeilen (runs/47695255250); Negativkontrolle Lauf 34 rot bei eigenem Axiom und
  `sorryAx` (runs/47695273575). Ab jetzt je Lean-Auftrag volles `build.txt` als `versuche/<auftrag>-lauf<N>-build.txt.gz`
  mit SHA-256. Artefakt-Download hier gesperrt (Blob-Host), `build.txt` von Lauf 33 aus dem Job-Log rekonstruiert.
  Wegwerf-Zweig auf GitHub nicht löschbar (Justus). Kein Prüfer. Bericht `versuche/lean-axiom-gate.md`.
- **Auftrag LEAN-K4-REST** (06.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der Runden,
  kein Statuswechsel): `lean/Can464/K4RestChallenge.lean` mit K4-fin `q³ < 9(N − q³)²` ab ungeradem `q ≥ 81`, Korollar
  `q^(2t−3) < 9(N − q^t)²` für `t ≥ 3`, `k ≥ q + t − 1`, und Grenzwertform wurzelfrei (`∃ q₀`); Beweise in
  `K4RestChain.lean` (K4-Kette über Konstanten parametrisiert), `K4RestCorollary.lean` (Fasern), `K4RestLimit.lean`,
  ohne `sorry`, Axiome nur Standard, Lauf 35 grün, Gate 60 Zeilen (runs/47714264538); `build.txt` aus Job-Log
  rekonstruiert (`versuche/lean-k4-rest-lauf35-build.txt.gz`). ℝ-Fassung nicht gebaut. Kein Prüfer. Bericht
  `versuche/lean-k4-rest-bericht.md`.
- **Auftrag LEAN-SATZ-D, Stufe 1** (07.12.2026, Auftrag aus covering-arrays-theory, von Justus übergeben; außerhalb der
  Runden, kein Statuswechsel): `lean/Can464/DSmallChallenge.lean` mit Satz D `q³ + D(q) ≤ N` (ungerades `q ≥ 3`), Zusatz
  `q³ + 2q ≤ N` ohne Ebene der Ordnung `q ≥ 2`, beide mit Füredi als Annahme `FurediOutstanding q`, Füredi-frei
  `q³ + q ≤ N`, Lemma `triples`; Beweise in `DSmall{Triples,Cut,Count,Plane}.lean` ohne `sorry`, Axiome nur Standard,
  Lauf 36 grün, Gate 74 Zeilen (runs/47772019679); `build.txt` rekonstruiert (`versuche/lean-satz-d-lauf36-build.txt.gz`).
  Füredi ungelesen. Kein Prüfer. Bauplan `versuche/lean-satz-d-bauplan.md`, Bericht
  `versuche/lean-satz-d-bericht.md`.
- **Auftrag LEAN-SATZ-D, Stufe 2** (07.12.2026, Nachtrag E7; kein Statuswechsel): `FurediOutstanding q` für `q ≥ 2`
  aus `furedi_sane_deletion` (Gardiner, `renidrag/covering` @ `5f6e50d`, MIT, übernommen nach
  `DSmallFurediSane.lean`, 624 Zeilen, eine Beweiszeile angepasst); neue Aussagen `SatzDUnconditional`,
  `SatzDNoPlaneUnconditional` ohne Annahme (`DSmallFurediSaneChallenge.lean`), Stufe-1-Aussagen unverändert;
  Lauf 38 grün, Gate 83 Zeilen (runs/47795172680); `build.txt` rekonstruiert
  (`versuche/lean-satz-d-stufe2-lauf38-build.txt.gz`). Kein Prüfer. Bericht `versuche/lean-satz-d-stufe2-bericht.md`.
- **Nächster Schritt:** wartet auf Justus. Nichts nach außen; kein Wort zu Neuheit.
- **Letzte Stand-Wache:** 01.12.2026, 05:16–05:18 UTC (`versuche/r17-01-stand-wache.md`): kein Fund. ca-tools `main @ cdd9d91`,
  `table/lower_bounds.csv` neu geschnitten („Lower bounds at every k“), Werte der Zellen `(2,5,3)` 11, `(4,7,5)` 626, `(6,9,7)`
  117649, `(4,6,4)` 257, `(5,7,5)` 3126 unverändert; covering-arrays-theory `@ 2300435` unverändert; arXiv und Websuche ohne
  Neues (Belegart Suche).

## Aussagen

| Nr. | Aussage | Status | Beleg | Fundstelle |
|---|---|---|---|---|
| A4 | `CAN(4, 6, 4) >= 278` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** | Lean, Protokoll 5.1 Punkte 1, 2, 4; Punkt 3 ersetzt nach `ZIEL.md` Nr. 7 (Entscheidung Justus 29.11.2026, Punkt 2, bestätigt 30.11.2026) | `lean/Can464/Solution.lean`, `ca_4_6_4_ge_278` |
| A5 | `CAN(5, 7, 5) >= 3295` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** | wie A4 | ebenda, `ca_5_7_5_ge_3295` |
| A6 | Ungleichung (1) von B2 für `CAN(t, t + 2, q)`, `t >= q >= 2`, mit Monotonie | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** (in der Fassung von `b2_bound`: alle Größen in `ℤ`, (1) mit `q` multipliziert, doppelte Zeilen erlaubt) | wie A4 | ebenda, `b2_bound`, `lhsB2_strictMonoOn` |
| A1 | `CAN(4, 6, 4) >= 264` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** (als Folgerung aus A4) | wie A4; die Prosa-Kette B1 ist nicht formalisiert | ebenda, `ca_4_6_4_ge_264` |
| A2 | `CAN(5, 7, 5) >= 3150` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer C, E, F** (als Folgerung aus A5) | wie A1 | ebenda, `ca_5_7_5_ge_3150` |
| A7 | Satz B3: (B3) für `CAN(q − 1, q + 2, q)`, `q >= 3` ungerade, mit Monotonie; daraus `CAN(2, 5, 3) >= 11`, `CAN(4, 7, 5) >= 640`, `CAN(6, 9, 7) >= 117852` | **geprüft; Punkt 3 ersetzt durch Vergleichsprüfer I** (in der Fassung von `B3Challenge.lean`: `x` und `L` in `ℤ`, wiederholte Zeilen erlaubt) | Lean, Protokoll 5.1 Punkte 1, 2, 4; Punkt 3 ersetzt nach `ZIEL.md` Nr. 7 (Entscheidung Justus 01.12.2026); Lauf 21; Prosa Prüfer H | `lean/Can464/B3Challenge.lean` (SHA-256 `b8853fdd…83d4`), `B3Chain.lean`: `b3Bound`, `b3StrictMono`, `b3Cell253`, `b3Cell475`, `b3Cell697` |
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
- A3 bleibt behauptet. Bei A7 hat Prüfer I nur die Abschrift des B3-Schritts gesehen, nicht den ganzen Lauf; Build und
  `sorry`-Freiheit hat der Koordinator im Log von Lauf 21 nachgesehen.
- Ansatz „Bitrades und Eigenwerte für B2“: eingeschätzt, nicht versucht, wenig Aussicht (Bericht
  `versuche/r15-03-literaturabgleich-bespalov.md`, Punkt 6).

## Verbrauch gesamt

| Bereich | Subagenten | Fremdmodell-Anfragen |
|---|---|---|
| Runden 1–14 und Prüfer A–F | 0 | 0 |
| Begleit-Chat | 0 | 6 abgerechnet: GPT 6.2 Sol 0,03 und 0,04 US-$, GPT 6.2 Astra 0,29, 0,21, 0,31 und 0,25 US-$ (zusammen 1,13 US-$); dazu 2 fehlgeschlagene Versuche (Berechnung unbekannt); dazu Gemini-App (Entwurf B3, Aufträge C, D; Kosten nicht beziffert). Angaben von Justus 30.11.2026. Nachtrag: GPT 6.2 Sol 0,10 US-$ (Gegenlesen der Kette B3, 30.11.2026, kein Fehler gefunden; das ist kein Prüfvermerk nach Abschnitt 5) |
| Runde 14 | 0 | 0; Dauer 11:51–12:35 UTC, LP unter 2 s je Zelle, IP `(4,6,4)` 30 Minuten |
| Runde 15 | 1 (Prüfer H, 12 Minuten) | 0; Dauer 17:11–17:35 UTC, Rechnungen zusammen unter 3 Minuten auf einem Kern |
| Runde 15b | 0 | 0; Dauer 18:12–18:45 UTC, Rechnung 25 Minuten auf einem Kern (davon 25 ohne Ergebnis) |
| Runde 15c | 0 | 0; Dauer 19:57–20:20 UTC, Rechnung 18 Minuten auf einem Kern |
| Runde 16 | 0 | 0; Dauer 20:36–21:10 UTC, lokale Lean-Builds je unter 1 Minute, 2 Actions-Läufe |
| Runde 17 | 1 (Prüfer I, 2,5 Minuten) | 0; Dauer 05:16–05:30 UTC, 1 Actions-Lauf (Lauf 21, etwa 3 Minuten) |

Einzelheiten je Runde: `archiv/STATUS-bis-R13.md`, Abschnitt „Verbrauch“.
