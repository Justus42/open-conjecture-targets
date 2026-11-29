# Begleitnotiz zur Ideenanfrage an GPT 6.2 Astra (nach Runde 5)

Abgelegt vom Begleit-Chat am 30.11.2026 auf ausdrückliche Bitte von Justus („Ablegen“). Die Antwort des
Modells steht wortgetreu in `r5-astra-ideen.md` im selben Ordner; die Bridge hat sie selbst gespeichert
(Commit `c2df826`). Diese Notiz ergänzt den Auftrag, den OpenRouter nicht speichert, und die Einordnung.

**Das ist keine Prüfung und kein Beleg.** Es ist eine Ideenanfrage an ein Fremdmodell. Protokoll 5.6 sieht
Fremdmodelle nur für Gegenprüfungen vor; die Abweichung hat Justus am 29.11.2026 ausdrücklich
entschieden („Go“). Nichts aus der Antwort trägt einen Status. Die Kennzeichnung „BEWIESEN“ in der Antwort
ist die Selbstauskunft des Modells.

## Anfrage

| Angabe | Wert |
|---|---|
| Weg | Gemini Bridge von Justus, `ask_openrouter` mit `batch: true` |
| Modell | `openai/gpt-6.2-astra`, Denkstufe `high`, Ausgabegrenze 60.000 Tokens |
| Abgegeben / fertig | 29.11.2026, 23:46 / 23:52 MEZ |
| Kennung | `openrouter:batch-1795992380-THgewFO6MRc7jgsoRhtt` |
| Eingabe | `behauptungen/b1-zaehlschranke-t-t2-q.md` (Fassung 2, 12.449 Zeichen) und `rechnung/ERGEBNIS-R2.md` (5.233 Zeichen), von der Bridge vom Standardzweig gelesen |
| SHA-256 der Eingaben | B1: `17d4d1cf21509492cb24e1c4b8afdde6f1ee5743e452bfb39c4ff9fb7b035f68`; ERGEBNIS-R2: `8751133667fb4bc6a43e490fbc6a4da6c81df764aaafe5a5e91146d597a8e736` (berechnet am Stand `main @ 118ecea`; dass beide Dateien zwischen Abgabe und diesem Stand unverändert blieben, ist nicht eigens geprüft) |
| Kosten | 0,29 US-$ (laut OpenRouter) |
| Vorläufer | Zwei Sofort-Versuche am 29.11.2026 mit Denkstufe `xhigh`: der erste abgelehnt (Monatslimit, HTTP 402), der zweite nach 230 s an der Zeitgrenze der Bridge abgebrochen; ob er berechnet wurde, ist unbekannt |

### Systemrolle (wörtlich)

> Du bist ein forschender Kombinatoriker (Covering Arrays, Codierungstheorie, extremale Kombinatorik). Du
> schlägst nur Ideen vor, die du selbst nachgerechnet hast, und kennzeichnest ehrlich, was bewiesen ist und
> was nicht.

### Auftrag (wörtlich)

> Die erste Datei (B1) beweist eine untere Schranke für CAN(t, t+2, q): Ungleichung (F), daraus
> CAN(4,6,4) >= 264 und CAN(5,7,5) >= 3150. Die zweite Datei zeigt, wo das Argument an echten Arrays Luft
> hat.
>
> Bekannte wahre Werte zum Vergleich: CAN(2,4,2) = 5, CAN(3,5,2) = 10, CAN(4,6,2) = 21, CAN(5,7,2) = 42,
> CAN(3,5,3) = 33. Die Formel aus B1 gibt dort 5, 10, 18, 35, 30. Bester bekannter Wert für (4,6,4) ist 340.
>
> Beobachtung aus der Glied-Kontrolle: Beim optimalen CA(33; 3,5,3) ist Bonferroni scharf
> (P = bN − q^k = 120) und A = cP = 60, aber die obere Schranke aus Glied 10/11 ist 210. Bei den binären
> Arrays ist dagegen P weit größer als bN − q^k (z. B. 150 gegen 83 bei CA(21; 4,6,2)). Es gibt also zwei
> verschiedene Quellen von Verlust.
>
> Aufgabe: Schlage höchstens fünf konkrete Verschärfungen vor, die beste zuerst. Für jede:
> 1. Die genaue neue Ungleichung und welches Glied von B1 sie ersetzt oder ergänzt.
> 2. Beweis oder Beweisskizze, gekennzeichnet mit genau einem von: BEWIESEN (vollständig hier), PLAUSIBEL
>    (Skizze, Lücke benannt), VERMUTUNG.
> 3. Die daraus folgende Schranke, von dir ausgerechnet, für die Zellen (2,4,2), (3,5,2), (4,6,2), (5,7,2),
>    (3,5,3), (4,6,4), (5,7,5), mit Rechenweg. Liegt ein Wert über einem bekannten wahren Wert, ist die Idee
>    falsch: dann sag das und verwirf sie.
> 4. Welche Glieder von B1 dabei unverändert weiterbenutzt werden.
>
> Denke insbesondere an: (a) gemeinsame Beschränkung der Übereinstimmungen über alle t-Mengen zugleich
> statt je t-Menge einzeln (Glied 10/11 nimmt an, dass der ganze Überschuss x auf einem Tupel sitzt, in
> jeder t-Menge); (b) genauere Zählung als Bonferroni zweiter Ordnung, etwa über die Vielfachheiten n_w;
> (c) die komplementäre Sicht: die nicht benutzten Wörter enthalten kein vollständiges achsenparalleles
> zweidimensionales Teilgitter (für q = 2: Johnson–Entringer, Teilmengen des Würfels ohne Viererkreis) und
> wie sich der binäre Beweis auf q >= 3 übertragen ließe; (d) lineare Programmierung oder Gewichte;
> (e) Rekursion über Symbolfixieren CAN(t,k,q) >= q * CAN(t−1,k−1,q).
>
> Literatur nur, wenn du dir sicher bist, mit Angabe deiner Sicherheit; nichts erfinden. Sag am Ende in
> zwei Sätzen, welche Größenordnung für CAN(4,6,4) du mit solchen Methoden für erreichbar hältst und warum.
>
> Antworte auf Deutsch, höchstens etwa 1500 Wörter.

## Was die Antwort behauptet

1. Eine neue Ungleichung (dort (1)) für `t >= q`, die die Glieder 2 bis 12 von B1 ersetzt. Sie soll
   `CAN(4, 6, 4) >= 278` und `CAN(5, 7, 5) >= 3295` geben. Ein Zusatzargument nur für `q = 4`, `x = 22` soll
   278 ausschließen, also `>= 279`.
2. Für `q = 2` eine Kopplung von Symbolschnitten: `CAN(4, 6, 2) >= 2 * CAN(3, 5, 2) + 1`. Das träfe die
   bekannten Werte 21 und 42.

## Einordnung durch den Begleit-Chat

- **Nachgerechnet (von Hand, keine Prüfung nach Protokoll 5):** die Auswertung von (1) für vier Zellen.
  Mit `n = k − 1`, `J = C(n, 2)`, `s = q − 1`, `y = floor(x/q)`, `r = y mod s`:
  - `(4, 6, 4)`: `D/q = 192`, `qJ − ns = 25`. `x = 21`: `84 + 125 − 20 = 189 < 192`. `x = 22`:
    `88 + 125 − 20 = 193 >= 192`. Also `x >= 22`, das ist 278.
  - `(3, 5, 3)`: `D/q = 18`, `qJ − ns = 10`. `x = 4`: `12 + 10 − 6 = 16`. `x = 5`: `15 + 10 − 6 = 19`. Also 32.
  - `(4, 6, 2)`: `D/q = 24`, `qJ − ns = 15`, `r = 0`. `x = 2`: `23`. `x = 3`: `27`. Also 19.
  - `(2, 4, 2)`: `D/q = 2`, `qJ − ns = 3`. `x = 0`: `0`. `x = 1`: `2`. Also 5.
  Diese Zahlen stimmen mit der Tabelle der Antwort überein. Die Zeilen `(3, 5, 2)`, `(5, 7, 2)` und
  `(5, 7, 5)` sind nicht nachgerechnet.
- **Vergleich mit bekannten Werten (Angaben der Antwort):** 5, 10, 19, 36, 32 gegen die wahren Werte
  5, 10, 21, 42, 33. Kein Wert liegt darüber. Das widerlegt die Ungleichung nicht, beweist sie aber auch
  nicht; fünf Zellen sind wenig.
- **Der Beweis ist ungeprüft.** Die Skizze ist knapp. Unklar bleiben mindestens: die Annahme „verschiedene
  Zeilen“ (B1 erlaubt doppelte), die Herleitung der Flächensumme in (2), die Verrechnung der übrigen Zeilen
  im Symbolschnitt (`N − M − H <= nx`) und die behauptete Monotonie der linken Seite von (1) in `x`.
- **Der Schritt von 278 auf 279** ist ein Einzelfallargument und der unsicherste Teil. Er sollte getrennt
  von (1) behandelt werden.
- **Folge für Stufe 3:** Das Argument benutzt aus B1 nur die Definitionen, Glied 1 und die
  Überschussrechnung aus Glied 10. Die Lean-Hilfssätze der Runde 5 zu den Gliedern 2, 4, 5 und 9 würden
  dafür nicht gebraucht.
- **Literatur:** Die Antwort nennt keine Quelle. Ob (1) bekannt ist, ist offen.

## Bericht

**Ergebnis:** Ein Fremdmodell schlägt eine neue Ungleichung vor, die für `(4, 6, 4)` 278 bzw. 279 gäbe. Die
Auswertung ist an vier Zellen von Hand bestätigt, der Beweis ist ungeprüft.

**Belege:** `r5-astra-ideen.md` (Antwort, von der Bridge gespeichert, Commit `c2df826`), diese Notiz.

**Abweichungen und eigene Fehler:** Ideenanfrage statt Gegenprüfung (Protokoll 5.6), von Justus
entschieden. Vom Begleit-Chat gestellt, außerhalb einer Runde. Der Auftrag lenkt mit den Punkten (a) bis
(e) die Ideen in bestimmte Richtungen. Zwei fehlgeschlagene Sofort-Versuche vorab (siehe Tabelle).
Die Zeile „Fremdmodell-Anfragen“ unter Verbrauch in `STATUS.md` ist nicht nachgetragen.

**Offene Punkte:** Falsifikationstest von (2) und (1) an echten und zufälligen Arrays und an allen Zellen
mit bekannter oberer Schranke. Erst wenn die Ungleichung das übersteht: Ausschreiben als Kette, Prüfer.

**Empfehlung:** weiter mit dem Falsifikationstest in Runde 6; bis dahin weder den alten Schluss
formalisieren noch die Lean-Arbeit umstellen.
