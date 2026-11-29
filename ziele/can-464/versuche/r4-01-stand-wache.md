# R4-01 Stand-Wache vor Runde 4 (Stufe 3, Vortest)

- **Datum:** 29.11.2026, 21:45–21:48 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7,
  Entscheidung Justus 29.11.2026, Punkt 3 a).
- **Ergebnis:** Weder die Schranke 264 noch das Zählargument von B1 in den erreichten Quellen. Niemand
  sichtbar mit diesem Ansatz an dieser Zelle. Keine Abbruchregel greift. Runde 4 läuft weiter.

## Gelesene Stände

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ f5af2d9` (per `git ls-remote` 21:45 UTC, frischer Klon) | unverändert seit Runde 3. Positivkontrolle: `table/lower_bounds.csv` liefert für `(t, v, k) = (4, 4, 6)` die Zeile `4,4,6,7,257,R13` (Bush) und für `(5, 5, 7)` `3126`; `table/ca_table.csv` 340 und 4250. |
| ca-tools, offene PRs | Köpfe bis #113; neu gegenüber Runde 3 nur #113 (`24dcfba`, 21:25 +0100) | #113 ändert nur `submissions/jeserigk-phase8-pkg3-2026-11/` (22 Arrays, `k = q + 2`, `q >= 9`), keine Schrankendatei, keine der Zellen `(4, 6, 4)`, `(5, 7, 5)`. Nebenzweige: dieselben 7 wie in Runde 3. |
| `Justus42/covering-arrays-theory` | `main @ 5821cff` (21:15 +0100) | Commits seit `968376d`: nur Phase-8-Pakete 2 und 3 (obere Schranken, Einreichungen). Nichts zu unteren Schranken in der Spalte `k = t + 2`. |
| arXiv-API | Abruf 21:47 UTC | Positivkontrolle: `id_list=2510.17596` liefert Hiess–Kampel. „covering array“ neueste Treffer 17.11. und 03.11.2026 (wie Runde 3), „covering arrays“ + „lower bound“ zuletzt 03.11.2026 (QI-Hypergraphen, ohne Bezug). Nichts Neues. |
| Websuche (4 Anfragen) | 21:46 UTC | `CAN(t, t+2, q)` Zählargument; „CAN(4,6,4)“ 264; „covering arrays lower bound lean github“; „surjective codes … 2026“. Treffer nur bekannte Arbeiten (CKRS 2010, Choi–Kim–Oh, Hiess–Kampel, Quistorff–Schlage-Puchta, Haas–Schlage-Puchta, Bai 2026). Die einzige „264“ ist eine obere Schranke für `CAN(7, 12, 2)`, anderes Thema. |
| Fremde Repos | 21:47 UTC | `florath/covering-codes-lean` (aus arXiv `2606.09600`, Lean 4, Überdeckungscodes, nicht Covering Arrays): geklont, letzter Commit `bbed9a6` vom 16.09.2026; kein Treffer für „covering array“ oder „surjective“ in `.lean`/`.md`. Kein anderes Projekt mit Bezug gefunden. |

## Nicht erreicht

- Palomar (entfällt, Ziel nicht aus formal-conjectures; nicht geprüft).
- Text von Issues und PRs auf GitHub (nur Köpfe per `git`).
- Websuche: nur Suchmaschinen-Antworten, Suchspur, keine neue Volltextlesung.

## Bericht

**Ergebnis:** Stand unverändert gegenüber Runde 3. 264 und das Argument nicht gefunden, keine Abbruchregel.

**Belege:** dieser Commit; ca-tools `f5af2d9`, PR-Kopf #113 `24dcfba`; covering-arrays-theory `5821cff`.

**Abweichungen:** keine. **Offene Punkte:** Issues/PRs im Browser (Justus). **Empfehlung:** weiter.
