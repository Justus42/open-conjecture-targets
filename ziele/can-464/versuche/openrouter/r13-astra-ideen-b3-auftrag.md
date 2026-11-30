# Begleitnotiz zur zweiten Ideenanfrage an GPT 6.2 Astra (nach Runde 13)

Abgelegt vom Begleit-Chat am 30.11.2026 auf ausdrückliche Bitte von Justus („Go für Ideenanfrage“,
„Abholen“). Die Antwort steht wortgetreu in `r13-astra-ideen-b3.md` im selben Ordner; die Bridge hat sie
gespeichert (Commit `6400f72`).

**Das ist eine Ideenanfrage an ein Fremdmodell, keine Prüfung und kein Beleg.** Abweichung von Protokoll
5.6, von Justus am 30.11.2026 entschieden. Nichts daraus trägt einen Status. „BEWIESEN“ in der Antwort ist
die Selbstauskunft des Modells. Die Zahlen 280 und 3296 sind Ausgaben der Antwort, keine Aussagen über `CAN`.

## Anfrage

| Angabe | Wert |
|---|---|
| Weg | Gemini Bridge von Justus, `ask_openrouter` mit `batch: true` |
| Modell | `openai/gpt-6.2-astra`, Denkstufe `high`, Ausgabegrenze 65.536 Tokens |
| Abgegeben / fertig | 30.11.2026, 10:15 / 10:19 MEZ |
| Kennung | `openrouter:batch-1796030157-VmfAfVyaCgfisuSXDncN` |
| Eingabe (vom Standardzweig) | `behauptungen/b2-symbolschnitt-t-t2-q.md` (19.352 Zeichen), `versuche/openrouter/r5-astra-ideen.md`, `versuche/r6-p2-astra-ungleichung-1.md` |
| Tokens | Eingabe 14.358, Ausgabe 12.647 (davon Denken 8.763) |
| Kosten | 0,31 US-$ (laut OpenRouter) |

### Systemrolle (wörtlich)

> Du bist ein forschender Kombinatoriker (Covering Arrays, Codierungstheorie, extremale Kombinatorik). Du
> schlägst nur Ideen vor, die du selbst nachgerechnet hast, und kennzeichnest ehrlich, was bewiesen ist und
> was nicht.

### Auftrag (wörtlich)

> Die erste Datei ist die Kette B2: eine untere Schranke für CAN(t, t+2, q), t >= q, über Symbolschnitt und
> Lochschranke; sie gibt CAN(4,6,4) >= 278 und CAN(5,7,5) >= 3295. B2 ist inzwischen in Lean vollständig
> bewiesen. Die zweite Datei ist deine frühere Ideenantwort, die dritte eine Tabelle der Formelwerte.
>
> Gesucht sind ALLGEMEINE Verschärfungen, die auf B2 aufbauen: eine bessere Ungleichung für alle t >= q (oder
> eine klar benannte Teilfamilie), nicht ein Einzelfallargument für eine Zelle. Das Zusatzargument von 278 auf
> 279 aus deiner früheren Antwort zählt nur, wenn du es zu einer allgemeinen Aussage machst.
>
> Messlatte. Wahre Werte: CAN(2,4,2) = 5, CAN(3,5,2) = 10, CAN(4,6,2) = 21, CAN(5,7,2) = 42, CAN(3,5,3) = 33.
> B2 gibt dort 5, 10, 19, 36, 32. Bekannte Schranken: CAN(4,6,3) zwischen 99 und 111 (B2: 93), CAN(5,7,3)
> zwischen 297 und 351 (B2: 275), CAN(4,6,4) höchstens 340, CAN(5,7,4) höchstens 1408 (B2: 1128), CAN(5,7,5)
> höchstens 4250. Eine gute Idee gewinnt an den Zellen mit bekanntem wahrem Wert sichtbar und überschreitet
> nirgends einen wahren Wert oder eine obere Schranke.
>
> Schlage höchstens vier Verschärfungen vor, die beste zuerst. Für jede:
> 1. Die genaue neue Ungleichung und welche Glieder von B2 sie ersetzt oder ergänzt; welche Glieder
>    unverändert weiterbenutzt werden.
> 2. Beweis in nummerierten Schritten, gekennzeichnet mit genau einem von: BEWIESEN (vollständig hier),
>    PLAUSIBEL (Lücke genau benannt), VERMUTUNG. Jede Zwischengröße so definiert, dass ein Programm sie an
>    einem konkreten Array nachrechnen kann.
> 3. Die daraus folgende Schranke, von dir ausgerechnet, mit Rechenweg, für (2,4,2), (3,5,2), (4,6,2), (5,7,2),
>    (3,5,3), (4,6,3), (5,7,3), (4,6,4), (5,7,4), (5,7,5). Liegt ein Wert über einem wahren Wert oder einer
>    oberen Schranke, ist die Idee falsch: sag das und verwirf sie.
>
> Wo B2 Luft hat (zum Nachdenken, keine Vorgabe): Glied 9 benutzt nur den seltensten Schnitt einer einzigen
> Spalte, obwohl es q Schnitte je Spalte und k Spalten gibt und sich die Überschüsse der Schnitte einer Spalte
> zu x summieren. Glied 10 gibt jeder der n Projektionen T_j das volle Budget x, obwohl dieselben Zeilen in
> mehreren Projektionen Überschuss sind und der Schnitt selbst schon Überschuss verbraucht. Glied 4 benutzt
> nur die zweite Ordnung (1_{d>0} >= d − C(d,2)). Glied 7 erlaubt, dass in jeder Orientierung der ganze
> Schnittüberschuss in vollen Blöcken sitzt, was über Orientierungen hinweg kaum gleichzeitig geht. Im
> binären Fall trifft eine Kopplung der Schnitte (Johnson–Entringer) die wahren Werte 21 und 42.
>
> Literatur nur, wenn du sicher bist; nichts erfinden. Wenn du keine allgemeine Verschärfung beweisen kannst,
> sag das klar; das ist ein gültiges Ergebnis. Sag am Ende in zwei Sätzen, was du für (4,6,4) für erreichbar
> hältst.
>
> Antworte auf Deutsch, höchstens etwa 3000 Wörter.

## Was die Antwort behauptet

1. **Tripelverlust (Tests (I) und (Ia)):** Nicht alle drei Flächenorientierungen eines Koordinatentripels
   können das Maximum aus Glied 7 erreichen. Gäbe `CAN(4, 6, 4) >= 280` und `CAN(5, 7, 5) >= 3296`.
2. **Schnitt mit einer Überschusseinheit (Test (II))** für `t = q >= 3`: gäbe `CAN(3, 5, 3) >= 33` und über
   die Schnittrekursion 99 und 297. Das sind bekannte Werte; für `q >= 4` bringt es nichts Neues.
3. **Binäre Rekursion mit Antipodalität:** gäbe 21 und 42, die bekannten Werte von Johnson–Entringer.

## Einordnung durch den Begleit-Chat

- **Neu wären nur 280 und 3296** (Idee 1): zwei Zeilen bzw. eine Zeile mehr als B2. Ideen 2 und 3 treffen
  Bekanntes; das spricht für die Richtung, liefert aber keine neue Zahl.
- **Nachgerechnet (von Hand, keine Prüfung):** nur die Auswertung von (I) für `(4, 6, 4)`: `G(5) = 105`,
  `b(5) = 4`, korrigiert 97; `x = 22`: `88 + 97 = 185 < 192`; `x = 23`: `92 + 97 = 189 < 192`; `x = 24`:
  `96 + 150 >= 192`. Der Beweis von (I) selbst ist nicht gelesen worden.
- **Form von Idee 1:** eine Fallbedingung `η(e)` mit vier Teilbedingungen und ein Zusatztest (Ia), der nur bei
  `q | x` greift. Der Beweis ist dicht (Defizit mindestens zwei, dreiecksfreier Graph der Orientierungen,
  Fallunterscheidung im Kasten). Das ist deutlich fehleranfälliger als B2 und in Lean aufwendig.
- **Die Antwort sieht selbst keinen Weg zu 281.**

## Bericht

**Ergebnis:** Eine ungeprüfte Verschärfung auf 280 bzw. 3296 liegt als Idee vor; zwei weitere Ideen treffen
bekannte Werte bei `q = 2` und `q = 3`.

**Belege:** `r13-astra-ideen-b3.md` (Commit `6400f72`), diese Notiz.

**Abweichungen und eigene Fehler:** Ideenanfrage statt Gegenprüfung (5.6), von Justus entschieden; vom
Begleit-Chat gestellt, außerhalb einer Runde. Der Auftrag lenkt mit dem Absatz „Wo B2 Luft hat“.
Fremdmodell-Anfrage unter Verbrauch in `STATUS.md` nicht nachgetragen.

**Offene Punkte:** Idee 1 ist weder getestet noch geprüft.

**Empfehlung:** Idee 1 als offene Spur ablegen und nicht weiterverfolgen; der Gewinn (zwei Zeilen) steht in
keinem Verhältnis zum Prüf- und Lean-Aufwand. Entscheidung bei Justus.
