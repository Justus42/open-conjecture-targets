# Vermerk F zu B1: Gegenlesung durch ein Fremdmodell (GPT 6.2 Sol)

Abgelegt vom Begleit-Chat am 29.11.2026 auf ausdrückliche Bitte von Justus („Ablegen“). Der Begleit-Chat
gehört nicht zum Zielprojekt; diese Datei ist seine einzige Änderung am Repo.

Dies ist eine Fremdmodell-Gegenprüfung nach Protokoll 5.6. Sie ersetzt weder die Prüfung nach 5.1 (Lean)
noch den Prüfvermerk A. Einen Status setzt nur der Koordinator.

## Ergebnis

Das Fremdmodell beurteilt alle Glieder 0 bis 16 und 7a mit „gilt“, außer Glied 2 mit „Lücke“. Die Lücke
ist formal: Glied 2 lässt eine beliebige Menge `W` zu; bei unendlichem `W` ist die linke Seite nicht
definiert. In der Anwendung (Glied 3) ist `W = [q]^k` endlich. `CAN(4, 6, 4) >= 264` hält das Modell für
bewiesen. Zur Literatur antwortet es „unbekannt“.

## Anfrage

| Angabe | Wert |
|---|---|
| Weg | Gemini Bridge von Justus, Werkzeug `ask_openrouter` |
| Modell | `openai/gpt-6.2-sol`, Betreiber OpenAI (laut OpenRouter) |
| Denkstufe | `high` |
| Zeitpunkt | 29.11.2026, zwischen 21:06 und 21:12 MEZ (kein genauerer Zeitstempel vorhanden) |
| Eingabe | nur die Datei `ziele/can-464/behauptungen/b1-zaehlschranke-t-t2-q.md` vom Standardzweig, von der Bridge gelesen (11.361 Zeichen) |
| Stand der Datei | `main @ 915b5fe`; SHA-256 `989366fc78a20469e42b77d9978455a749b0139953e9d64af1a7c72bd1fc7d8e` (vom Begleit-Chat am selben Stand berechnet; die Datei ist seit Commit `8d1d41b` unverändert) |
| Tokens | Eingabe 5.323, Ausgabe 2.115 (davon Denken 834), gesamt 7.438 |
| Kosten | 0,03 US-$ (laut OpenRouter) |
| Datenregel | kein Training (`data_collection: deny`) |
| Ende | `finish_reason: stop` (vollständig) |
| Voraussetzung nach 5.6 | Bestätigung durch einen Prüfer lag vor (`pa-b1.md`, gemergt mit PR #20) |

Nicht mitgeschickt: Prüfvermerke, `STATUS.md`, `versuche/`, `rechnung/`. Die Anfrage nennt weder frühere
Prüfungen noch ein erwünschtes Ergebnis.

### Systemrolle (wörtlich)

> Du bist ein strenger, unabhängiger Gutachter für kombinatorische Beweise. Du suchst Fehler und
> bestätigst nichts aus Höflichkeit.

### Auftrag (wörtlich)

> Unten steht eine Beweiskette in Prosa mit nummerierten Gliedern. Prüfe sie als kritischer Gutachter. Du
> erfährst nicht, ob andere sie geprüft haben oder welches Ergebnis erwünscht ist.
>
> Aufgaben:
> 1. Beurteile jedes Glied 0 bis 16 und 7a einzeln mit genau einem der Urteile "gilt", "gilt nicht",
>    "Lücke", je mit einem Satz Begründung.
> 2. Rechne die Zahlen in den Gliedern 14 bis 16 selbst nach und nenne deine Zwischenwerte.
> 3. Suche aktiv nach einem Fehler. Achte besonders auf: Glied 2 bei Familien mit gleichen Mitgliedern;
>    Glied 4 (Schnittgrößen der Kugeln); Glied 6 in den Fällen d = 0 und d = 1; Glied 10 (ist x(x+1)/2
>    wirklich das Maximum?); ob doppelte Zeilen irgendwo stillschweigend ausgeschlossen werden; ob irgendwo
>    eine Voraussetzung benutzt wird, die nicht genannt ist.
> 4. Prüfe die Ungleichung (S) an mindestens einem konkreten kleinen Covering Array, das du selbst angibst,
>    mit allen Zwischengrößen (P, A, x).
> 5. Sag getrennt: (a) Ist CAN(4, 6, 4) >= 264 damit bewiesen, wenn CAN(t, k, q) das kleinste N mit einem
>    CA(N; t, k, q) ist? (b) Kennst du dieses Argument oder diese Schranke aus der Literatur? Nur mit
>    genauer Quelle; wenn du nicht sicher bist, schreibe "unbekannt" und erfinde nichts.
>
> Antworte auf Deutsch, Gesamturteil zuerst, höchstens etwa 700 Wörter.

## Antwort des Fremdmodells (wörtlich)

**Gesamturteil:** Die Zählschranke (S) und ihre Folgerungen sind bewiesen. Glied 2 ist zu allgemein formuliert: Eine endliche Familie kann unendliche Mengen enthalten, doch in der konkreten Anwendung sind alle Mengen endlich.

### Einzelprüfung

- **0 — gilt.** Die Definitionen sind konsistent und zählen ausdrücklich Zeilenindizes statt verschiedener Wörter.
- **1 — gilt.** Zum Zentrum kommen für jede der \(k\) Stellen genau \(q-1\) Wörter mit einer Abweichung hinzu.
- **2 — Lücke.** Gleiche Mitglieder sind wegen der indexweisen Zählung unproblematisch, aber etwa bei \(A_1=A_2=W=\mathbb N\) ist die Differenz links als \(\infty-\infty\) undefiniert.
- **3 — gilt.** Hier ist \(W=[q]^k\) endlich, sodass die Bonferroni-Rechnung \(bN-P\le q^k\) ergibt.
- **4 — gilt.** Bei \(d=0\) sind die Kugeln gleich, bei \(d=1\) ist nur die abweichende Stelle frei, bei \(d=2\) gibt es genau die zwei gemischten Wörter, und ab \(d=3\) verbietet die Dreiecksungleichung jeden Schnitt.
- **5 — gilt.** Eine passende Spaltenmenge muss vollständig in den \(k-d\) Übereinstimmungsstellen liegen.
- **6 — gilt.** Insbesondere bei \(d=0\) und \(d=1\) sind die Quotienten \(a_{ij}/I_{ij}\) genau \(C/b\) und \((t+1)/q\); bei \(d=2\) ist der Quotient \(1/2\), sonst sind beide Zählwerte null.
- **7 — gilt.** Für ganzzahlige Parameter ist \((t+2)(t+2-q)\ge1\) äquivalent zu \(q\le t+1\), was zugleich die andere Bedingung \(q\le2t+2\) erfüllt.
- **7a — gilt.** Aus \(t\ge q\) folgen \((t+1)/q>1\) und \((t+2)(t+2-q)\ge8>1\).
- **8 — gilt.** Summieren liefert \(A\ge cP\), und wegen \(c>0\) bleibt die Richtung der zweiten Ungleichung erhalten.
- **9 — gilt.** Beide Seiten zählen dieselben Kombinationen aus Indexpaar und Spaltenmenge.
- **10 — gilt.** Wegen \(f(a+b)-f(a)-f(b)=ab\ge0\) ist die Konzentration des ganzen Überschusses auf ein Tupel maximal und durch Kopien einer Zeile sogar für alle Projektionen zugleich erreichbar.
- **11 — gilt.** Die Summe der \(C\) projektionsweisen Schranken ergibt die behauptete Obergrenze.
- **12 — gilt.** Die Schranken aus 8 und 11 ergeben (S), und 10 liefert \(N\ge q^t\).
- **13 — gilt.** Bei \(c=1/2\) ergibt Verdoppeln und Einsetzen von \(N=q^t+x\) genau (F).
- **14 — gilt.** Die Umformung ergibt \(g(x)\ge0\), während die Konvexität \(g\) zwischen den beiden negativen Endwerten negativ hält.
- **15 — gilt.** Der nachgerechnete Wert \(g(7)=-61\) erzwingt \(N\ge264\).
- **16 — gilt.** Der nachgerechnete Wert \(g(24)=-596\) erzwingt \(N\ge3150\).

### Nachrechnung 14–16

- **14:** \(b-q^2=1+(t+2)(q-1)-q^2=(q-1)(t+1-q)\); daher \(D=q^t(b-q^2)\) und nach Umstellen \(g(x)=Cx^2+(C-b)x-D\), mit \(g(0)=-D\).
- **15:** \(b=19,\ C=15,\ q^t=256,\ q^k=4096\); \(D=4864-4096=768\). \(g(7)=840-133-768=-61\), \(g(8)=1080-152-768=160\); \(256+8=264\).
- **16:** \(b=29,\ C=21,\ q^t=3125,\ q^k=78125\); \(D=90625-78125=12500\). \(g(24)=12600-696-12500=-596\), \(g(25)=13650-725-12500=425\); \(3125+25=3150\).

### Konkreter Test von (S)

Die Zeilen \(000,111,000,001\) bilden ein \(CA(4;1,3,2)\), da jede Spalte beide Symbole enthält. Hier sind \(b=4,\ C=3,\ c=1/2,\ x=4-2=2\). In der Paarreihenfolge \(12,13,14,23,24,34\) ergibt sich
\[
P=0+4+2+0+2+2=10,\qquad A=0+3+2+0+1+2=8.
\]
Damit gilt \(c(bN-q^k)=4\le cP=5\le A=8\le Cx(x+1)/2=9\). Die doppelte Zeile geht ausdrücklich als Paar \(13\) ein.

**(a)** Ja, \(\mathrm{CAN}(4,6,4)\ge264\) ist bewiesen.  
**(b)** unbekannt.

## Einordnung durch den Begleit-Chat

- **Zum Test von (S):** Von Hand nachgerechnet, die Zahlen stimmen. Abstände der Paare `12, 13, 14, 23,
  24, 34`: `3, 0, 1, 3, 2, 1`. Daraus nach Glied 4 `P = 0 + 4 + 2 + 0 + 2 + 2 = 10` und nach Glied 5
  `A = 0 + 3 + 2 + 0 + 1 + 2 = 8`; `b*N − q^k = 16 − 8 = 8`, obere Schranke `3 * 2 * 3 / 2 = 9`.
  Das ist eine Rechnung von Hand, keine Prüfung nach Protokoll 5.
- **Zur Lücke in Glied 2:** berechtigt, aber ohne Folgen für Satz und Folgerungen. Behebbar durch den
  Zusatz „`W` endlich“. In der Startnachricht für Stufe 3 ist das als Punkt 3 b vorgesehen (B1 Fassung 2).
- **Zur Tiefe:** Das Modell hat 834 Denk-Tokens gebraucht. Es ist eine echte, aber keine tiefe Prüfung.
- **Zur Unabhängigkeit:** Das Modell stammt aus einer anderen Modellfamilie als Autor, Prüfer A und
  Begleit-Chat. Den Auftrag hat der Begleit-Chat geschrieben, der die Kette vorher selbst gelesen hatte.
  Die Punkte unter Aufgabe 3 lenken die Suche auf bestimmte Glieder; das kann andere Stellen aus dem Blick
  nehmen.
- **Zur Literaturfrage:** „unbekannt“ ist kein Befund über die Literatur, nur die Auskunft eines Modells
  ohne Suche.

## Bericht

**Ergebnis:** Ein Modell einer anderen Familie findet in B1 keinen inhaltlichen Fehler und eine formale
Lücke in Glied 2 (`W` muss endlich sein). Die Zahlen in Glied 14 bis 16 hat es selbst nachgerechnet.

**Belege:** dieser Vermerk mit Auftrag und Antwort im Wortlaut; Stand der geprüften Datei `main @ 915b5fe`,
SHA-256 oben. Ein Lauf-Protokoll der Bridge liegt nicht im Repo; die Angaben zu Tokens und Kosten stammen
aus der Rückmeldung der Bridge.

**Abweichungen und eigene Fehler:**

1. Die Anfrage lief nach Ende von Runde 3 und vor Runde 4, also außerhalb einer Runde, und wurde vom
   Begleit-Chat gestellt statt vom Zielprojekt. Sie geht auf die Entscheidung von Justus vom 29.11.2026
   zurück („Gegenlesen der Kette … mit GPT 6.2 Sol … über die Bridge“).
2. Die Antwort wurde nicht über `save_to` der Bridge abgelegt, sondern vom Begleit-Chat aus der
   Rückmeldung abgeschrieben. Ein Abschreibfehler ist nicht ausgeschlossen.
3. Kein genauer Zeitstempel der Anfrage.
4. Die Zeile „Fremdmodell-Anfragen“ unter Verbrauch in `STATUS.md` ist nicht nachgetragen; das ist Sache
   des Koordinators.

**Offene Punkte:** Glied 2 um „`W` endlich“ ergänzen (B1 Fassung 2). Prüfung nach 5.1 steht aus.

**Empfehlung:** weiter mit Stufe 3 wie entschieden. Der Vermerk ändert keinen Status.
