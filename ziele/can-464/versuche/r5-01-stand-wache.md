# R5-01 Stand-Wache vor Runde 5 (Stufe 3, Lean-Hilfssätze)

- **Datum:** 29.11.2026, 22:37–22:39 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7,
  Entscheidung Justus 29.11.2026, Punkt 5).
- **Ergebnis:** Weder die Schranke 264 noch das Zählargument von B1 in den erreichten Quellen. Niemand
  sichtbar mit diesem Ansatz an dieser Zelle. Keine Abbruchregel greift. Runde 5 läuft weiter.

## Gelesene Stände

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 6e43245` (per `git ls-remote` 22:37 UTC, frischer Klon); **neu** gegenüber Runde 4 (`f5af2d9`) | Einziger neuer Commit `6e43245` (ca-table-bot, 21:47:57 UTC): Einreichung `smolen-2026-11-cyclo-2` (Arrays mit `t = 3, 4` und großem `k`). `table/lower_bounds.csv` unverändert. Positivkontrolle: Zeile `4,4,6,7,257,R13` (Bush) und `5,5,7,7,3126,R13` vorhanden; `table/ca_table.csv` für `(4, 4, 6)` weiter 340, für `(5, 5, 7)` weiter 4250 (Zeilen gegenüber `f5af2d9` unverändert). |
| ca-tools, offene PRs | Köpfe #106–#113 wie Runde 4, kein neuer | Nebenzweig `smolen-2026-11-cyclo-2` ist jetzt auf `main` eingegangen; sonst dieselben Zweige. |
| `Justus42/covering-arrays-theory` | `HEAD @ 5821cff` | unverändert seit Runde 4. |
| arXiv-API | Abruf 22:38 UTC | Positivkontrolle: `id_list=2510.17596` liefert Hiess–Kampel. „covering array“ neueste Treffer 17.11. und 03.11.2026 (wie Runde 4); „covering arrays“ + „lower bound“ zuletzt 03.11.2026; „surjective code“ nichts Neues. |
| Websuche (3 Anfragen) | 22:38 UTC | `CAN(t,t+2,q)` Zählargument 2026; „CAN(4,6,4)“ untere Schranke; „covering arrays lean formalization github“. Nur bekannte Arbeiten (Hiess–Kampel 2510.17596, CKRS, NIST-Tabellen, 1111.0587, 1711.10040) und `florath/covering-codes-lean` (Überdeckungscodes, in Runde 4 gelesen). Keine 264, kein Lean-Projekt zu Covering Arrays. |

## Nicht erreicht

- Palomar (entfällt, Ziel nicht aus formal-conjectures; nicht geprüft).
- Text von Issues und PRs auf GitHub (nur Köpfe per `git`).
- Websuche: nur Suchmaschinen-Antworten, keine Volltextlesung.

## Bericht

**Ergebnis:** ca-tools hat einen neuen Commit, der die Zellen `(4, 6, 4)` und `(5, 7, 5)` und die
Schrankendatei nicht berührt. 264 und das Argument nicht gefunden, keine Abbruchregel.

**Belege:** dieser Commit; ca-tools `6e43245`; covering-arrays-theory `5821cff`.

**Abweichungen:** keine. **Offene Punkte:** Issues/PRs im Browser (Justus). **Empfehlung:** weiter.
