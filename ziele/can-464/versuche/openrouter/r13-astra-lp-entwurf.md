> **OpenRouter-Antwort**
>
> - Modell: openai/gpt-6.2-astra
> - Betreiber: OpenAI (laut OpenRouter)
> - Datum: 30.11.2026, 12:44
> - Batch: Auftrag openrouter:batch-1796037528-yXUI3KRUXZMHDGtwZIB7, abgegeben 30.11.2026, 12:18, fertig 30.11.2026, 12:24
> - Eingelesene Dateien: speichert OpenRouter nicht (siehe Abgabe-Meldung)
> - Tokens: Eingabe 13.508 · Ausgabe 10.045 (davon Denken 5.522) · gesamt 23.553
> - Kosten laut OpenRouter: 0,25 US-$
> - Datenregel: Batch: laut OpenRouter kein Training (Konto-Regel und Betreiber aus provider.only); kein ZDR, 30 Tage gespeichert, USA
> - Denkstufe: high
> - finish_reason: stop

---

## Übersicht

Ich würde mit zwei Ebenen arbeiten: einem Block für das ganze Array und je einem Block für jeden Symbolschnitttyp \((c,\alpha)\), zunächst **ohne** Mittelung. Die wichtigste Kopplungsvariable zählt zu einem Restwort gleichzeitig die besetzten Richtungen im Schnitt und die Belegung seiner Geraden senkrecht zum Schnitt. Damit lässt sich die Belastung aus B2 als **Gleichung** zählen, einschließlich der Mehrfachzeugen und der Lochwörter.

Das Hauptprogramm arbeitet auf dem **Träger** des Eingabearrays: Von identischen ganzen Zeilen wird nur eine gezählt. Seine Größe sei \(S\le N=q^t+x\). Das ist keine Annahme an das Array: Der Träger hat dieselbe Stärke, und alle folgenden Variablen sind Funktionen des gegebenen Arrays. Insbesondere bedeutet die Trägerkonvention **nicht**, dass verschiedene Zeilen außerhalb eines Schnitts verschiedene Restwörter haben. Gerade diese Unterscheidung ist für Punkt 5 wichtig.

## Variablen

Schreibe \(s=q-1,\ k=t+2,\ n=k-1\). Ein Block \(B\) hat Spaltenmenge \(I\), Länge \(h=|I|\), Zeilenzahl \(M\) und Überschuss \(E=M-q^{h-2}\). Im Wurzelblock ist \(M=S\); im Kind \(B_{c\alpha}\) werden die Trägerzeilen mit \(c=\alpha\) genommen und \(c\) gestrichen. Blockindizes werden unten weggelassen, wenn sie eindeutig sind.

* \(L_{i,l}\): Zahl der Geraden mit freier Spalte \(i\) und genau \(l\) Zeilen, \(0\le l\le q\), **einschließlich leerer Geraden**.
* \(F_{ij,mab}\), \(i<j\): Zahl der Flächen mit freien Spalten \(i,j\), Belegung \(m\) und \(a,b\) benutzten Werten an \(i,j\). Indizes: \(1\le a,b\le q,\ \max(a,b)\le m\le ab\).
* \(A_\delta\), \(1\le\delta\le h\): Zahl ungeordneter Paare verschiedener Trägerzeilen im Abstand \(\delta\); \(A_0=0\).
* Das Wortprofil \(Z_{u d v}\) zählt Wörter mit Zeilenindikator \(u\in\{0,1\}\), Zahl \(d\in[0,h]\) besetzter Geraden durch das Wort und Zahl \(v\in[0,1+hs]\) der Zeilenkugeln, die es enthalten (Radius eins). Im Kind wird dieses Profil als \(Z^{c\alpha}_{u d v l}\) geführt: \(l\) ist die Belegung der **ganzen** \(c\)-Geraden zum Restwort. Das gewöhnliche Kindprofil ist die Marginale über \(l\). Setze \(H=\sum_{u,v} Z_{u,0,v}\).
* Im Wurzelblock zusätzlich: Für eine Orientierung \(\{c,j\}\), jeden ihrer beiden möglichen ausgezeichneten Indizes \(c\), jedes \(\alpha\) und jeden Flächentyp \(f=(m,a,b)\) zählt \(\Gamma^{c\alpha}_{j,f,p}\) die Flächen dieses Typs mit genau \(p\) Zeilen bei \(c=\alpha\), \(0\le p\le\min(q,m)\). Schreibe \(\sigma_c(f)=a\) oder \(b\) gemäß der sortierten Orientierung.
* Für den Restklassenschnitt unten: pro Block ein Quotient \(z=\lfloor E/s\rfloor\) und Indikatoren \(\theta_r={\bf1}_{E\bmod s=r}\), \(0\le r<s\).

Alle Anzahlen sind nichtnegative ganze Zahlen. Die Indexbereiche sind polynomial in \(k,q\); insbesondere gibt es **keinen** Index von \(0\) bis \(N\) oder \(x\). Große Raumgrößen erscheinen nur als Koeffizienten bzw. rechte Seiten.

## Nebenbedingungen (Hauptprogramm)

Alle folgenden Familien sind **BEWIESEN**. Summen über Profile laufen mit ihrer Häufigkeit: Beispielsweise bedeutet \(\sum_{F:ij}g(f)=\sum_f g(f)F_{ij,f}\). In Wortprofilsummen verwende ich entsprechend \(\sum_Z g\).

**1. Partitionen und Stärke.**
\[
q^t\le S\le q^t+x,\qquad E\ge0,\qquad
\sum_\alpha M_{c\alpha}=S.
\]
Je Block und Richtung bzw. Orientierung:
\[
\sum_l L_{i,l}=q^{h-1},\quad \sum_l lL_{i,l}=M,\qquad
\sum_{F:ij}1=q^{h-2},\quad \sum_{F:ij}m=M.
\]
Geraden und Flächen einer Orientierung partitionieren den Raum. Jede Fläche enthält eine Zeile: Im Kind ergänzt man die \(h-2\) festen Stellen um \(c=\alpha\) und benutzt die Stärke der Wurzel. Dies beweist auch die angegebenen Typgrenzen, zusammen mit der Verschiedenheit der Trägerzeilen.

**2. Geraden- und Kugelmomente.** Erlaube nur \(d=0\iff v=0\); bei \(u=1\) muss \(d=h\) sein, im Kind außerdem \(l\ge u\). Mit \(b_h=1+hs\):
\[
\begin{aligned}
\sum_Z1&=q^h,& \sum_Z u&=M,&
\sum_Z d&=q\sum_i\sum_{l>0} L_{i,l},\\
\sum_Z\binom d2&=\sum_{i<j}\sum_{F:ij}ab,&
\sum_Z v&=b_hM,&
\sum_Z\binom v2&=qA_1+2A_2 .
\end{aligned}
\]
Jede besetzte Gerade hat \(q\) Punkte. In einer Fläche kreuzen sich ihre beiden Familien besetzter Geraden an genau \(ab\) Punkten, hier **einschließlich** Zeilenpunkten. Eine Kugel hat \(b_h\) Punkte; zwei verschiedene Zentren haben bei Abstand eins \(q\) gemeinsame Kugelpunkte (die Verbindungsgerade), bei Abstand zwei die zwei Zwischenwörter, sonst keinen. Das sind die behaupteten Momente. Bonferroni ist enthalten, weil \({\bf1}_{v>0}\ge v-\binom v2\).

**3. Paare und Projektionen.**
\[
\sum_{i,l}\binom l2 L_{i,l}=A_1,\qquad
\sum_{i<j}\sum_{F:ij}\binom m2=(h-1)A_1+A_2 .
\]
Ein Paar im Abstand eins bestimmt eine Gerade und liegt in \(h-1\) gemeinsamen Flächen; im Abstand zwei bestimmt es genau eine Fläche. Im Wurzelblock zusätzlich je Orientierung
\[
2\sum_{F:ij}\binom m2\le (x+1)E .
\]
Denn \(\sum(m-1)=E\le x\), also \(m(m-1)\le(x+1)(m-1)\). Diese Bedingungen koppeln B1 an **dieselben Flächen** wie B2, nicht nur an einen skalaren B1-Endwert.

Als weitere lineare Paarschranken je Block, für \(1\le p\le h\):
\[
\binom hp s^p M+2\sum_{\delta=1}^h K_p(\delta)A_\delta\ge0,\qquad
K_p(\delta)=[X^p](1+sX)^{h-\delta}(1-X)^\delta .
\]
Beweis: \(q{\bf1}_{a=b}-1\) ist eine Gram-Matrix (Vektoren \(\sqrt q(e_a-\mathbf1/q)\)). Produkte solcher Kerne auf \(p\) Stellen sind Gram-Matrizen von Tensorprodukten. Ihre Eintragssumme über alle geordneten Zeilenpaare ist nichtnegativ. Summieren über Stellenmengen liefert genau den Koeffizienten oben.

**4. Ganzzahliger Konzentrationsschnitt aus B2.** Je Block:
\[
\sum_r\theta_r=1,\quad E=sz+\sum_r r\theta_r,\qquad
\sum_{F:ij}\min(m-1,s)^2\le sE-\sum_r r(s-r)\theta_r
\quad(i<j).
\]
Zum Beweis zerlege die Überschüsse \(m-1\) in Stücke der Größe \(s\) und Reste. Die Quadratsumme der Stücke dominiert die linke Seite. Verschieben einer Einheit vom kleineren zum größeren zweier nichtvoller positiver Stücke erhöht die Quadratsumme. Das Maximum hat daher nur einen etwaigen Rest.

Zur Kontrolle: Mit \(L^+=\sum_{i,l>0}(l-1)L_{i,l}\) ergibt Familie 2 durch Bonferroni **auf Nichtzeilenpunkten**
\[
H\le q^h-b_hM+qL^++\sum_{i<j}\sum_{F:ij}(ab-m).
\]
Hier ist \(\sum_{i<j}\sum_{F:ij}(2m-a-b)=(h-1)L^+\): Jede Gerade wird in \(h-1\) Orientierungen berücksichtigt (diese Gleichung ebenfalls einfügen). Wegen \(h-1\ge q\) und \((a-1)(b-1)\le\min(m-1,s)^2\) folgt
\[
H\le q^h-b_hM+\binom h2\left[qE-\sum_r r(s-r)\theta_r\right].
\]
Man darf diese letzte Zeile explizit hinzufügen; die Momentengleichungen behalten die beim Herleiten verworfenen Informationen.

**5. Gemeinsame Marginalen.** Bezeichne die Wurzel mit \(0\). Für \(i,j\ne c\):
\[
\sum_\alpha F^{c\alpha}_{ij,f}=F^0_{ij,f},\qquad
\sum_\alpha L^{c\alpha}_{j,p}=L^0_{j,p}.
\]
In beiden Fällen ist \(c\) fest auf dem gezählten Objekt. Für Flächen mit **freiem** \(c\) gelten stattdessen (je \(c,j,f\), wo passend)
\[
\begin{aligned}
\sum_p\Gamma^{c\alpha}_{j,f,p}&=F^0_{\{c,j\},f},\\
\sum_{\alpha,p>0}\Gamma^{c\alpha}_{j,f,p}&=\sigma_c(f)F^0_{\{c,j\},f},&
\sum_{\alpha,p}p\Gamma^{c\alpha}_{j,f,p}&=m F^0_{\{c,j\},f},\\
\sum_f\Gamma^{c\alpha}_{j,f,p}&=L^{c\alpha}_{j,p}.
\end{aligned}
\]
Die \(q\) Teillinien der Fläche haben zusammen \(m\) Punkte, genau \(\sigma_c\) sind besetzt; bei festem \(\alpha\) ist die Teillinie genau eine \(j\)-Gerade des Kindes.

Zusätzlich:
\[
\sum_{c,\alpha}A^{c\alpha}_\delta=(k-\delta)A^0_\delta,\qquad
\sum_{u,d,v} Z^{c\alpha}_{u d v l}=L^0_{c,l}
\]
(nicht vorhandene Abstände zählen null). Ein Paar bleibt in genau seinen Übereinstimmungsspalten zusammen. Jedes Restwort bestimmt genau eine \(c\)-Gerade.

Je festem \(c\) fordere ferner, dass die Summe der \(q\) Kindhistogramme unter der Abbildung
\[
(u,d,v,l)\longmapsto (u,\ d+{\bf1}_{l>0},\ v+l-u)
\]
**komponentenweise das Wurzelhistogramm ergibt** (außerhalb seines Indexbereichs null). Am ganzen Wort \((\alpha,w)\) kommt die \(c\)-Richtung hinzu, falls besetzt; unter den Kugelzeugen auf dieser Geraden ist nur das Wort selbst bereits im Kind mitgezählt.

**6. Außenbudget.** Setze
\[
C_{c\alpha}=\sum_{j\ne c,f,p>0}(m-p)\Gamma^{c\alpha}_{j,f,p}.
\]
Füge ein:
\[
\boxed{\quad \sum_{Z^{c\alpha}}(l-u)d=C_{c\alpha}.\quad}
\]
Links hat ein Restwort \(l-u\) äußere Zeilen und \(d\) mögliche Zeugenrichtungen. Rechts zählt man dieselben Inzidenzen nach Richtung und Fläche.

Für jedes \(j_0\ne c\) außerdem
\[
 S-M_{c\alpha}-H_{c\alpha}
 \ \le\ C_{c\alpha}+\sum_f(m-1)\Gamma^{c\alpha}_{j_0,f,0}
 \ \le\ n(S-q^t).
\]
Beweis: Äußere Nichtlochzeilen wähle man je einmal bei einer Zeugenrichtung. Bei Lochwörtern bleibt das erste Vorkommen frei; die weiteren sind auf \(T_{j_0}\) Wiederholungen **in Klassen ohne Zentrum**. Je solcher Klasse gibt es höchstens \(m-1\) derartige Belastungen. Für die zweite Ungleichung kostet jede benutzte Klasse höchstens \(m-1\) je Richtung. Das enthält das ursprüngliche B2-Budget und behält die Trennung nach Zentrum.

## Optionale Nebenbedingungen

Keine unbewiesenen Nebenbedingungen vorgeschlagen. Insbesondere würde ich **keine Unabhängigkeit** zwischen der Belegung einer senkrechten Geraden und dem Lochstatus im Kind annehmen.

## Ablauf und Zertifikat

Teste für ganzes \(x\ge0\) die Zulässigkeit, Zielfunktion null. Ergebnis ist \(q^t+\min\{x:\text{zulässig}\}\). Der Träger jedes CA liefert einen zulässigen Punkt bei seiner Zeilenzahl. Damit ist die verlangte Richtung für **alle** Vergleichszellen gesichert, ohne deren Werte als Solverbedingungen zu verwenden. Das Programm ist in \(x\) monoton: Nur die Obergrenze für \(S\) und der Wurzel-Konzentrationsschnitt in Familie 3 werden gelockert.

Das volle IP nutzt Integrität auch bei seltenen Symbolen und kleinen Anzahlen schwerer Flächen. Ein LP durch Relaxieren ist sicher, verliert aber unter anderem die Restklassenwirkung. Für das LP empfehle ich daher zusätzlich als **bewiesenen konstanten Vorfilter** B2 (1) beim getesteten \(x\) selbst. Er gilt durch die mitgelieferte Beweiskette; im IP folgt er schon aus Familien 4 und 6 für ein seltenstes Symbol und der B2-Monotonie. Bei \((4,6,4)\) ist für \(x=21\) die linke Seite \(84+25\cdot5-10\cdot2=189<192\); also liefern IP und vorgefiltertes LP mindestens \(278\). Binär bei \(t=2\) scheitert \(x=0\) an \(0<2\); zusammen mit dem vorgegebenen CA der Größe fünf ist hier das Ergebnis genau fünf.

Spaltenpermutationen und unabhängige Symbolpermutationen je Spalte permutieren die Objekte und Nebenbedingungen (beim Vertauschen der freien Spalten auch \(a,b\) tauschen). Im **LP** darf man über diese Gruppe mitteln: Konvexität erhält Zulässigkeit, die Projektion auf \(x\) ändert sich nicht. Im **IP** darf man umbenennen, aber nicht gleiche Häufigkeiten je Orbit erzwingen. Auch im LP darf man nicht erst Überschüsse mitteln und *danach* deren Rest modulo \(s\) bilden.

Für Unzulässigkeit eines LP schreibe alle Zeilen, einschließlich Variablenschranken, als \(Dz\le b,\ Tz=g\) (hier \(z\) der gesamte Variablenvektor). Auszugeben sind Modellversion, Parameter, Zeilen-IDs mit allen Indizes und rationale Gewichte \(\lambda\ge0,\mu\) mit
\[
\lambda D+\mu T=0,\qquad \lambda b+\mu g<0.
\]
Nach Nennerbeseitigung genügt eine ganzzahlige Addition zum Nachprüfen. Bei Orbitkompression die Summen-/Mittelungskonvention mit ausgeben. Für reines IP-Scheitern genügt **kein** LP-Dualvektor: etwa einen vollständigen ganzzahligen Verzweigungsbaum mit diesen Zertifikaten an den Blättern ausgeben; zusätzliche Rundungsschnitte benötigen eigene Herleitungen. Monotonie erlaubt ein Unzulässigkeitszertifikat am letzten ausgeschlossenen \(x\); für den behaupteten *Programmwert* zusätzlich einen zulässigen Punkt am nächsten \(x\).

## Antwort zu Punkt 5

**Ja, für die Schnittkugelbelastungen ist \((\sigma-1)m\) exakt die Zahl der Kandidateninzidenzen**, nicht notwendig die Zahl verschiedener belasteter Indizes. Denn \(\sum_{\alpha:m_\alpha>0}(m-m_\alpha)=(\sigma-1)m\). Für festes \(c\) folgt die gültige Budgetzeile
\[
(q-1)S\ \le\
\sum_{j\ne c}\sum_{F:\{c,j\}}(\sigma_c-1)m
+\sum_{\alpha}\sum_{Z^{c\alpha}:d=0} l .
\]
Der letzte Term zählt Lochwort-**Vorkommen**. Genau wird die Formel zur Gleichung, wenn man rechts noch \(\sum_\alpha\sum_{Z^{c\alpha}:d>0}(l-u)(d-1)\) abzieht: das sind die Mehrfachzeugen. Dies folgt direkt aus Familie 6 und \(\sum_{Z^{c\alpha}}(l-u)=S-M_{c\alpha}\). Dieselbe Inzidenzformel gilt am ursprünglichen Multiset mit \(N\) statt \(S\), wenn \(l\) die gesamte Indexbelegung und \(u\) die Indexmultiplizität bei \((\alpha,w)\) bezeichnet.

Eine Feinheit: **Auf dem Träger** darf man in der summierten *Ungleichung* sogar \(\sum_\alpha H_{c\alpha}\) statt der Lochvorkommen verwenden. Beweis restwortweise: Bei \(l\ge1\) sind höchstens \(q-l\) Zentren Löcher; die Mehrkosten über ein Vorkommen je Loch betragen höchstens \((q-l)(l-1)\). An den \(l\) vertretenen Zentren hat man dagegen \(u=1,d=n\), also allein dort Mehrfachzeugenabzug \(l(l-1)(n-1)\), der die Mehrkosten deckt. Bei \(l=0\) gibt es keine Kosten. Das gemeinsame Profil implementiert die genauere Rechnung ohne diese Abschätzung.

**Für rohe Indexmultiplizitäten** wäre der ersatzlose Wechsel zu ungewichteten Löchern im Allgemeinen falsch. Beispiel: das binäre Stärke-2-Array aus \(0000\) und den vier Wörtern vom Gewicht drei (jedes Spaltenpaar sieht alle vier Muster). Dupliziert man \(0000\) beliebig oft, hat jede seiner Zweiflächen weiterhin \(\sigma=1\). Das summierte Kugelbudget und alle Löcherzahlen bleiben konstant, die äußere Indexzahl wächst. Familie 6 gibt alternativ die Reparatur über eine feste Projektion \(j_0\).

## Erwartung

Ich würde zuerst LP-Zertifikate mit und ohne die Wurzel-Kind-Wortmarginale vergleichen, danach Integrität der Flächenzahlen zuschalten. Ein Gewinn über 278 ist möglich, aber aus der Budgetersparnis allein nicht zu erwarten: Eine mit \(q\) Zeilen permutationsartig belegte Fläche hat zugleich \((\sigma-1)m=q(m-1)\) **und** großes Kreuzungsmoment \(ab\). Solche lokalen Profile bedienen beide Abschätzungen günstig. Die eigentliche Frage ist, ob sie in vielen Orientierungen und Schnitten zugleich mit den Paar- und Wortmomenten verträglich sind. Einen größeren Zahlenwert leite ich hier nicht her.
