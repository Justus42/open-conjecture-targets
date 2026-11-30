# R13-01 Stand-Wache vor Runde 13 (Stufe 3, Aussage-Datei und Workflow)

- **Datum:** 30.11.2026, 08:11–08:12 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 7f522b4` **neu** (per `git ls-remote` 08:11 UTC; seit `23d7331`: Merges #120, #122, 179 Dateien, nur `submissions/`, `table/` und Werkzeuge der Einreichungen) | `table/lower_bounds.csv` und `tools/lower_bounds.py` unverändert (`git diff --quiet`). Positivkontrolle: Zeilen `4,4,6,7,257,R13` und `5,5,7,7,3126,R13`. `ca_table.csv`: `(4, 6, 4)` 340, `(5, 7, 5)` 4250 wie vorher. Die neuen `claims.csv` (#120, #122) enthalten keine dieser Zellen. PR-Köpfe bis #122 (gemergt) |
| `Justus42/covering-arrays-theory` | `main @ 3a50317` **neu** (seit `f14a3ab`: PR #84) | nur `docs/phase9/CPHF_T6_EINREICHUNG.md`, `STATUS.md`. Keine Schranke zu diesen Zellen |
| arXiv-API | 08:11 UTC | Positivkontrolle `2510.17596` gefunden; neueste Treffer zu „covering array“ unverändert (17.11., 03.11.2026) |

Keine neue Websuche (letzte um 07:06 UTC in R11-01).

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs.

**Empfehlung:** weiter mit Runde 13.
