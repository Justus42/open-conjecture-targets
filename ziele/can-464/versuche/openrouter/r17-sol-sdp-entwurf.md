> **OpenRouter-Antwort**
>
> - Modell: openai/gpt-6.2-sol
> - Betreiber: OpenAI (laut OpenRouter)
> - Datum: 01.12.2026, 09:33
> - Batch: Auftrag openrouter:batch-1796113745-dFcxikTPPBnwkDsDwWsy, abgegeben 01.12.2026, 09:29, fertig 01.12.2026, 09:32
> - Eingelesene Dateien: speichert OpenRouter nicht (siehe Abgabe-Meldung)
> - Tokens: Eingabe 24.475 · Ausgabe 17.969 (davon Denken 13.752) · gesamt 42.444
> - Kosten laut OpenRouter: 0,11 US-$
> - Datenregel: Batch: laut OpenRouter kein Training (Konto-Regel und Betreiber aus provider.only); kein ZDR, 30 Tage gespeichert, USA
> - Denkstufe: xhigh
> - finish_reason: stop

---

## 1. Variablen, Symmetrie und PSD-Blöcke

**BEWIESEN — Trägerkonvention.** Streiche identische Zeilen bis auf je ein Exemplar. Das ändert keine Überdeckung. Modelliert wird der Träger der Größe \(S\le N=q^t+x\), nicht ein Code mit Mindestabstand und nicht die Multimenge der Zeilenindizes. Ein Träger mit höchstens \(N\) Zeilen kann durch Wiederholungen auf genau \(N\) Zeilen gebracht werden.

**BEWIESEN — Momente.** Verwende einen Wurzelblock \(h=k\) und einen gemittelten Symbolschnitt \(h=k-1\). Schreibe \(b_a\) für den Trägerindikator eines Wortes \(a\in Q^h\). Die Variable \(y_h(a,b,c)\) steht für den Symmetriemittelwert von \(b_a b_b b_c\). Wiederholte Argumente geben Einer- bzw. Paarmomente, weil \(b_a^2=b_a\). Gemittelt wird über Spalten- und unabhängige Symbolpermutationen; im Kind zusätzlich über die Wahl des Schnitts. Ein Tripeltyp zählt die Koordinaten mit **alle gleich**, **genau Position \(i\) allein** (\(i=1,2,3\)) und, für \(q\ge3\), **alle verschieden**. Identifiziere Typen unter Vertauschung der drei Argumente. Mit \(f=1+{\bf1}_{q\ge3}\) ergibt Burnside
\[
B(h,q)=\frac{\binom{h+f+2}{f+2}
+3\sum_{j=0}^{\lfloor h/2\rfloor}\binom{h-2j+f}{f}
+2\sum_{j=0}^{\lfloor h/3\rfloor}\binom{h-3j+f-1}{f-1}}6 .
\]
Die Summanden zählen Fixpunkte von Identität, Transpositionen und Dreierzyklen. Pro Länge sind \(B(h,q)-h-1\) Variablen neu, wenn Einer- und Paarmomente durch LP-Variablen ersetzt werden.

**BEWIESEN — PSD-Familie und Blockbau.** Fixiere \(a=0^h\), setze \(v=(1,(b_u)_{u\ne a})\), und fordere
\[
\mathbb E[b_a vv^\top]\succeq0,\qquad
\mathbb E[(1-b_a)vv^\top]\succeq0 .
\]
Das sind Mittel nichtnegativ gewichteter äußerer Produkte. Die weggelassene Koordinate \(b_a\) dupliziert im Plusblock die Konstante und ist im Minusblock null. Alle Einträge sind affine Momentenausdrücke.

Der Stabilisator von \(a\) zerlegt den lokalen Wortraum in \(\langle e_0,\sum_{i\ne0}e_i\rangle\) und den Standardraum \(W=\{\sum_{i\ne0}c_i e_i:\sum c_i=0\}\). Für \(r\) Koordinaten vom Typ \(W\) bleibt auf \(m=h-r\) Stellen ein binärer Tensorraum. Verschiedene \(W\)-Stellenmengen sind unter der lokalen Symbolgruppe inequivalent; auf den \(W\)-Faktoren wirkt ein invarianter Operator skalar, und die Spaltenpermutationen identifizieren die Stellenmengen. Die binäre Schur–Weyl-Zerlegung liefert **je Vorzeichen**
\[
m-2j+1,\qquad 0\le j\le\lfloor m/2\rfloor ,
\]
für \(r=0\) bei \(q=2\), sonst \(0\le r\le h\). Die Konstante ersetzt den entfernten Vektor \(e_0^{\otimes h}\) im trivialen Block; dessen Größe bleibt \(h+1\).

**BEWIESEN — rationale Implementierung.** Pro \(W\)-Stelle genügt der Testvektor \(e_1-e_2\). Für den binären Block \(j\) nimm \(j\) alternierende Zweiertensoren \(e_0\otimes e_+-e_+\otimes e_0\), \(e_+=\sum_{i\ne0}e_i\). Auf den übrigen \(m-2j\) Stellen nimm je eine Summe aller Tensoren mit genau \(\ell\) Faktoren \(e_+\), für \(\ell=0,\ldots,m-2j\). Das ist eine Kopie des Schur–Weyl-Multiplizitätsraums; invariante Formen testen auf jeder äquivalenten Kopie gleich. Werte die ursprüngliche Form auf diesen Vektoren aus, ohne zu orthonormalisieren.

## 2. Neue lineare Familien

- **BEWIESEN — Boolesche Atome und Überdeckung.** Fordere nichtnegative Erwartung jedes Belegungsatoms auf höchstens drei verschiedenen Wörtern, per Ausmultiplizieren der Faktoren \(b_u,1-b_u\). Für jedes Atom \(I\) auf höchstens zwei Wörtern und jede Zweifläche \(F\) fordere
  \[
  \sum_{u\in F}\mathbb E[I b_u]\ge\mathbb E[I].
  \]
  Ebenso \(\sum_u\mathbb E[I b_u]\le(q^{h-2}+x)\mathbb E[I]\). Punktweise ist jede Fläche besetzt; im Kind folgt die Größenobergrenze daraus, dass die anderen \(q-1\) Schnitte je mindestens \(q^{t-1}\) Zeilen haben. Zum Erzeugen der Flächenzeilen reicht eine Standardfläche und je ein Paarorbit ihres Stabilisators.
- **BEWIESEN — Paar- und Schnittkopplung.** Das Einermoment ist \(M/q^h\), das Paarmoment bei Abstand \(d>0\) ist \(2A_d/[q^h\binom hd(q-1)^d]\). Das Kindmoment eines Typs ist das Wurzelmoment desselben Typs mit einer zusätzlichen Alle-gleich-Koordinate. Denn die drei konkreten Kindwörter werden durch dasselbe feste Symbol ergänzt; der normalisierte Moment braucht keinen Faktor \(q\).
- **BEWIESEN — dritte Profilmomente.** Für \(r=1,2\) gleiche die Summe von \(\binom{\text{Belegung}}3\) über alle \(r\)-dimensionalen Koordinatenflächen mit der Tripelsumme ab: Ein ungeordnetes Tripel verschiedener Wörter mit \(e\) gemeinsamen Koordinaten hat Gewicht \(\binom e{h-r}\). Die LP-Histogramme sind dabei mit der Zahl der Orientierungen zu multiplizieren. Gleiche ferner \(\sum_Z\binom v3\) mit der Tripelsumme gewichtet nach Größe des gemeinsamen Radius-eins-Kugelschnitts ab. Beide Seiten zählen dieselben Inzidenzen. Im Kind zusätzlich \(\sum_Z(l-u)\binom v2\): Das zählt eine äußere Zeile und zwei verschiedene innere Kugelzeugen. Die rechte Seite ist eine lineare Summe von **Wurzel**tripelmomenten für einen festen Schnittrepräsentanten. Alle Gewichte lassen sich durch Enumeration bestimmen.
- **BEWIESEN — zusätzliches Außenbudget.** Die Ungleichung in Punkt 8 kann ohne neue Variable aufgenommen werden.

## 3. Einbettung der Familien 1–6

**BEWIESEN.** Beginne mit `build_avg` samt allen bisherigen Zeilen und Schranken, einschließlich stetiger \(z,\theta\); ergänze erst danach die neuen Bedingungen. Insbesondere bleiben Delsarte, Wurzel–Kind-Marginalen und Außenbudget explizit erhalten. Somit projiziert jeder SDP-Punkt auf einen LP-Punkt. Übernimm (1) für \(t\ge q\) als separaten exakten Vorfilter. Die Zulässigkeit des verbleibenden Modells ist monoton in \(x\): Es lockern sich nur Größen- und Konzentrationsobergrenzen.

## 4. Größen und Numerik

**BEWIESEN — Größen vor Gleichungselimination.** \(V=V_{\rm LP}+B(k,q)+B(k-1,q)-2k-1\). Für die LP-Zählung addiere die zwei Größenvariablen, \(2(q+1)\) Geraden-, \(2|\mathcal T|\) Flächen-, \(k+(k-1)\) Paar-, \(2q\) Restklassenvariablen und \(\sum_{(m,a,b)\in\mathcal T}(1+\min(q,m))\) Gamma-Variablen. Dazu kommen \(1+(k+1)b_k\) Wurzel- und \((q+1)(1+(k-1)b_{k-1})+qb_{k-1}\) Kindprofile, mit \(b_h=1+h(q-1)\) und \(\mathcal T=\texttt{ftypes}(q)\).

Definiere \(D_0=(1),D_1=(2),D_2=(3,1),D_3=(4,2),D_4=(5,3,1),D_5=(6,4,2),D_6=(7,5,3,1)\) und \(E_h=\biguplus_{i=0}^h D_i\) als Multimenge.

| \((t,k,q)\) | LP + neu = gesamt | Größen Wurzel / Kind, **je Vorzeichen** |
|---|---:|---|
| \((2,4,2)\) | \(121+9=130\) | \(D_4/D_3\) |
| \((3,5,2)\) | \(160+16=176\) | \(D_5/D_4\) |
| \((4,6,2)\) | \(207+26=233\) | \(D_6/D_5\) |
| \((3,5,3)\) | \(400+55=455\) | \(E_5/E_4\) |
| \((4,6,3)\) | \(509+92=601\) | \(E_6/E_5\) |
| \((4,6,4)\) | \(1081+92=1173\) | \(E_6/E_5\) |

**PLAUSIBEL — Numerik.** `pip install cvxpy clarabel scs`: Clarabel zuerst, SCS zur Gegenprobe. Zeilen skalieren, PSD-Blöcke per diagonaler Kongruenz äquilibrieren; auf skalierten Daten mit etwa \(10^{-8}\) für Clarabel und \(10^{-7}\) für SCS beginnen. Das sind Such-, keine Beweistoleranzen.

**BEWIESEN — Zertifikatsregel.** Runde duale Multiplikatoren rational, prüfe PSD exakt, etwa per rationaler Gram-Faktorisierung, und bilde die gewichtete affine Summe einschließlich Gleichungen. Ist sie auf jedem zulässigen Punkt nichtnegativ, aber auf der Variablenbox \(0\le z_i\le U_i\) strikt negativ, ist Unzulässigkeit bewiesen. Für Restsumme \(c+r^\top z\) genügt \(c+\sum_i U_i\max(r_i,0)<0\); die \(U_i\) folgen aus den Zähl- und Partitionsgrenzen. Ohne solches Zertifikat oder exakten zulässigen Punkt: **numerisch unklar**, nicht „unzulässig“.

## 5. Kontrollen

**BEWIESEN.** Prüfe die mitgelieferten Arrays bei \(5,10,21,33\), auch permutiert und dupliziert: exakte Profilgleichungen und PSD aus äußeren Produkten. Prüfe kleine Blöcke zusätzlich gegen die unreduzierte Matrix. Die Projektion aus Punkt 3 garantiert die Untergrenzen \(5,10,20,30,92,275\) gemäß den berichteten LP-Werten; der Vorfilter erhöht drei davon auf \(32,93,278\). Ein Widerspruch zu einem dieser Tests ist ein Implementierungsfehler, kein Solverergebnis.

## 6. Was ist tatsächlich zu erwarten?

**UNSICHER — reiner SDP-Gewinn.** Ohne Rechnung würde ich weder \(20\) binär noch \(32\) ternär als durch die generischen Tripelbedingungen ausgeschlossen melden. Gerade der gemittelte Kindblock erzwingt kein ganzzahliges Profil eines seltensten Schnitts. Die folgenden **separaten exakten Vorfilter** lösen jedoch beide Testfälle und verbessern auch die Quartärzelle. Sie sind nicht als PSD-Gewinn zu verbuchen.

**BEWIESEN — binär, Ausschluss von 20.** Jeder Schnitt auf zwei festen Spalten müsste genau fünf Zeilen haben, da jeder der vier Schnitte mindestens fünf braucht. In einem solchen Vier-Spalten-Array sind die vier Minderheitssymbole Zweiermengen von Zeilenindizes, die sich paarweise genau einmal schneiden. Vier verschiedene paarweise schneidende Zweiermengen haben einen gemeinsamen Index (ohne ihn bleibt nur ein Dreieck). Die Schnittform verbietet Abstände 1 und 4, also \(A_1=A_4=0\) global. Jede binäre Zweifläche hat dann höchstens zwei Zeilen, daher \(A_2=15\cdot4=60\). Über alle Zwei-Spalten-Schnitte gezählte Paare ergeben \(\sum_d\binom{6-d}{2}A_d=600\), also \(A_3=80\). Die übrigen 50 Paare haben Abstand mindestens 5. Die Abstandssumme wäre mindestens 610, aber jede Spalte trägt höchstens \(10\cdot10\) bei.

**BEWIESEN — ternär, Ausschluss von 32.** Der seltenste Schnitt hat \(M\le10\) und nach B2(S) mindestens zwei Löcher. Bei \(M=9\) gibt B2 keine Löcher. Bei \(M=10\) gibt B2(4) höchstens drei; ein Abstand-eins-Paar senkt diese Grenze um drei, weil es in drei doppelt belegten Zweiflächen liegt. Ein solches Paar ist unvermeidlich: Normalisiere die häufigsten Symbole auf null. Jede Spaltenpaarprojektion wiederholt genau \(00\). Ohne Abstand eins gilt:

- Gibt es \(0000\), gibt es keine Zeile mit genau drei Nullen und genau eine Zweinullenzeile je Nullpaar. In einer festen Spalte sind die drei Zweinullenzeilen, die dort nicht null sind, paarweise durch eine gemeinsame Null verbunden. Sie bräuchten drei verschiedene Nichtnullsymbole.
- Ohne \(0000\) ergeben die 16 einzelnen und 12 paarweisen Nullinzidenzen drei oder vier Dreinullenzeilen. Bei drei bilden die Nullpaare der Zweinullenzeilen ein Dreieck auf den drei Fehlstellen. In der vierten Spalte müssten diese drei Zeilen wiederum paarweise verschiedene Nichtnullsymbole haben. Bei vier gibt es je Spalte eine Einnullenzeile mit Null dort. Ihre übrigen Werte sind jeweils das Gegenstück zum Nichtnullwert der entsprechenden Dreinullenzeile, sonst wiederholt sich ein Nicht-\(00\)-Paar. In jeder Spaltenpaarprojektion kollidieren somit die beiden Einnullenzeilen mit Null außerhalb des Paars.

**BEWIESEN — quartär, sogar Ausschluss von 278 und 279.** Der seltenste Schnitt hat in beiden Fällen \(M=69\): \(e\le5\), und \(e\le4\) scheitert an Glied 11. B2(S) fordert \(H\ge95\). In B2(4) ist der Grundterm \(-80\); jede der zehn Orientierungen trägt höchstens 18 bei. Die Partition des Überschusses 5 erreicht 18 nur mit \(3+2\) und zwei diagonal belegten Klassen der Größen 4 und 3. Jede Abweichung kostet mindestens zwei: andere Partitionen haben gekappte Quadratsumme höchstens 11 statt 13, und ein fehlender Symbolwert in einer der beiden Klassen kostet mindestens zwei. Es gibt somit höchstens zwei schlechte Orientierungen.

Nenne ein Spaltenpaar *sauber*, wenn alle drei es enthaltenden Spaltentripel gute Orientierungen fester Stellen sind. Mindestens \(10-2\cdot3=4\) Paare sind sauber. Auf einem sauberen Paar könnten die Überschüsse 3 und 2 getrennt oder zusammenfallen. Getrennt hätte das Tupel mit Überschuss 3 genau sieben Zeilen; die drei Viererklassen der Erweiterungen lägen alle darin. Ihre paarweisen Schnitte haben wegen der Diagonalbelegung Größe höchstens eins, also enthält ihre Vereinigung mindestens neun Zeilen. Folglich fallen beide Überschüsse zusammen. Zwei saubere Paare müssen eine Spalte teilen; auf ihrem Vereinigungstripel müssten daher die verschiedenen Dreier- und Viererklassentupel übereinstimmen. Widerspruch: **\(CAN(4,6,4)\ge280\)**.

## 7. Variante für eine Sitzung

**PLAUSIBEL.** Starte mit einem Wurzel-Tripel-LP: Tripelorbits, Boolesche Atome, multiplizierte Flächenüberdeckung und das dritte Kugelmoment. Das verwendet den vorhandenen LP-Generator; Kindtripel und Blockdiagonalisierung kommen später. Mit den Vorfiltern aus Punkt 6 verliert diese Variante in den ersten vier Zellen nachweislich nichts. Ohne sie kann sie in den beiden knappen Testfällen höchstens je eine Zeile gegenüber dem vollen SDP verlieren, sofern (1) aktiv bleibt. Jenseits von 280 ist eine numerische Verlustschätzung ohne Vergleichslauf nicht begründet.

## 8. Kandidat für einen Handbeweis

**BEWIESEN.** Sei \(T\) die Zahl der Tripel aus einer äußeren Zeile und zwei inneren Zeilen, deren Restwörter vom äußeren Restwort in **verschiedenen** Einzelkoordinaten abweichen. Dann
\[
2T\le n(q-1)^2\,[\,n(S-q^t)-(S-M-H)\,].
\]
Am Restwort mit \(d\) besetzten Richtungen gibt es je äußerer Zeile höchstens \((q-1)^2\binom d2\) solche Zeugenpaare. Das ist höchstens \(n(q-1)^2(d-1)_+/2\). Das Außenbudget aus Familie 6 kann um genau die Mehrfachbelastung \(\sum_Z(l-u)(d-1)_+\) verschärft werden: Nichtlöcher werden in \(C\) in jeder Zeugenrichtung gezählt, Lochwiederholungen bleiben wie bisher belastbar. Das ergibt die Ungleichung.

**PLAUSIBEL.** Diesen Schnitt würde ich zuerst im Dual suchen: Nahe der B2-Gleichheit ist die rechte Seite klein. Ein Gewinn ließe sich dann auf eine konkrete Frage reduzieren: Wie viele äußere Zeilen müssen zwangsläufig zwei verschiedene Zeugenrichtungen haben?
