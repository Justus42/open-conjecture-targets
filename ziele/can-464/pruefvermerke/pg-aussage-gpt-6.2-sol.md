# Vermerk G zur Aussage-Datei: Lesung durch ein Fremdmodell (GPT 6.2 Sol)

Abgelegt vom Begleit-Chat am 30.11.2026 auf ausdrückliche Bitte von Justus („Go“, „Ablegen“).

Dies ist eine Fremdmodell-Gegenprüfung nach Protokoll 5.6, nach den Bestätigungen durch die Prüfer E und F.
Gegenstand ist nur, **was** `Challenge.lean` behauptet, nicht der Beweis. Der Vermerk ändert keinen Status.

## Ergebnis

Das Fremdmodell findet keine Stelle, an der die Aussage etwas anderes sagt, als sie zu sagen scheint. Es liest
`IsCoveringArray` als übliches Covering Array mit erlaubten Zeilenwiederholungen und die Sätze zu den festen
Zellen als gleichbedeutend mit `CAN(4, 6, 4) >= 278` und `CAN(5, 7, 5) >= 3295` (dazu 264 und 3150). Aus dem
allgemeinen Satz und der Monotonie rechnet es selbst 278 und 3295 nach. Randfälle der Definition (`t > k`,
`q = 0`, `q = 1`, `t = 0`) nennt es; sie liegen außerhalb der bewiesenen Sätze.

## Anfrage

| Angabe | Wert |
|---|---|
| Weg | Gemini Bridge von Justus, `ask_openrouter` |
| Modell | `openai/gpt-6.2-sol`, Betreiber OpenAI (laut OpenRouter), Denkstufe `high` |
| Zeitpunkt | 30.11.2026, zwischen 10:06 und 10:15 MEZ |
| Eingabe | nur `ziele/can-464/lean/Can464/Challenge.lean` vom Standardzweig (4.909 Zeichen) |
| Stand der Datei | `main @ 5bc661c`; SHA-256 `2ba467f94b86fe5f1af500edf4aa11f081e8cc459d0323d6c01d6a2015cdc3f0` (gleich dem Stand in PR #40) |
| Tokens | Eingabe 2.515, Ausgabe 3.466 (davon Denken 1.837), gesamt 5.981 |
| Kosten | 0,04 US-$ (laut OpenRouter) |
| Datenregel | kein Training (`data_collection: deny`) |
| Ende | `finish_reason: stop` (vollständig) |

Nicht mitgeschickt: `Solution.lean`, `B2Chain.lean`, die Kette B2, Prüfvermerke, Status.

### Systemrolle (wörtlich)

> Du bist ein Gutachter für formalisierte Mathematik in Lean 4 mit Mathlib. Du liest Aussagen wörtlich und
> suchst nach Stellen, an denen eine formale Aussage etwas anderes sagt, als sie zu sagen scheint.

### Auftrag (wörtlich)

> Unten steht eine Lean-4-Datei (Mathlib). Die Beweise fehlen mit Absicht (sorry); sie stehen in einer anderen
> Datei und sind nicht Gegenstand. Gegenstand ist nur, WAS die Datei behauptet. Du erfährst nicht, ob andere
> sie geprüft haben oder welches Ergebnis erwünscht ist.
>
> 1. Übersetze jede Definition und jeden Satz in gewöhnliche Mathematik, genau und vollständig, einschließlich
>    aller Voraussetzungen und Typen (natürliche oder ganze Zahlen, Art der Division und des Rests).
> 2. Entspricht IsCoveringArray der üblichen Definition eines Covering Arrays CA(N; t, k, v)? Nenne jeden
>    Unterschied, auch in Randfällen: doppelte Zeilen, N = 0, q = 0 oder 1, t = 0, t > k, Reihenfolge der
>    Spalten.
> 3. Sind die Sätze zu festen Zellen gleichbedeutend mit Aussagen der Form CAN(t, k, v) >= Zahl, wenn CAN die
>    kleinste Zeilenzahl eines solchen Arrays ist? Für welche Zellen und welche Zahlen genau?
> 4. Suche aktiv nach Fallen: Könnte eine der Aussagen leer wahr, trivial oder schwächer sein, als sie
>    aussieht? Achte auf abschneidende Subtraktion in den natürlichen Zahlen, Ganzzahldivision und Rest bei
>    negativen Zahlen oder Divisor 1 oder 0, Typumwandlungen zwischen ℕ und ℤ, die Klammerung von
>    let-Bindungen und Konjunktionen, unerfüllbare Voraussetzungen, die Rolle von q ≤ t, und auf Attribute
>    oder Schlüsselwörter am Dateikopf, die die Bedeutung ändern könnten.
> 5. Rechne für t = q = 4 und für t = q = 5 von Hand nach, welche kleinste Zeilenzahl aus dem allgemeinen Satz
>    zusammen mit der Monotonie folgt, und vergleiche mit den Sätzen zu den festen Zellen.
>
> Antworte auf Deutsch, Gesamturteil zuerst, höchstens etwa 800 Wörter. Wenn du etwas nicht sicher beurteilen
> kannst, sag das.

## Antwort des Fremdmodells (wörtlich)

**Gesamturteil:** Für die üblichen Parameter formalisiert die Datei Covering Arrays mit erlaubten Zeilenwiederholungen korrekt. Die allgemeine Ungleichung und die Monotonie liefern genau **278** bzw. **3295** als untere Schranken, nicht als tatsächlich erreichbare Minima. Die `sorry`-Deklarationen liefern dafür keine geprüften Beweise.

### Definitionen und Sätze

- **`IsCoveringArray N t k q A`:** \(N,t,k,q\in\mathbb N\). \(A\) ordnet jedem Zeilenindex \(i\in\mathrm{Fin}\,N\) und Spaltenindex \(j\in\mathrm{Fin}\,k\) ein Symbol in \(\mathrm{Fin}\,q\) zu; \(\mathrm{Fin}\,m=\{0,\ldots,m-1\}\). Für jede Spaltenmenge \(T\) mit \(|T|=t\) und jede Belegung \(u:T\to\mathrm{Fin}\,q\) gibt es einen Zeilenindex \(i\), sodass \(A(i,c)=u(c)\) für jedes \(c\in T\). Lean behandelt \(c:T\) dabei als Spaltenindex mit Mitgliedschaftsnachweis.
- **`lhsB2 t q x`:** Für \(t,q\in\mathbb N,\ x\in\mathbb Z\) setze \(n=t+1,\ s=q-1,\ J=\binom{t+1}{2},\ y=x/q,\ r=y\bmod s\). Der Wert ist
  \[
  L(x)=tx+(qJ-ns)y-Jr(s-r).
  \]
  Der Binomialkoeffizient wird in \(\mathbb N\) berechnet und nach \(\mathbb Z\) umgewandelt; sonst wird hier in \(\mathbb Z\) gerechnet. Division und Rest sind `Int.ediv` und `Int.emod`.
- **`dB2 t q`:** Für \(t,q\in\mathbb N\) der ganzzahlige Wert \(D=q^t(q-1)(t+1-q)\), mit natürlichem Exponenten \(t\).
- **`b2_bound`:** Für \(N,t,q\in\mathbb N\), \(2\le q\le t\), und jedes solche \(A\) mit \(k=t+2\), das die Überdeckung erfüllt, gelten **beide** Aussagen: \(q^t\le N\) in \(\mathbb N\) und \(D\le qL(N-q^t)\) in \(\mathbb Z\). Insbesondere ist das Argument von \(L\) eine Ganzzahldifferenz, keine abgeschnittene Subtraktion.
- **`lhsB2_strictMonoOn`:** Für \(t,q\in\mathbb N\) mit \(2\le q\le t\) gilt für alle ganzen \(0\le x<z\): \(L(x)<L(z)\).
- **Die vier festen Sätze:** Für jedes \(N\in\mathbb N\) und jedes Array des jeweils angegebenen Typs mit der Überdeckungseigenschaft gilt in Zelle \((t,k,q)=(4,6,4)\) jeweils \(N\ge278\) bzw. \(N\ge264\), in Zelle \((5,7,5)\) jeweils \(N\ge3295\) bzw. \(N\ge3150\). Die kleineren Schranken folgen im Code aus den größeren. Jede Aussage ist äquivalent zur entsprechenden CAN-Untergrenze: Das Minimum existiert, denn das Array aller \(q^k\) Wörter ist ein Zeuge. Keine Aussage behauptet Gleichheit.

### Konventionen und Fallstricke

Zeilen dürfen sich wiederholen; \(N\) zählt Indizes. Spalten sind beschriftet, aber ihre Reihenfolge ist für die Überdeckung unerheblich: Belegungen einer Menge entsprechen Tupeln unter jeder Auflistung ihrer **verschiedenen** Spalten. Gefordert ist Überdeckung auf genau \(t\) Spalten, nicht das Versagen bei \(t+1\). Für \(q>0,\ t\le k\) folgt auch Überdeckung auf weniger Spalten.

Die Definition erzwingt keine üblichen Parameterbeschränkungen. Bei \(t=0\) gibt es eine leere Spaltenmenge mit genau einer Belegung, also muss eine Zeile existieren. Bei \(t>k\) ist die Bedingung leer wahr. Bei \(q=1,\ t\le k\) genügt und braucht man eine Zeile. Bei \(q=0\) existiert eine Funktion \(A\) nur für \(N=0\) oder \(k=0\); für \(t>0\) gibt es keine Belegungen nichtleerer Mengen. Somit ist \(N=0\) genau dann zulässig, wenn \(t>k\) oder \(q=0,\ t>0\).

Bei positivem Divisor rundet die Ganzzahldivision auch für negative Zähler ab; bei nichtnulligem Divisor ist der Rest nichtnegativ und kleiner als dessen Betrag. Lean setzt \(x/0=0\) und \(y\bmod0=y\). Also: \(q=0\) ergibt \(y=r=0\) (Rest modulo \(-1\)); \(q=1\) ergibt \(y=r=x\); \(q=2\) ergibt \(r=0\). Die ersten beiden Fälle sind aus den allgemeinen Sätzen ausgeschlossen. \(q\le t\) sichert \(D>0\); ohne diese Schranke kann auch die Monotonie scheitern: Beim Schritt von \(q-1\) auf \(q\) beträgt der Zuwachs \(t+(t+1)(t-q+1)\), für \(q=t+2\) also \(-1\). Im Satzbereich ist \(D\) durch \(q\) teilbar; \(q>0\) allein würde die behauptete Äquivalenz bei abrundendem \(D/q\) nicht sichern.

Die `let`-Bindungen sind lokal in \(L\); die Konjunktion fordert beide Schranken. Die Arrayvoraussetzungen sind erfüllbar. `module`, `public import` und `@[expose] public section` betreffen Import, Sichtbarkeit und Verfügbarkeit von Definitionen, nicht die mathematischen Aussagen.

### Rechnung

- \(t=q=4\): \(n=5,s=3,J=10\), also \(L=4x+25y-10r(3-r)\), gefordert \(L\ge192\). Bei \(x=21,22\) gilt jeweils \(y=5,r=2\); die Werte sind \(189,193\). Also \(N\ge256+22=278\).
- \(t=q=5\): \(n=6,s=4,J=15\), also \(L=5x+51y-15r(4-r)\), gefordert \(L\ge2500\). Bei \(x=169\) ergibt \((y,r)=(33,1)\) den Wert \(2483\), bei \(170\) ergibt \((34,2)\) den Wert \(2524\). Also \(N\ge3125+170=3295\).

Strikte Monotonie schließt jeweils alle kleineren nichtnegativen \(x\) aus. Das trifft die stärkeren festen Schranken genau und übertrifft die älteren.

## Einordnung durch den Begleit-Chat

- **Deckt sich mit den Prüfern C, E und F**, die alle Claude-Sitzungen waren. Dies ist die erste Lesung der
  Aussage durch eine andere Modellfamilie.
- **Der Satz „Die `sorry`-Deklarationen liefern dafür keine geprüften Beweise“** ist richtig und so gewollt:
  Das Modell bekam nur die Aussage-Datei. Die Beweise stehen in `Solution.lean` und sind dort per `rfl` an
  diese Aussagen gebunden (Lauf 18, Prüfvermerk F).
- **Randfälle:** Die leere Erfüllbarkeit bei `t > k` oder `q = 0` betrifft keinen bewiesenen Satz. Die festen
  Zellen haben `t <= k` und `q >= 4`; der allgemeine Satz verlangt `2 <= q <= t` bei `k = t + 2`.
- **Grenze:** Ein Modell, eine Lesung, mäßiger Denkaufwand. Kein Mathematiker hat die Aussage gelesen.

## Bericht

**Ergebnis:** Ein Modell einer anderen Familie liest die Aussage-Datei so wie die Prüfer C, E und F und findet
keine Falle. 278 und 3295 hat es aus dem allgemeinen Satz selbst nachgerechnet.

**Belege:** dieser Vermerk mit Auftrag und Antwort im Wortlaut; Stand der Datei `main @ 5bc661c`, SHA-256 oben.

**Abweichungen und eigene Fehler:** Anfrage vom Begleit-Chat gestellt, außerhalb einer Runde. Antwort aus der
Rückmeldung der Bridge abgeschrieben, nicht über `save_to` gespeichert; ein Abschreibfehler ist nicht
ausgeschlossen. Kein genauer Zeitstempel. Fremdmodell-Anfrage unter Verbrauch in `STATUS.md` nicht nachgetragen.

**Offene Punkte:** keine aus dieser Lesung.

**Empfehlung:** Der Vermerk ändert keinen Status; weiter wie entschieden.
