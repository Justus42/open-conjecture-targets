# R7-01 Stand-Wache vor Runde 7 (Stufe 2, Runde 2 von 6)

- **Datum:** 30.11.2026, 00:33–00:40 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Weder (1) noch (2) aus dem Entwurf B2 (`versuche/openrouter/r6-astra-b2-entwurf.md`), noch die
  Zählung besetzter Geraden, noch 278 oder 264 in den gelesenen Quellen. Beide hochgeladenen PDFs (EJC 16 R133,
  „Codes via Partitions“) im Volltext gelesen: Sie behandeln Überdeckungscodes mit großem Radius
  (`K_q(n, n − k)`, `σ_q(n, s; s − 2)`) mit Partitionsmatrizen, nicht Radius 0 (Covering Arrays). Keine
  Abbruchregel greift. Belegart der Negativbefunde: **Suche** (schließt nichts aus); die zwei PDFs sind ganz
  gelesen.

## Gelesene Stände

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 7b924c6` (per `git ls-remote` 00:33 UTC, frischer Klon) | **neu** seit R6 (`6e43245`): 11 Merges vom 29.11.2026, 23:53–00:17 UTC (PR #106–#115), alle unter `submissions/` und `tools/build_site.py`. `git diff 6e43245 main -- table/ tools/lower_bounds.py` ist **leer**. Positivkontrolle: `table/lower_bounds.csv` Zeilen `4,4,6,7,257,R13` und `5,5,7,7,3126,R13`; `table/ca_table.csv` 340 (`(4, 6, 4)`) und 4250 (`(5, 7, 5)`). |
| ca-tools, PR-Köpfe | `refs/pull/*` bis #114 | #106–#114 inzwischen gemergt; kein PR zu diesen Zellen oder zu Schrankenregeln. |
| `Justus42/covering-arrays-theory` | `main @ 5821cff` | unverändert. |
| arXiv-API | 00:36 UTC | Positivkontrolle `id_list=2510.17596` gefunden. Neueste Treffer zu „covering array(s)“ 17.11. und 03.11.2026 (bekannt, ohne Bezug); „surjective code“/„partition matrix“ nur fachfremd; „orthogonal array“ + „lower bound“ zuletzt 12.11.2026 (MOLS, bekannt). |
| Websuche (2 Anfragen, 00:37 UTC) | Suchmaschinen-Antworten | findet die bekannten Arbeiten (`1111.0587`, CKRS, `2510.17596`); keine Quelle zu `CAN(t, t + 2, q)` über `q^t + 1` für `t >= q >= 4`, keine Zählung besetzter Geraden, kein Lean- oder GitHub-Projekt dazu. |
| Haas, Halupczok, Schlage-Puchta, „Lower Bounds for q-ary Codes with Large Covering Radius“, EJC 16 (2009) #R133, 21 S. | Upload Justus 30.11.2026, SHA-256 `39748ca3c7b68fd7f6a8e499f82ff0c24c56c11570920ee12eb7e0d29f3a247a` | **Identität bestätigt** (Titelseite). Ganz gelesen: Partitionsmatrizen, `(d, l)`-Transversalen, Spiel zwischen P und T, Satz 2, Lemmas 3–17, Tabellen für `K_q(n, n − k)`, `k >= 3`. Keine Covering Arrays (Radius 0), keine Kugeln vom Radius 1, keine Löcherzahl, keine Achsengeraden oder Flächen, kein Symbolschnitt wie in Glied 9/10, nichts wie (1), (2), 264 oder 278. |
| Haas, Schlage-Puchta, Quistorff, „Lower Bounds on Covering Codes via Partition Matrices“ (Datei „Codes_via_Partitions.pdf“, Preprint, 10 S.; laut Literaturliste von R133 erschienen in J. Combin. Theory Ser. A 116 (2009) 478–484) | Upload Justus 30.11.2026, SHA-256 `840b97836b042bc518a9075419d443ef01362cdfaae76f30bc6a08ae768187a2` | **Identität bestätigt** (Titelseite). Ganz gelesen: Def. 4, Satz 5 (`σ_q(n, s; s − 2) > M`), Satz 6 (Rekursion), Satz 7 (Rodemich verschärft), Satz 8, Satz 9 (`K_5(5, 3) = 9`), Tabelle. Nur Radius `s − 2` bzw. `n − 2`. `σ_q(k, t; 0)` wäre `CAN(t, k, q)`, wird aber nirgends behandelt. Nichts wie (1), (2), die Zählung besetzter Geraden, 264 oder 278. |

## Nicht erreicht

- Palomar (entfällt), Text von Issues und PRs auf GitHub (nur Köpfe per `git`).
- Johnson, Fibonacci Quarterly 28-2: in R6 nach Upload gelesen, hier nicht neu.

## Bericht

**Ergebnis:** Kein Fund. (1), (2), die Zählung besetzter Geraden und 278 stehen in keiner gelesenen Quelle,
auch nicht in den zwei hochgeladenen Arbeiten. ca-tools hat neue Commits, aber keine Änderung an Tabellen oder
Schrankenregeln; 257 / 340 und 3126 / 4250 unverändert.

**Belege:** dieser Commit; ca-tools `7b924c6`; covering-arrays-theory `5821cff`; SHA-256 der PDFs oben.

**Abweichungen:** keine.

**Empfehlung:** weiter mit der Runde.
