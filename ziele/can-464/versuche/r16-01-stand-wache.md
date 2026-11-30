# R16-01 Stand-Wache vor Runde 16 (Lean-Vortest B3)

- **Datum:** 30.11.2026, 20:38–20:45 UTC. Zuerst und vor den übrigen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Für die Zellen von B3 (`(2,5,3)`, `(4,7,5)`, `(6,9,7)`)
  und für `(4,6,4)`, `(5,7,5)` sind die unteren Schranken in ca-tools unverändert. Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 911b6f4` (neu seit `4f06702`: PR #123, #126, Neuerzeugung der Tabelle; Gutschriften, Einreichungsprüfung mit `ca_count`) | `table/lower_bounds.csv` und `tools/lower_bounds.py` seit `4f06702` **unverändert** (`git diff` leer). Zeilen: `2,3,5,5,11,R5`; `4,4,6,7,257,R13`; `4,5,7,7,626,R14`; `5,5,7,7,3126,R13`; `6,7,8,11,117649,R0` |
| `Justus42/covering-arrays-theory` | `main @ 2300435` (neu seit `cb22114`: PR #93, Vorprüfung Phase 8) | nicht im Einzelnen gelesen; kein Bezug zu unteren Schranken dieser Zellen erkennbar aus dem Commit-Text |
| `Justus42/ca-tools` | `HEAD @ 083a093` unverändert | nur festgehalten |
| arXiv-API | 20:41 UTC | Positivkontrolle `2510.17596` gefunden. Neueste Treffer zu „covering array“ + „lower bound“, „orthogonal array“ + „covering“, „covering arrays“: 17.11.2026 (Testen von Bildmodellen), 03.11.2026 (Hypergraphen `3-QI`), nichts zu Schranken über `q^t` bei `k = q + 2` |
| Websuche (2 Anfragen) | 20:42 UTC | keine Treffer zu `CAN(4,7,5)` oder einer Radius-2-Schranke; kein fremdes Lean-Projekt zu Covering Arrays (gefunden nur Covering Codes: `florath/covering-codes-lean`, arXiv 2606.09600, 2606.16688; nicht geklont, anderes Objekt) |

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs, coveringarraytools.org (nicht versucht).

**Empfehlung:** weiter mit Runde 16.
