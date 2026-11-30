# R11-01 Stand-Wache vor Runde 11 (Stufe 3, Glieder 9 bis 11)

- **Datum:** 30.11.2026, 07:04–07:07 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 23d7331` **neu** (per `git ls-remote` 07:04 UTC; seit `ed85c95`: Merges #118, #119, nur `tools/` für Prüfläufe) | `table/lower_bounds.csv` und `tools/lower_bounds.py` unverändert. Positivkontrolle: Zeilen `4,4,6,7,257,R13` und `5,5,7,7,3126,R13`; `ca_table.csv` kleinster Wert 340 (`(4, 6, 4)`) und 4250 (`(5, 7, 5)`). |
| ca-tools, PR-Köpfe | bis #121 | neu #121 (`tools/external_array.py`, Tests), keine Schranke, keine dieser Zellen |
| `Justus42/covering-arrays-theory` | `main @ 39789da` | unverändert |
| arXiv-API | 07:05 UTC | Positivkontrolle `2510.17596` gefunden; neueste Treffer zu „covering array“ (17.11., 03.11.2026) und „orthogonal array“ + „lower bound“ (12.11.2026) unverändert |
| Websuche (1 Anfrage, 07:06 UTC) | Suchmaschinen-Antwort | nur bekannte Quellen (`1509.03547`, `1711.10040`, `1111.0587`, `2510.17596`, NIST-Tabellen); 278, 3295 und ein Lean-Projekt nicht gefunden |

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs.

**Empfehlung:** weiter mit Runde 11.
