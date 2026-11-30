# Behauptung B2: Symbolschnitt-Schranke für `CAN(t, t + 2, q)`

Diese Datei ist eine Beweiskette in Prosa mit nummerierten Gliedern (0 bis 14). Sie trägt keinen Status. Jedes
Glied nennt seine Voraussetzungen. Die Zahlen im Satz und in den Gliedern 12 bis 14 sind Inhalt der Behauptung,
keine geprüften Aussagen.

**Herkunft:** Entwurf eines Sprachmodells einer anderen Familie (GPT 6.2 Astra über OpenRouter, 30.11.2026),
Datei `versuche/openrouter/r6-astra-b2-entwurf.md` auf `main @ 12b6378`, SHA-256
`88542e66b078f574b7c8e363e89671efaa6fa8a70e7a56670cf702427077474d`. Übernommen am 30.11.2026 (Runde 7) ohne
Änderung am Inhalt. Fremdmodell als Autor: Abweichung von Protokoll 5.6, entschieden von Justus am 30.11.2026.

**Fassung 2** vom 30.11.2026 (Runde 8). Nur Form, kein neuer Inhalt: zwei Sätze nach den Hinweisen von Prüfer D
(`pruefvermerke/pd-b2.md`, Befund 2) eingefügt. Fassung 1: `main @ 50946de` (gleich `297e032`), SHA-256
`220a5a5e5d68050b2d8c7d5590b6c7433af6bdca500a7c5800d009a08e1f4e64`.

| Stelle | Fassung 1 | Fassung 2 | Anlass |
|---|---|---|---|
| Glied 3, Begründung, nach dem ersten Satz | \(x'\ge0\) (und \(e'\ge0\)) ohne Grund benutzt | neuer Satz: verkleinertes Array ist wieder ein CA; Glied 1 am verkleinerten Array gibt \(N'\ge q^t\), \(M'\ge q^{n-2}\) | Prüfer D, Befund 2, erster Teil |
| Glied 5, Begründung, vor „In einer festen Fläche …“ | stillschweigend: besetzte Geraden der beiden freien Richtungen durch Punkte von \(F\) liegen ganz in \(F\) | neuer Satz, der das ausspricht | Prüfer D, Befund 2, zweiter Teil |

**Abweichungen vom Entwurf** (nur Form):

| Stelle | Entwurf | hier | Anlass |
|---|---|---|---|
| Kopf | Zitatblock mit Angaben von OpenRouter (Modell, Batch, Tokens, Kosten, Datenregel), danach Trennlinie `---` (Zeilen 1–14) | ersetzt durch diesen Kopf (Titel, Herkunft, diese Tabellen) | Form wie B1 |
| übrige Zeilen | — | unverändert, Byte für Byte, bis auf die zwei Sätze der Fassung 2 (oben) | — |

Nachprüfbar mit: `diff <(tail -n +15 versuche/openrouter/r6-astra-b2-entwurf.md) <(sed -n '/^<!-- Beginn Entwurf -->$/,$p' behauptungen/b2-symbolschnitt-t-t2-q.md | tail -n +2)`. Die Ausgabe zeigt genau die zwei
geänderten Zeilen (Glied 3 und Glied 5), jeweils nur um den eingefügten Satz verlängert.

<!-- Beginn Entwurf -->$/,$p' behauptungen/b2-symbolschnitt-t-t2-q.md | tail -n +2)` (keine Ausgabe).

<!-- Beginn Entwurf -->

**Satz B2.** Seien \(t\ge q\ge2\) ganze Zahlen und \(k=t+2\). Für jedes \(CA(N;t,k,q)\), auch mit wiederholten Zeilen, gilt \(N=q^t+x\) mit einer ganzen Zahl \(x\ge0\). Setze
\[
n=k-1=t+1,\qquad s=q-1,\qquad J=\binom n2,\qquad
D=q^t s(n-q),\qquad y=\lfloor x/q\rfloor,\qquad r=y\bmod s.
\]
Dann gilt
\[
\boxed{\quad tx+(qJ-ns)y-Jr(s-r)\ \ge\ D/q.\quad} \tag{1}
\]
Die linke Seite ist auf den ganzen \(x\ge0\) streng steigend. Insbesondere liefert (1) die Schranken
\[
CAN(4,6,4)\ge278,\qquad CAN(5,7,5)\ge3295.
\]

**Übersicht der Glieder.** Glieder 0–1 definieren die Zählgrößen und den Überschuss einer Projektion. Glieder 2–3 beweisen die benötigte Monotonie und die Rückführung auf verschiedene Zeilen. Glieder 4–8 zählen besetzte Geraden und ihre Schnittpunkte in Koordinatenflächen; daraus folgt die Lochschranke (2). Glieder 9–11 verrechnen die Zeilen außerhalb eines Symbolschnitts mit Projektionsüberschüssen und beweisen (1). Glieder 12–14 werten (1) aus.

### Glied 0 — Definitionen und Geltungsbereich

**Voraussetzung.** Das Alphabet ist \(Q=\{0,\ldots,q-1\}\). Spalten sind nummeriert; bei der Projektion auf eine Spaltenmenge \(T\) werden ihre Stellen in aufsteigender Reihenfolge gelesen.

**Aussage (Definitionen).**

- Ein \(CA(P;v,h,q)\) ist eine Folge \(w_1,\ldots,w_P\in Q^h\), so dass für jede \(v\)-elementige Spaltenmenge \(T\) und jedes \(u\in Q^v\) ein Index \(i\) mit \(w_i|_T=u\) existiert. Zeilenzahlen zählen **Indizes**, auch wenn Wörter gleich sind. \(CAN(v,h,q)\) ist das kleinste solche \(P\); die Folge aller Wörter in \(Q^h\) zeigt die Existenz.
- Das **ganze Array** hat \(P=N,\ v=t,\ h=k=t+2\) und \(x=N-q^t\). In (1) wird kein anderer Wert von \(k\) vorausgesetzt oder eingesetzt.
- Für die **Flächenrechnung** betrachten wir ein \(CA(M;n-2,n,q)\) mit \(n-1\ge q\), zunächst unabhängig vom ganzen Array. Setze \(e=M-q^{n-2}\), \(s=q-1\), \(J=n(n-1)/2\). Im späteren Symbolschnitt ist \(n=t+1\).
- Der Hamming-Abstand \(\delta(u,w)\) ist die Anzahl verschiedener Stellen. Die Kugel um \(u\in Q^n\) ist \(B(u)=\{w\in Q^n:\delta(u,w)\le1\}\). Sei \(U\subseteq Q^n\) die **Menge** der vorkommenden Zeilenwörter. Die Löcherzahl ist
  \[
  H=\left|Q^n\setminus\bigcup_{u\in U}B(u)\right|.
  \]
- Eine **Achsengerade** \(g\) ist durch eine freie Stelle und feste Werte an allen übrigen Stellen bestimmt. Ihre Belegung \(c_g\) ist die Anzahl der Zeilenindizes mit Wort in \(g\); sie ist **besetzt**, wenn \(c_g>0\). Setze
  \[
  L=\sum_{g:\,c_g>0}(c_g-1),\qquad
  d(w)=|\{g:w\in g,\ c_g>0\}|.
  \]
- Eine **Fläche** \(F\) ist durch zwei freie Stellen \(p<h'\) und feste Werte an allen anderen Stellen bestimmt; das freie Stellenpaar heißt Orientierung. Sei \(m=m_F\) die Anzahl der Zeilenindizes in \(F\), \(a=a_F\) die Anzahl der unter diesen Zeilen benutzten Werte an \(p\), \(b=b_F\) die entsprechende Anzahl an \(h'\), und \(z=z_F=m_F-1\).

**Begründung.** Die Größen sind durch Aufzählung von Indizes, Wörtern und Spaltenmengen bestimmt. Insbesondere ist \(m\) auch bei Wiederholungen eindeutig definiert; daraus folgt noch nicht, dass \(m\) verschiedene Punkte der Fläche besetzt sind.

### Glied 1 — Überschuss einer Projektion

**Voraussetzung.** \(CA(P;v,h,q)\), feste \(v\)-Menge \(T\), beliebige feste Reihenfolge der Zeilen. Sei \(m_{T,u}=|\{i:w_i|_T=u\}|\).

**Aussage.**
\[
m_{T,u}\ge1,\qquad \sum_{u\in Q^v}(m_{T,u}-1)=P-q^v\ge0.
\]
Genau \(P-q^v\) Zeilenindizes sind in dieser Reihenfolge **nicht das erste Vorkommen** ihres \(T\)-Tupels.

**Begründung.** Alle \(q^v\) Tupel kommen vor, und jeder Index gehört zu genau einem Tupel. Je Tupel ist genau ein Index der erste. Insbesondere sind \(x\) und \(e\) aus Glied 0 nichtnegativ.

### Glied 2 — Monotonie, einschließlich des Restklassenwechsels

**Voraussetzung.** \(n-1\ge q\ge2\). Für ganze \(u\ge0\) setze
\[
\rho(u)=u\bmod s,\quad P(u)=\rho(u)(s-\rho(u)),\quad
G(u)=(qJ-ns)u-JP(u).
\]

**Aussage.**
\[
G(u+1)-G(u)\ \ge\ 2J-ns=n(n-q)\ge n.
\]
Für \(n=t+1\) ist damit die linke Seite \(A(x)=tx+G(\lfloor x/q\rfloor)\) von (1) streng steigend in ganzzahligem \(x\ge0\).

**Begründung.** Mit \(v=\rho(u)\) gilt
\[
P(u+1)-P(u)=(v+1)(s-v-1)-v(s-v)=s-2v-1\le s-1.
\]
Bei \(v=s-1\) ist das erste Produkt null, genau wie der Wert bei Rest null; dies schließt \(s=1\) ein. Also ist die Differenz von \(G\) mindestens \(qJ-ns-J(s-1)=2J-ns\). Wegen \(n-1\ge q\) ist \(n-q\ge1\). Bei \(x\mapsto x+1\) wächst \(tx\) um \(t>0\), während \(\lfloor x/q\rfloor\) gleich bleibt oder um eins wächst. Folglich ist \(A(x+1)-A(x)\ge t\).

### Glied 3 — Rückführung auf verschiedene Zeilen

**Voraussetzung.** Ein Array wie in Glied 0, möglicherweise mit gleichen Zeilen. Streiche von jedem Zeilenwort alle Vorkommen außer dem ersten. Gestrichene Anzahlen seien im ganzen Array \(N-N'\), im Fall der Flächenrechnung \(M-M'\).

**Aussage.** Das verkleinerte Array hat dieselbe Stärke. Für (1) und für die folgende Zielungleichung
\[
\boxed{\quad H\le q^n-(1+ns)M+J[qe-P(e)]\quad} \tag{2}
\]
genügt jeweils der Beweis für verschiedene Zeilen.

**Begründung.** Jedes zuvor bezeugte Projektionstupel hat nach der Streichung noch einen Zeugen mit demselben Zeilenwort. Das verkleinerte Array ist also wieder ein Covering Array derselben Stärke; nach Glied 1, angewandt auf das verkleinerte Array, ist \(N'\ge q^t\) und im Fall der Flächenrechnung \(M'\ge q^{n-2}\), also \(x'\ge0\) und \(e'\ge0\). Im ganzen Array ist \(0\le x'=N'-q^t\le x\); nach Glied 2 folgt aus \(A(x')\ge D/q\) auch \(A(x)\ge D/q\).

Im Array der Flächenrechnung bleiben \(U\) und \(H\) unverändert. Mit \(M=q^{n-2}+e\) lautet die rechte Seite von (2)
\[
q^n-(1+ns)q^{n-2}+G(e)-e.
\]
Sie wächst bei einem Schritt in \(e\) nach Glied 2 um mindestens \(n-1>0\). Daher impliziert (2) bei \(e'=M'-q^{n-2}\) auch (2) bei \(e\). **Diese Rückführung überträgt die Endungleichungen, nicht den Flächenzwischenschritt.**

### Glied 4 — Geradeninzidenzen und das Vorzeichen von \(L\)

**Voraussetzung.** Array der Flächenrechnung mit verschiedenen Zeilen, also \(|U|=M\). Sei \(\ell\) die Anzahl besetzter Geraden.

**Aussage.**
\[
\ell=nM-L,\qquad
\sum_{w\notin U}d(w)=q(nM-L)-nM,
\]
\[
H\ \le\ q^n-(1+ns)M+\mathbf{qL}+\sum_{w\notin U}\binom{d(w)}2. \tag{3}
\]

**Begründung.** Jede Zeile liegt auf genau einer Geraden je Richtung. Also ist \(\sum_{g:c_g>0}c_g=nM\), woraus die Formel für \(\ell\) folgt. Jede besetzte Gerade hat \(q\) Punkte, also \(\sum_{w\in Q^n}d(w)=q\ell\). An jedem \(w\in U\) ist \(d(w)=n\). Hier wird Verschiedenheit gebraucht: Der abzuziehende Beitrag ist \(n|U|=nM\).

Ein Wort liegt genau dann in einer Kugel, wenn es auf einer besetzten Geraden liegt: Auf dieser Geraden unterscheidet es sich von einer dortigen Zeile an höchstens der freien Stelle, und umgekehrt liegt jedes Kugelwort auf einer solchen Geraden. Für ganzes \(d\ge0\) gilt \({\bf1}_{d>0}\ge d-\binom d2\): bei \(d=0\) sind beide Seiten null, bei \(d\ge1\) ist \(\binom d2\ge d-1\). Somit
\[
\begin{aligned}
H
 &=q^n-M-\sum_{w\notin U}{\bf1}_{d(w)>0}\\
 &\le q^n-M-\big[q(nM-L)-nM\big]+\sum_{w\notin U}\binom{d(w)}2.
\end{aligned}
\]
Dies ist (3), da \(q-1=s\). Insbesondere geht \(L\) mit **positivem** Koeffizienten \(q\) ein.

### Glied 5 — Was \(ab-m\) zählt

**Voraussetzung.** Wie Glied 4. Die Summen über \(F\) laufen über alle Orientierungen und alle festen Werte der übrigen \(n-2\) Stellen.

**Aussage.**
\[
m_F\ge1,\qquad
\sum_{w\notin U}\binom{d(w)}2=\sum_F(a_F b_F-m_F).
\]

**Begründung.** Die Belegung \(m_F\ge1\) folgt aus Stärke \(n-2\) auf den festen Stellen. Die linke Summe zählt Objekte \((w,\{g_1,g_2\})\), wobei \(w\notin U\) und \(g_1,g_2\) verschiedene besetzte Geraden durch \(w\) sind. Ihre Richtungen sind verschieden, da durch \(w\) nur eine Gerade je Richtung geht. Die Richtungen und die übrigen Werte von \(w\) bestimmen genau eine Fläche.

Eine Gerade in Richtung \(p\) oder \(h'\) durch einen Punkt von \(F\) liegt ganz in \(F\), denn längs der Geraden ändert sich nur eine der beiden freien Stellen; ihre Belegung stammt also nur aus Zeilen in \(F\). In einer festen Fläche verläuft für jeden der \(a\) benutzten \(p\)-Werte eine besetzte Gerade in Richtung \(h'\), und für jeden der \(b\) benutzten \(h'\)-Werte eine in Richtung \(p\). Ihre Kreuzungen sind genau die \(ab\) Kombinationen dieser Werte. Jede Kreuzung bestimmt **ein** Geradenpaar dieser Orientierung, unabhängig von den Belegungen beider Geraden. Unter den Kreuzungen sind alle Zeilenpunkte der Fläche. Es sind genau \(m\) solche Punkte, **weil die Zeilen verschieden sind**. Nach Abzug bleiben \(ab-m\) Objekte; es werden keine Zeilenpaare gezählt.

### Glied 6 — Verrechnung von \(qL\) mit den Flächen

**Voraussetzung.** Glieder 4–5, \(n-1\ge q\).

**Aussage.**
\[
\sum_F(2m_F-a_F-b_F)=(n-1)L\ge qL,
\]
\[
H\le q^n-(1+ns)M+
       \sum_F\big[(a_F-1)(b_F-1)+m_F-1\big]. \tag{4}
\]

**Begründung.** In einer Fläche summieren sich die Belegungen der \(a\) besetzten Geraden in Richtung \(h'\) zu \(m\); ihr Beitrag an „Belegung minus eins“ ist \(m-a\). Für die andere Richtung ist er \(m-b\). Jede besetzte Gerade wird in genau \(n-1\) Flächen so berücksichtigt: Man wählt zur Geradenrichtung eine weitere freie Stelle, alle übrigen Werte stehen durch die Gerade fest. Das ergibt die Gleichheit. **Hier** erlaubt \(n-1\ge q\) wegen \(L\ge0\), in der oberen Schranke (3) den positiven Term \(qL\) durch die größere Flächensumme zu ersetzen. Zusammen mit Glied 5 ergibt das je Fläche
\[
(2m-a-b)+(ab-m)=ab-a-b+m=(a-1)(b-1)+m-1,
\]
also (4).

Die Beschränkung von (4) auf verschiedene Zeilen ist wesentlich. Für \(000,000,111\) bei \(n=3,q=2\) ist \(H=0\). Je Orientierung gibt es zwei Flächen mit \(a=b=1\) und Belegungen \(2,1\); die Flächensumme in (4) ist somit \(3\). Die rechte Seite ist \(8-4\cdot3+3=-1\). Genau die Gleichsetzungen von Zeilenindizes mit verschiedenen Punkten in Gliedern 4 und 5 sind hier nicht zulässig.

### Glied 7 — Quadratsumme bei fester Orientierung

**Voraussetzung.** Eine feste Orientierung in Glied 6; \(z_F=m_F-1\).

**Aussage.**
\[
\sum_{F\text{ dieser Orientierung}}z_F=e,\qquad
(a_F-1)(b_F-1)\le\min(z_F,s)^2,\qquad
\sum_{F\text{ dieser Orientierung}}\min(z_F,s)^2\le se-P(e).
\]

**Begründung.** Die \(q^{n-2}\) Flächen der Orientierung zerlegen den Raum. Ihre Belegungen summieren sich zu \(M\), und jede ist positiv. Dies gibt die erste Gleichheit. Aus \(1\le a,b\le\min(m,q)\) folgt die zweite Aussage.

Für die dritte zerlege jedes \(z_F\) in volle Teile der Größe \(s\) und einen etwaigen positiven Rest. Die Summe der Teile ist insgesamt \(e\). Ihre Quadratsumme ist mindestens \(\sum_F\min(z_F,s)^2\): Für \(z_F<s\) geht nichts verloren, für \(z_F\ge s\) liefert schon der erste volle Teil \(s^2\). Gibt es zwei nichtvolle positive Teile \(u\le v<s\), ersetze sie durch \(u-1,v+1\) und streiche einen etwaigen Nullteil. Die Quadratsumme steigt um \(2(v-u)+2>0\); sie ist durch \(se\) beschränkt, da jeder Teil \(h\le s\) die Ungleichung \(h^2\le sh\) erfüllt. Daher endet das Verfahren mit höchstens einem nichtvollen Teil. Bei Rest \(r_e=e\bmod s\) ist die Endsumme
\[
\lfloor e/s\rfloor s^2+r_e^2=s(e-r_e)+r_e^2=se-P(e).
\]
Das gilt auch für \(e=0\) und für \(s=1\).

### Glied 8 — Lochschranke (2)

**Voraussetzung.** \(CA(M;n-2,n,q)\), \(n-1\ge q\).

**Aussage.**
\[
H\le q^n-(1+ns)M+J[qe-P(e)]. \tag{2}
\]

**Begründung.** Bei verschiedenen Zeilen ist in (4) die Summe je Orientierung nach Glied 7 höchstens \(se-P(e)+e=qe-P(e)\). Es gibt \(J\) Orientierungen. Für beliebige Zeilen gilt der Schluss nach Glied 3.

### Glied 9 — Wahl von Spalte und Symbol

**Voraussetzung.** Ganzes \(CA(N;t,k,q)\), \(k=t+2,\ t\ge q\). Wähle **eine beliebige** Spalte \(c\) (für eine feste Rechenvorschrift etwa \(c=1\)). Wähle in \(c\) ein Symbol \(\alpha\) kleinster Häufigkeit, bei Gleichstand etwa das kleinste Symbol. Der **Symbolschnitt** besteht aus allen Zeilen mit Eintrag \(\alpha\) in \(c\), unter Streichung von \(c\). Sei \(M\) ihre Anzahl und \(R=\{1,\ldots,k\}\setminus\{c\}\) die Restspaltenmenge.

**Aussage.** Der Schnitt ist ein \(CA(M;n-2,n,q)\) mit \(n=|R|=t+1\) und
\[
M=q^{t-1}+e,\qquad 0\le e\le y=\lfloor x/q\rfloor.
\]

**Begründung.** Jedes Tupel auf \(t-1=n-2\) Restspalten, ergänzt um \(\alpha\) in \(c\), wird auf diesen \(t\) Spalten im ganzen Array bezeugt. Der Zeuge gehört zum Schnitt, also gilt auch \(M\ge q^{t-1}\). Die \(q\) Symbolhäufigkeiten in \(c\) summieren sich zu \(N\); ihr Minimum ist höchstens \(\lfloor N/q\rfloor=q^{t-1}+\lfloor x/q\rfloor\). Nur für diese obere Schranke an \(e\) wird ein seltenstes Symbol benötigt.

### Glied 10 — Verrechnung außerhalb des Schnitts

**Voraussetzung.** Schnitt aus Glied 9, mit Löcherzahl \(H\) in \(Q^R\). Ordne die **ganzen** Zeilen so, dass die Schnittzeilen zuerst kommen; innerhalb beider Gruppen behalte die ursprüngliche Reihenfolge. Für \(j\in R\) benutze genau die Projektion
\[
T_j=R\setminus\{j\}=\{1,\ldots,k\}\setminus\{c,j\},\qquad |T_j|=t.
\]

**Aussage.**
\[
N-M-H\le nx. \tag{S}
\]

**Begründung.** Verarbeite jeden der \(N-M\) Indizes außerhalb des Schnitts genau einmal. Sei \(w\) sein Restwort auf \(R\).

1. **\(w\) liegt in einer Schnittkugel.** Wähle das kleinste \(j\in R\), für das \(w|_{T_j}\) mit dem \(T_j\)-Tupel einer Schnittzeile übereinstimmt. Ein solches \(j\) existiert: Bei Abstand eins streiche die abweichende Stelle, bei Abstand null ist jedes \(j\) zulässig. Belaste die Projektion \(T_j\) mit dem **aktuellen Index**. Dieser ist dort kein erstes Vorkommen, weil die bezeugende Schnittzeile früher steht.
2. **\(w\) ist ein Loch.** Beim ersten Vorkommen dieses Restworts lasse den Index unbelastet. Bei jedem weiteren Vorkommen belaste \(T_{\min R}\) mit dem aktuellen Index. Ein früherer Index hat dasselbe gesamte Restwort und damit dasselbe Tupel auf \(T_{\min R}\).

Es bleiben höchstens \(H\) Indizes unbelastet: höchstens einer je Lochwort, nicht einer je Vorkommen. Bei festem \(j\) sind alle Belastungen verschiedene aktuelle Indizes, die kein erstes Vorkommen auf \(T_j\) sind. Nach Glied 1 gibt es in dieser Projektion des **ganzen** Arrays genau \(N-q^t=x\) solche Indizes. Daher ist die Anzahl der Belastungen mindestens \(N-M-H\) und höchstens \(\sum_{j\in R}x=nx\). Dies gilt auch bei wiederholten Zeilen und benötigt keine Seltenheit von \(\alpha\).

### Glied 11 — Einsetzen und Übergang von \(e\) zu \(y\)

**Voraussetzung.** Glieder 8–10; im Schnitt ist \(n-1=t\ge q\).

**Aussage.**
\[
tx+G(e)\ge D/q,\qquad tx+G(y)\ge D/q. 
\]

**Begründung.** Ersetzt man \(H\) in der **linken** Seite von (S) durch die obere Schranke (2), verkleinert sich diese Seite. Also
\[
N+nsM-q^n-J[qe-P(e)]\le nx.
\]
Setze \(N=q^t+x,\ M=q^{t-1}+e\) ein und bringe die variablen Terme nach rechts:
\[
q^t+nsq^{t-1}-q^n\le(n-1)x+(qJ-ns)e-JP(e).
\]
Links steht wegen \(n=t+1\)
\[
q^{t-1}(q+ns-q^2)=q^{t-1}s(n-q)=D/q.
\]
Rechts steht \(tx+G(e)\). Dies ist die Ungleichung für den **tatsächlichen** Schnittüberschuss. Aus \(e\le y\) und Glied 2 folgt \(G(e)\le G(y)\); Gleichheit \(e=y\) wird nicht vorausgesetzt. Mit \(P(y)=r(s-r)\) ergibt sich genau (1).

### Glied 12 — Zelle \((4,6,4)\)

**Voraussetzung.** \(t=4,\ k=6,\ q=4\).

**Aussage.** Das kleinste \(x\ge0\), das (1) erfüllt, ist \(22\); somit \(CAN(4,6,4)\ge278\).

**Begründung.** \(n=5,\ s=3,\ J=10,\ ns=15,\ qJ=40,\ qJ-ns=25\). Es gilt \(q^t=256,\ n-q=1,\ D=256\cdot3\cdot1=768,\ D/q=192\).
\[
\begin{array}{c|c|c|r|r|r|r}
x&y&r&tx&25y&10r(3-r)&A(x)\\\hline
21&5&2&84&125&20&189\\
22&5&2&88&125&20&193
\end{array}
\]
Wegen \(189<192\le193\) und Glied 2 ist \(x\ge22\), also \(N\ge256+22=278\).

### Glied 13 — Zelle \((5,7,5)\)

**Voraussetzung.** \(t=5,\ k=7,\ q=5\).

**Aussage.** Das kleinste \(x\ge0\), das (1) erfüllt, ist \(170\); somit \(CAN(5,7,5)\ge3295\).

**Begründung.** \(n=6,\ s=4,\ J=15,\ ns=24,\ qJ=75,\ qJ-ns=51\). Es gilt \(q^t=3125,\ n-q=1,\ D=3125\cdot4\cdot1=12500,\ D/q=2500\).
\[
\begin{array}{c|c|c|r|r|r|r}
x&y&r&tx&51y&15r(4-r)&A(x)\\\hline
169&33&1&845&1683&45&2483\\
170&34&2&850&1734&60&2524
\end{array}
\]
Wegen \(2483<2500\le2524\) und Glied 2 ist \(x\ge170\), also \(N\ge3125+170=3295\).

### Glied 14 — Vergleichszellen

**Voraussetzung.** Die fünf angegebenen Zellen; \(x_0\) bezeichnet den ersten ganzzahligen Treffer von (1).

**Aussage und Rechnung.**

| \((t,k,q)\) | \(J\) | \(qJ-ns\) | \(D/q\) | \(A(x_0-1),\,A(x_0)\) | \(x_0\) | \(q^t+x_0\) aus B2 | wahrer Wert (vorgegeben) |
|---|---:|---:|---:|---:|---:|---:|---:|
| \((2,4,2)\) | 3 | 3 | 2 | \(0,\ 2\) | 1 | 5 | 5 |
| \((3,5,2)\) | 6 | 8 | 8 | \(3,\ 14\) | 2 | 10 | 10 |
| \((4,6,2)\) | 10 | 15 | 24 | \(23,\ 27\) | 3 | 19 | 21 |
| \((5,7,2)\) | 15 | 24 | 64 | \(39,\ 68\) | 4 | 36 | 42 |
| \((3,5,3)\) | 6 | 10 | 18 | \(16,\ 19\) | 5 | 32 | 33 |

**Begründung.** Binär ist \(s=1,\ r=0\), also \(A(x)=tx+(qJ-ns)\lfloor x/2\rfloor\). In der letzten Zeile gilt bei \(x=4,5\) jeweils \(y=1,\ r=1,\ s=2\), also \(A(x)=3x+10-6\). In jeder Zeile ist der erste Prüfwert kleiner als \(D/q\) und der zweite mindestens \(D/q\); Glied 2 schließt alle kleineren \(x\) aus. Die Vergleichswerte werden für keinen Beweisschritt benötigt.
