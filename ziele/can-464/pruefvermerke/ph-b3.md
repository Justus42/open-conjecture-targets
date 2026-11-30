# Prüfvermerk ph-b3: Behauptung B3 (Radius-2-Symbolschnitt, `q` ungerade)

- **Geprüfte Datei:** `ziele/can-464/behauptungen/b3-radius2-q-ungerade.md`
- **Commit:** `67c36b1fa254c74687e3c3a8584bd7163fff1422`
- **SHA-256 der Datei:** `ab680d09c802fd323e5f569aa1da26266517de44516b8947bca4cc60893ae4f0` (vor der Prüfung nachgerechnet, stimmt)
- **Grundlage:** nur die Positivliste: die Datei oben, `PROTOKOLL.md` Abschnitt 5, `CLAUDE.md`
- **Code** (im selben Ordner, Python 3, sympy 1.14.0, numpy 2.5.3):
  - `ph_b3_algebra.py` — SHA-256 `e3bb2dae1b589cc5ecd70a636b67c2bac6e97879f73b967b7c15ac07b73d135d`
  - `ph_b3_tabelle.py` — SHA-256 `6e30dccc18513de404d23b991de35281149535091226fee76bfd1b085fb95eb5`
  - `ph_b3_instanzen.py` — SHA-256 `29533d698af5459e742a2db7875079d0730f121f184688c8ba5443368bd2c7b6`
- **Datum:** 2026-11-30
- **Rolle:** Prüfer nach Protokoll Abschnitt 4. Kein Status vergeben.

## Ergebnis

Alle elf Glieder (0 bis 10) gelten. Ich habe weder einen Rechenfehler noch ein Gegenbeispiel noch eine
logische Lücke gefunden. Jede Umformung habe ich von Hand und symbolisch (sympy, allgemeines `q`)
nachgerechnet, die Tabelle aus Glied 4 durch vollständiges Abzählen für `q = 3, 5, 7`. Die Kette habe ich
außerdem an konkreten Fällen getestet: für `q = 3` vollständig, für `q = 5` mit Stichproben.
Für allgemeines `q` ist das Ergebnis eine Herleitung von Hand, kein formaler Beweis. Nach 5.1 reicht das nicht
für den Status geprüft.

## Urteil je Glied

| Glied | Inhalt | Urteil | Belegart (5.4) | Grundlage |
|---:|---|---|---|---|
| 0 | Definitionen, `x >= 0`, `m_{A,z} >= q` | gilt | Herleitung | von Hand |
| 1 | Symbolschnitt, Stärke `n−3`, `0 <= e <= y` (I.3) | gilt | Herleitung; Instanzen | von Hand; Teil C |
| 2 | (I.4) `N − M − H_2 <= C(n,2)·x` | gilt | Herleitung; Instanzen | von Hand; Teil C |
| 3 | (I.6)/(I.7), braucht `q` ungerade | gilt | voll (Identität, sympy) + Herleitung | `ph_b3_algebra.py` |
| 4 | Kugelgrößen, Schnitttabelle | gilt | voll für `q = 3, 5, 7`; Herleitung für allgemeines `q` | `ph_b3_tabelle.py`, von Hand |
| 5 | (I.8), (I.9), (I.10) | gilt | Herleitung; Instanzen | von Hand; Teile A, B |
| 6 | (I.11), (I.12) mit Schranken an `Q_3`, `Q_2` | gilt | voll (Vielfachheiten, Identitäten); Herleitung (Doppelzählung) | `ph_b3_algebra.py`; Teile A, B |
| 7 | (I.14) und `H_2 <= F(e)` (I.13) | gilt | voll (Elimination symbolisch); Herleitung (Ungleichungsschritte) | `ph_b3_algebra.py`; Teile A, B |
| 8 | wiederholte Schnittzeilen | gilt | Herleitung; Instanzen | von Hand; Teil C |
| 9 | (I.15), (B3), `L` streng steigend | gilt | voll (Algebra) + Herleitung | `ph_b3_algebra.py`; Teil C |
| 10 | Auswertung 11 / 640 / 117852 | gilt (bedingt auf Glied 9) | voll | `ph_b3_algebra.py` |

## Befunde

**Glied 0.** Die Definitionen sind in sich stimmig. `m_{A,z} >= q` gilt, denn zu jeder Spalte `j` außerhalb
von `A` ist `A ∪ {j}` eine `(n−3)`-Menge, und alle `q` Erweiterungen von `z` kommen vor. Eine solche Spalte gibt
es, weil `n − 4 < n`. Der Fall `q = 3` (`A = ∅`, `m_{∅} = M >= 3`) ist richtig behandelt. `x >= 0` gilt.

**Glied 1.** `T ∪ {c}` hat `n − 2 = t` Spalten, daraus folgt die Stärke `n − 3`. Das seltenste Symbol kommt
höchstens `N/q`-mal vor, also `e <= x/q`, und weil `e` ganz ist, folgt `e <= y`. Gilt.

**Glied 2.** Ich habe die Belastungsregel nachgeprüft. Jeder Index außerhalb des Schnitts wird höchstens einer
Projektion `T_E` zugeordnet und ist dort nachweislich kein Erstauftreten: Die frühere Zeile ist entweder die
Schnittzeile von `u`, weil die Schnittzeilen zuerst stehen und `T_E` die Spalte `c` nicht enthält, oder das
frühere Vorkommen desselben Lochworts. Verschiedene Indizes auf derselben Projektion sind verschiedene
Nicht-Erstauftreten. Davon hat jede Projektion genau `N − q^t = x`, unabhängig von der Reihenfolge der Zeilen.
Unbelastet bleibt höchstens ein Index je verschiedenem Lochwort, also höchstens `H_2` Indizes. Gilt. Die
Schnittzeilen selbst werden nicht belastet. Ihre Nicht-Erstauftreten ungenutzt zu lassen schadet der
Ungleichung nicht.

**Glied 3.** Die Identität (I.6) gilt symbolisch. `(d − m)(d − m − 1) >= 0` gilt für ganzes `d` genau dann
sicher, wenn `m` ganz ist. Die Negativkontrolle zeigt, dass der Ausdruck für gerades `q` (4, 6, 8) negativ wird.
Der Hinweis „nur hier wird `q` ungerade gebraucht“ ist also berechtigt. (I.7) folgt durch Summation über `V`,
weil die Löcher genau die Wörter in `V` mit `d_2 = 0` sind.

**Glied 4.** Ich habe alle Tabellenwerte für `q = 3, 5, 7` vollständig abgezählt. Je `δ` waren es drei Wortpaare
`(u, u')`, darunter zufällige Lagen und Werte und ein zufälliges `u ≠ 0`, beide Reihenfolgen. Alle stimmen. Die
Werte hängen nur von `δ` ab und sind symmetrisch. Für allgemeines `q` habe ich jeden Eintrag von Hand nach dem
Stellenschema aus dem Rechenweg hergeleitet:

- `δ=1`: `q`, `(n−1)s = q(q−1)`, `(q−2)(n−1)s`.
- `δ=2`: `2`, `1 + 2(q−2) = 2q−3`, `(q−2)² + 2(n−2)s`.
- `δ=3`: `0`, `3`, `3!·(q−2)`.
- `δ=4`: `C(4,2) = 6`.

Alles stimmt.

**Glied 5.** (I.8) ist richtig: Bonferroni, und `q^n − q²M = q^q·s − q²e`. Auch (I.9) ist richtig: Es nutzt
`S_2(u) ∩ B_1(u) = ∅`, die Symmetrie der Tabellenwerte und den Faktor 2 für ungeordnete Paare. (I.10) ist
ebenfalls richtig. Kleine Unschärfe im Wortlaut: `Σ C(d_2(w), 2)` zählt nicht „Paare mit einem gemeinsamen
`w`“, sondern Tripel `(w, {u, u'})`. Die Ungleichung ist trotzdem korrekt, das ist keine Lücke. Die Voraussetzung
„verschiedene Zeilen“, also `|U| = M`, wird gebraucht und steht da.

**Glied 6.** Die Vielfachheiten `C(n−δ, n−3)` und `C(n−δ, n−4)` habe ich für alle ungeraden `q` von 3 bis 39
nachgerechnet, ebenso die Mengenzahlen `C(q+1, 3)` und `C(q+1, 4)`. Für `δ >= 5` ist der Beitrag 0. Die
Doppelzählung je `B` und je `A` stimmt, ebenso `Σ_z r_{A,z} = M − q^(n−3) = e`. Die Schranke `Σ C(z, 2) <= C(e, 2)`
bei `Σ z = e` und `z >= 0` folgt aus der Superadditivität von `C(·, 2)`. Gilt. Bei verschiedenen Zeilen sind die
Gleichungen exakt; an Instanzen sind sie jedes Mal exakt erfüllt.

**Glied 7.** Die Vorzeichen beim Einsetzen passen. Die Elimination von `P_4` ergibt (I.14) exakt: sympy, mit
allgemeinem `q` und zusätzlich numerisch für `q = 3` bis 13. Die konstanten Terme heben sich auf. `P_1` und `P_3`
fallen im Anteil von `Σ C(d_2, 2)` weg, `P_2` bleibt mit dem Faktor `q` stehen. Das stimmt mit der Beschreibung
überein. Die Differenzen der Koeffizienten sind `(3q² − 5q)/(q+1)`, `2(3q² − 8q + 1)/(q² − 1)` und `0`. Sie sind
für ungerade `q` von 3 bis 99 nicht negativ, allgemein für `q >= 3` von Hand. Danach darf man (I.11) einsetzen,
weil `P_δ >= 0`. Die Faktoren `4q(q−1)` und `2q(q−2)` stimmen. Daraus folgt
`F(e) = q(3q−4)e² − 2qe` und die Differenz `F(e+1) − F(e) >= 9`. Gilt.

**Glied 8.** Streicht man doppelte Zeilen, bleiben `U`, `V` und `H_2` gleich, und die Stärke bleibt erhalten.
Es gilt `0 <= e' <= e`, und `F` steigt. Gilt. Die Rückführung ist auch nötig: Glied 2 rechnet mit dem `M`
einschließlich Wiederholungen, Glied 7 nur mit verschiedenen Zeilen.

**Glied 9.** `N − M` stimmt. Mit (I.4) und `H_2 <= F(e)` folgt (I.15). Die Funktion `g(e) = F(e) + e` steigt auf
den ganzen Zahlen `e >= 0`. Mit `e <= y` folgt `g(e) <= g(y)` und damit (B3). `L` ist streng steigend, weil der
lineare Teil streng steigt und `g(floor(x/q))` nicht fällt. Gilt.

**Glied 10.** Alle Tabelleneinträge habe ich durch eigenes Auswerten von `L` reproduziert, ebenso `x_0` und die
Schranken 11, 640 und 117852. Gilt, aber nur unter der Bedingung, dass Glied 9 gilt.

**Plausibilität (Vorwissen, im Repo nicht belegt):** Aus der Literatur ist mir `CAN(2, 5, 3) = 11` bekannt. Die
Schranke 11 widerspricht dem nicht und wäre in diesem Fall scharf. Die lokale Suche findet ein
`CA(11; 2, 5, 3)`, aber kein `CA(10; 2, 5, 3)`. Das zweite ist nur Belegart Suche und schließt nichts aus.

**Anmerkung `F**`:** Sie wirkt nicht in die Kette hinein. Kein Glied benutzt sie. Nicht geprüft.

## Rechnungen und Läufe

Alle Läufe liefen lokal und einzeln, jeweils unter 2 Minuten auf einem Kern. Am Ende stand in allen drei
Programmen `TOTAL FAILS: 0`.

1. **`ph_b3_algebra.py`** (etwa 3 s): Glieder 3 bis 7 symbolisch, Vielfachheiten aus Glied 6 numerisch,
   Algebra aus Glied 9, Neuberechnung der Tabelle aus Glied 10.
   - Negativkontrolle 1: gerades `q` macht (I.6) negativ; schlägt an.
   - Negativkontrolle 2: ein falscher `P_2`-Koeffizient in (I.14) hinterlässt einen Rest; schlägt an.
2. **`ph_b3_tabelle.py`** (etwa 10 s): vollständige Abzählung über `Q^(q+1)` für `q = 3, 5, 7`.
   - Positivkontrolle: `|B_1| = q²` und `|S_2| = C(n,2)s²` werden reproduziert.
   - Negativkontrolle: ein absichtlich verfälschter Eintrag (`S_2 ∩ S_2` bei `δ = 2`, `q = 5`, 40 statt 41)
     wird als Abweichung gemeldet.
3. **`ph_b3_instanzen.py ABC 150`** (etwa 95 s):
   - **Teil A, `q = 3`, `n = 4`, vollständig:** alle Mengen `U` der Stärke 1 mit `|U| = 3 + e`, die `0000`
     enthalten. Das ist ohne Einschränkung der Allgemeinheit erlaubt, weil Verschiebung um einen festen Vektor
     modulo `q` Abstände und Stärke erhält.

     | `e` | Mengen | max `H_2` | `F(e)` |
     |---:|---:|---:|---:|
     | 0 | 8 | 0 | 0 |
     | 1 | 3440 | 4 | 9 |
     | 2 | 251800 | 6 | 48 |
     | 3 | 7981408 | 9 | 117 |

     (I.7) bis (I.14) habe ich exakt geprüft: für `e <= 1` an allen Mengen, für `e = 2` an jeder 50. Menge. Kein
     Verstoß.
     - Negativkontrolle: Radius-1-Löcher statt Radius-2 gegen `F(e)` schlägt bei `e = 0` und `e = 1` an. Bei
       `e >= 2` schlägt sie nicht an, weil `F` dort groß ist; das ist erwartet.
   - **Teil B, `q = 5`, `n = 6`:**
     - Positivkontrolle: Der doppelt erweiterte Reed-Solomon-Code `[6,3,4]` über GF(5) wird als OA der Stärke 3
       erkannt. Bei `e = 0` gilt `H_2 = 0 = F(0)`, und (I.14) ist dort mit Gleichheit erfüllt.
     - 150 gestörte und reparierte Mengen der Stärke 3 mit `e` von 0 bis 98. (I.7) bis (I.14) habe ich exakt
       geprüft; kein Verstoß.
     - Negativkontrolle: die falsche Schranke `H_2 <= −1` schlägt 150 von 150 Mal an.
   - **Teil C, ganze Kette** mit (I.3), (I.4), `H_2 <= F(e)` bei Wiederholungen, (I.15) und (B3). Geprüft habe
     ich jede Spalte `c` und jedes seltenste Symbol.
     - Positivkontrolle: Die lokale Suche findet ein `CA(11; 2, 5, 3)`, die Kette hält darauf.
     - Negativkontrolle: Dasselbe Array ohne eine Zeile (10 Zeilen, kein CA mehr) wird als Verstoß gemeldet.
     - Geprüft habe ich 59 nahezu knappe `CA(N; 2, 5, 3)` mit `N` von 11 bis 14, 200 zufällige
       `CA(N; 2, 5, 3)` mit `N` von 17 bis 36 und 15 zufällige `CA(N; 4, 7, 5)` mit `N` von 2064 bis 2410,
       teils mit absichtlich wiederholten Zeilen. Kein Verstoß.

## Abweichungen und eigene Fehler

- Um die Abschnittsgrenzen zu finden, habe ich `grep '^## '` auf `PROTOKOLL.md` ausgeführt. Dabei habe ich die
  Überschriften der übrigen Abschnitte gesehen, aber keinen weiteren Inhalt gelesen.
- Ich habe `ls` auf `ziele/can-464/pruefvermerke/` ausgeführt, um den Ausgabeordner zu prüfen. Die
  Dateiliste wurde unterdrückt (`head -0`), und ich habe keine Dateinamen und keine fremden Vermerke gesehen.
- Am Ende habe ich zur Kontrolle der Ausgabe `ls` auf den Ordner `pruefvermerke/` ausgeführt. Dabei habe ich die
  Namen anderer Vermerke gesehen (Präfixe `pa` bis `pg`, Bezug auf B1, B2, Zahlen, Aussage und Lean), aber
  keinen Inhalt. Das Urteil oben stand zu diesem Zeitpunkt schon fest und ist davon unberührt.
- Projektgedächtnis wurde mir nicht eingeblendet. Eingeblendet war nur `CLAUDE.md`, und das steht auf der
  Positivliste.
- `CAN(2, 5, 3) = 11` stammt aus meinem Vorwissen und ist hier nicht belegt. Für das Urteil habe ich es nicht
  benutzt.
- Beim Arbeiten habe ich den Code mehrmals geändert: Bereinigungen, Stichproben für Teil A bei `e = 2`, eine
  zusätzliche Negativkontrolle in Teil C. Die Zahlen oben stammen aus dem letzten Lauf mit den angegebenen
  Prüfsummen. Teil C hängt vom Zufallsgenerator ab, deshalb schwanken die Zählungen zwischen Codeständen leicht
  (59 oder 60 knappe Arrays).

## Offene Punkte

- Für allgemeines ungerades `q` ist die Kette nur von Hand hergeleitet und symbolisch nachgerechnet, nicht
  formal belegt. Der Weg zu Status geprüft nach 5.1 (Lean) ist offen.
- Für `q = 5` testen die Instanzen die Lochschranke nur schwach: In zufälligen Mengen ist `H_2` fast immer 0,
  höchstens 2. Für `q = 7` gibt es keine Instanztests.
- Zum Wert 117852 für `(6, 9, 7)` gibt es nur die Auswertung der Formel, keinen Test an einem echten Array.
- Für Zahlen nach 5.2 fehlt ein zweites, unabhängig geschriebenes Programm aus einer anderen Sitzung.

## Empfehlung

Weiter. Ich habe keinen Fehler gefunden. Als nächste Schritte empfehle ich, die Kette in Lean zu formalisieren
(die Glieder 3 bis 7 sind reine Abzählung und Algebra) und die Zahlen aus Glied 10 von einem zweiten,
unabhängigen Programm nachrechnen zu lassen.
