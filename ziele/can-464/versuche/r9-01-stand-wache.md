# R9-01 Stand-Wache vor Runde 9 (Stufe 3, Glieder 1 bis 3)

- **Datum:** 30.11.2026, 05:04–05:09 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. (1), (2), 278 und 3295 in keiner Quelle; kein fremdes Lean- oder GitHub-Projekt zu
  `CAN(t, t + 2, q)`. Keine Abbruchregel greift. Belegart der Negativbefunde: **Suche** (schließt nichts aus).

## Gelesene Stände

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ ed85c95` **neu** (per `git ls-remote` 05:04 UTC, frischer Klon; seit `7b924c6`: Merges #116, #117 und ein Tabellen-Commit `dae916b`) | nur Einreichungen und Tabellen. `table/lower_bounds.csv`: 4 Zeilen geändert, alle anderer Zellen (`(2, 878, 3)`, `(3, 20, 2)`, `(3, 6448, 6)`, `(4, 30/29, 25)`). Positivkontrolle: Zeilen `4,4,6,7,257,R13` und `5,5,7,7,3126,R13` unverändert; `table/ca_table.csv` 340 (`(4, 6, 4)`) und 4250 (`(5, 7, 5)`; dazu ältere Zeile 4375). `tools/lower_bounds.py` unverändert. |
| ca-tools, PR-Köpfe | `refs/pull/*` bis #120 | neu #118 (`tools/consistency.py`, `tools/construction_cert.py`), #119 (`tools/check_submission.py`, `tools/external_array.py`), #120 (`submissions/vanhorn-gpu-ext-2026-11/`, Stärke 2 und 3). Keine dieser Zellen, keine Schrankendatei. |
| `Justus42/covering-arrays-theory` | `main @ 39789da` unverändert seit R8 | — |
| arXiv-API | 05:07 UTC | Positivkontrolle `id_list=2510.17596` gefunden. Neueste Treffer zu „covering array(s)“ 17.11. und 03.11.2026 (bekannt, ohne Bezug); „orthogonal array“ + „lower bound“ zuletzt 12.11.2026 (MOLS, bekannt). |
| Websuche (2 Anfragen, 05:08 UTC) | Suchmaschinen-Antworten | nur bekannte Arbeiten (`1111.0587`, `2510.17596`, `1703.05252`, `1708.07828`) und `2602.23860` (Februar 2026, binäre CA als Werkzeug für Netzwerk-Failover, ohne Bezug); keine Schranke über `q^t + 1` für `CAN(t, t + 2, q)`, `t >= q >= 4`; kein Lean- oder GitHub-Projekt. |

## Nicht erreicht

- Palomar (entfällt), Text von Issues und PRs auf GitHub (nur Köpfe per `git`).

## Bericht

**Ergebnis:** Kein Fund; 257 / 340 und 3126 / 4250 unverändert. ca-tools hat neue Commits, nur Einreichungen und
Schranken anderer Zellen.

**Belege:** dieser Commit; ca-tools `ed85c95`; covering-arrays-theory `39789da`.

**Abweichungen:** keine.

**Empfehlung:** weiter mit der Runde.
