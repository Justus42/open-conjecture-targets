# R17-01 Stand-Wache vor Runde 17 (Prüfer für B3 in Lean)

- **Datum:** 01.12.2026, 05:16–05:22 UTC. Zuerst und vor den übrigen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Die unteren Schranken der Zellen von B3 (`(2,5,3)`, `(4,7,5)`,
  `(6,9,7)`) und von `(4,6,4)`, `(5,7,5)` sind in ca-tools unverändert. Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ cdd9d91` (30.11.2026, 22:02 −0600; neu seit `911b6f4`: PR #124, #125, #127–#135, #137; veröffentlichte Konstruktionen, Gutschriftregeln, „Lower bounds at every k“) | `table/lower_bounds.csv` und `tools/lower_bounds.py` **geändert** (Schranken jetzt für jedes `k`, Zeilenbereiche neu geschnitten). Die fünf Zeilen sind im Wert gleich: `2,3,5,5,11,R5`; `4,4,6,7,257,R13`; `4,5,7,7,626,R14`; `5,5,7,7,3126,R13`; `(6,9,7)` liegt jetzt in `6,7,7,11,117649,R0` (vorher `6,7,8,11`). Keine Regel über `q^t + 1` für diese Zellen |
| `Justus42/covering-arrays-theory` | `main @ 2300435` unverändert | — |
| `Justus42/ca-tools` | `HEAD @ 083a093` unverändert | nur festgehalten |
| arXiv-API | 05:18 UTC | Positivkontrolle `2510.17596` gefunden. Neueste Treffer zu „covering array“ + „lower bound“, „covering arrays“, „orthogonal array“ + „covering“: 17.11.2026 und 03.11.2026 wie in R16, nichts Neues |
| Websuche (2 Anfragen) | 05:20 UTC | keine Treffer zu `CAN(4,7,5)` über 626 oder einer Radius-2-Schranke; kein fremdes Lean-Projekt zu Covering Arrays (nur Covering Codes, `florath/covering-codes-lean`, wie in R16) |

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs, coveringarraytools.org (nicht versucht).

**Empfehlung:** weiter mit Runde 17.
