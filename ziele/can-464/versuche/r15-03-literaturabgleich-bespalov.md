# R15-03 Literaturabgleich zu Satz I / B3 (Bespalov, Bespalov–Krotov)

Ablage: Begleit-Chat can-464, 30.11.2026, auf Bitte von Justus. Der Bericht unten stammt aus einem
getrennten Opus-Fenster (Auftrag vom Begleit-Chat, Wortlaut im Anhang) und ist **unverändert** übernommen;
weggelassen ist nur der einleitende Satz des Chats. Kein Status, keine Prüfung nach Abschnitt 5.

Hinweise des Begleit-Chats (nicht Teil des Berichts):

- Der Bericht stützt sich für Quelle a) auf den Vorläufer arXiv 2008.13260v1. Die Zeitschriftenfassung
  (JCTA 189, 2022) ist **ungelesen**. Zu Neuheit von Satz I / B3 folgt daraus nichts.
- Die Angabe zu Kokkala–Krotov–Östergård 2015 in Punkt 3 kennt der Bericht nur aus zweiter Hand.
- Der letzte Absatz des Berichts („Zusatz“) bezieht sich auf eine Zeile, die zu einem anderen, nicht
  erteilten Auftrag (LP-Versuch) gehörte und versehentlich mitgeschickt wurde.

---

# Bericht: Literaturabgleich can-464 / Satz I (Stand 30.11.2026)

**Gelesen:** die Notiz `r15-gemini-satz1-entwurf-notiz.md`, Abschnitt 3 aus der Textfassung des PDFs (Zeilen 320–441; das PDF selbst habe ich nicht geöffnet) und B2 (nur Satz und Glied 0). Dazu `ca-tools/table/lower_bounds.csv` (HEAD `4f06702`; die Notiz nennt `aa312a7`, die Werte sind gleich).
**Quellen:** Für a) gibt es keine freie Fassung. Gearbeitet habe ich mit dem Vorläufer arXiv 2008.13260v1, dem einzigen Volltext. b) ist arXiv 2012.02183 im Volltext.
**Ungelesen:** die Zeitschriftenfassung von a) (JCTA 189) und c).

**1. Übersetzung: ja.** Ein Array mit q^t Zeilen und Index 1 heißt: Zwei verschiedene Zeilen stimmen in höchstens t−1 Stellen überein, also ist d ≥ k−t+1. Mit |C| = q^t ist das die Singleton-Gleichheit. Umgekehrt ist bei einem MDS-Code jede Projektion auf t Stellen injektiv, also auch bijektiv. Für t = q−1 und k = q+2 ergibt das (q+2, q^(q−1), 4). Ein CA mit genau q^t Zeilen ist zwangsläufig ein solches Array. Beleg im Vorläufer: Abschnitt 5 vor Korollar 1 (für n = q+2 ist „erweitert 1-perfekt“ dasselbe wie „MDS mit Abstand 4“). *Sicher.*

**2. Was a) beweist.** Im Vorläufer:
- Proposition 2 und Satz 3.3: Ein erweitert 1-perfekter Code in H(n,q) existiert nur für gerades n, und das für jedes q.
- Korollar 1: Für ungerades q gibt es keinen MDS-Code mit Abstand 4 in H(q+2,q).
- Voraussetzungen: keine Linearität (Codes sind beliebige Teilmengen), keine Primzahlpotenz. Gestützt wird das auf Satz 2, der für alle q gilt.
- Folgerung: CAN(q−1, q+2, q) ≥ q^(q−1)+1 für jedes ungerade q ≥ 3, auch nichtlinear.

Laut der Zusammenfassung von a), die ich nur aus zweiter Hand kenne (x-mol), heißt es dort ausdrücklich „non-linear MDS codes, q odd“. *Sicher für den Vorläufer, wahrscheinlich für a).*

**3. ca-tools.**
- (2,5,3): 11, exakt (R5, Kokkala u. a.). Bespalov gäbe nur 10.
- (4,7,5): 626 (R14, Kounias–Petros 1975, Satz 3.3). Das „+1“ ist dort schon eingetragen.
- (6,9,7): **117649 (R0)**. Das „+1“ (117650) fehlt in der Tabelle, obwohl es aus a) folgt und laut dem Vorläufer (Ref. [29]) schon bei Kokkala–Krotov–Östergård 2015 steht.
- ca-tools nennt Bespalov nirgends (grep). Zeilen mit t = 8 und q = 9 gibt es nicht.

*Sicher.*

**4. Überschuss über „+1“: nein.** Weder der Vorläufer noch b) enthalten eine Aussage über Codes oder Arrays mit mehr als q^t Zeilen. Satz 4 in b) (Krawtchouk-Werte bei Bitrades) betrifft Differenzen zweier Codes, keinen Überschuss. *Wahrscheinlich.* a) selbst habe ich nicht gelesen.

**5. Zuordnung der Schritte.**
- **Wo „q ungerade“ eingeht:**
  - Bei Bespalov über die Parität von n = q+2. Beweis von Proposition 2: Zählt man um einen Punkt der Farbe 2, gilt |W¹₁| = 2·|W⁰₂| = n. In b) steht dasselbe als Satz 3.1: Es gibt n/2 Codewörter im Abstand 2. *Sicher.*
  - In Satz I in I.3: (I.6) braucht ein ganzzahliges m = (q−1)/2, weil die Nullstellen m und m+1 benachbarte ganze Zahlen sein müssen. *Sicher, so steht es im Text.*
- **Gezählt wird dasselbe Objekt:** In beiden Fällen geht es um Codewörter im Abstand 2 von einem nicht überdeckten Wort, also d₂(w) bei Satz I gegenüber W⁰₂ bei Bespalov. *Wahrscheinlich.*
- **Zuordnung:**
  - I.3 entspricht Proposition 2 zusammen mit Satz 2. Die Kugelschnittgrößen haben die Rolle der Schnittzahlen.
  - I.4 (Projektionsgleichungen) entspricht lose der Eigenschaft „punktiert oder verkürzt bleibt MDS“ (b, Abschnitt 6).
  - I.1, I.2 (Symbolschnitt, Belastung) und I.5 haben kein Gegenstück, weil Bespalov nur exakte Codes ohne Überschuss behandelt.

  *Wahrscheinlich bis unklar.*
- **Methode:** Sie ist verwandt, aber nicht gleich. Bespalov zählt exakt mit Gleichheit an einer perfekten Struktur, für q = 3 und 4 kommen Eigenwerte hinzu (Satz 1). Satz I arbeitet mit einer Ungleichung über ein quadratisches Polynom mit Momenten, die den Überschuss mitführt.

**6. Einschätzung zu B2.** Bitrades beschreiben Differenzen zwischen zwei perfekten Objekten. Ein CA mit Überschuss ist kein solches Paar, deshalb sehe ich keinen direkten Zugriff. Eigenwert-Methoden wie Satz 1 im Vorläufer brauchen eine reguläre Struktur, und genau die zerstört der Überschuss. Was übertragbar bleibt, ist die Ungleichungsform, also LP- oder Moment-Schranken auf die Abstandsverteilung der verschiedenen Zeilen. Satz I ist im Kern schon ein solcher Schritt zweiten Grades. Mehr als das Zählen würde ich deshalb, wenn überhaupt, von höhergradigen LP- oder SDP-Schritten erwarten, nicht von Bitrades. *Unklar*, nur eingeschätzt und nicht versucht.

**Zusatz (Optimum, Schlupf, Abstandsverteilung): nicht ausgeführt.** Das widerspricht „du rechnest nichts“. In diesem Auftrag gibt es auch kein Optimierungsproblem, und in den gelesenen Dateien steht kein solches Optimum. Unter `rechnung/r14-astra-lp/` liegt ein LP-Ordner, den habe ich nicht geöffnet. Falls der Zusatz dorthin gehört, brauche ich dafür einen eigenen Auftrag.

Sources:
- [Bespalov, arXiv 2008.13260v1](https://arxiv.org/abs/2008.13260)
- [Bespalov–Krotov, arXiv 2012.02183](https://arxiv.org/abs/2012.02183)
- Repos: [open-conjecture-targets](https://github.com/Justus42/open-conjecture-targets), [ca-tools](https://github.com/chrispbsmolen/ca-tools)
---

## Anhang: Wortlaut des Auftrags

```
AUFTRAG Literaturabgleich can-464 / Satz I (für Opus)
Stand 30.11.2026. Auftraggeber: Justus, über den Begleit-Chat.

ROLLE UND GRENZEN
Du liest und vergleichst. Du beweist nichts Neues und rechnest
nichts. Repos nur lesen (open-conjecture-targets, ca-tools).
Kein PR, keine Fremdmodell-Anfragen, nichts nach außen.
Ergebnis als Bericht im Chat, höchstens eine Seite.

HINTERGRUND
Satz I (Entwurf Gemini, ungeprüft) behauptet eine untere
Schranke für CAN(t, k, q) mit t = q-1, k = q+2, q ungerade.
Werte: 11 für (2,5,3), 640 für (4,7,5), 117852 für (6,9,7).
Ablage: ziele/can-464/versuche/gemini/ (PR 49). Zuerst
r15-gemini-satz1-entwurf-notiz.md lesen, dann Abschnitt 3
des PDFs (Schritte I.1 bis I.5).
B2 (t = q, k = q+2) liegt unter ziele/can-464/behauptungen/.

QUELLEN (frei auf arXiv, keine Bezahlschranken umgehen)
a) Bespalov, On the non-existence of extended 1-perfect codes
   and MDS codes, JCTA 189 (2022),
   DOI 10.1016/j.jcta.2022.105607. Freie Fassung suchen.
   Vorläufer: arXiv 2008.13260 (dort Theorem 3).
b) Bespalov, Krotov, On extended 1-perfect bitrades,
   arXiv 2012.02183.
c) Nur falls Frage 5 es braucht: Vorob'ev, arXiv 2403.10992.
Ist a) nicht frei lesbar: mit dem Vorläufer arbeiten und das
im Bericht sagen.

FRAGEN
1. Übersetzung prüfen: Ist ein OA(q^t; t, k, q) mit Index 1
   dasselbe wie ein MDS-Code (k, q^t, k-t+1)? Ergibt das für
   t = q-1, k = q+2 die Parameter (q+2, q^(q-1), 4)?
   Beleg oder Dreizeiler.
2. Was genau beweist a)? Satznummer, Voraussetzungen. Folgt
   daraus CAN(q-1, q+2, q) >= q^(q-1) + 1 für jedes ungerade
   q, auch nichtlinear?
3. Welche Zellen der ca-tools-Tabelle betrifft das, und
   welcher Wert steht dort jetzt als untere Schranke?
4. Steht in a) oder b) eine Aussage über den Überschuss,
   also mehr als "+1"? Ja, nein oder unklar, mit Fundstelle.
5. Zuordnung: Welcher Schritt I.1 bis I.5 entspricht welchem
   Schritt in a) oder b)? An welcher Stelle geht jeweils
   "q ungerade" ein (Vermutung: Parität von n = q+2)?
   Gleiche Methode oder andere?
6. Einschätzung in fünf Sätzen: Könnten Bitrades oder
   Eigenwert-Methoden bei B2 mehr liefern als das Zählen?
   Nur einschätzen, nicht versuchen.

REGELN FÜR DEN BERICHT
- Pro Frage: Antwort, Fundstelle, Sicherheit (sicher,
  wahrscheinlich, unklar).
- Keine langen Zitate, Satznummern genügen.
- Kein Urteil "neu" oder "bekannt" über Satz I als Ganzes.
  Nur: steht dort, steht dort nicht, unklar.
- Was du nicht gelesen hast, als ungelesen ausweisen.

ABBRUCH
Nach a) und b) aufhören. Keine weitere Literatursuche.
Wenn Frage 1 mit "nein" endet: sofort berichten, Rest entfällt.
```
