# R6-01 Stand-Wache vor Runde 6 (Stufe 2, Runde 1 von 6)

- **Datum:** 29.11.2026, 23:07–23:11 UTC (Commit `73b362a` 23:11:01 UTC). Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Weder die Schranke 264 noch das Zählargument von B1 noch die Ungleichungen (1) oder (2) aus
  `versuche/openrouter/r5-astra-ideen.md` in den erreichten Quellen. Niemand sichtbar mit diesem Ansatz an
  dieser Zelle. Keine Abbruchregel greift. Belegart der Negativbefunde: **Suche** (schließt nichts aus).
  Wichtigste Lücke: Die drei einschlägigsten Quellen zu (1)/(2) (Johnson, Fibonacci Quarterly 28-2;
  Haas–Schlage-Puchta, Electron. J. Combin. 16 (2009) R133; Quistorff–Schlage-Puchta „generalized surjective“)
  waren gesperrt bzw. sind nicht neu gelesen.

## Gelesene Stände

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 6e43245` (per `git ls-remote` 23:08 UTC, frischer Klon, Commit 21:47:57 UTC) | unverändert seit Runde 5. Positivkontrolle: `table/lower_bounds.csv` Zeilen `4,4,6,7,257,R13` und `5,5,7,7,3126,R13`; `table/ca_table.csv` 340 (`(4, 6, 4)`) und 4250 (`(5, 7, 5)`). |
| ca-tools, offene PRs | Köpfe #106–#113, Nebenzweige wie Runde 5 | kein neuer PR-Kopf. |
| `Justus42/covering-arrays-theory` | `HEAD @ 5821cff` | unverändert. |
| arXiv-API | 23:10 UTC | Positivkontrolle: `id_list=2510.17596` liefert Hiess–Kampel; Suche `abs:"covering array" AND abs:"lower bound"` findet die bekannte `1111.0587`. Neueste Treffer dort 03.11.2026 und 21.07.2026, beide schon in Runde 3/4 gesehen, ohne Bezug. `abs:"surjective code(s)"`: nur ein fachfremder Treffer (2015). `abs:"partition matrices"`: nur fachfremde Treffer (Matrizenrechnung). |
| arXiv `2611.05433` (Zhao, Li, 03.11.2026), Volltext, SHA-256 `8b2ddda6514064af05bfec8413c39565c38aa53a7b806b2610d51e12bcbecc7f` | gelesen: Titel, Abstract, Einleitung, Sätze und Lemmata per Stichwortsuche | „Extremal even-cycle-free subgraphs of the k-ary n-cube“: **Kanten**-Turánzahl `ex(Q_n^k, C_2l)` im `k`-ären Würfel als **Torus** (Kreisgraph je Koordinate, `k` gerade `>= 4`). Weder Knotenmengen noch Hamming-Graph (vollständiger Graph je Koordinate) noch Covering Arrays, Johnson–Entringer oder Zählung besetzter Geraden. **Kein Bezug** zu (1), (2) oder 264 (Herleitung: andere Graphenklasse, anderes Extremalproblem). |
| Johnson, Fibonacci Quarterly 28 (1990), Heft 2 | **gesperrt** | `www.mathstat.dal.ca` und `www.fq.math.ca`: Proxy antwortet HTTP 403. Nicht umgangen. Nur Suchmaschinen-Auszug: Arbeit über Knotenteilmengen des `n`-Würfels („hypercube problem“), Gewichte modulo 5, verbessert eine Ungleichung für `k = 4`. Ob es eine `q`-äre Fassung oder etwas wie (1)/(2) enthält: **unbelegt**. |
| Websuche (5 Anfragen, zwischen 23:08 und 23:11 UTC) | Suchmaschinen-Antworten | Positivkontrolle bestanden: „surjective codes … partition matrices“ findet die bekannten Arbeiten Haas–Schlage-Puchta (K_q(n, n−2), Rodemich), die EJC-Arbeit 16 (2009) R133 (dblp-Schlüssel `HaasHS09`, Autorenliste nicht gelesen), Quistorff–Schlage-Puchta „generalized surjective codes“ und CKRS 2010. Diese Methode gilt laut Auszug für Überdeckungscodes mit großem Radius `K_q(n, n − 2)`, `σ_q(n, s; s − 2)`; für Radius 0 (Covering Arrays) nennt CKRS sie nur allgemein. Keine Quelle zu `CAN(t, t + 2, q)` über `q^t + 1` für `t >= q >= 4`, keine 264, kein Argument der Art (1)/(2) („Überschuss besetzter Flächen“, „besetzte Geraden“). Suche nach `q`-ärer Fassung von Johnson–Entringer (Teilmengen des Hamming-Raums ohne achsenparalleles 2×2-Gitter): kein Treffer; nur fachfremde Nachbarn (dreiecksfreie Mengen, VC-Dimension). |
| CKRS 2010 (Autoren-Preprint, Upload aus Runde 1, SHA-256 `8d6e9fff…dbaa`) | nicht neu gelesen in diesem Teil | Lesestand und Befund wie R1-01 §8, §9.1. Neu gelesen in der Lesesitzung (R6-02). |

## Nicht erreicht

- Johnson, Fibonacci Quarterly 28-2 (Domain gesperrt). **Bitte an Justus:** PDF hochladen, falls die Spur
  gelesen werden soll.
- Haas–Schlage-Puchta (EJC, `www.combinatorics.org`) und die Rostocker Preprints
  (`www.mathematik.uni-rostock.de`, darunter „generalized.surjective.pdf“, „Codes_via_Partitions.pdf“):
  gesperrt (HTTP 403). Quistorff–Schlage-Puchta ist in Runde 2 als Upload gelesen (dort §7, nichts gefunden);
  „Codes via Partitions“ und EJC R133 sind **ungelesen**.
- `eprints.sztaki.hu` (CKRS, Verlagsfassung) gesperrt; der Preprint liegt als Upload vor.
- Palomar (entfällt), Text von Issues und PRs auf GitHub (nur Köpfe per `git`).

## Bericht

**Ergebnis:** Fremder Stand unverändert (ca-tools `6e43245`, covering-arrays-theory `5821cff`). 264, das
Zählargument und die Ungleichungen (1)/(2) nicht gefunden (Belegart Suche); `2611.05433` ohne Bezug.
Keine Abbruchregel.

**Belege:** dieser Commit; ca-tools `6e43245`; covering-arrays-theory `5821cff`; arXiv `2611.05433v1`
(SHA-256 oben).

**Abweichungen und eigene Fehler:** Die Johnson-Spur (FQ 28-2) ist nicht gelesen (Sperre). Die
Positivkontrolle der Websuche zeigt nur, dass die Suchmaschine die bekannten Partitionsmatrix-Arbeiten
findet, nicht dass sie eine unbekannte Ungleichung fände.

**Offene Punkte:** FQ 28-2, EJC 16 R133, „Codes via Partitions“ im Volltext (Upload durch Justus).

**Empfehlung:** weiter mit der Runde.
