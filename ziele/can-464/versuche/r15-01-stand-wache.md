# R15-01 Stand-Wache vor Runde 15 (Behauptung B3)

- **Datum:** 30.11.2026, 17:13–17:20 UTC. Zuerst und vor den übrigen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Für die Zellen von B3 (`(2,5,3)`, `(4,7,5)`, `(6,9,7)`)
  und für `(4,6,4)`, `(5,7,5)` sind die unteren Schranken in ca-tools unverändert. Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 4f06702` (neu seit `7f522b4`, 6 Commits: Einreichungen binär `t = 8, 9`, Colbourn–Keri 2009, Neuerzeugung der Tabelle) | `table/lower_bounds.csv`: geändert nur 6 Zeilen in fremden Zellen (Bereichsgrenzen `k`). Unverändert: `4,4,6,7,257,R13`; `5,5,7,7,3126,R13`; `4,5,7,7,626,R14` (Kounias–Petros 1975); `6,7,8,11,117649,R0`; `2,3,5,5,11,R5`. `ca_table.csv`: `(4,7,5)` 825, `(6,9,7)` 163268, `(4,6,4)` 340 |
| `Justus42/ca-tools` | `HEAD @ 083a093` | nur festgehalten, nicht gelesen (Quelle laut `ZIEL.md` ist `chrispbsmolen/ca-tools`) |
| `Justus42/covering-arrays-theory` | `main @ cb22114` (neu seit `71eab59`: PR #89 bis #92) | Phase-8-Korrektur, Redundanz `t = 3`, Landkarte, Richtungsmengen, M3-TSPEC. Keine untere Schranke über `q^t + 1` für diese Zellen; `docs/LANDKARTE.md` führt CAN464-UG als offen und `BL-OA` (`q^t + 1`) |
| arXiv-API | 17:15 UTC | Positivkontrolle `2510.17596` gefunden. Neueste Treffer zu „covering array“, „orthogonal array“ + „lower bound“, „MDS code“ + „covering radius“: nichts zu Schranken über `q^t` bei `k = q + 2` in den letzten 90 Tagen |
| Websuche (2 Anfragen) | 17:17 UTC | keine Treffer zu `CAN(4,7,5)`, `CAN(6,9,7)` oder einer Radius-2-Schranke; kein fremdes Repo zu diesen Zellen (gefunden nur `florath/covering-codes-lean`, Covering Codes, nicht Covering Arrays; nicht geklont) |

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs, coveringarraytools.org (nicht erneut versucht,
in R14 gesperrt). Kounias–Petros 1975 ungelesen (Entscheidung Justus: vorerst nicht besorgen).

**Empfehlung:** weiter mit Runde 15.
