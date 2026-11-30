# Behauptung B3: Radius-2-Symbolschnitt-Schranke für `CAN(q − 1, q + 2, q)`, `q` ungerade

Diese Datei ist eine Beweiskette in Prosa mit nummerierten Gliedern (0 bis 10). Sie trägt keinen Status. Jedes
Glied nennt seine Voraussetzungen. Die Zahlen im Satz und in Glied 10 sind Inhalt der Behauptung, keine
geprüften Aussagen. Absätze mit der Marke *(Rechenweg)* sind beim Abschreiben ergänzte Zwischenschritte zu
Rechnungen, deren Ergebnis die Vorlage nur angibt; sie ändern keine Aussage.

Schreibweise: `C(a, b)` ist der Binomialkoeffizient (null für `b < 0` oder `b > a`), `floor` die
Ganzzahl-Abrundung, `[A]` ist 1, wenn `A` gilt, sonst 0.

## Satz B3

Sei `q >= 3` eine **ungerade** ganze Zahl, `t = q − 1` und `k = q + 2`. Für jedes `CA(N; t, k, q)`, auch mit
wiederholten Zeilen, gilt `N = q^t + x` mit ganzem `x >= 0`. Setze `n = k − 1 = q + 1`, `s = q − 1` und
`y = floor(x/q)`. Dann gilt

```
(B3)   L(x) := (C(n, 2) − 1)·x + q(3q − 4)·y² − (2q − 1)·y  >=  q^(q−2)·(q − 1).
```

Die linke Seite ist auf den ganzen `x >= 0` streng steigend. Insbesondere gilt `CAN(2, 5, 3) >= 11`,
`CAN(4, 7, 5) >= 640` und `CAN(6, 9, 7) >= 117852`.

**Übersicht.** Glied 0 legt die Begriffe fest. Glieder 1 und 2 bilden den Symbolschnitt und verrechnen die
Zeilen außerhalb mit den Projektionen auf `t` Spalten (Radius-2-Löcher). Glieder 3 bis 7 beweisen die
Lochschranke `H_2 <= F(e)`; nur Glied 3 braucht, dass `q` ungerade ist. Glied 8 führt wiederholte Zeilen im
Schnitt auf verschiedene zurück. Glied 9 setzt zusammen, Glied 10 wertet aus.

---

### Glied 0 — Definitionen

**Voraussetzung.** `q >= 3` ungerade; `t = q − 1`, `k = q + 2`, `n = q + 1`, `s = q − 1`, `m = (q − 1)/2`.
Wegen `q` ungerade ist `m` eine ganze Zahl `>= 1`. Es gilt `n − 2 = t` und `n − 3 = t − 1 = q − 2`.

**Aussage (Definitionen).**

- Das Alphabet ist `Q = {0, …, q − 1}`. Ein `CA(P; v, h, q)` ist eine Folge `w_1, …, w_P` in `Q^h`, so dass für
  jede `v`-elementige Spaltenmenge `T` und jedes `z` in `Q^v` ein Index `i` mit `w_i|_T = z` existiert.
  Zeilenzahlen zählen **Indizes**, auch wenn Wörter gleich sind.
- Das ganze Array ist ein `CA(N; t, k, q)`, `x := N − q^t`, `y := floor(x/q)`.
- `δ(u, w)` ist der Hamming-Abstand (Anzahl verschiedener Stellen). Für `u` in `Q^n`:
  `B_1(u) = {w : δ(w, u) <= 1}`, `S_2(u) = {w : δ(w, u) = 2}`.
- Für eine Menge `U` in `Q^n`: `V := Q^n \ ⋃_{u ∈ U} B_1(u)`; für `w` in `V` ist
  `d_2(w) := |{u ∈ U : δ(w, u) = 2}|`; die Zahl der **Radius-2-Löcher** ist
  `H_2 := |{w ∈ V : d_2(w) = 0}| = |{w ∈ Q^n : δ(w, u) >= 3 für alle u ∈ U}|`;
  `P_δ := |{{u, u'} ⊂ U : u ≠ u', δ(u, u') = δ}|` für `δ >= 1`.
- Für ein `CA(M; n − 3, n, q)` mit **verschiedenen** Zeilen und `M = q^(n−3) + e`:
  Für eine `(n − 3)`-Spaltenmenge `B` und `z` in `Q^(n−3)` sei `m_{B,z}` die Zahl der Zeilen mit
  Einschränkung `z` auf `B`; `m_{B,z} >= 1` (Stärke), `z_{B,z} := m_{B,z} − 1`.
  Für eine `(n − 4)`-Spaltenmenge `A` und `z` in `Q^(n−4)` sei `m_{A,z}` entsprechend; `m_{A,z} >= q`
  (jede Erweiterung von `z` um eine weitere Spalte kommt vor), `r_{A,z} := m_{A,z} − q`.
  `Q_3 := Σ_B Σ_z C(z_{B,z}, 2)`, `Q_2 := Σ_A Σ_z C(r_{A,z}, 2)`.
  (Für `q = 3` ist `n − 4 = 0`; dann gibt es genau eine Menge `A = ∅` und ein leeres Tupel `z`.)

**Begründung für `x >= 0`.** Auf jeder `t`-Spaltenmenge kommen alle `q^t` Tupel vor, also `N >= q^t`.

### Glied 1 — Symbolschnitt

**Voraussetzung.** Glied 0.

**Aussage.** Fixiere eine Spalte `c` und ein in Spalte `c` seltenstes Symbol `α`. Seien die `M` Zeilen mit `α`
in Spalte `c` auf die übrigen `n` Spalten `R = {1, …, k} \ {c}` eingeschränkt. Diese Folge ist ein
`CA(M; n − 3, n, q)` und

```
(I.3)   M = q^(t−1) + e,   0 <= e <= y.
```

`U` in `Q^n` bezeichnet die **Menge** dieser Schnittwörter.

**Begründung.** Für eine `(n − 3)`-Menge `T` in `R` hat `T ∪ {c}` genau `n − 2 = t` Spalten; jedes Tupel mit `α`
in Spalte `c` kommt vor, also jedes Tupel auf `T` unter den Schnittzeilen. Das gibt die Stärke und
`M >= q^(n−3) = q^(t−1)`, also `e >= 0`. Da `α` am seltensten ist, gilt `M <= N/q = q^(t−1) + x/q`, also
`e <= x/q`, und weil `e` ganz ist, `e <= y`.

### Glied 2 — Radius-2-Verrechnung

**Voraussetzung.** Glieder 0, 1. Wiederholte Zeilen sind erlaubt.

**Aussage.**

```
(I.4)   N − M − H_2 <= C(n, 2)·x.
```

**Begründung.** Ordne die `N` Zeilenindizes so, dass die `M` Schnittzeilen zuerst stehen. Für jedes Paar
`E = {i, j}` in `R` sei `T_E := R \ E`; `|T_E| = n − 2 = t`. Auf jeder Projektion `T_E` kommen alle `q^t` Tupel vor,
also gibt es dort genau `N − q^t = x` Indizes, deren Tupel schon früher vorkam („Nicht-Erstauftreten“).
Verarbeite die `N − M` Indizes außerhalb des Schnitts; `w` sei das Restwort auf `R`:

- Ist `δ(w, u) <= 2` für ein `u ∈ U`, wähle das lexikographisch kleinste Paar `E` mit `w|_{T_E} = u|_{T_E}`
  (es gibt eines, weil die höchstens zwei Abweichungsstellen in einem Paar liegen; `n >= 2`). Belaste `T_E`.
  Der Index ist dort kein Erstauftreten, denn die Schnittzeile von `u` steht früher und hat auf `T_E` (ohne
  Spalte `c`) dasselbe Tupel.
- Ist `w` ein Radius-2-Loch, bleibt nur das erste Vorkommen von `w` unter den Indizes außerhalb des Schnitts
  unbelastet; jedes weitere Vorkommen belastet `T_{E_0}` (`E_0` das kleinste Paar), dort ist es kein
  Erstauftreten.

Unbelastet bleiben höchstens so viele Indizes, wie es verschiedene Lochwörter gibt, also höchstens `H_2`. Jeder
belastete Index ist auf seiner Projektion ein Nicht-Erstauftreten, und jede der `C(n, 2)` Projektionen hat
höchstens `x` davon. Also `N − M − H_2 <= C(n, 2)·x`.

### Glied 3 — Verschobenes Quadrat-Polynom (hier wird `q` ungerade gebraucht)

**Voraussetzung.** Glied 0, insbesondere `m = (q − 1)/2` **ganz**, `m >= 1`. `U` beliebige Menge in `Q^n`.

**Aussage.** Für alle ganzen `d >= 0` gilt

```
(I.6)   [d = 0]  <=  (d − m)(d − m − 1) / (m(m + 1))  =  1 − (4/(q + 1))·d + (8/(q² − 1))·C(d, 2),
```

und daraus

```
(I.7)   H_2 <= |V| − (4/(q + 1))·Σ_{w∈V} d_2(w) + (8/(q² − 1))·Σ_{w∈V} C(d_2(w), 2).
```

**Begründung.** Für ganzes `d` ist `(d − m)(d − m − 1)` ein Produkt zweier aufeinanderfolgender ganzer Zahlen, also
`>= 0`; bei `d = 0` ist der Bruch `m(m + 1)/(m(m + 1)) = 1`. *(Rechenweg)* `(d − m)(d − m − 1) = 2·C(d, 2) − 2m·d
+ m(m + 1)`; mit `m + 1 = (q + 1)/2` und `m(m + 1) = (q² − 1)/4` folgt die rechte Form. Summation über `w ∈ V`
gibt (I.7), da genau die Löcher in `V` den Wert `d_2(w) = 0` haben.

### Glied 4 — Kugelgrößen und Kugelschnitte

**Voraussetzung.** `n = q + 1`, `u, u'` in `Q^n` mit `δ = δ(u, u')`.

**Aussage.** `|B_1(u)| = 1 + n·s = q²`, `|S_2(u)| = C(n, 2)·s² = (q(q + 1)/2)·s²`, und

| `δ` | `\|B_1(u) ∩ B_1(u')\|` | `\|B_1(u) ∩ S_2(u')\|` | `\|S_2(u) ∩ S_2(u')\|` |
|---:|---:|---:|---:|
| 1 | `q` | `q(q − 1)` | `q(q − 1)(q − 2)` |
| 2 | `2` | `2q − 3` | `3q² − 8q + 6` |
| 3 | `0` | `3` | `6(q − 2)` |
| 4 | `0` | `0` | `6` |
| `>= 5` | `0` | `0` | `0` |

Die Werte hängen nur von `δ` ab, sind also in `u, u'` symmetrisch.

**Begründung** *(Rechenweg)*. Auf jeder der `δ` Abweichungsstellen trägt `w` zum Paar `(δ(w, u), δ(w, u'))` bei:
`(0, 1)` bei `w_i = u_i`, `(1, 0)` bei `w_i = u'_i`, `(1, 1)` sonst (`q − 2` Möglichkeiten). Auf den `n − δ`
gemeinsamen Stellen trägt jede Abweichung `(1, 1)` bei (`s` Möglichkeiten). Abzählen der Kombinationen mit den
geforderten Abständen gibt die Tabelle; zum Beispiel `|S_2 ∩ S_2|` bei `δ = 2`: entweder beide
Abweichungsstellen „sonst“ und keine weitere Abweichung (`(q − 2)²`), oder eine Stelle wie `u`, die andere wie
`u'`, dazu genau eine Abweichung außerhalb (`2·(n − 2)·s = 2(q − 1)²`); Summe `3q² − 8q + 6`. Ab `δ >= 5` ist
`δ(w, u) + δ(w, u') >= δ >= 5 > 4`.

### Glied 5 — Drei Summen über `V`

**Voraussetzung.** Glieder 0, 1, 4. Die Schnittzeilen sind **verschieden**, also `|U| = M = q^(q−2) + e`.

**Aussage.**

```
(I.8)   |V| <= q^q·s − q²·e + q·P_1 + 2·P_2,
(I.9)   Σ_{w∈V} d_2(w) >= (q(q + 1)/2)·s²·(q^(q−2) + e) − 2q(q − 1)·P_1 − 2(2q − 3)·P_2 − 6·P_3,
(I.10)  Σ_{w∈V} C(d_2(w), 2) <= q(q − 1)(q − 2)·P_1 + (3q² − 8q + 6)·P_2 + 6(q − 2)·P_3 + 6·P_4.
```

**Begründung** *(Rechenweg)*. (I.8): Bonferroni, `|⋃ B_1(u)| >= M·q² − Σ_{Paare} |B_1 ∩ B_1|`, und
`q^n − q²·M = q^(q+1) − q^q − q²·e = q^q·s − q²·e`. (I.9): `Σ_{w∈V} d_2(w) = Σ_u |S_2(u) ∩ V|`, und
`S_2(u)` trifft `B_1(u)` nicht, also `|S_2(u) ∩ V| >= |S_2(u)| − Σ_{u'≠u} |S_2(u) ∩ B_1(u')|`; jedes ungeordnete
Paar zählt zweimal. (I.10): `Σ_{w∈V} C(d_2(w), 2)` zählt Paare `{u, u'}` mit einem gemeinsamen `w ∈ V` in
`S_2(u) ∩ S_2(u')`, also höchstens `Σ_{Paare} |S_2(u) ∩ S_2(u')|`.

### Glied 6 — Projektionsgleichungen

**Voraussetzung.** Glieder 0, 1; Schnittzeilen verschieden.

**Aussage.**

```
(I.11)  C(q, 2)·P_1 + (q − 1)·P_2 + P_3 = C(q + 1, 3)·e + Q_3,                 Q_3 <= C(q + 1, 3)·C(e, 2),
(I.12)  C(q, 3)·P_1 + C(q − 1, 2)·P_2 + (q − 2)·P_3 + P_4
          = C(q + 1, 4)·[ q^(q−3)·C(q, 2) + q·e ] + Q_2,                         Q_2 <= C(q + 1, 4)·C(e, 2).
```

**Begründung** *(Rechenweg)*. Zähle Paare `{u, u'}` verschiedener Schnittwörter, die auf einer Spaltenmenge
übereinstimmen. Ein Paar im Abstand `δ` stimmt auf `n − δ` Spalten überein und liegt daher in `C(n − δ, n − 3)`
Mengen `B` (das ist `C(q, 2)`, `q − 1`, `1`, `0` für `δ = 1, 2, 3, 4`) und in `C(n − δ, n − 4)` Mengen `A`
(`C(q, 3)`, `C(q − 1, 2)`, `q − 2`, `1` für `δ = 1, …, 4`). Andererseits ist die Zahl solcher Paare je `B`
gleich `Σ_z C(1 + z_{B,z}, 2) = Σ_z z_{B,z} + Σ_z C(z_{B,z}, 2) = e + Q_3(B)` (wegen `Σ_z m_{B,z} = M`), und je `A`
gleich `Σ_z C(q + r_{A,z}, 2) = q^(n−4)·C(q, 2) + q·e + Q_2(A)` (wegen `Σ_z r_{A,z} = M − q·q^(n−4) = e`). Es gibt
`C(n, 3) = C(q + 1, 3)` Mengen `B` und `C(q + 1, 4)` Mengen `A`; `q^(n−4) = q^(q−3)`. Je Menge ist die Summe
der `z` bzw. `r` gleich `e`, also `Σ_z C(z, 2) <= C(e, 2)` (Superadditivität von `C(·, 2)`).

### Glied 7 — Lochschranke

**Voraussetzung.** Glieder 3 bis 6; Schnittzeilen verschieden; `q >= 3` ungerade.

**Aussage.** Mit `F(e) := 3q(q − 2)·e + 2q(3q − 4)·C(e, 2) = q(3q − 4)·e² − 2q·e` gilt

```
(I.13)  H_2 <= F(e),      F(e + 1) − F(e) = 3q(q − 2) + 2q(3q − 4)·e >= 9 > 0.
```

**Begründung.** Setze (I.8) bis (I.10) in (I.7) ein (Vorzeichen passen: `|V|` und die zweite Summe stehen mit
positivem, die erste Summe mit negativem Faktor) und eliminiere `P_4` mit (I.12). Dabei fallen die konstanten
Terme und `P_1`, `P_3` im Anteil der zweiten Summe weg, und es bleibt

```
(I.14)  H_2 <= −q(q + 2)·e + (48/(q² − 1))·Q_2 + (q(9q − 7)/(q + 1))·P_1
               + ((18q² − 32q + 22)/(q² − 1))·P_2 + (24/(q + 1))·P_3.
```

Die Koeffizienten von `P_1, P_2, P_3` in (I.14) sind höchstens das `24/(q + 1)`-fache der Koeffizienten in (I.11)
*(Rechenweg: Differenzen `(3q² − 5q)/(q + 1)`, `2(3q² − 8q + 1)/(q² − 1)`, `0`, alle `>= 0` für `q >= 3`)*. Wegen
`P_δ >= 0` lässt sich (I.11) einsetzen: `H_2 <= −q(q + 2)e + (24/(q + 1))·(C(q + 1, 3)e + Q_3) + (48/(q² − 1))·Q_2`.
Mit `(24/(q + 1))·C(q + 1, 3) = 4q(q − 1)` und `(48/(q² − 1))·C(q + 1, 4) = 2q(q − 2)` und den Schranken an
`Q_3, Q_2` aus Glied 6 folgt `H_2 <= 3q(q − 2)e + (4q(q − 1) + 2q(q − 2))·C(e, 2) = F(e)`. Die Differenz von `F`
ist für `q >= 3`, `e >= 0` mindestens `3·3·1 = 9`.

### Glied 8 — Rückführung auf verschiedene Schnittzeilen

**Voraussetzung.** Glieder 1, 7.

**Aussage.** Auch mit wiederholten Schnittzeilen gilt `H_2 <= F(e)`.

**Begründung.** Streicht man im Schnitt wiederholte Zeilen, bleibt die Menge `U` gleich, also auch `V` und `H_2`;
die Stärke `n − 3` bleibt erhalten. Die verkleinerte Folge hat `M' = q^(q−2) + e'` Zeilen mit `0 <= e' <= e`
(`e' >= 0` aus der Stärke wie in Glied 1). Glied 7 an ihr und die Monotonie von `F` geben
`H_2 <= F(e') <= F(e)`.

### Glied 9 — Schlussungleichung

**Voraussetzung.** Glieder 1, 2, 8.

**Aussage.** (B3) gilt, und `L` ist streng steigend.

**Begründung.** `N − M = q^(q−1) + x − q^(q−2) − e = q^(q−2)·(q − 1) + x − e`. Einsetzen von `H_2 <= F(e)` in (I.4):

```
(I.15)  (C(n, 2) − 1)·x + F(e) + e >= q^(q−2)·(q − 1).
```

`F(e) + e = q(3q − 4)e² − (2q − 1)e` ist auf den ganzen `e >= 0` steigend (Differenz
`q(3q − 4)(2e + 1) − (2q − 1) > 0`). Mit `e <= y` aus Glied 1 folgt (B3). `L` ist streng steigend, weil
`C(n, 2) − 1 > 0` ist und `y` mit `x` nicht fällt, der `y`-Anteil also nicht fällt.

### Glied 10 — Auswertung

**Voraussetzung.** Glied 9. `x_0` ist das kleinste `x >= 0` mit `L(x) >= q^(q−2)(q − 1)`; dann `CAN >= q^t + x_0`.

| Zelle `(t, k, q)` | `C(n,2) − 1` | `q(3q − 4)` | `2q − 1` | rechte Seite | `L(x_0 − 1)` ; `L(x_0)` | `x_0` | Schranke |
|---|---:|---:|---:|---:|---|---:|---:|
| `(2, 5, 3)` | 5 | 15 | 5 | 6 | `L(1) = 5` ; `L(2) = 10` | 2 | 11 |
| `(4, 7, 5)` | 14 | 55 | 9 | 500 | `L(14) = 398` ; `L(15) = 678` | 15 | 640 |
| `(6, 9, 7)` | 27 | 119 | 13 | 100842 | `L(202) = 98386` ; `L(203) = 105183` | 203 | 117852 |

Rechnungen: `(4, 7, 5)`: `L(14) = 196 + 55·4 − 18 = 398`, `L(15) = 210 + 55·9 − 27 = 678`.
`(6, 9, 7)`: `L(202) = 5454 + 119·784 − 364 = 98386`, `L(203) = 5481 + 119·841 − 377 = 105183`.

---

## Anmerkung (nicht Teil der Kette): schärfere Lochschranke `F**`

Die Vorlage enthält in einem späteren Abschnitt eine Verschärfung über die Kopplung von 4-dimensionalen Fasern:
für ungerades `q >= 5` `F**(e) = F(e) − (q(3q − 5)/8)·max(0, D_q(e))` mit
`D_q(e) = (3e² − (2q − 5)e − q(q − 1))/2`. Sie würde nur `(6, 9, 7)` ändern (117852 auf 117866). Sie ist hier
**nicht** abgeschrieben, nicht Teil von B3 und nicht Gegenstand einer Prüfung.
