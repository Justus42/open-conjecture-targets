# **Auftrag C: Reichweite der Symbolschnitt- und 2.-Moment-Methode für $t < q - 1$ bei $k = q + 2$**

**Stand:** 30.11.2026  
**Bezug:** Satz I ($t = q - 1$, $k = q + 2$, $q$ ungerade; Radius-2-Beweiskette aus Abschnitt 3 des Gesamtdokuments) sowie B2 ($k = t + 2$).  
**Fragestellung:** Trägt die Bauart (1-Spalten-Symbolschnitt + Abtrennung einer inneren Kugelzone + verschobenes Quadrat-Polynom aus Paar-Projektionsgleichungen) auch für $t < q - 1$ bei $k = q + 2$? In diesem Fall gilt $k = t + j$ mit $j \ge 4$, und im Symbolschnitt zählen Löcher vom Radius $r = j - 1$.  
**Kennzeichnungen:** Jede Aussage ist mit **\[BEWIESEN\]**, **\[PLAUSIBEL\]** (mit benannter Lücke) oder **\[VERMUTUNG\]** markiert.

---

# **Schritt C.1 — Fall $e = 0$, Zelle $(5, 9, 7)$ ($t = 5, k = 9, q = 7, j = 4$)**

**Gesamtbefund \[BEWIESEN\]:** Für $(5, 9, 7)$ bei $e = 0$ erzwingt **kein** Polynom 2. Grades in $d_3(w)$ einen Widerspruch. Die optimale 2.-Moment-Schranke liefert $H_3 \le 180\,M$ gegenüber dem für einen Widerspruch nötigen $H_3 < N - M = 6\,M$.

## **1. Aufbau, Zonen und Kugelgrößen \[BEWIESEN\]**
Angenommen, es existiert ein $\text{OA}(7^5; 5, 9, 7)$ ($x = 0, e = 0$). Ein 1-Spalten-Symbolschnitt liefert ein Code-Array $U \subseteq Q^8$ ($n = k - 1 = 8$, $s = q - 1 = 6$) mit $M = |U| = 7^4 = 2401$ Zeilen und Stärke $t - 1 = 4 = n - 4$.
* Minimalabstand des Schnitts: $d_{\min}(U) \ge n - (t - 1) + 1 = 5$.
* Die $N - M = 6\,M$ Nicht-Schnittzeilen dürfen bei $x = 0$ auf keiner $5$-Spalten-Projektion $T_E = R \setminus E$ ($|E| = 3 = j - 1$) mit einem Schnittwort übereinstimmen; sie müssen daher sämtlich **Radius-3-Löcher** sein:
  $$H_3 := |\{w \in Q^8 : \delta(w, U) \ge 4\}| \ge N - M = 6\,M.$$
* Wegen $d_{\min}(U) \ge 5$ sind die Radius-2-Kugeln $B_2(u)$ ($u \in U$) **paarweise disjunkt**. Setze
  $$W_2 := \bigsqcup_{u \in U} B_2(u), \qquad V := Q^8 \setminus W_2, \qquad d_3(w) := |\{u \in U : \delta(w, u) = 3\}| \quad (w \in V).$$

**Kugelgrößen (für $n = 8, q = 7, s = 6$):**
* $|B_2(u)| = 1 + \binom{8}{1}\cdot 6 + \binom{8}{2}\cdot 6^2 = 1 + 48 + 1008 = 1057$.
* $|V| = 7^8 - M\cdot |B_2(u)| = (7^4 - 1057)\,M = (2401 - 1057)\,M = 1344\,M$.
* $|S_3(u)| = \binom{8}{3}\cdot 6^3 = 56 \cdot 216 = 12\,096$.

## **2. Projektionsgleichungen und Kugelschnitte bei $e = 0$ \[BEWIESEN\]**
Wegen Stärke $4$ gilt $P_1 = P_2 = P_3 = P_4 = 0$. Die Projektionen auf $3$ bzw. $2$ Spalten bestimmen $P_5$ und $P_6$ exakt:
* **3-Spalten-Projektionen** (jede Faser hat genau $q = 7$ Wörter):
  $$P_5 = \binom{8}{3} \cdot 7^3 \cdot \binom{7}{2} = 56 \cdot 3 \cdot 7^4 = 168\,M.$$
* **2-Spalten-Projektionen** (jede Faser hat genau $q^2 = 49$ Wörter):
  $$3 P_5 + P_6 = \binom{8}{2} \cdot 7^2 \cdot \binom{49}{2} = 28 \cdot 24 \cdot 7^4 = 672\,M \implies P_6 = 168\,M.$$

**Kugelschnitte für $\delta(u, u') \ge 5$:**
| Abstand $\delta$ | $|B_2(u) \cap S_3(u')|$ | $|S_3(u) \cap S_3(u')|$ |
|---:|---:|---:|
| $5$ | $\binom{5}{2} = 10$ | $\frac{5!}{2!2!1!}(q-2) = 150$ |
| $6$ | $0$ | $\binom{6}{3} = 20$ |
| $\ge 7$ | $0$ | $0$ |

*(Begründung für $\delta = 5$ in $S_3 \cap S_3$: Auf den $3$ gleichen Koordinaten muss $w$ übereinstimmen, auf den $5$ Differenzkoordinaten exakt $2$-mal gleich $u$, $2$-mal gleich $u'$ und $1$-mal verschieden von beiden sein.)*

## **3. Momente auf $V$ und Polynomprüfung \[BEWIESEN\]**
* **1. Moment (exakt, da die $B_2(u')$ disjunkt sind):**
  $$S_1 := \sum_{w \in V} d_3(w) = 12\,096\,M - 2 \cdot 10 \cdot P_5 = (12\,096 - 3360)\,M = 8736\,M.$$
  Der Durchschnittsgrad auf $V$ beträgt $\bar{d} = \frac{S_1}{|V|} = \frac{8736}{1344} = 6{,}5$.
* **2. Moment (obere Schranke ohne Abzug von $S_3(u)\cap S_3(u')\cap W_2$):**
  $$S_2 := \sum_{w \in V} \binom{d_3(w)}{2} \le 150\,P_5 + 20\,P_6 = 170 \cdot 168\,M = 28\,560\,M, \qquad \frac{S_2}{|V|} \le 21{,}25.$$

Einsetzen in das verschobene Quadrat-Polynom $1_{d=0} \le \frac{(d-m)(d-m-1)}{m(m+1)} = 1 - \frac{2}{m+1} d + \frac{2}{m(m+1)}\binom{d}{2}$ ($m \in \mathbb{Z}_{\ge 1}$) liefert:
$$\frac{H_3}{M} \le 1344 - \frac{2}{m+1}\cdot 8736 + \frac{2}{m(m+1)}\cdot 28\,560.$$
Auswertung um das Minimum:
* $m = 6$: $H_3 \le (1344 - 2496 + 1360)\,M = 208\,M$.
* $m = 7$: $H_3 \le (1344 - 2184 + 1020)\,M = 180\,M$ (**Optimum** über alle quadratischen Polynome mit $p(0)=1$ und $p(d)\ge 0$ für alle $d \in \mathbb{Z}_{\ge 0}$).
* $m = 8$: $H_3 \le (1344 - 1941{,}33 + 793{,}33)\,M = 196\,M$.

Da $180\,M \gg 6\,M$, entsteht **kein Widerspruch**.

## **4. Woran genau es scheitert**
1. **Unabgezogene $W_2$-Überlappung in $S_2$ \[BEWIESEN\]:** Bei $\bar{d} = 6{,}5$ läge das theoretische Minimum von $S_2 / |V|$ (realisiert bei $d_3(w) \in \{6, 7\}$) bei $18{,}0$ — genau dort ergäbe $m = 6$ tatsächlich $H_3 \le 0$. Die hier benutzte 2.-Moment-Schranke liegt mit $S_2 / |V| \le 21{,}25$ um $3{,}25$ darüber, weil in $|S_3(u) \cap S_3(u')|$ auch Punkte $w \in W_2$ (d. h. in $B_2(u'')$ für ein drittes $u'' \in U$) mitgezählt werden. Dieser Abzug hängt von **Tripeln** $\{u, u', u''\} \subset U$ ab und ist durch die Paar-Projektionsgleichungen ($P_5, P_6$) nicht zugänglich.
2. **Strukturelle Grenze der Einzelschnitt-Lochzahl \[PLAUSIBEL\]:** Im Gegensatz zu Satz I ($t = q-1, k = q+2$, wo $H_2 = 0$ erzwungen wird) existiert der Schnitt $U = \text{OA}(7^4; 4, 8, 7)$ als erweiterter Reed-Solomon-Code $[8, 4, 5]_7$ tatsächlich, und sein Überdeckungsradius ist $4$. Falls seine tatsächliche Lochzahl $H_3$ mindestens $6\,M$ beträgt (Lücke: exakte Coset-Gewichtsverteilung von $[8, 4, 5]_7$ hier nicht ausgerechnet), kann **kein** Polynom beliebigen Grades in $d_3(w)$ allein über $H_3 < 6\,M$ einen Widerspruch erzeugen — selbst mit exakten Momenten.

---

# **Schritt C.2 — Fall $e = 0$ für $(4, 9, 7)$ sowie für gerades $q = 8$: $(6, 10, 8)$, $(5, 10, 8)$, $(4, 10, 8)$**

**Gesamtbefund \[BEWIESEN\]:** Auf **keiner** der vier Zellen erzwingt ein Polynom 2. Grades bei $e = 0$ einen Widerspruch. Die optimale 2.-Moment-Schranke liegt überall um mehrere Größenordnungen über $N - M = (q-1)M$.

## **1. Zelle $(4, 9, 7)$ ($j = 5$, Radius $r = 4$) \[BEWIESEN\]**
Schnitt $U \subseteq Q^8$ ($n = 8, s = 6$) mit Stärke $3$, $M = 7^3 = 343$, $d_{\min}(U) \ge 6$ und $N - M = 6\,M$.
* **Kugelgrößen:** $|B_3(u)| = 1 + 48 + 1008 + 12\,096 = 13\,153$; $|S_4(u)| = \binom{8}{4} 6^4 = 90\,720$; $q^n/M = 7^5 = 16\,807$.
* **Projektionsgleichungen ($P_1 = \dots = P_5 = 0$):**
  $$P_6 = \binom{8}{2}\cdot 7^2\binom{7}{2} = 84\,M, \qquad 2P_6 + P_7 = 8\cdot 7\binom{49}{2} = 192\,M \implies P_7 = 24\,M,$$
  $$P_8 = \binom{M}{2} - P_6 - P_7 = 63\,M.$$
* **Kugelschnitte und Zone $V_3 := Q^8 \setminus \bigcup_{u \in U} B_3(u)$:**  
  Wegen $d_{\min}(U) = 6 \le 2\cdot 3$ überlappen die $B_3$-Kugeln bereits bei $\delta = 6$ ($|B_3(u) \cap B_3(u')| = \binom{6}{3} = 20$). Ferner gilt:
  * $|B_3(u) \cap S_4(u')|$: $315$ ($\delta = 6$), $35$ ($\delta = 7$), $0$ ($\delta = 8$).
  * $|S_4(u) \cap S_4(u')|$: $2490$ ($\delta = 6$), $700$ ($\delta = 7$), $70$ ($\delta = 8$).
* **Momente und Polynom-Optimum:**
  * $|V_3| \le (16\,807 - 13\,153)\,M + 20\,P_6 = 5334\,M$.
  * $S_1 = \sum_{w \in V_3} d_4(w) \ge (90\,720 - 2\cdot 315\cdot 84 - 2\cdot 35\cdot 24)\,M = 36\,120\,M$.
  * $S_2 = \sum_{w \in V_3} \binom{d_4(w)}{2} \le (2490\cdot 84 + 700\cdot 24 + 70\cdot 63)\,M = 230\,370\,M$.
  * Optimal bei $m = 13$:
    $$H_4 \le \left(5334 - \frac{2}{14}\cdot 36\,120 + \frac{2}{182}\cdot 230\,370\right)M \approx 2705{,}5\,M \gg 6\,M.$$

## **2. Gerades $q = 8$, $k = 10$ ($n = 9, s = 7, N - M = 7\,M$) \[BEWIESEN\]**

| Zelle $(t, k, q)$ | $j$ / Radius $r$ | $M$ / $d_{\min}$ | Exakte $P_\delta$ (in Einheiten von $M$) | Obere Schranke $\|V_{r-1}\|/M$ | $S_1/M$ (mind.) | $S_2/M$ (höchst.) | Bestes $m$ und $H_r / M$ |
| :--- | :---: | :---: | :--- | ---: | ---: | ---: | :--- |
| **$(6, 10, 8)$** | $4$ / $r = 3$ | $8^5$ / $\ge 5$ | $P_5 = 441$, $P_6 = 882$ | $2268$ (exakt) | $19\,992$ | $97\,020$ | $m = 10$: $\le 397{,}1 \gg 7$ |
| **$(5, 10, 8)$** | $5$ / $r = 4$ | $8^4$ / $\ge 6$ | $P_6 = 294$, $P_7 = 252$, $P_8 = 913{,}5$ | $8008$ | $64\,386$ | $1\,351\,665$ | $m = 42$: $\le 6510{,}2 \gg 7$ |
| **$(4, 10, 8)$** | $6$ / $r = 5$ | $8^3$ / $\ge 7$ | $P_7 = 126$, $P_8 = 31{,}5$, $P_9 = 98$ | $45\,843$ | — | — | bricht bereits an $\|B_4\| > q^n/M$ ab |

* **Detailwerte für $(6, 10, 8)$ ($r = 3$, disjunkte $B_2$):**  
  $|B_2| = 1828$, $|S_3| = 28\,812$, $|V_2| = (8^4 - 1828)\,M = 2268\,M$; $|B_2 \cap S_3| = 10$ ($\delta = 5$); $|S_3 \cap S_3| = 180$ ($\delta = 5$), $20$ ($\delta = 6$).
* **Detailwerte für $(5, 10, 8)$ ($r = 4$, überlappende $B_3$):**  
  $|B_3| = 30\,640$, $|S_4| = 302\,526$, $|B_3 \cap B_3| = 20$ ($\delta = 6$); $|B_3 \cap S_4| = 375$ ($\delta = 6$), $35$ ($\delta = 7$); $|S_4 \cap S_4| = 3660$ ($\delta = 6$), $840$ ($\delta = 7$), $70$ ($\delta = 8$).
* **Detailwerte für $(4, 10, 8)$ ($r = 5$, überlappende $B_4$):**  
  Hier gilt bereits $|B_4(u)| = 333\,166 > 262\,144 = 8^6 = q^n / M$. Die Inklusion-Exklusion auf Paar-Ebene liefert $|B_4 \cap B_4| = 910$ ($\delta = 7$) und $70$ ($\delta = 8$), woraus lediglich $|V_4| \le (-71\,022 + 114\,660 + 2205)\,M = 45\,843\,M$ folgt; die Dreifach- und Vierfach-Überlappungen dominieren alle Momente.

## **3. Ursache des Scheiterns und Kontrollprüfung \[BEWIESEN\]**
1. **Doppelter Verlust ab $j \ge 5$:** Während bei $j = 4$ ($r = 3$) die innere Zone $W_2$ noch exakt disjunkt ist und „nur“ der fehlende $W_2$-Abzug in $S_2$ (Tripel-Überlappungen) den Widerspruch verhindert, überlappt ab $j \ge 5$ ($r \ge 4$) schon die innere Zone $W_{r-1}$ selbst ($2(r-1) \ge j + 1 = d_{\min}$). Dadurch geht bereits die Exaktheit von $|V_{r-1}|$ und $S_1$ verloren.
2. **Kontrolle an perfekten Arrays:** Für $q = 8, k = 10$ existieren die perfekten Arrays $\text{OA}(8^3; 3, 10, 8)$ (Hyperoval-Code $[10, 3, 8]_8$) und $\text{OA}(8^7; 7, 10, 8)$ (dualer Code $[10, 7, 4]_8$). Weder für diese noch für die untersuchten Zellen $(6, 10, 8)$, $(5, 10, 8)$, $(4, 10, 8)$ beweist die Kette etwas — der Kontrollcheck ist bestanden.

---

# **Schritt C.3 — Lochschranke für $e > 0$ und Schlussungleichung**

**Status \[BEWIESEN\]:** Entfällt auftragsgemäß, da weder C.1 noch C.2 bei $e = 0$ einen Widerspruch liefert (bereits für $x = 0, e = 0$ ist die Schlussungleichung erfüllt, also wäre $x_0 = 0$ bzw. die Schranke trivial $\le q^t$).

---

# **Schritt C.4 — Allgemeine Aussage: Reichweite der Symbolschnitt + 2.-Moment-Methode für $(t, q, j)$**

Sei $k = t + j$ ($j \ge 2$, $t \ge 2$, $q \ge 2$), $n = k - 1 = t + j - 1$, $r = j - 1$ der Lochradius und $s = q - 1$. Betrachtet wird die Bauart aus B2 / Satz I: **1-Spalten-Symbolschnitt + Abtrennung von $W_{r-1} = \bigcup_{u \in U} B_{r-1}(u)$ + verschobenes Quadrat-Polynom in $d_r(w)$ aus Paar-Projektionsgleichungen ($P_\delta$, ohne Tripel-Abzüge)**.

## **1. Vollständige Klassifikation für $e = 0$**

| Parameterbereich $(t, q, j)$ | Radius $r = j - 1$ | Trägt die Methode? | Grund / Status |
| :--- | :---: | :---: | :--- |
| **$j = 2$, $t \ge q$** ($k = t+2$) | $r = 1$ | **Ja (B2)** | $S_1(u)$ bei $e=0$ disjunkt, $H_1 < sM$ **\[BEWIESEN\]** |
| **$j = 2$, $t \le q - 1$** ($k \le q+1$) | $r = 1$ | **Nein** | $H_1 = M(q^2 - 1 - ns) \ge sM$; für Primzahlpotenzen existieren perfekte $\text{OA}(q^t; t, q+1, q)$ **\[BEWIESEN\]** |
| **$j = 3$, $t \ge q$** ($k = t+3$) | $r = 2$ | **Ja** (redundant) | $W_1$ und $S_2 \cap W_1$ disjunkt, $H_2 < sM$; bereits durch B2 auf $(t, t+2, q)$-Teilarray abgedeckt **\[BEWIESEN\]** |
| **$j = 3$, $t = q - 1$, $q$ ungerade** ($k = q+2$) | $r = 2$ | **Ja (Satz I)** | $W_1$ disjunkt, $S_1$ und $S_2$ exakt, $H_2 \le 0 < sM$ für $m = (q-1)/2$ **\[BEWIESEN\]** |
| **$j = 3$, $t = q - 1$, $q$ gerade** ($k = q+2$) | $r = 2$ | **Nein** | Exakte 2.-Moment-Schranke ergibt $H_2 \le sM = N - M$; kein Widerspruch **\[BEWIESEN\]** |
| **$j = 3$, $t \le q - 2$** ($k \le q+1$) | $r = 2$ | **Nein** | $\min_m H_2 \ge sM$; für Primzahlpotenzen existieren perfekte $\text{OA}(q^t; t, q+1, q)$ **\[BEWIESEN\]** |
| **$j \ge 4$, $k = q + 2$** ($t = q + 2 - j \le q - 2$) | $r \ge 3$ | **Nein** | Zwei strukturelle Barrieren (unten; in C.1–C.2 für $q \in \{7, 8\}$ explizit nachgerechnet) **\[BEWIESEN für C.1–C.2; PLAUSIBEL allgemein\]** |
| **$j \ge 4$, $k \le q + 1$** | $r \ge 3$ | **Nein** | Für Primzahlpotenzen existieren perfekte $\text{OA}(q^t; t, q+1, q)$ **\[BEWIESEN\]** |

## **2. Warum genau $j = 3$ die scharfe Grenze der Bauart ist \[BEWIESEN\]**
Bei $e = 0$ hat der Symbolschnitt $U \subseteq Q^n$ die Stärke $t - 1 = n - j$ und damit den Minimalabstand $d_{\min}(U) \ge j + 1$. Die Exaktheit der drei Eingangsgrößen $|V_{r-1}|$, $S_1$ und $S_2$ auf Paar-Ebene hängt an genau zwei Ungleichungen:

1. **Disjunktheit der inneren Zone $W_{r-1}$:** Erfordert $2(r - 1) < d_{\min}(U)$, also $2(j - 2) < j + 1 \iff \mathbf{j \le 4}$.
   * Ab **$j \ge 5$ ($r \ge 4$)** überlappen bereits die inneren Kugeln $B_{r-1}(u)$ bei $e = 0$, sodass schon $|V_{r-1}|$ und $S_1$ nicht mehr exakt sind (wie in C.2 für $(4, 9, 7)$, $(5, 10, 8)$, $(4, 10, 8)$ nachgewiesen).
2. **Disjunktheit von $S_r(u) \cap S_r(u')$ zu $W_{r-1}$ (Exaktheit von $S_2$ ohne Tripel):** Ein Punkt $w \in S_r(u)$ kann genau dann in $B_{r-1}(u'')$ für ein anderes $u'' \in U$ liegen, wenn $r + (r - 1) \ge d_{\min}(U)$, also $2j - 3 \ge j + 1 \iff \mathbf{j \ge 4}$.
   * Genau für **$j \le 3$** gilt $S_r(u) \cap W_{r-1} = \emptyset$, sodass **sowohl $S_1$ als auch $S_2$ bei $e = 0$ exakt** durch die Paar-Zahlen $P_\delta$ bestimmt sind.
   * Ab **$j = 4$ ($r = 3$)** ist $W_2$ zwar noch disjunkt, aber $S_3(u) \cap S_3(u')$ schneidet $W_2$ über Tripel $\{u, u', u''\} \subset U$. Die reine Paar-Obergrenze überschätzt $S_2$ systematisch (in C.1: $S_2/|V| \le 21{,}25$ statt theoretischem Minimum $18{,}0$).

## **3. Kontrollprüfung an bekannten perfekten Arrays \[BEWIESEN\]**
* **$(3, 6, 4)$** ($j = 3, t = q - 1, q = 4$ gerade): Liefert exakt $H_2 \le 48 = N - M$, also keinen Widerspruch.
* **$(3, 10, 8)$** ($j = 7, q = 8$ gerade, Hyperoval-Code) und **$(7, 10, 8)$** ($j = 3, q = 8$ gerade, dualer Hyperoval-Code): Beide liegen im Bereich „Nein“ ($j = 3$ mit geradem $q$ bzw. $j \ge 4$).
* **Alle $(t, q+1, q)$** mit Primzahlpotenz $q$ (Bush / Reed-Solomon): Liegen für jedes $j \ge 2$ im Bereich $k \le q + 1$ („Nein“).

## **4. Gesamtfazit zu Auftrag C**
Die nicht-triviale Reichweite der Symbolschnitt + 2.-Moment-Bauart jenseits von B2 ($j = 2, t \ge q$) besteht **ausschließlich** aus der Serie **Satz I ($j = 3, t = q - 1, k = q + 2, q \ge 3$ ungerade)** **\[BEWIESEN für $j \le 3$ und C.1–C.2; PLAUSIBEL für allgemeines $j \ge 4, k = q + 2$\]**. Für $t < q - 1$ bei $k = q + 2$ ($j \ge 4$) trägt die Methode nicht; dort wären entweder Tripel-/höhere Momente oder nicht-metrische (z. B. geometrische/algebraische) Argumente nötig **\[VERMUTUNG\]**.