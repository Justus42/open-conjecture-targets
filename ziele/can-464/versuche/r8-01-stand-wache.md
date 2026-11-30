# R8-01 Stand-Wache vor Runde 8 (Stufe 3, Vortest B2)

- **Datum:** 30.11.2026, 01:08–01:12 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. (1), (2), 278 und 3295 in keiner Quelle; kein fremdes Lean- oder GitHub-Projekt zu
  `CAN(t, t + 2, q)`. Keine Abbruchregel greift. Belegart der Negativbefunde: **Suche** (schließt nichts aus).

## Gelesene Stände

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 7b924c6` (per `git ls-remote` 01:08 UTC, frischer Klon) | unverändert seit R7. Positivkontrolle: `table/lower_bounds.csv` Zeilen `4,4,6,7,257,R13` und `5,5,7,7,3126,R13`; `table/ca_table.csv` 340 (`(4, 6, 4)`) und 4250 (`(5, 7, 5)`; dazu eine ältere Zeile 4375). |
| ca-tools, PR-Köpfe | `refs/pull/*` bis #117 | neu #116 (`submissions/smolen-2026-11-cphf3stage-g6/`, `t = 5`, `v = 3`) und #117 (`submissions/vanhorn-t5-k8-v3-2026-11/`, `CA(381; 5, 8, 3)`). Keine dieser Zellen, keine Schrankendatei. |
| `Justus42/covering-arrays-theory` | `main @ 39789da` **neu** (seit `5821cff`: PR #82, 3 Commits) | nur `STATUS.md`, `docs/RUN_LOG.md`, `docs/phase8/` (Einreichung Paket 3 bei ca-tools #113). Keine untere Schranke, nichts zu dieser Zelle. |
| arXiv-API | 01:10 UTC | Positivkontrolle `id_list=2510.17596` gefunden. Neueste Treffer zu „covering array(s)“ 17.11. und 03.11.2026 (bekannt, ohne Bezug); „orthogonal array“ + „lower bound“ zuletzt 12.11.2026 (MOLS, bekannt). |
| Websuche (2 Anfragen, 01:11 UTC) | Suchmaschinen-Antworten | nur bekannte Arbeiten (`1111.0587`, `1711.10040`, `2510.17596`, NIST-Tabellen); keine Schranke über `q^t + 1` für `CAN(t, t + 2, q)`, `t >= q >= 4`; kein Lean- oder GitHub-Projekt. |

## Nicht erreicht

- Palomar (entfällt), Text von Issues und PRs auf GitHub (nur Köpfe per `git`).

## Bericht

**Ergebnis:** Kein Fund; 257 / 340 und 3126 / 4250 unverändert. covering-arrays-theory hat neue Commits, nur zur
Einreichung von Paket 3.

**Belege:** dieser Commit; ca-tools `7b924c6`; covering-arrays-theory `39789da`.

**Abweichungen:** keine.

**Empfehlung:** weiter mit der Runde.
