> **OpenRouter-Antwort**
>
> - Modell: openai/gpt-6.2-sol
> - Betreiber: OpenAI (laut OpenRouter)
> - Datum: 30.11.2026, etwa 21:30 MEZ
> - Eingelesen (1 Datei, 13.388 Zeichen): ziele/can-464/behauptungen/b3-radius2-q-ungerade.md
> - Tokens: Eingabe 6.599 · Ausgabe 8.167 (davon Denken 6.433) · gesamt 14.766
> - Kosten laut OpenRouter: 0,10 US-$
> - Datenregel: kein Training (data_collection: deny)
> - Denkstufe: xhigh
> - finish_reason: stop (vollständig)
> - Ablage: vom Begleit-Chat aus der Rückgabe der Bridge abgeschrieben, Auftrag in `r15c-sol-gegenlesen-b3-auftrag.md`

---

| Glied | Urteil | Begründung |
|---|---|---|
| 0 | gilt | Es gilt \(n-2=t,\ n-3=t-1,\ n-4=q-3\). Eine \(t\)-Projektion erzwingt \(N\ge q^t\), auch bei Wiederholungen. Jede \(A\)-Faser enthält mindestens eine Zeile für jede der \(q\) Erweiterungen um eine Spalte, also mindestens \(q\) Zeilen. |
| 1 | gilt | Jedes Tupel auf \(n-3\) Restspalten kommt zusammen mit \(\alpha\) vor, weil dies \(t\) Spalten festlegt. Damit ist \(M\ge q^{q-2}\); aus \(M\le N/q\) und ganzzahligem \(e=M-q^{q-2}\) folgt \(e\le\lfloor x/q\rfloor\). |
| 2 | gilt | Jede Projektion hat genau \(q^t\) Erstauftreten und somit genau \(x\) Nicht-Erstauftreten. Ein Nichtloch stimmt außerhalb eines geeigneten Spaltenpaars mit einer früheren Schnittzeile überein; ein wiederholtes Lochwort stimmt mit seinem früheren Vorkommen sogar auf allen Restspalten überein. Pro Lochwort bleibt höchstens ein Index unbelastet. |
| 3 | gilt | Die ganzzahligen Faktoren sind aufeinanderfolgend, ihr Produkt ist nichtnegativ, und bei \(d=0\) ist der Quotient \(1\). Der Zähler ist \(2\binom d2-2md+m(m+1)\); nach Division sind die Koeffizienten \(8/(q^2-1)\) und \(-4/(q+1)\). Summation über \(V\) ergibt (I.7). |
| 4 | gilt | Die Abstandspaare werden durch \((X+Y+(q-2)XY)^\delta(1+sXY)^{n-\delta}\) gezählt. Für \(\delta=1,2,3,4\) ergeben die drei Schnitte der Reihe nach \((q,(n-1)s,(n-1)s(q-2))\), \((2,1+2(q-2),(q-2)^2+2(n-2)s)\), \((0,3,6(q-2))\), \((0,0,6)\). Die Einzelgrößen sind \(1+ns=q^2\) und \(\binom n2s^2\); ab \(\delta=5\) ist die Abstandssumme zu groß. |
| 5 | gilt | Bonferroni liefert (I.8) mit Grundterm \(q^{q+1}-Mq^2=q^qs-q^2e\). In (I.9) werden vom Gesamtumfang der Sphären die fremden Kugelschnitte abgezogen, jeder ungeordnete Paarbeitrag zweimal. In (I.10) zählt jeder gemeinsame Punkt in \(V\) je Sphärenpaar einmal; ohne die Einschränkung auf \(V\) erhält man die Obergrenze. |
| 6 | gilt | Ein Paar liefert \(\binom{n-\delta}{n-3}\) beziehungsweise \(\binom{n-\delta}{n-4}\) Projektionsübereinstimmungen. Faserweise gelten \(\binom{1+z}{2}=z+\binom z2\) und \(\binom{q+r}{2}=\binom q2+qr+\binom r2\); die Überschüsse summieren sich je Projektion zu \(e\). Für diese Überschüsse \(h_i\) ist \(\binom e2-\sum_i\binom{h_i}2=\sum_{i<j}h_i h_j\ge0\), auch bei \(A=\varnothing\). |
| 7 | gilt | Nach Einsetzen von (I.12) wird die rechte Seite von (I.10) zu \(qP_2+6Q_2+6\binom{q+1}{4}(q^{q-3}\binom q2+qe)\); gewichtet ergibt sich insgesamt der konstante Term \(q^{q-1}s(q-2s+q-2)=0\) und der \(e\)-Koeffizient \(-q^2-2qs^2+2q^2(q-2)=-q(q+2)\). Die \(P_1,P_2,P_3\)-Koeffizienten liegen um \(q(3q-5)/(q+1),\,2[q(3q-8)+1]/(q^2-1),\,0\) unter dem \(24/(q+1)\)-Fachen von (I.11); alle Differenzen sind nichtnegativ. Die Fasergrenzen liefern \(3q(q-2)e+[4qs+2q(q-2)]\binom e2=F(e)\), dessen Schrittweite \(3q(q-2)+2q(3q-4)e\ge9\) ist. |
| 8 | gilt | Duplikatlöschung erhält die Stärke, \(U\) und \(H_2\); auch im Gesamtarray sind die betreffenden Zeilen identisch, und \(\alpha\) bleibt seltenst. Somit gilt \(0\le e'\le e\), also \(H_2\le F(e')\le F(e)\). |
| 9 | gilt | Mit \(K=q^{q-2}(q-1)\) liefert (I.4) nach Umstellen \((\binom n2-1)x+e+H_2\ge K\). Da \(F(e)+e\) pro ganzem Schritt um mindestens \(10\) wächst, darf man \(e+H_2\) durch \(F(y)+y\) ersetzen. Der lineare Anteil steigt strikt, und \(y=\lfloor x/q\rfloor\) fällt nicht. |
| 10 | gilt | Für \(q=3\): \(5<6\le10\) bei \(x=1,2\), also \(9+2=11\). Für \(q=5\): \(196+220-18=398<500\le210+495-27=678\) bei \(x=14,15\), also \(625+15=640\). Für \(q=7\): \(5454+93296-364=98386<100842\le5481+100079-377=105183\) bei \(x=202,203\), also \(117649+203=117852\). |

**Schwächste Stelle:** Kein Fehler gefunden; am längsten dauerte Glied 7. Für \(e=0\) erzwingt es \(H_2=0\), aber das allein prüft den Fall \(e>0\) nicht: Dafür müssen die Vorzeichen beim Einsetzen in (I.7) und der Vergleich aller drei Paarkoeffizienten stimmen. Die konstanten Terme heben sich erst in der Gesamtsumme auf.

**Stillschweigende Annahmen:** Keine zusätzliche Voraussetzung gefunden.
- Die Schnitttabelle wird nur für verschiedene Zentren verwendet; Zeilenindizes dürfen in Glied 2 trotzdem Wiederholungen zählen.
- Ganzzahligkeit folgt aus den Zählgrößen; sie ist beim Polynom in Glied 3 und bei den diskreten Monotonieschritten wesentlich.
- Ein enthaltenes orthogonales Array wird nicht vorausgesetzt. Etwa bilden \(0011,0022,1100,2200\) für \(q=3\) einen Schnitt der Stärke \(1\) mit \(e=1\), aber kein Dreier-Teilsatz deckt jede Spalte ab: Jede Auswahl enthält eines der beiden Zeilenpaare mit einer Symbolwiederholung.

**Nicht geprüft:** Innerhalb der Glieder 0–10 blieb nichts offen. Die Schlussanmerkung war ausgenommen.
