# R18-01 Stand-Wache vor Runde 18 (Vorversuch „Tripel“)

- **Datum:** 01.12.2026, 08:42–08:50 UTC. Zuerst und vor den übrigen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ cdd9d91` (frischer `git clone`; über die GitHub-API ist das Repo in dieser Sitzung nicht freigegeben) | unverändert seit R17. `table/lower_bounds.csv`: `2,3,5,5,11,R5`; `4,4,6,7,257,R13`; `4,5,7,7,626,R14`; `5,5,7,7,3126,R13`; `6,7,7,11,117649,R0` wie in R17 |
| `Justus42/covering-arrays-theory` | `main @ 2300435` | unverändert |
| `Justus42/ca-tools` | `HEAD @ 083a093` | unverändert |
| arXiv-API | 08:44 UTC | Positivkontrolle `2510.17596` gefunden. Neueste Treffer zu „covering array“, „covering arrays“, „orthogonal array“ + „covering“, „covering array“ + „lower bound“: 17.11.2026, 03.11.2026 wie in R16/R17, nichts Neues |
| Websuche (2 Anfragen) | 08:45 UTC | keine Treffer zu SDP- oder Tripel-Schranken für Covering Arrays, nichts zu `CAN(4,6,4)` über 257; kein fremdes Lean-Projekt zu Covering Arrays (nur `florath/covering-codes-lean`, Covering Codes, wie bisher) |

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs, coveringarraytools.org (nicht versucht).

**Empfehlung:** weiter mit Runde 18.
