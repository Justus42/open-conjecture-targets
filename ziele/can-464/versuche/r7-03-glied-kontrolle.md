# R7-03 Glied-Kontrolle zu B2 (Glieder 1 bis 11), Abgleich 12 bis 14

- **Datum:** 30.11.2026, Läufe 00:40:18–00:47:56 UTC, Bericht bis Commit dieser Datei.
- **Gegenstand:** `behauptungen/b2-symbolschnitt-t-t2-q.md` @ `297e032` (SHA-256 `220a5a5e…1e64`). Jedes Glied wörtlich
  nachgerechnet, nichts repariert. Kein Beweisversuch.
- **Programm:** `rechnung/r7-glied-kontrolle/glieder.py` (Python 3.13.18, nur Standardbibliothek, ganze Zahlen). Es
  erweitert das Programm aus Runde 6 (`rechnung/r6-astra-test/p1_astra.py`, unverändert importiert für Einlesen,
  Überdeckungsprüfung, Löcherzahl, Zufalls- und Aufzähl-Arrays). Ausgaben im selben Ordner.
- **Eingaben:** `chrispbsmolen/ca-tools @ 7b924c6` (frischer Klon, nur gelesen), `table/arrays/`.

## Ergebnis

**Kein Verstoß gegen eine Aussage der Glieder 1 bis 11 im Geltungsbereich, den das Glied nennt**, an 430 echten
Arrays, 328 zufälligen Arrays (mit und ohne doppelte Zeilen) und allen Arrays der erschöpften kleinen Fälle.
Belegart: **Suche** (schließt nichts aus). **Glieder 12 bis 14:** alle Werte, die Programm 2 aus Runde 6
(`rechnung/r6-p2/ausgabe.txt`) enthält, sind gleich dem Entwurf.

Verstöße gibt es nur dort, wo B2 sie selbst ankündigt: Die Gleichungen von Glied 4 und 5 und Ungleichung (4) von
Glied 6 gelten nach B2 nur für verschiedene Zeilen; an Arrays mit wiederholten Zeilen scheitern sie (getrennt
gezählt, Kennung `[dup]`). Die Endungleichungen (2), (S), (1) halten auch dort (Glied 3, 8, 10, 11).

## Was je Glied gerechnet wurde

| Glied | geprüfte Aussagen | Verstöße (verschiedene Zeilen / mit Wiederholung) |
|---|---|---|
| 1 | je `t`-Menge: alle `m_{T,u} >= 1`; `Σ(m − 1) = P − q^v`; Zahl der Nicht-Erstvorkommen `= P − q^v` | 0 / 0 |
| 2 | `2J − ns = n(n − q) >= n`; `G(u+1) − G(u) >= 2J − ns`; `A(x+1) − A(x) >= t` (`q = 2..11`, `n = q+1..15`, `u, x = 0..399`) | 0 |
| 3 | gestrichenes Array hat Stärke `n − 2`, gleiches `H`; rechte Seite von (2) bei `e'` höchstens bei `e`; Umformung der rechten Seite; Zuwachs je Schritt `>= n − 1` | 0 / 0 |
| 4 | `ℓ = nM − L`; `Σ_{w∉U} d(w) = q(nM − L) − nM`; Kugel ⇔ besetzte Gerade (jedes Wort); `H = q^n − M − #{w∉U: d > 0}`; (3); `L >= 0` | 0 / Gleichungen für `Σd` und `H` scheitern immer (erwartet: `M` zählt Indizes) |
| 5 | jede der `J q^(n−2)` Flächen besetzt; `Σ_{w∉U} C(d, 2) = Σ_F (ab − m)` | 0 / Gleichung scheitert (erwartet) |
| 6 | `Σ_F (2m − a − b) = (n − 1)L`; `qL <= (n − 1)L`; (4) | 0 / (4) scheitert in 360 (echt), 605 (zufällig), 76.764 (erschöpft) Fällen, wie in B2 Glied 6 angekündigt |
| 7 | je Orientierung `Σ z_F = e`; je Fläche `(a−1)(b−1) <= min(z, s)^2`; je Orientierung `Σ min(z, s)^2 <= se − P(e)`; `⌊e/s⌋s² + r_e² = se − P(e)` | 0 / 0 |
| 8 | (2) | 0 / 0 |
| 9 | jeder Symbolschnitt (jede Spalte, jedes Symbol) ist `CA(M; n − 2, n, q)`; `M >= q^(t−1)`; für das seltenste Symbol (kleinstes bei Gleichstand) `e <= y` | 0 / 0 |
| 10 | Verfahren wörtlich ausgeführt, für **jede** Spalte und **jedes** Symbol: passendes `j` existiert; jede Belastung ist kein Erstvorkommen auf `T_j`; Belastungen je `j` verschieden; unbelastet `<= H`; je `j` höchstens `x`; Belastungen `>= N − M − H`; (S) | 0 / 0 |
| 11 | `q^t + ns q^(t−1) − q^n = D/q`; `D/q <= tx + G(e)` (seltenstes und jedes andere Symbol); `G(e) <= G(y)`; (1) | 0 / 0 |

Umfang: echte Arrays: alle 430 Dateien in `table/arrays` mit `k >= t + 2`, `t + 1 >= q`, `N <= 20.000`,
`N·k <= 1.500.000` und tragbarer Wortzahl; je Datei bis zu 4 Wahlen von `t + 2` Spalten, jede vorher auf Überdeckung
geprüft; darunter `CA_340_4_6_4` und `CA_4250_5_7_5`. Zufällig (Seed 20261130): 328 Arrays in 9 Zellen von `(2,4,2)`
bis `(4,6,4)` (`N` 340–434), je zusätzlich mit 2 Kopien. Erschöpfend: alle `CA(N; 2, 4, 2)`, `N = 5..8` (Multimengen),
alle `CA(N; 3, 5, 2)`, `N = 10, 11` (Mengen und Multimengen), als Flächenarrays zusätzlich alle `CA(M; 1, 3, 2)`,
`M = 2..6`, und alle `CA(M; 2, 4, 3)`, `M = 9, 10` (Mengen). Anzahlen in `exh_ausgabe.txt`.

## Glieder 12 bis 14: Abgleich mit Programm 2 (Runde 6)

| Zelle | `D/q` | `A(x0 − 1), A(x0)` | `x0` | Schranke | Entwurf |
|---|---:|---:|---:|---:|---|
| (2,4,2) | 2 | 0, 2 | 1 | 5 | gleich |
| (3,5,2) | 8 | 3, 14 | 2 | 10 | gleich |
| (4,6,2) | 24 | 23, 27 | 3 | 19 | gleich |
| (5,7,2) | 64 | 39, 68 | 4 | 36 | gleich |
| (3,5,3) | 18 | 16, 19 | 5 | 32 | gleich |
| (4,6,4) | 192 | 189, 193 | 22 | 278 | gleich |
| (5,7,5) | 2500 | 2483, 2524 | 170 | 3295 | gleich |

Nicht in Programm 2 enthalten und daher hier **nicht abgeglichen**: die Spalten `J` und `qJ − ns` von Glied 14 und
die Einzelterme `y, r, tx, (qJ − ns)y, Jr(s − r)` der Tabellen in Glied 12 und 13 (nur `A` selbst). Die Spalte
„wahrer Wert“ von Glied 14 nennt B2 selbst „vorgegeben“; hier nicht geprüft.

## Kontrollen

- **Positiv** (`positiv_ausgabe.txt`, 11 von 11): ternärer Hamming-Code als `CA(9; 2, 4, 3)` mit `H = 0` und rechter
  Seite (2) `= 0`; Wiederholungscode ebenso; das Beispiel aus Glied 6 (`H = 0`, Flächensumme 3, rechte Seite −1);
  (S) am optimalen `CA(5; 2, 4, 2)` scharf; `A(21) = 189`, `A(22) = 193`, `A(169) = 2483`, `A(170) = 2524`; die Dateien
  des 340er und 4250er Arrays werden gelesen und als CA erkannt; Aufzähler findet 16 `CA(5; 2, 4, 2)` und kein mit 4 Zeilen.
- **Negativ, Verschärfung um 1** (`arith_negativ.txt`, `exh_negativ.txt`): Jede Gleichung als `links = rechts + 1`,
  jede Ungleichung um 1 verschärft, im Glied 10 die Schnittzeilen zuletzt. Arithmetik: 8 von 8 schlagen an.
  Erschöpfend: 38 von 52 Prüfungen schlagen an. Nicht angeschlagen haben die Ja/Nein-Prüfungen (dafür die gezielten
  Kontrollen unten), „Belastungen je `j` verschieden“ (nicht gezielt kontrolliert), sowie drei Ungleichungen ohne
  Fall mit Abstand 1 in diesen kleinen Fällen: `G(e') `-Vergleich in Glied 3 (Zuwachs je Schritt `>= n − 1 >= 2`,
  in der Arithmetik angeschlagen), `M >= q^(t−1)` und `D/q <= tx + G(e)` für nicht seltenste Symbole.
- **Negativ, gezielt** (`negctl_ausgabe.txt`, 6 von 6): `m_{T,u} >= 1` scheitert an `CA(5; 2, 4, 2)` ohne eine Zeile;
  „Schnitt ist CA“ scheitert am 340er Array ohne letzte Zeile; ein Nicht-CA wird verworfen; Kugel ⇔ Gerade scheitert
  bei Radius 2; `L >= 0` scheitert mit `c_g − 2`; „passendes `j` existiert“ scheitert für ein Loch.

## Grenzen

- Belegart **Suche**. In der Zelle `(4, 6, 4)` hat kein getestetes Array weniger als 340 Zeilen; die Stelle, an der (1)
  dort etwas aussagt (`N` um 278), ist mit Arrays nicht erreichbar.
- Die Glieder 4 bis 8 sind an Flächenarrays mit `q^n <= 100.000` Wörtern gerechnet.
- Die Rückgabewerte 1 der Läufe `exhaustive`, `random`, `real` kommen allein von den `[dup]`-Zeilen (oben erklärt).

## Abweichungen und eigene Fehler

- `glieder.py` wurde nach dem Start der Läufe um den Modus `negctl` ergänzt (zweimal, die erste Fassung der Loch-Kontrolle
  schlug nicht an, weil die gewählten Schnitte keine Löcher haben; ersetzt durch den kleinsten künstlichen Fall). Die
  Prüffunktionen der übrigen Modi blieben unverändert. Eingecheckt ist die Endfassung.
- Erster Versuch, den Bericht der Stand-Wache zu schreiben, scheiterte an einem veralteten lokalen `main` (kein Commit
  entstanden); neu vom aktuellen `main @ 12b6378`.

## Läufe

```
python3 -I glieder.py positive <ca-tools>        > positiv_ausgabe.txt   00:40:18 UTC, rc 0
python3 -I glieder.py arith                      > arith_ausgabe.txt     rc 0
python3 -I glieder.py arith --neg                > arith_negativ.txt     rc 1 (soll anschlagen)
python3 -I glieder.py exhaustive                 > exh_ausgabe.txt       00:40:26–00:41:16, rc 1 ([dup])
python3 -I glieder.py exhaustive --neg           > exh_negativ.txt       00:40:26–00:41:20
python3 -I glieder.py random 20261130 <ca-tools> > random_ausgabe.txt    00:40:26–00:40:37, rc 1 ([dup])
python3 -I glieder.py real <ca-tools>            > real_ausgabe.txt      00:40:26–00:47:56, rc 1 ([dup])
python3 -I glieder.py negctl <ca-tools>          > negctl_ausgabe.txt    rc 0
```

Vier Läufe parallel auf 4 Kernen, zusammen etwa 8 Minuten.

## Bericht

**Ergebnis:** Glieder 1 bis 11 einzeln ohne Verstoß in ihrem Geltungsbereich (Belegart Suche); wo B2 verschiedene
Zeilen verlangt, scheitern die Zwischengleichungen bei Wiederholungen wie angekündigt. Glieder 12 bis 14 stimmen mit
Programm 2 überein, soweit es die Werte enthält.

**Belege:** Commits dieses Zweigs (`claude/project-thread-taw92b`, PR #33); Ausgaben in `rechnung/r7-glied-kontrolle/`;
ca-tools `7b924c6`.

**Offene Punkte:** Einzelterme in Glied 12–14 und Spalten `J`, `qJ − ns` nur von Prüfer D nachgerechnet, nicht von
einem zweiten Programm. Prüfung nach 5.2 für 278 und 3295 (zwei Programme plus Prüfer, der beide Läufe wiederholt) steht aus.

**Empfehlung:** weiter; nächster Schritt nach Entscheidung von Justus (Lean für B2 oder weitere Verschärfung).
