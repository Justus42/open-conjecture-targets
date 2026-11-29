# Status: `CAN(4, 6, 4)`

Zuletzt geändert: 29.11.2026 (nach Runde 3, Ende Stufe 1). Fassung nach Runde 1: `archiv/STATUS-nach-R1.md`.

- **Stufe:** 1 (seit 29.11.2026, Entscheidung Justus); Ende: „behauptet“ mit Prüfvermerk oder Befund
- **Runden verbraucht:** 2 von 2 in Stufe 1 (Runden 2 und 3; Stufe 0: 1 von 1). **Stufe 1 beendet.**
- **Nächster Schritt:** wartet auf Justus. Kein Stufenwechsel ohne seine Entscheidung. Prüfer A: alle Glieder 0–16
  (mit 7a) „gilt“, zwei Formhinweise ohne Folgen für die Gültigkeit (H1: `CAN` in der Datei nicht definiert;
  H2: „Startlinie“ in Glied 7 nicht erklärt), `pruefvermerke/pa-b1.md` (PR #20). Prüfer B: P1, P2 und Abgleich
  byteweise reproduziert, 0 Abweichungen, `pruefvermerke/pb-zahlen.md` (PR #19). Beide PRs noch nicht gemergt.

## Stand-Wache

| Datum | Ergebnis | nicht erreicht |
|---|---|---|
| 29.11.2026 (R1-01) | ca-tools `@ 1ca212f`: 257 (Bush) / 340; Zählargument nicht gefunden; keine Schranke `> q^t + 1` für `CAN(t, t + 2, q)` mit `t >= q >= 4` (CKRS Satz 8.1 gibt für `t = 3` mehr, z. B. 135 für `(3, 7, 5)`); niemand sichtbar dran | Palomar, Text von Issues/PRs |
| 29.11.2026, 18:09–18:15 UTC (R2-01, allein und zuerst, Commit `15ebff0`) | ca-tools `@ f5af2d9` unverändert (257 / 340, 3126 / 4250); Hiess–Kampel und Choi–Kim–Oh im Volltext: nur binär, kein Zählargument; „surjective codes“-Suche (Positivkontrolle bestanden) ohne Fund; 264 und Argument nicht gefunden; niemand sichtbar dran | Quistorff–Schlage-Puchta zunächst gesperrt, nach Upload gelesen (§7, nichts gefunden); Kostochka, Kounias–Petros (kein Volltext), Text von Issues/PRs |
| 29.11.2026, 19:39–19:41 UTC (R3-01, allein und zuerst, Commit `f1e7500`) | ca-tools `main @ f5af2d9` unverändert (per `git ls-remote` 19:39 UTC); Positivkontrolle: `lower_bounds.csv` liefert 257 (R13 Bush) für `(4, 6, 4)` und 3126 für `(5, 7, 5)`, `ca_table.csv` 340 und 4250; offene PR-Köpfe #106–#112 und 7 Nebenzweige: nur `submissions/`, keine dieser Zellen, keine Schrankendatei. arXiv-API (Positivkontrolle: 2510.13122 und 2510.17596 gefunden): neueste Treffer zu „covering array(s)“ vom 17.11. und 03.11.2026, beide ohne Bezug; zu „surjective code“ nichts Neues, zu „covering array number“ zuletzt 21.07.2026, zu „orthogonal array“ mit „lower bound“ zuletzt 12.11.2026 (MOLS), alle ohne Bezug. 264 und das Argument nicht gefunden | Palomar, Websuche (nicht gemacht, nur arXiv), Text von Issues/PRs; arXiv-Index für math.CO reicht bis 25.11.2026 |

## Aussagen

| Nr. | Aussage | Status | Belegart | Fundstelle |
|---|---|---|---|---|
| A1 | `CAN(4, 6, 4) >= 264` | behauptet | Herleitung; Prosa-Kette von Prüfer A bestätigt (`pruefvermerke/pa-b1.md`), Zahlen von Prüfer B wiederholt (`pruefvermerke/pb-zahlen.md`); kein Lean, daher nicht „geprüft“ | `behauptungen/b1-zaehlschranke-t-t2-q.md`, Folgerung 2 |
| A2 | `CAN(5, 7, 5) >= 3150` | behauptet | wie A1 | ebenda, Folgerung 3 |
| A3 | allgemeine Fassung für `CAN(t, t + 2, q)`, nichttrivial für `t >= q` | behauptet | wie A1 | ebenda, Satz und Folgerung 1 |

Kontrollen der Runde 2 (vom Autor der Kette selbst, keine Prüfung): Programm 1 an 124 Zellen von ca-tools
und 39 Literaturwerten nie über dem wahren Wert; Glied-Kontrolle an 5 optimalen Arrays und dem 340er:
alle Glieder gelten (`rechnung/ERGEBNIS-R2.md`). Programm 2 aus getrennter Sitzung: `r2-p2/`.
Status „behauptet“ seit 29.11.2026 (Entscheidung Justus, Runde 3, Punkt 5). Geprüfter Stand der Kette:
`main @ be1a586`. Gilt erst als belegt, wenn PR #19 und #20 gemergt sind.

## Korrekturen

| früher | später | Quelle |
|---|---|---|
| R1-01 und älter: siehe `archiv/STATUS-nach-R1.md` | unverändert gültig | — |
| Stand-Wache R1-01: „keine Schranke > `q^t + 1` für `q >= 4`“ | „keine Schranke > `q^t + 1` für `CAN(t, t + 2, q)` mit `t >= q >= 4`“; CKRS Satz 8.1 gibt für `t = 3` mehr (z. B. 135 für `(3, 7, 5)`) | Entscheidung Justus 29.11.2026, Punkt 5 |
| R1-01 §5: CKRS gelesen „S. 11–15, 22–24, 29–30“ | S. 11–15, 22–28 gelesen; S. 29/30 nur die Zeilen der Zellen; S. 29–36 nach „v“ durchsucht | R1-01 §8, §9.1; vereinheitlicht in Runde 2 |
| R2-01 Kopf: „etwa 18:10–18:40 UTC“ | 18:09–18:15 UTC (Commits `9d1a90a`, `15ebff0`) | Gegenprüfung Justus 29.11.2026 |
| Status nach Runde 2: „Vor dem Prüfer: Abgleich … Bis dahin ist ‚beide Programme stimmen überein‘ unbelegt.“ | Abgleich liegt vor: `rechnung/r2-abgleich/`, Commit `019cad2` (18:51 UTC), PR #17, 73 Zellen gleich | Entscheidung Justus 29.11.2026, Punkt 1 |
| Bericht Runde 2 an Justus: „etwa 30 Minuten“ | erster Teil 18:08–18:19 UTC, etwa 11 Minuten; Nachtrag siehe Verbrauch | Commit-Zeiten |

## Verbrauch

| Runde | Subagenten | Dauer | Fremdmodell-Anfragen |
|---|---|---|---|
| 1 | 0 (eine Sitzung) | etwa 60 Minuten mit zwei Nachträgen | 0 |
| 2, Sitzung Kette | 0 | 18:08–18:19 UTC und Nachtrag ab 18:47 UTC (Ende: Commit dieses Status) | 0 |
| 2, Sitzung Programm 2 | Angaben in `r2-p2/BERICHT.md` (dort zu berichtigen, siehe Gegenprüfung) | — | — |
| 3, Sitzung Stand-Wache und Status | 0 | 19:39–19:41 UTC (Commit `f1e7500`), Status ab 19:45 UTC bis Commit dieses Eintrags | 0 |
| 3, Prüfer A | 0 | Start nicht belegt; Läufe 19:43:58–19:44:12 UTC, Commit `b74afbf` 19:44:57 UTC | 0 |
| 3, Prüfer B | 0 | Auftrag 19:42:07 UTC (eigene Angabe), Commit `bc7e94a` 19:44:44 UTC | 0 |
| 3, gesamt | 0 (drei Thread-Sitzungen) | 19:39 UTC bis Commit dieses Eintrags | 0 |
