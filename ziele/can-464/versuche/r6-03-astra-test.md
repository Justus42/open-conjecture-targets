# R6-03 Falsifikationstest der Astra-Ungleichungen (2) und (1), Programm 1

- **Datum:** 29.11.2026, 23:13–23:36 UTC (Läufe), Bericht bis Commit dieser Datei.
- **Gegenstand:** `versuche/openrouter/r5-astra-ideen.md`, Abschnitt 1: Ungleichung (2) („Flächenrechnung“),
  der Zwischenschritt davor, der Symbolschnitt-Schritt und Ungleichung (1). Kein Beweisversuch, keine Reparatur.
  Die Antwort ist eine Idee, kein Beleg; „BEWIESEN“ dort ist Selbstauskunft des Modells.
- **Programm:** `rechnung/r6-astra-test/p1_astra.py` (Python 3, nur Standardbibliothek, ganze Zahlen),
  Ausgaben im selben Ordner. Die Läufe „random“, „exhaustive“, „positive“, „negative“ liefen vor der letzten
  Änderung, die nur die Funktion `run_real` betraf (getrennte Zählung wiederholter Zeilen); „real“ lief mit der
  eingecheckten Fassung (23:32:47–23:35:22 UTC).
- **Eingaben:** `chrispbsmolen/ca-tools @ 6e43245` (frischer Klon, nur gelesen), `table/arrays/`, z. B.
  `CA_340_4_6_4.txt` SHA-256 `dd10b6b7…de20b`, `CA_4250_5_7_5.txt` `0fb696c8…5ec`, `CA_5_2_4_2.txt` `097b8e7c…49b1`,
  `CA_21_4_6_2_2c6505cd.txt` `2c6505cd…580c`.

## Ergebnis

**Kein Gegenbeispiel zu (2), zum Symbolschnitt-Schritt oder zu (1)** an 468 echten Arrays, 328 zufälligen
Arrays und allen Arrays der erschöpften kleinen Fälle, mit und ohne doppelte Zeilen. Belegart: **Suche**.

**Ein Zwischenschritt des Beweises von (2) ist mit doppelten Zeilen falsch:** die Ungleichung
`H <= q^n − (1 + ns)M + Σ_Flächen [(a − 1)(b − 1) + m − 1]`. Sie scheitert in 1.532 bzw. 11.856 (zwei Lesarten
von `m`) der 26.920 erschöpften Multimengen mit wiederholten Zeilen, nie bei verschiedenen Zeilen
(0 von 7.922). Kleinstes Beispiel: `{000, 000, 111}` als `CA(3; 1, 3, 2)`: `H = 0`, rechte Seite `−1`. Das widerlegt
weder (2) noch (1) (beide halten in allen diesen Fällen), betrifft aber den Beweisweg, sobald doppelte Zeilen
zugelassen sind. Die Antwort setzt verschiedene Zeilen voraus („Für die untere Schranke darf man ein minimales
Array, also verschiedene Zeilen, annehmen“); B1 erlaubt doppelte Zeilen (0.2).

## Was genau getestet wurde (wörtlich gelesen, keine eigene Lesart)

Bezeichnungen der Antwort: `n` Spalten, Stärke `n − 2`, `M = q^(n−2) + e`, `s = q − 1`, `J = C(n, 2)`, `r_e = e mod s`,
`H` = Zahl der Wörter außerhalb aller Einskugeln. Für das ganze Array `N = q^t + x`, `n = t + 1`,
`D = q^t (q − 1)(t + 1 − q)`, `y = floor(x/q)`, `r = y mod s`.

| Name | Aussage | Wo in der Antwort |
|---|---|---|
| (2) | `H <= q^n − (1 + ns)M + J[qe − r_e(s − r_e)]`, für `n − 1 >= q` | Flächenrechnung |
| (2-Fläche) | `H <= q^n − (1 + ns)M + Σ [(a − 1)(b − 1) + m − 1]` über Flächen mit `m >= 1` Zeilen | „Damit ist …“ |
| (S) | `N − M − H(Schnitt) <= n x` | Symbolschnitt |
| (1e) | (1) mit `e` des Schnitts statt `y` | „gibt (1) zunächst mit `e` statt `y`“ |
| (1) | `t x + (qJ − ns) y − J r(s − r) >= D/q`, für `t >= q` | Formel (1) |
| `e <= y` | Überschuss des seltensten Schnitts | Symbolschnitt |

Wo der Text eine Wahl lässt, sind alle Lesarten getestet und getrennt gezählt:
- „das seltenste Symbol“ in „einer Spalte“: Lesart A = seltenstes Symbol jeder Spalte; Lesart B = jedes Symbol
  jeder Spalte (stärker als behauptet). Beide ohne Verstoß.
- `m` in (2-Fläche): mit Vielfachheit (m1) oder als verschiedene Wörter (m2). Bei verschiedenen Zeilen gleich.
- (2) wird auch an jedem Symbolschnitt der ganzen Arrays getestet (der Schnitt ist ein Array der Stärke `n − 2`).

## Zahlen

| Lauf | Arrays | Verstöße (2), (S), (1e), (1), `e <= y` | Verstöße (2-Fläche) |
|---|---|---|---|
| echte Arrays, Projektionen mit verschiedenen Zeilen | 162 Tests von (1), 273 von (2), 2.291 Schnitte | 0 | 0 |
| echte Arrays, Projektionen mit wiederholten Zeilen | 3.024 / 3.356 / 27.771 | 0 | m1: 50, m2: 1.259 |
| echte Arrays mit etwa 5 % Kopien | 162 / 273 / 1.251 | 0 | m1: 26, m2: 73 |
| zufällig (Seed 20261130), 328 Arrays in 9 Zellen | 273 / 328 / 2.429 | 0 | 0 |
| zufällig, je 2 Kopien | 273 / 328 / 1.876 | 0 | m1: 65, m2: 140 |
| erschöpfend, Mengen (`(2,4,3)`, `(3,5,2)`) | 5.656 Arrays | 0 | 0 |
| erschöpfend, Multimengen (`(1,3,2)`, `(2,4,2)`, `(3,5,2)`) | 34.842 Arrays (7.922 ohne, 26.920 mit Wiederholung) | 0 | m1: 1.532, m2: 11.856, alle mit Wiederholung (`p1_dupsplit.py`) |

**Echte Arrays:** alle 468 Dateien in `table/arrays` mit `k >= t + 2`, `t + 1 >= q`, `q^(t+2) <= 100.000`,
`N <= 60.000`, `N·k <= 3.000.000`; je Datei bis zu 8 Wahlen von `t + 2` Spalten (alle, wenn höchstens 8, sonst die
ersten und 7 zufällige). Jede Wahl vorher auf Überdeckung geprüft. Zellen mit `t >= q` und kleinstem `N`:
`(2,4,2)` 5, `(3,5,2)` 10, `(4,6,2)` 21, `(5,7,2)` 42, `(6,8,2)` 85, `(7,9,2)` 170, `(8,10,2)` 341, `(9,11,2)` 682,
`(10,12,2)` 1365, `(3,5,3)` 33, `(4,6,3)` 111, `(5,7,3)` 351, `(6,8,3)` 1457, `(4,6,4)` 340, `(5,7,4)` 2044,
`(6,8,4)` 12280, `(5,7,5)` 4250. Viele Dateien haben mehr Spalten; ihre Projektionen haben oft wiederholte
Zeilen, deshalb die getrennte Zählung.

**Zufällige Arrays:** Gier-Konstruktion mit anschließendem Entfernen überflüssiger Zeilen, dazu Störungen
bekannter Arrays (1–3 Zeilen löschen, gierig reparieren, reduzieren). Zellen und `N`: `(2,4,2)` 5–6, `(2,4,3)` 9–13,
`(3,5,2)` 10–13, `(3,5,3)` 33–42, `(3,5,4)` 64–96, `(4,6,2)` 21–28, `(4,6,3)` 111–141, `(4,6,4)` 340–438,
`(5,7,2)` 42–56.

**Erschöpfend:** alle `CA(N; 1, 3, 2)` für `N = 2..6` (Multimengen), alle `CA(N; 2, 4, 2)` für `N = 5..8`
(Multimengen), alle `CA(N; 2, 4, 3)` für `N = 9, 10` (verschiedene Zeilen), alle `CA(N; 3, 5, 2)` für `N = 10, 11`
(Mengen und Multimengen). Anzahlen in `exh_ausgabe.txt`.

## Kontrollen

- **Positiv** (`positiv_ausgabe.txt`, 5 von 5): ternärer Hamming-Code `[4, 2, 3]_3` ist `CA(9; 2, 4, 3)` mit
  `H = 0` und rechter Seite von (2) gleich 0; binärer Wiederholungscode ebenso; `H = 11` für eine Zeile in `[2]^4`;
  der Aufzähler findet genau die 16 beschrifteten Kopien des eindeutigen `CA(5; 2, 4, 2)` und kein `CA(4; 2, 4, 2)`.
- **Negativ** (`negativ_ausgabe.txt`, 5 von 5 schlagen an): (1) um 1 verschärft scheitert am optimalen
  `CA(5; 2, 4, 2)`; (S) mit `t x` statt `n x` scheitert dort; (2) ohne Flächenterm scheitert an Schnitten von
  `CA(21; 4, 6, 2)`; `CA(340; 4, 6, 4)` ohne letzte Zeile wird als Nicht-CA erkannt; Zählwerk meldet Verstöße.
  Eine erste Fassung der Negativkontrolle N2 (am 340er Array) schlug **nicht** an, weil dort viel Luft ist; ersetzt.

## Grenzen

- Belegart **Suche**: schließt nichts aus.
- (1) ist nur in kleinen Zellen nahe an ihrer Schwelle getestet (bei `(2,4,2)` und `(3,5,2)` gilt Gleichheit bzw.
  fast Gleichheit; (S) ist am optimalen `CA(5; 2, 4, 2)` scharf). Für `(4, 6, 4)` hat kein getestetes Array weniger
  als 340 Zeilen; die Stelle, an der (1) dort etwas aussagt, ist nicht erreicht.
- Nicht getestet: das Zusatzargument für `q = 4`, `x = 22` (Einzelfallargument, keine Ungleichung an Wörtern) und
  Abschnitt 2 der Antwort (binäre Kopplung). Die Auswertung von (1) je Zelle macht Programm 2.

## Unklare Stellen der Antwort (benannt, nicht durch eigene Lesart ersetzt)

1. **Verschiedene Zeilen.** Die Antwort nimmt sie an. Der Zwischenschritt (2-Fläche) ist mit doppelten Zeilen
   nachweislich falsch (oben). Ob (1) für jedes CA gilt oder nur für minimale, sagt die Antwort nicht; B1 und die
   Lean-Aussage sprechen über jedes CA.
2. **Herleitung von (2-Fläche).** Unklar bleiben: was in „genau `ab − m` Beiträge zu dieser Paarsumme“ gezählt
   wird; wie aus `Σ C(d, 2)`, `L` und „`2m − a − b` summiert sich zu `(n − 1)L >= qL`“ der Term
   `(a − 1)(b − 1) + m − 1` wird (das Vorzeichen, mit dem `L` eingeht, steht nicht da); wo `n − 1 >= q` gebraucht wird.
3. **Symbolschnitt `N − M − H <= n x`.** Die Verrechnung („für jedes `j` verbraucht das höchstens `x`
   Überschusseinheiten“, „bei Anordnung der Schnittzeilen zuerst wird nur ein nicht-erstes Vorkommen belastet“)
   ist nicht nachvollziehbar ausgeschrieben; welche `t`-Projektion zu welchem `j` gehört, steht nicht da.
4. **„Das seltenste Symbol“ in „einer Spalte“:** welche Spalte, offen. Getestet: jede.
5. **Übergang von `e` zu `y`:** behauptet über Monotonie in `e` („mindestens `2J − ns > 0`“); die Monotonie der
   linken Seite in `x` („Monotonie schließt alle kleineren Werte aus“) ist nur behauptet.
6. **`x`** ist in Abschnitt 1 nicht definiert (aus B1 übernommen: `N = q^t + x`).
7. **Zusatzargument 278 → 279:** viele unbelegte Einzelschritte („nur diese Partition von 5 erreicht 13“,
   „verliert mindestens zwei weitere Einheiten“, „drei Ebenen mit je vier Zeilen“). Nicht getestet.

## Verbrauch

Eine Sitzung, 0 Subagenten, 0 Fremdmodell-Anfragen. Läufe zusammen etwa 12 Minuten Rechenzeit auf einem Kern.

## Bericht der Runde 6 (Sitzung Stand-Wache, Lesen, Programm 1)

**Ergebnis:** Stand-Wache ohne Fund, keine Abbruchregel. Programm 1 findet kein Gegenbeispiel zu (2), zum
Symbolschnitt-Schritt oder zu (1); ein Zwischenschritt des Beweises von (2) ist mit doppelten Zeilen falsch.
Die gelesene Literatur (Johnson–Entringer, Johnson 1990, CKRS 8.1) arbeitet mit Symbolschnitten, nicht im Rahmen
von B1.

**Urteil Test (mit Programm 2, PR #30, nur nach dessen Bericht):** **Kein Gegenbeispiel gefunden, Belegart Suche.**
Programm 1 an Wörtern (echte, zufällige, erschöpfte kleine Arrays), Programm 2 an 44 Zellen `(t, t + 2, q)`,
`2 <= q <= 9`, `q <= t <= 10`, gegen ca-tools; beide ohne Verstoß. Nicht widerlegt, nicht belegt. Zusatzbefund: der
Zwischenschritt (2-Fläche) gilt nur für verschiedene Zeilen.

**Urteil Lesen:** **Nur ein anderes Argument.** Im Rahmen von B1 (Glieder 10, 11) ist in den gelesenen Quellen
kein besserer Schluss in Sicht. Ungleichung (1) ist ein Symbolschnitt-Argument wie CKRS Satz 8.1 und
Johnson–Entringer; CKRS 8.1 selbst braucht ungerades `q` und `t = 3` und überträgt sich nicht unmittelbar auf
`(4, 6, 4)` (Herleitung).

**Belege:** Commits auf Zweig `claude/project-thread-uqjjd6` (`73b362a`, `4649d81` und der Commit dieser Datei);
Ausgaben in `rechnung/r6-astra-test/`; ca-tools `6e43245`.

**Abweichungen und eigene Fehler:** drei Dateien statt einer (Stand-Wache, Lesen, Test; so beauftragt).
Zeitangabe der Stand-Wache zuerst zu weit (23:20 statt 23:11), im zweiten Commit berichtigt. Erste Fassung der
Negativkontrolle N2 schlug nicht an, ersetzt. Erster Lauf an echten Arrays zählte Projektionen mit wiederholten
Zeilen als „verschiedene Zeilen“; berichtigt und neu gelaufen. Ein erster Lauf an echten Arrays brach wegen
Speicher ab (zu viele Spaltenwahlen bei sehr breiten Arrays), behoben. `STATUS.md`: nur Stand-Wache-Zeile und
Verbrauch nachgetragen, kein Status gesetzt.

**Offene Punkte:** (1) nahe ihrer Schwelle bei `(4, 6, 4)` ist mit Arrays nicht testbar (kein Array unter 340
bekannt). Haas–Schlage-Puchta (EJC 16 R133) und „Codes via Partitions“ ungelesen (gesperrt). Die unklaren
Stellen 1–7 oben.

**Empfehlung:** Weiter nur, wenn Justus (1) als Kette ausschreiben und prüfen lassen will; dann zuerst die
unklaren Stellen 2 und 3 und die Frage doppelter Zeilen klären. Den alten Schluss (B1, 264) nicht ersetzen,
solange (1) nur Idee ist.
