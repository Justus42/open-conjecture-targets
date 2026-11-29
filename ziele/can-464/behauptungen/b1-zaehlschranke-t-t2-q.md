# Behauptung B1: Zählschranke für `CAN(t, t + 2, q)`, insbesondere `CAN(4, 6, 4) >= 264`

Diese Datei ist eine Beweiskette in Prosa mit nummerierten Gliedern. Sie trägt keinen Status. Jedes
Glied nennt seine Voraussetzungen; ein Glied benutzt nur die Definitionen und frühere Glieder.

Herkunft des Arguments: Überschlag des CA-Chats von Justus vom 29.11.2026. Hier ausgearbeitet am
29.11.2026.

**Fassung 2** vom 29.11.2026 (Runde 4). Nur Form, kein neuer Inhalt: drei Änderungen nach den Hinweisen
von Prüfer A (H1, H2, `pruefvermerke/pa-b1.md`) und dem Vermerk F (`pruefvermerke/pf-b1-gpt-6.2-sol.md`).
Fassung 1: `main @ 915b5fe`, SHA-256 `989366fc78a20469e42b77d9978455a749b0139953e9d64af1a7c72bd1fc7d8e`.

| Stelle | Fassung 1 | Fassung 2 | Anlass |
|---|---|---|---|
| Glied 0 | `CAN` nicht definiert | neu 0.6: Definition von `CAN` und Lesart der Folgerungen 2 und 3 | H1 (Prüfer A) |
| Glied 2 | „einer Menge `W`“ | „einer endlichen Menge `W`“ | Vermerk F, Lücke in Glied 2 |
| Glied 7, letzter Absatz | „die beiden Bedingungen aus der Startlinie“ | Bezug ausgeschrieben (`ZIEL.md`, Abschnitt „Startlinie“, Punkt 3) | H2 (Prüfer A) |

## Aussagen

**Satz.** Seien `t >= 1` und `q >= 2` ganze Zahlen (`q` muss keine Primzahlpotenz sein), `k = t + 2`,

- `b = 1 + k(q − 1)`,
- `C = C(k, t) = C(t + 2, 2) = (t + 2)(t + 1)/2`,
- `c = min{ 1/2, (t + 1)/q, C/b }`.

Gibt es ein `CA(N; t, k, q)`, so ist `N >= q^t`, und mit `x = N − q^t` gilt

    c * (b*N − q^k) <= C * x(x + 1)/2.                                   (S)

**Folgerung 1.** Ist zusätzlich `q <= t + 1`, so ist `c = 1/2`, und (S) lautet

    b*(q^t + x) − q^(t+2) <= C * x(x + 1).                               (F)

**Folgerung 2.** `CAN(4, 6, 4) >= 264`.

**Folgerung 3.** `CAN(5, 7, 5) >= 3150`.

## Definitionen und Vereinbarungen (Glied 0)

0.1 `[q] = {0, 1, …, q − 1}`. Ein `CA(N; t, k, q)` ist eine Folge `r_1, …, r_N` von Wörtern in `[q]^k`
(den Zeilen), so dass für jede `t`-Teilmenge `T` der Spalten `{1, …, k}` und jedes `u in [q]^t` ein
Index `i` existiert mit `r_i|T = u`. Dabei ist `r_i|T` das Teilwort von `r_i` an den Stellen in `T`.

0.2 **Doppelte Zeilen sind erlaubt.** Es kann `r_i = r_j` für `i != j` gelten. Alle Zählungen laufen über
Indizes `i` bzw. ungeordnete Indexpaare `{i, j}` mit `i != j`, nicht über verschiedene Wörter.

0.3 `d(u, w)` ist der Hamming-Abstand (Zahl der Stellen, an denen `u` und `w` verschieden sind).
`B_i = { w in [q]^k : d(w, r_i) <= 1 }` ist die Kugel vom Radius 1 um die Zeile `i`.

0.4 Für ein Paar `{i, j}` sei `d_ij = d(r_i, r_j)`, `I_ij = |B_i ∩ B_j|` und
`a_ij = |{ T : |T| = t, r_i|T = r_j|T }|` (Zahl der `t`-Mengen, auf denen die beiden Zeilen
übereinstimmen).

0.5 `C(n, m)` ist der Binomialkoeffizient, `C(n, m) = 0` für `n < m`.

0.6 `CAN(t, k, q)` ist das kleinste `N`, für das ein `CA(N; t, k, q)` existiert. Die Folgerungen 2 und 3
sind so zu lesen: Jedes `CA(N; 4, 6, 4)` hat `N >= 264`, jedes `CA(N; 5, 7, 5)` hat `N >= 3150`. Daraus
folgt die Aussage über `CAN`, sobald es ein solches Array gibt.

## Glieder

**Glied 1 (Kugelgröße).** Voraussetzung: `k >= 1`, `q >= 2`. Aussage: `|B_i| = b` für jedes `i`.
Begründung: `B_i` enthält `r_i` selbst und die Wörter mit genau einer abweichenden Stelle; für jede der
`k` Stellen gibt es `q − 1` andere Werte. Zusammen `1 + k(q − 1) = b`.

**Glied 2 (Bonferroni, zweite Ordnung).** Voraussetzung: beliebige endliche Familie von Teilmengen
`A_1, …, A_N` einer endlichen Menge `W`, auch mit gleichen Mitgliedern. Aussage:

    Σ_i |A_i| − Σ_{i<j} |A_i ∩ A_j| <= |A_1 ∪ … ∪ A_N| <= |W|.

Begründung: Für `w in W` sei `n_w` die Zahl der `i` mit `w in A_i`. Dann ist
`Σ_i |A_i| = Σ_w n_w` und `Σ_{i<j} |A_i ∩ A_j| = Σ_w C(n_w, 2)`. Für jede ganze Zahl `n >= 0` gilt
`n − C(n, 2) <= 1`, und für `n = 0` ist die linke Seite `0`: Bei `n = 0, 1, 2` ist sie `0, 1, 1`, bei `n >= 3`
ist `n − n(n − 1)/2 = n(3 − n)/2 <= 0`. Also ist `Σ_w (n_w − C(n_w, 2))` höchstens die Zahl der `w` mit
`n_w >= 1`, das ist `|A_1 ∪ … ∪ A_N|`.

**Glied 3 (untere Schranke für die Schnittsumme).** Voraussetzung: Glieder 1, 2, angewandt auf
`A_i = B_i`, `W = [q]^k`. Aussage: Mit `P = Σ_{i<j} I_ij` gilt

    P >= b*N − q^k.

Begründung: Nach Glied 2 ist `Σ_i |B_i| − P <= q^k`, nach Glied 1 ist `Σ_i |B_i| = b*N`.

**Glied 4 (Schnittgröße hängt nur vom Abstand ab).** Voraussetzung: `r_i, r_j in [q]^k`, `d = d_ij`. Sei
`D` die Menge der Stellen, an denen `r_i` und `r_j` verschieden sind, `|D| = d`. Aussage:

    I_ij = b  (d = 0),   I_ij = q  (d = 1),   I_ij = 2  (d = 2),   I_ij = 0  (d >= 3).

Begründung:

- `d = 0`: dann `r_i = r_j` (auch bei doppelten Zeilen), also `B_i = B_j`, `I_ij = b` nach Glied 1.
- `d >= 3`: Läge `w` in beiden Kugeln, wäre `d(r_i, r_j) <= d(r_i, w) + d(w, r_j) <= 2`. Widerspruch.
- Vorbemerkung für `d = 1, 2`: Sei `w` in beiden Kugeln. Weicht `w` an einer Stelle `p` außerhalb von
  `D` ab, so weicht es dort von beiden Zeilen ab (die dort gleich sind) und hat damit sein Budget von
  einer Abweichung je Zeile verbraucht; an den Stellen von `D` müsste `w` dann mit `r_i` und mit `r_j`
  übereinstimmen, was wegen `r_i|D != r_j|D` und `D` nicht leer unmöglich ist. Also stimmt `w` außerhalb
  von `D` mit beiden Zeilen überein.
- `d = 1`, `D = {p}`: Außerhalb von `p` ist `w` festgelegt, an `p` ist jeder der `q` Werte erlaubt (`w` weicht
  dann von jeder Zeile an höchstens der Stelle `p` ab). `I_ij = q`.
- `d = 2`, `D = {p, p'}`: An jeder Stelle von `D` kann `w` höchstens mit einer der beiden Zeilen
  übereinstimmen, weil diese dort verschieden sind. Also hat `w` auf `D` zusammen mindestens 2
  Abweichungen (gezählt gegen `r_i` und gegen `r_j`), erlaubt sind höchstens `1 + 1`. Also stimmt `w` an
  jeder Stelle von `D` mit genau einer Zeile überein. Stimmte `w` an beiden Stellen mit derselben Zeile
  überein, etwa mit `r_j`, so wiche es an beiden Stellen von `r_i` ab, also `d(w, r_i) = 2`. Daher stimmt
  `w` an einer Stelle mit `r_i`, an der anderen mit `r_j` überein. Das ergibt genau die zwei Wörter `(r_i an p, r_j an p')` und `(r_j an p, r_i an p')`, außerhalb von
  `D` gleich `r_i`. `I_ij = 2`.

**Glied 5 (Übereinstimmungen hängen nur vom Abstand ab).** Voraussetzung: wie Glied 4, `k = t + 2`.
Aussage: `a_ij = C(k − d, t)`, also

    a_ij = C   (d = 0),   a_ij = t + 1   (d = 1),   a_ij = 1   (d = 2),   a_ij = 0   (d >= 3).

Begründung: `r_i|T = r_j|T` genau dann, wenn `T` keine Stelle aus `D` enthält, also `T ⊆ {1, …, k} \ D`.
Diese Menge hat `k − d` Elemente; die Zahl ihrer `t`-Teilmengen ist `C(k − d, t)`. Mit `k = t + 2`:
`C(t + 2, t) = C`, `C(t + 1, t) = t + 1`, `C(t, t) = 1`, und `0` für `k − d < t`.

**Glied 6 (paarweiser Vergleich).** Voraussetzung: Glieder 4 und 5, `c` wie im Satz. Aussage: Für jedes
Paar gilt `a_ij >= c * I_ij`.

Begründung, je Abstand: `d = 0`: `C >= (C/b) * b >= c * b`. `d = 1`: `t + 1 = ((t + 1)/q) * q >= c * q`.
`d = 2`: `1 = (1/2) * 2 >= c * 2`. `d >= 3`: `0 >= c * 0`. Jedes Mal wird nur `c <=` des jeweiligen Bruchs
benutzt.

**Glied 7 (wann `c = 1/2`).** Voraussetzung: `t >= 1`, `q >= 2` ganz. Aussage: `c = 1/2` genau dann, wenn
`q <= t + 1`.

Begründung: `(t + 1)/q >= 1/2` ist gleichwertig mit `q <= 2t + 2`. `C/b >= 1/2` ist gleichwertig mit
`(t + 2)(t + 1) >= 1 + (t + 2)(q − 1)`, also mit `(t + 2)(t + 2 − q) >= 1`. Da `t + 2 >= 3 > 0` und
`t + 2 − q` ganz ist, ist das gleichwertig mit `t + 2 − q >= 1`, also `q <= t + 1`. Aus `q <= t + 1` folgt
`q <= 2t + 2`. Also sind beide Brüche genau dann `>= 1/2`, wenn `q <= t + 1`.

Damit sind die beiden Bedingungen `(t + 1)/q >= 1/2` und `C(k, t)/b >= 1/2` aus dem Überschlag des CA-Chats
(`ZIEL.md`, Abschnitt „Startlinie“, Punkt 3) zusammen
gleichwertig mit `q <= t + 1`; für `t >= q` sind sie erfüllt.

**Glied 7a (für `t >= q` sind beide Brüche echt größer als 1/2).** Voraussetzung: `t >= q >= 2` ganz.
Aussage: `(t + 1)/q > 1/2` und `C/b > 1/2`, also `c = 1/2`.

Begründung: `(t + 1)/q >= (q + 1)/q > 1 > 1/2`. Für den zweiten Bruch ist nach der Rechnung in Glied 7
`C/b > 1/2` gleichwertig mit `(t + 2)(t + 1) > 1 + (t + 2)(q − 1)`, also mit `(t + 2)(t + 2 − q) > 1`. Aus
`t >= q` folgt `t + 2 − q >= 2` und damit `(t + 2)(t + 2 − q) >= 2(t + 2) >= 8 > 1`. Da `c` das Minimum aus
`1/2` und zwei Zahlen über `1/2` ist, ist `c = 1/2`.

Bemerkung: Nach Glied 14 und „Grenzen der Aussage“ liefert der Satz nur für `t >= q` mehr als `q^t`. In
genau diesem Bereich ist also immer `c = 1/2`; die Fälle `c < 1/2` (`q > t + 1`) ergeben nur `N >= q^t`.

**Glied 8 (untere Schranke für die Übereinstimmungen).** Voraussetzung: Glieder 3 und 6. Aussage: Mit
`A = Σ_{i<j} a_ij` gilt

    A >= c * P >= c * (b*N − q^k).

Begründung: Summe von Glied 6 über alle Paare, dann Glied 3 und `c > 0`.

**Glied 9 (Doppelzählung).** Voraussetzung: Definition 0.4. Für eine `t`-Menge `T` und `u in [q]^t` sei
`m_{T,u} = |{ i : r_i|T = u }|`. Aussage:

    A = Σ_T Σ_u C(m_{T,u}, 2).

Begründung: Beide Seiten zählen die Paare (`{i, j}`, `T`) mit `r_i|T = r_j|T`. Links nach Paaren geordnet.
Rechts: Für festes `T` stimmen `i` und `j` auf `T` genau dann überein, wenn `r_i|T` und `r_j|T` dasselbe
`u` sind; je `u` gibt es `C(m_{T,u}, 2)` solche Paare. Doppelte Zeilen werden auf beiden Seiten gleich
gezählt.

**Glied 10 (Überschuss je `t`-Menge).** Voraussetzung: Die Folge ist ein `CA(N; t, k, q)` (0.1). Aussage:
`N >= q^t`, und mit `x = N − q^t` gilt für jede `t`-Menge `T`

    Σ_u C(m_{T,u}, 2) <= x(x + 1)/2.

Begründung: Nach 0.1 ist `m_{T,u} >= 1` für alle `q^t` Tupel `u`, und `Σ_u m_{T,u} = N`. Also `N >= q^t`.
Schreibe `m_{T,u} = 1 + e_u` mit `e_u >= 0` ganz und `Σ_u e_u = x`. Es ist `C(1 + e, 2) = e(e + 1)/2 =: f(e)`.
Für ganze `a, b >= 0` gilt `f(a + b) − f(a) − f(b) = a*b >= 0`, also durch Induktion
`Σ_u f(e_u) <= f(Σ_u e_u) = f(x) = x(x + 1)/2`.

**Glied 11 (obere Schranke für die Übereinstimmungen).** Voraussetzung: Glieder 9 und 10. Aussage:

    A <= C(k, t) * x(x + 1)/2 = C * x(x + 1)/2.

Begründung: Glied 10 für jede der `C(k, t)` Mengen `T` und Summe nach Glied 9.

**Glied 12 (Satz).** Glieder 8 und 11 ergeben (S): `c * (b*N − q^k) <= A <= C * x(x + 1)/2`. `N >= q^t`
steht in Glied 10.

**Glied 13 (Folgerung 1).** Voraussetzung: `q <= t + 1`. Nach Glied 7 ist `c = 1/2`; Multiplikation von (S)
mit 2 und `N = q^t + x`, `k = t + 2` ergibt (F).

**Glied 14 (Auswertung von (F)).** Voraussetzung: `q <= t + 1`. Setze

    D = b*q^t − q^(t+2) = q^t (q − 1)(t + 1 − q),
    g(x) = C*x(x + 1) − b*x − D = C*x^2 + (C − b)*x − D.

(F) ist gleichwertig mit `g(x) >= 0`. Die Umformung von `D`: `1 + (t + 2)(q − 1) − q^2 =
(q − 1)(t + 2) − (q − 1)(q + 1) = (q − 1)(t + 1 − q)`.

Aussage: Ist `D > 0` und `g(x_1) < 0` für eine ganze Zahl `x_1 >= 0`, so ist `N >= q^t + x_1 + 1`.

Begründung: `g` ist als reelle Funktion eine nach oben geöffnete Parabel (`C > 0`), also konvex. Aus
`g(0) = −D < 0` und `g(x_1) < 0` folgt `g(x) < 0` für alle reellen `x` in `[0, x_1]`, insbesondere für die
ganzen `x = 0, 1, …, x_1`. Nach Glied 13 erfüllt jedes `CA(N; t, t + 2, q)` mit `N = q^t + x` die
Ungleichung `g(x) >= 0`, und nach Glied 10 ist `x >= 0`. Also ist `x >= x_1 + 1`.

**Glied 15 (Folgerung 2, Zelle `(4, 6, 4)`).** `t = 4`, `q = 4`, also `q <= t + 1`. `k = 6`, `b = 1 + 6*3 = 19`,
`C = 15`, `q^t = 256`, `D = 256 * 3 * 1 = 768` (Probe: `19 * 256 − 4096 = 4864 − 4096 = 768`).
`g(x) = 15x(x + 1) − 19x − 768`. `g(7) = 15 * 56 − 133 − 768 = 840 − 901 = −61 < 0`. Nach Glied 14
mit `x_1 = 7`: `N >= 256 + 8 = 264`. Zur Einordnung: `g(8) = 1080 − 152 − 768 = 160 >= 0`, das Argument
schließt `x = 8` also nicht aus.

**Glied 16 (Folgerung 3, Zelle `(5, 7, 5)`).** `t = 5`, `q = 5`. `k = 7`, `b = 1 + 7*4 = 29`, `C = 21`,
`q^t = 3125`, `D = 3125 * 4 * 1 = 12500` (Probe: `29 * 3125 − 78125 = 90625 − 78125 = 12500`).
`g(x) = 21x(x + 1) − 29x − 12500`. `g(24) = 21 * 600 − 696 − 12500 = 12600 − 13196 = −596 < 0`.
Nach Glied 14 mit `x_1 = 24`: `N >= 3125 + 25 = 3150`. Zur Einordnung: `g(25) = 13650 − 725 − 12500 =
425 >= 0`.

## Grenzen der Aussage

- Für `q > t + 1` gilt der Satz mit `c < 1/2`, ist aber wertlos: dann ist `b*q^t − q^k = q^t(q − 1)(t + 1 − q)
  < 0`, und (S) ist schon für `x = 0` erfüllt. Für `q = t + 1` ist `D = 0`, (F) gibt nur `N >= q^t`.
  Etwas über `q^t` hinaus liefert die Schranke nur für `t >= q`.
- Für die Folgerungen 2 und 3 wird außer dem Satz nur Rechnen mit ganzen Zahlen benutzt.
- Nicht benutzt werden: Primzahlpotenz-Eigenschaft von `q`, Verschiedenheit der Zeilen, Existenz oder
  Nichtexistenz eines OA.
