# R1-01 Stand-Wache und Literatur zu `CAN(4, 6, 4)`

- **Datum:** 29.11.2026. **Runde:** 1 (Stufe 0, nur Lesen). Eine Sitzung, keine Subagenten, keine
  Fremdmodell-Anfragen, kein Beweis- und kein Rechenversuch.
- **Gelesene Stände:** `Justus42/covering-arrays-theory @ da671a1` (= `origin/main` am 29.11.2026);
  `chrispbsmolen/ca-tools @ 1ca212f` (HEAD am 29.11.2026, 11:10 −0600; 6 Commits nach `2be5ad6`, keiner
  davon ändert `table/lower_bounds.csv`, `table/lower_bound_seeds.csv` oder `tools/lower_bounds.py`).
  Der lokal vorhandene Klon `Justus42/ca-tools` steht auf `083a093` (25.11.2026) und ist veraltet; gelesen
  wurde der frische Klon von `chrispbsmolen/ca-tools`.
- **Hilfsmittel:** Websuche (6 Anfragen), alphaXiv-Suche (2 Anfragen), GitHub-Suche (`gh api search`).
  Suchmaschinen-Antworten sind Zusammenfassungen eines Hilfsmodells; sie zählen hier nur als Suchspur.

## Ergebnis in Kürze

1. **Frage 1 (Zählargument bekannt?): nicht gefunden.** Mit Vorbehalt: Die wichtigste Quelle,
   CKRS 2010, war gesperrt (siehe Abschnitt 6).
2. **Frage 2 (Schranke über `q^t + 1`):** Für `(4, 6, 4)` und `(5, 7, 5)` keine gefunden, die Tabelle hat
   `257` und `3126` (Bush 1952, `+1`). In der Familie `CAN(t, t + 2, q)` mit `t >= q` gibt es aber
   veröffentlichte Schranken deutlich über `q^t + 1`, nämlich für `q = 2` (exakt, Johnson–Entringer 1989)
   und `q = 3` (`CAN(3, 5, 3) = 33 = 27 + 6`, rechnerisch, und daraus durch Symbolfixieren
   `CAN(4, 6, 3) >= 99`, `CAN(5, 7, 3) >= 297`, `CAN(6, 8, 3) >= 891`). Für `q >= 4` nichts.
3. **Frage 3 (arbeitet jemand sichtbar daran?):** Nein, soweit sichtbar. Alle Treffer betreffen obere
   Schranken oder `t <= 3` bzw. binäre Fälle.
4. **Frage 4 (nimmt ca-tools Schranken an?):** Nur **veröffentlichte** Schranken, per Issue-Vorlage
   „Published bound or credit“, nicht per Pull Request. Ein eigener, unveröffentlichter Beweis hat dort
   keinen vorgesehenen Weg.

Keine Abbruchregel greift (Regel 4 in `ZIEL.md`: keine Schranke `>= 264` für die Zelle gefunden).

## 1. Frage 1: Ist das Zählargument bekannt?

**Antwort: „nicht gefunden“.**

Wo gesucht (Lesestand je Quelle in Abschnitt 5):

- Literaturnotizen des CA-Projekts (`LITERATURE_CHECK_CAN_QPLUS2.md`, `LITERATURE_CHECK_T4_NEARBUSH.md`,
  Register `LITERATURE.md`): kein Zählargument dieser Art; L2 dort: „In den gelesenen Quellen steht keine
  Schranke `CAN >= q^t + c` mit `c > 1` für `t >= 4` in dieser Spalte.“ Eine Volltextsuche im ganzen
  `docs/` nach „Bonferroni“, „Kugel“, „sphere“, „Hamming bound“, „264“, „3150“ ergab keinen Treffer zum
  Argument.
- Websuche Covering-Array-Sprache: „lower bound“, „k = t + 2“, „Bush bound“, „index unity“, „v^t+1“.
  Treffer nur zu oberen Schranken, zu `t = 2`, zu binären Fällen (Choi–Kim–Oh, `CAN(t, t+3, 2)`) und zu
  Hiess–Kampel 2025 (rechnerisch, binär/`t = 3`).
- Websuche und alphaXiv Code-Sprache: Hamming-/Kugelpackungsschranke, MDS-Codes Abstand 3. Keine Arbeit
  zu einer quantitativen Fassung („wie viele Zeilen mehr, wenn das OA fehlt“).
- Websuche duale Sprache (siehe 1.1): Treffermenge nur binär.

**Einordnung (Herleitung, nicht geprüft):**

- Schritt 1 des Arguments ist eine quantitative Form der Kugelpackungsschranke (Hamming-Schranke): Ein
  OA vom Index 1 mit `k = t + 2` Spalten ist ein MDS-Code mit Minimalabstand 3; seine Radius-1-Kugeln
  sind disjunkt, was bei `b * q^t > q^k` unmöglich ist. Das liefert nur „kein OA“, also `+1`. Die
  Fortsetzung (Überlapp zählen, gegen die Zusatzzeilen je `t`-Menge stellen) habe ich nirgends gefunden.
- „Folgt aus einem bekannten Satz“ kann ich nicht belegen.

### 1.1 Duale Form (Suchspur, Herleitung, nicht geprüft)

`CAN(t, t + 2, q)` ist die kleinste Menge von Wörtern in `[q]^(t+2)`, die jedes achsenparallele
2-dimensionale Teilgitter (`t` Stellen fest, 2 frei, `q^2` Wörter) trifft. Für `q = 2` sind das die
4-Kreise des Würfels, und genau das ist das Problem von Johnson–Entringer 1989 (größte Teilmenge des
`n`-Würfels ohne `Q_2`). ca-tools führt diese Werte als Seeds mit dem Vermerk „covering array form in
CKRS 2010 Section 5.1“ (`table/lower_bound_seeds.csv`, Zeilen `t = 8, 9, 10`). Eine `q`-äre
Verallgemeinerung habe ich nicht gefunden; die Websuche meldete ausdrücklich nur binäre Arbeiten
(Vertex-Turán-Probleme im Würfel, z. B. arXiv `0904.1479`, `2411.09445`, `2606.29385`, alle ungelesen).
Diese Sprache ist der aussichtsreichste Suchweg für Stufe 2.

**Positivkontrolle der Suche (Regel 8):** Die Suche in dualer Sprache fand den bekannten binären Fall
(Johnson–Entringer, unabhängig auch Kostochka) wieder. Die Suche in CA-Sprache fand die bekannten
Schranken aus Bush 1952 und Kounias–Petros 1975 nur über ca-tools wieder, nicht über die Websuche; als
Werkzeug ist die Websuche für dieses enge Thema also schwach. Das schwächt das „nicht gefunden“.

## 2. Frage 2: Veröffentlichte Schranken über `q^t + 1`

Abgelesen aus `chrispbsmolen/ca-tools @ 1ca212f`, `table/lower_bounds.csv` und
`table/lower_bound_seeds.csv` (nur Zeilen dieser Zellen, Regeln nicht neu ausgelesen):

| Zelle `(t, k, q)` | Schranke | Regel / Methode laut ca-tools | Quelle laut ca-tools | über `q^t + 1`? |
|---|---|---|---|---|
| `(4, 6, 4)` | 257 | R13, kein OA vom Index 1 | Bush 1952 | nein |
| `(5, 7, 5)` | 3126 | R13 | Bush 1952 | nein |
| `(5, 7, 4)` | 1028 | R2: `4 * CAN(4, 6, 4) >= 4 * 257` | Bush 1952 + Symbolfixieren | `+4` (folgt aus `+1`) |
| `(3, 5, 3)` | 33 (exakt) | R5, Seed | SBA balca (Kampel u. a. 2023, rechnerisch); Chateauneuf–Colbourn–Kreher 1999 | **ja, `27 + 6`** |
| `(4, 6, 3)` | 99 | R2 aus `(3, 5, 3)` | wie oben | **ja, `81 + 18`** |
| `(5, 7, 3)`, `(6, 8, 3)` | 297, 891 | R2 | wie oben | **ja** |
| `(t, t+2, 2)`, `t = 5..10` | z. B. `CAN(8, 10, 2) = 341` | R5, Seeds, exakt | Johnson–Entringer 1989 | **ja**, etwa `2^(t+2)/3` |

Bester Wert `(4, 6, 4)` laut `table/ca_frame.csv`: 340 (`CITED`). Bester Wert `(5, 7, 5)`: 4250
(`VERIFIED`).

**Folgerung (Herleitung):** Für `q >= 4` steht in den gelesenen Quellen nichts über `q^t + 1`. Die Zellen
mit `q = 2, 3` sind fertige Positivkontrollen für jedes Argument der Stufe 1 (insbesondere
`CAN(3, 5, 3) = 33` mit `t = q`). Ob das Zählargument dort `<= 33` ergibt, ist nicht gerechnet (kein
Rechenversuch in Runde 1).

CKRS 2010 Thm. 8.1 (`CAN(3, v + 2, v) >= v^3 + c(v)`, `v` ungerade, laut ca-tools R15) ist die einzige
Regel mit `c > 1` in der Spalte `k = q + 2` jenseits `t = 2`. Sie betrifft `t = 3 < q` und ist ungelesen;
ihre Methode könnte auf `t = 4` übertragbar sein.

## 3. Frage 3: Arbeitet jemand sichtbar daran?

- **ca-tools** (GitHub-Suche, 29.11.2026): offen 2 Issues (#85, #86, „Wanted: arrays …“) und 5 Pull
  Requests (#99, #102–#105, alle Einreichungen von Arrays, also obere Schranken). 0 Issues mit „lower
  bound“, 0 mit „4, 6, 4“ oder „CA(340“. Nur Titel gelesen.
- **arXiv, letzte 12 Monate** (alphaXiv-Suche, Websuche): Bai 30.10.2026 (Konstruktionen, obere
  Schranken; im CA-Projekt schon gelesen), „Two-Block Covering Arrays From Elliptic Curves and Curves of
  Genus Two“ 08.11.2026 (Abstract: Konstruktionen), Hiess–Kampel `2510.17596` (neue untere Schranken,
  aber `t = 3` und ein binärer Fall `t = 4`, `k = 18`). Keine Arbeit zu unteren Schranken mit `t >= q >= 4`.
- **Fremde Repos** (GitHub-Suche „covering array lower bound“, „covering arrays lean“): ein Treffer,
  `cozuya/covering-array-86-3-40-3` (geklont, letzter Commit `54ae2b6`, 14.11.2026): Lean-Beweis für
  `CAN(3, 40, 3) <= 86`, obere Schranke, keine Bitte um Beiträge gesehen. Kein Bezug.
- Ergebnis: **niemand sichtbar** mit demselben Ansatz. Abbruchregel 3 des Protokolls greift nicht.

## 4. Frage 4: Nimmt ca-tools neue untere Schranken an?

Gelesen: `CONTRIBUTING.md` (9 Zeilen, ganz), `.github/ISSUE_TEMPLATE/published-bound.md` (ganz),
Fundstellen zu `lb` in `table/CONVENTIONS.md` (Zeile 333).

Wörtlich, `CONTRIBUTING.md`:

> „Pull requests that change code, tests, workflows or documents are closed unmerged.“
>
> „To report a published bound that the table is missing, or a credit that is wrong, open an issue with
> the template "Published bound or credit" (`.github/ISSUE_TEMPLATE/published-bound.md`): the paper (DOI
> or arXiv id), the theorem or table, and the sizes as CA(N; t, k, v).“

Die Vorlage fragt nach „Authors, title, journal or preprint, year“ und „DOI or arXiv id“.

**Folgerung:** Ein unveröffentlichter Beweis wird dort nicht aufgenommen. Weg wäre: erst
veröffentlichen (mindestens Preprint mit DOI oder arXiv-Nummer), dann Issue. Ein Pull Request an
`tools/lower_bounds.py` wird ungelesen geschlossen. Ob ein Lean-Beweis (z. B. über Palomar) als
„published“ gilt, steht dort nicht. Beides ist Entscheidung von Justus.

## 5. Quellen und Lesestände

| Quelle | Lesestand | Stelle |
|---|---|---|
| `covering-arrays-theory/docs/LITERATURE_CHECK_CAN_QPLUS2.md` | Volltext gelesen | ganz |
| `covering-arrays-theory/docs/LITERATURE_CHECK_T4_NEARBUSH.md` | Volltext gelesen | ganz |
| `covering-arrays-theory/docs/LITERATURE.md` | nur Zeilen zu CKRS2010 gelesen | Z. 18 |
| ca-tools `CONTRIBUTING.md`, `published-bound.md` | Volltext gelesen | ganz |
| ca-tools `table/lower_bounds.csv`, `lower_bound_seeds.csv`, `ca_frame.csv`, `references.csv` | nur die Zeilen der Zellen oben | — |
| CKRS 2010 (Colbourn, Kéri, Rivas Soriano, Schlage-Puchta, Discrete Appl. Math. 158 (2010) 1158–1180, doi `10.1016/j.dam.2010.03.008`), §5, §6 Anfang, §8 | Volltext gelesen (Autoren-Preprint, Nachträge Abschnitte 8 und 9) | S. 11–15 und 22–28 gelesen; S. 29 und 30 nur die Zeilen `(n, s) = (6, 4)`, `q = 4` und `(7, 5)`, `q = 5`; S. 29–36 nur nach dem Kürzel „v“ durchsucht (vereinheitlicht in Runde 2) |
| Johnson, Entringer, J. Combin. Theory Ser. B 46 (1989) 346–355 | Suchspur, ungelesen | Angabe nur über ca-tools |
| Bush 1952 | nur Abstract oder Review gelesen (laut CA-Projekt) | — |
| Kampel, Hiess, Kotsireas, Simos 2023 (balca) | Suchspur, ungelesen | — |
| Chateauneuf, Colbourn, Kreher 1999 | Suchspur, ungelesen | — |
| Hiess, Kampel, arXiv `2510.17596` | Suchspur, ungelesen (nur Suchmaschinen-Auszug; korrigiert im Nachtrag Abschnitt 9) | — |
| „Two-Block Covering Arrays From Elliptic Curves …“ (alphaXiv `2611…`) | nur Abstract oder Review gelesen | — |
| arXiv `0904.1479`, `2411.09445`, `2606.29385` (Vertex-Turán im Würfel) | Suchspur, ungelesen | — |
| `cozuya/covering-array-86-3-40-3` | README-Kopf und Dateiliste gelesen | — |

## 6. Nicht erreicht

- **CKRS 2010, Autoren-Preprint** (`mathematik.uni-rostock.de/…/papers/Covering_array.pdf`): Abruf vom
  Proxy der Umgebung abgewiesen (`CONNECT tunnel failed, response 403`). Nicht umgangen. Die
  Zeitschriftenfassung bei SZTAKI ist laut Suchtreffer nur für registrierte Nutzer. Laut Register des
  CA-Projekts sind dort nur S. 1–5, 7, 9, 23, 25–35 gelesen; ob §5.1 und Thm. 8.1 darunter fallen, ist
  dort nicht vermerkt.
- GitHub-Issues und -PRs von ca-tools nur über die Suche (Titel), nicht im Text.
- Palomar-Register: nicht geprüft (Ziel stammt nicht aus formal-conjectures).

## 7. Bericht (Regel 16)

**Ergebnis.** Das Zählargument habe ich in der Literatur nicht gefunden, und für `(4, 6, 4)` und
`(5, 7, 5)` steht nichts über `q^t + 1`; niemand arbeitet sichtbar daran. Die nächste Quelle, CKRS 2010
(§5.1, Thm. 8.1), war gesperrt und ist ungelesen, deshalb ist „nicht gefunden“ vorläufig.

**Belege.** Dieser Commit auf Zweig `claude/project-thread-wyo8rw`; gelesene Stände `da671a1` und
`1ca212f`.

**Abweichungen und eigene Fehler.** Zweigname folgt der Vorgabe der Umgebung
(`claude/project-thread-wyo8rw`), nicht `can-464/R1-01`; der PR-Titel trägt das Kürzel. Positivkontrolle
der Websuche nur teilweise bestanden (Abschnitt 1.1). Ein Klon von ca-tools war veraltet; bemerkt und
durch frischen Klon ersetzt.

**Offene Punkte.** CKRS 2010 im Volltext (Justus besorgt das PDF oder gibt die Domain frei); `q`-äre
Literatur zur dualen Form; Positivkontrolle des Zählarguments an `CAN(3, 5, 3) = 33` und an den
binären Johnson–Entringer-Werten; Meldeweg (ca-tools nimmt nur Veröffentlichtes).

**Empfehlung.** Weiter mit **Stufe 1** (264 sauber aufschreiben und prüfen), aber zuerst CKRS 2010 §5.1
und Thm. 8.1 lesen; steht das Argument dort, entfällt Stufe 1 bis auf die Positivkontrollen. Nicht
ruhen, nicht gleich Stufe 2.

## 8. Nachtrag 29.11.2026: CKRS 2010 gelesen

Justus hat das PDF im Thread hochgeladen (`Covering_array.pdf`, Autoren-Preprint, 36 Seiten,
SHA-256 `8d6e9fff34aa22434b7d69c3bd560faa07959bc6e7887671ee3daf78dbdfdbaa`). Die Domain wurde nicht
freigegeben, nichts wurde umgangen.

**Lesestand:** Volltext gelesen für §5 (S. 11–13), den Anfang von §6 mit Satz 6.1 (S. 13–15), §8 bis
Tabelle 7 mit Satz 8.1 (S. 22–24) sowie die Tabellenzeilen `q = 4`, `(n, s) = (6, 4)` (S. 29) und `q = 5`,
`(n, s) = (7, 5)` (S. 30). Die übrigen Seiten sind ungelesen. [Runde 2: Abschnitt 9.1 ergänzt S. 24–28;
Gesamtstand in der Quellentabelle, Abschnitt 5.]

**Ergebnis: Das Zählargument steht dort nicht. Für `(4, 6, 4)` und `(5, 7, 5)` gibt CKRS nur `+1`.**
Die Antworten auf Frage 1 („nicht gefunden“) und Frage 2 bleiben. Der Vorbehalt zu CKRS entfällt; die übrigen Vorbehalte gelten weiter (Abschnitt 9).

- **§5.1** ist eine Klassifikation per Rechnersuche (binär `s <= 4`, ternär `s = 2`). Johnson–Entringer
  erscheint nur als Zitat. Wörtlich: „Johnson and Entringer [24] establish that CAN(n − 2, n, 2) =
  ⌊2^n/3⌋ and that the corresponding covering array is unique.“ Ein Beweis steht nicht da, eine
  `q`-äre Fassung auch nicht.
- **Liste (17), S. 23,** zur Spalte `k = t + 2`, wörtlich: „CAN(s, s + 2, q) ≥ q^s + 1 if s ≥ q [8]“
  (`[8]` = Bush). Weiter heißt es: „The lower bounds implied by (17) can be improved upon in certain
  cases by counting arguments.“
- **Satz 8.1** gilt nur für `t = 3`, `k = q + 2`, und zwar für `q = 3` und ungerades `q`:
  `CAN(3, q + 2, q) >= q^3 + 6 / 10 / 11 / 12` (für `q = 3 / 5 / 7, 9 / >= 11`). Die Methode ist eine
  andere als im Zählargument. Die Zeilen mit einem festen Symbol in einer Spalte bilden eine
  projektive Ebene (Füredi). Jede weitere Zeile trifft eine Gerade in mindestens 3 Punkten
  (Hyperoval-Argument, braucht ungerades `q`). Daraus folgt eine Zählung der noch fehlenden Tripel.
  Bei `t = 4` und `q = 4` (gerade) passt das nicht unmittelbar (Herleitung, nicht geprüft).
- **Satz 6.1** (S. 13): „If CAN(s − d, n − d, q) < q^(n−d) (1 − (q−1)n/(q(d+1))), then CAN(s, n, q) >
  q^d CAN(s − d, n − d, q).“ Er beruht auf einer Schranke für orthogonale Arrays ([3, Thm. 1]). Das
  ist eine andere Art von Argument. Ob er hier etwas liefert, ist nicht geprüft.
- **Tabellen (S. 29 und 30), Spalte `r = 0`:** `(n, s) = (6, 4)`, `q = 4`: „p 257−340 s“. Die untere
  Schranke stammt aus (17), die obere aus simulated annealing (Tabelle 3, S. 12: „4 6 4 340 375 [11]
  SA“). `(n, s) = (7, 5)`, `q = 5`: „p 3126−4375“.

**Folgerung (Herleitung):** Die 340 in ca-tools geht auf CKRS 2010 zurück (simulated annealing). Satz
8.1 ist der nächste Verwandte des Zählarguments in der Literatur. Er ist eine Vorlage für Stufe 2, kein
Vorgänger. Die Empfehlung ändert sich: **Stufe 1 ohne weitere Vorbedingung.** Der offene Punkt
„CKRS 2010“ ist erledigt.

## 9. Zweiter Nachtrag 29.11.2026 (nach Gegenprüfung durch Justus)

### 9.1 Worauf sich „counting arguments“ in CKRS bezieht

Der Satz steht auf S. 23, direkt nach Liste (17) und unmittelbar vor Satz 8.1: „The lower bounds implied
by (17) can be improved upon in certain cases by counting arguments.“

Gelesen sind dazu §8 nach Satz 8.1 (S. 24), Tabelle 7 (S. 25) und die Tabellen auf S. 26–28. Nach Satz
8.1 folgen auf S. 24 nur die Ungleichungen (19)–(22) für Überdeckungscodes und Radius-Überdeckungs-Arrays
(Satz 8.2, zitiert aus [42]). Wörtlich: „The following two inequalities that proved to be useful for
setting lower bounds on the size of covering codes were published in [2] and [26], respectively.“ Ein
weiteres Zählargument für `r = 0` steht dort nicht. Tabelle 7 (S. 25) führt als Schlüssel „p (17)“ und
„v (18)“, wobei (18) die Formel von Satz 8.1 ist. Das Kürzel „v“ kommt in den Tabellenspalten `r = 0`
nur dreimal vor, immer bei `s = 3`, `n = q + 2`: S. 28 „5,3 v 33 d“ (`q = 3`), S. 30 „7,3 v 135−180 s“
(`q = 5`), S. 32 „9,3 v 354−472 s“ (`q = 7`). Die Seitenzahlen sind die gedruckten Zahlen, sie stimmen
im Preprint mit den PDF-Seiten überein.

**Antwort:** Der Satz bezieht sich nur auf Satz 8.1. Weitere Fälle folgen in §8 nicht. Die Tabellen
S. 29–36 habe ich nur nach dem Kürzel „v“ durchsucht, nicht im Ganzen gelesen.

### 9.2 Vorbehalte, die weiter gelten

Die Formulierung „ohne den Vorbehalt“ in Abschnitt 8 war zu weit; sie ist oben ersetzt. „Nicht
gefunden“ (Frage 1) bleibt vorläufig, weil:

1. die Positivkontrolle der Suche in CA-Sprache nicht bestanden ist (Bush 1952 und Kounias–Petros 1975
   kamen nur über ca-tools, nicht über die Websuche),
2. Hiess–Kampel `2510.17596` nur als Suchmaschinen-Auszug bekannt ist. Lesestand „Suchspur,
   ungelesen“, in Abschnitt 5 berichtigt; vorher stand dort „nur Abstract oder Review gelesen“,
3. nicht unter „surjective codes“ gesucht wurde, obwohl CKRS diesen Namen gleichwertig nennt
   (Abstract: „covering arrays (equivalently, surjective codes)“).
