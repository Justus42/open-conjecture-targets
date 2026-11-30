> **OpenRouter-Antwort**
>
> - Modell: openai/gpt-6.2-astra
> - Betreiber: OpenAI (laut OpenRouter)
> - Datum: 30.11.2026, 11:16
> - Batch: Auftrag openrouter:batch-1796030157-VmfAfVyaCgfisuSXDncN, abgegeben 30.11.2026, 10:15, fertig 30.11.2026, 10:19
> - Eingelesene Dateien: speichert OpenRouter nicht (siehe Abgabe-Meldung)
> - Tokens: Eingabe 14.358 · Ausgabe 12.647 (davon Denken 8.763) · gesamt 27.005
> - Kosten laut OpenRouter: 0,31 US-$
> - Datenregel: Batch: laut OpenRouter kein Training (Konto-Regel und Betreiber aus provider.only); kein ZDR, 30 Tage gespeichert, USA
> - Denkstufe: high
> - finish_reason: stop

---

Meine stärkste Verschärfung für die beiden Diagonalzellen ist **\(CAN(4,6,4)\ge280\) und \(CAN(5,7,5)\ge3296\)**. Der gemeinsame Grund ist, dass in einem Symbolschnitt nicht alle drei Flächenorientierungen eines Koordinatentripels das Maximum aus Glied 7 erreichen können. Zwei weitere Schnittargumente treffen die angegebenen exakten binären und ternären Werte, ohne sie als Eingabe zu benutzen.

### 1. Verlust in Koordinatentripeln, mit zusätzlichem Test bei ausgeglichenen Spalten

**BEWIESEN (vollständig hier)**

Ich verwende \(n,s,J,D,G,y\) wie in B2. Schreibe \(e=hs+r\), \(0\le r<s\). Setze \(\eta(e)=1\), wenn
\[
 q\ge4,\qquad r\ge2,\qquad h\not\equiv0\pmod q,\qquad
 (h<q-1\ \text{oder}\ r<q-2);
\]
sonst sei \(\eta(e)=0\). Mit \(b(n)=\binom n2-\lfloor n^2/4\rfloor\) lautet der erste Test
\[
 \boxed{\quad tx+\max_{0\le e\le y}\{G(e)-2b(n)\eta(e)\}\ \ge D/q.\quad} \tag{I}
\]
Das Maximum läuft über ganze Zahlen; eine Monotonie der korrigierten Funktion wird nicht benötigt.

Der Zusatztest gilt, wenn \(q\mid x,\ \eta(y)=1\) und \(tx+G(y-1)<D/q\). Mit \(P(y)=(y\bmod s)(s-(y\bmod s))\) lautet er
\[
 \boxed{\quad [q\tbinom k2-1-ks]x>D+q\tbinom k2 P(y).\quad} \tag{Ia}
\]
Wichtig ist hier das **strikte** Zeichen. (I) verschärft Glied 7 vor dem Einsetzen in 8 und 11; 4–6 und 9–10 bleiben unverändert. (Ia) benutzt 4–7 zusätzlich am ganzen Array. Für die CAN-Schranke betrachten wir stets ein minimales Array, also verschiedene Zeilen.

1. **Defizit einer Orientierung.** In einem Schnitt mit Überschuss \(e\) sei \(W_{ij}\) die Summe von \((a_F-1)(b_F-1)\) über die Flächen mit freien Achsen \(i,j\). Ihr Defizit ist \(se-P(e)-W_{ij}\ge0\). Für \(\eta(e)=1\) verlangt Defizit null genau \(h\) Flächen mit Überschuss \(s\), eine mit Überschuss \(r\), sonst nur Einzelzeilenflächen. In jeder schweren Fläche müssen die Zeilen auf **jeder** freien Achse verschiedene Werte haben. Jedes positive Defizit ist mindestens zwei: Jeder Umfüllschritt in Glied 7 gewinnt mindestens zwei Quadrateinheiten. Ist die Partition schon unmittelbar nach dem Zerlegen optimal, so haben alle positiven Teile Größe mindestens zwei; wurde ein \(z>s\) zerlegt, fehlt in \(\min(z,s)^2\) mindestens das Quadrat eines weiteren Teils. Ohne Zerlegung kostet ein fehlender Achsenwert in einer schweren Fläche mindestens \(z\ge2\).

2. **Drei Orientierungen mit Defizit null sind unmöglich.** Angenommen, \(ij,i\ell,j\ell\) hätten alle Defizit null. Fixiere alle Koordinaten außer \(i,j,\ell\); der so definierte Kasten habe \(q+E\) Zeilen. Senkrecht zu jeder seiner drei Achsen haben die \(q\) Ebenen zusammen Überschuss \(E\). In jeder Richtung liegen also \(u=\lfloor E/s\rfloor\) volle schwere Ebenen (je \(q\) Zeilen) und bei \(v=E\bmod s>0\) eine weitere mit \(v+1\) Zeilen vor. Es gilt \(v\in\{0,r\}\). Zwei schwere Ebenen verschiedener Richtungen teilen höchstens eine Zeile, da die Werte auf den freien Achsen verschieden sind.
   
   * Bei \(u=1,v=0\) enthalten die drei vollen Ebenen zusammen mindestens \(3q-3>2q-1=q+E\) Zeilen. Bei \(u=1,v=r\) genügen schon zwei Richtungen: Ihre je zwei schweren Ebenen enthalten zusammen mindestens \(2(q+r+1)-4>q+E\) Zeilen.
   * Bei \(2\le u\le q-1\) trifft jede Ebene einer anderen Richtung alle \(u\) vollen Ebenen in je einer Zeile. Sie muss also mindestens \(u\) Zeilen haben. Für \(u\le q-2\) gibt es aber eine Einzelzeilenebene. Für \(u=q-1\) wäre \(v+1\ge q-1\) nötig; dieser Fall ist durch \(u\le h\) und die letzte Bedingung an \(\eta\) ausgeschlossen.
   
   Somit wäre in jedem Kasten \(u=0\) oder \(u=q\). Über alle Kästen summiert sich \(u\) aber zu \(h\), das kein Vielfaches von \(q\) ist.

3. **Verlust über alle Orientierungen.** Der Graph auf den \(n\) Achsen mit Kanten \(ij\) vom Defizit null ist folglich dreiecksfrei. Hat er \(m>0\) Kanten und Grade \(d_i\), so gilt auf jeder Kante \(d_i+d_j\le n\), also \(4m^2/n\le\sum_i d_i^2\le nm\). Somit fehlen mindestens \(b(n)\) Kanten, jede mit Defizit mindestens zwei. In Glied 8 sinkt die Lochobergrenze um \(2b(n)\eta(e)\). Glieder 9–11 ergeben (I).

4. **Ausgeglichener Fall.** Die Ungleichung \(tx+G(e)\ge D/q\) aus Glied 11 gilt für *jeden* Schnitt. Unter den Voraussetzungen von (Ia) erzwingt sie \(e\ge y\); wegen der Summe \(x=qy\) hat jeder Schnitt jeder Spalte genau \(e=y\). Betrachte nun eine Orientierung des **ganzen** Arrays. Unterteile ihre Flächen nach einem Symbol in einer beliebigen festen, nicht freien Spalte. Nach Glied 7 ist ihre gesamte \(W\)-Summe höchstens \(sx-qP(y)\). Für mindestens eine Orientierung ist dies strikt: Fixiere eine Schnittspalte und eines ihrer Symbole und benutze Schritt 3 in diesem Schnitt. Am ganzen Array gibt Glied 6, mit \(k\) statt \(n\), daher
   \[
   0\le H_{\rm ganz}<q^k-(1+ks)N+\tbinom k2[qx-qP(y)].
   \]
   Umstellen ergibt (Ia), da \((1+ks)q^t-q^k=D\).

**Rechnung.** Die folgende Tabelle verwendet diese und die beiden späteren Verschärfungen **kumulativ**. Das Tripel in der zweiten Spalte gibt den Rechenweg für den B2-Start an: erstes \(x\), dann \(tx+G(y)\) dort, dann die Schwelle \(D/q\). Die Vorgängerprüfung für diese Startwerte ist die aus B2 bzw. der mitgegebenen Formeltabelle.

| \((t,k,q)\) | \(x;\ tx+G(y);\ D/q\) | nach 1 | nach 2 | nach 3 |
|---|---:|---:|---:|---:|
| \((2,4,2)\) | \(1;2;2\) | 5 | 5 | 5 |
| \((3,5,2)\) | \(2;14;8\) | 10 | 10 | 10 |
| \((4,6,2)\) | \(3;27;24\) | 19 | 20 | **21** |
| \((5,7,2)\) | \(4;68;64\) | 36 | 40 | **42** |
| \((3,5,3)\) | \(5;19;18\) | 32 | **33** | 33 |
| \((4,6,3)\) | \(12;128;108\) | 93 | **99** | 99 |
| \((5,7,3)\) | \(32;490;486\) | 275 | **297** | 297 |
| \((4,6,4)\) | \(22;193;192\) | **280** | 280 | 280 |
| \((5,7,4)\) | \(104;1582;1536\) | 1128 | 1128 | 1128 |
| \((5,7,5)\) | \(170;2524;2500\) | **3296** | 3296 | 3296 |

Für Methode 1 im Einzelnen:

* Bei \(q\le3\) ist \(\eta=0\). Bei \((5,7,4)\) ist \(y=26=8s+2\), ebenfalls \(\eta(y)=0\); der B2-Start bleibt zulässig.
* Bei \((4,6,4)\) ist für \(x=22,23\) jeweils \(y=5=1s+2\). Der korrigierte Wert ist \(G(5)-2b(5)=105-8=97\), für kleinere \(e\) gilt schon \(G(e)\le80\). Damit scheitern beide \(x\): \(88+97,92+97<192\). Bei \(x=24\) gilt \(\eta(6)=0\) und \(96+150\ge192\).
* Bei \((5,7,5)\) ist \(34=8s+2,\ \eta(34)=1\). Bei \(x=170\) gilt \(850+G(33)=2488<2500\). In (Ia) steht nun \(76\cdot170=12920\) gegen \(12500+5\cdot21\cdot4=12920\): Gleichheit genügt nicht. Bei \(171\) entfällt (Ia), und (I) ist erfüllt durch \(e=34\): \(855+1674-12=2517\).

### 2. Ein Schnitt mit nur einer Überschusseinheit ist bei perfekter Kugelgröße lochfrei

**BEWIESEN (vollständig hier)**

Für \(t=q\ge3,\ y\le1\) gilt zusätzlich
\[
 \boxed{tx+y\ge(q-1)q^{t-1}.} \tag{II}
\]
Hier wird nur Glied 8 für solche Schnitte durch \(H=0\) ersetzt. Dazu benutze ich für alle \(t>q\) die Schnittrekursion \(CAN(t,t+2,q)\ge q\,CAN(t-1,t+1,q)\) aus Glied 9.

1. Im Schnitt ist \(n=q+1\). Bei \(e=0\) kommt jedes Tupel auf \(n-2\) Spalten genau einmal vor. Verschiedene Zeilen haben Abstand mindestens drei; ihre disjunkten Kugeln der Größe \(1+ns=q^2\) füllen den Raum.
2. Bei \(e=1\) gibt es in jeder \((n-2)\)-Projektion genau ein doppelt besetztes Tupel. Diese Tupel sind Einschränkungen **eines** Wortes \(p\): In jeder Einzelspalte ist das Symbol mit Häufigkeit \(q^{n-3}+1\) eindeutig, und das doppelte Tupel muss dort dieses Symbol haben. Kommt \(p\) vor, kann man es streichen und Schritt 1 anwenden.
3. Fehle also \(p\). Sei \(h_i\) die Zahl der Zeilen, die sich von \(p\) genau in Stelle \(i\) unterscheiden. In jeder Koordinatenebene durch \(p\) liegen zwei Zeilen; somit \(h_i+h_j\le2\). Wäre \(h_j=0\), so hätten in den Ebenen \(ij\) durch \(p\) insgesamt \(\sum_{i\ne j}(2-h_i)\) Zeilen einen von \(p_j\) verschiedenen \(j\)-Wert. Diese Zeilen sind verschieden und ihre \(j\)-Werte sind paarweise verschieden: Je zwei liegen in einem gemeinsamen Dreikoordinatenkasten durch \(p\) mit freier Achse \(j\). Fixiert man zusätzlich ihren angeblich gleichen \(j\)-Wert, wäre ein **nicht** zu \(p\) gehöriges \((n-2)\)-Tupel doppelt. Also wäre \(\sum_{i\ne j}h_i\ge2(n-1)-(q-1)=q+1\). Das ist unmöglich: Die \(q\) Summanden sind entweder alle höchstens eins, oder einer ist zwei und alle anderen sind null.
4. Somit ist \(d(p)=n\). Allein an diesem Nicht-Zeilenwort verliert Glied 4 gegenüber der exakten Vereinigung \(\binom{n-1}{2}\) Einheiten. Glied 8 gibt bei \(e=1\) vor dieser Korrektur \(q^n-q^2(q^{n-2}+1)+2J=q\). Also \(H\le q-\binom q2\le0\). Mit \(H=0\) im seltensten Schnitt gibt Glied 10 direkt (II).
5. **Rechnung:** Ternär scheitert \(x=5\) an \(15+1<18\); bei \(x=6\) entfällt der Test. Die Rekursion liefert \(3\cdot33=99,\ 3\cdot99=297\). Binär liefert die Rekursion allein \(2\cdot5=10,\ 2\cdot10=20,\ 2\cdot20=40\). Quaternär bleibt \(4\cdot280=1120<1128\); an den größeren Diagonalzellen gilt bereits \(y>1\). Das ergibt die Spalte „nach 2“.

### 3. Binäre Rekursion mit Antipodalitätskriterium

**BEWIESEN (vollständig hier)**

Für gerades \(k=t+2\) gilt: Sind **alle** minimalen binären Arrays des Formats \((t-1,k-1)\) antipodal (ihr Zeilensatz ist unter Gesamtkomplement invariant) und ist \(2\,CAN(t-1,k-1,2)<2^k\), dann
\[
 CAN(t,k,2)\ge 2\,CAN(t-1,k-1,2)+1.
\]
Das ergänzt die Rekursion aus Glied 9; die übrigen Schranken bleiben bestehen. Die unbedingte Teilfamilienschranke hieraus ist \(CAN(t,t+2,2)\ge21\cdot2^{t-4}\) für **alle** \(t\ge4\).

1. Bei Gleichheit in der gewöhnlichen Verdopplung wären beide Schnitte **jeder** Spalte minimal. Der Zeilensatz wäre invariant unter jedem Flip „alles außer Stelle \(i\)“. Bei geradem \(k\) ergibt das Produkt aller dieser Flips das Gesamtkomplement, und dessen Produkt mit dem \(i\)-ten Flip den Einzelflip \(i\). Der nichtleere Satz wäre also der ganze Würfel, im Widerspruch zur Größenbedingung.
2. Zur Anwendung bei \(k=6\): In fünf Zeilen der Stärke zwei auf vier Spalten hat nach Komplementierung der häufigeren Symbole auf Null jede Einsmenge Größe zwei (jede Symbolklasse braucht mindestens zwei Zeilen). Diese vier Zweiermengen schneiden sich paarweise in genau einem Punkt. Sie bilden einen Stern, denn ohne gemeinsamen Punkt kann eine paarweise schneidende Kantenfamilie nur in einem Dreieck liegen. Normalisiert sind die Zeilen also \(1111\) und die vier Einheitswörter. Insbesondere bestimmen die vier ursprünglichen Spaltensummen den ursprünglichen Zeilensatz.
3. In zehn Zeilen der Stärke drei auf fünf Spalten sind daher alle Spalten ausgeglichen: Jeder Schnitt braucht fünf Zeilen. Die beiden Schnitte einer Spalte haben auf den Restspalten komplementäre Summen (jeweils \(a\) und \(5-a\)); nach Schritt 2 sind ihre Zeilensätze Komplemente voneinander. Das ganze Array ist antipodal.
4. **Rechnung:** Zwanzig Zeilen auf sechs Spalten sind durch Schritt 1 ausgeschlossen (\(20<64\)); somit \(21\), danach \(2\cdot21=42\), und jede weitere Stufe verdoppelt die Schranke mindestens. In den anderen Tabellenzellen wird kein zusätzlicher Test benötigt. Kein Tabellenwert überschreitet einen vorgegebenen exakten Wert oder eine obere Schranke.

Für \((4,6,4)\) ist **280** mit dem Tripelverlust erreicht; der nächste Überschuss \(x=24\) passiert (I) wegen des Sprungs von \(e=5\) auf \(e=6\) deutlich. Für einen weiteren Gewinn halte ich eine gemeinsame Rechnung der tatsächlichen Ebenenbelegungen bei \(e=6\), statt nur der Unterscheidung „Defizit null oder positiv“, für aussichtsreich, sehe daraus aber noch keine bewiesene 281.
