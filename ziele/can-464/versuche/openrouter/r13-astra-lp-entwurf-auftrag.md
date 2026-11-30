# Begleitnotiz zum Entwurf eines linearen Programms von GPT 6.2 Astra (nach Runde 13)

Abgelegt vom Begleit-Chat am 30.11.2026 auf ausdrückliche Bitte von Justus („Go“, „Batch abholen“). Der
Entwurf steht wortgetreu in `r13-astra-lp-entwurf.md` im selben Ordner; die Bridge hat ihn gespeichert
(Commit `031143c`).

**Das ist der Entwurf eines Fremdmodells, keine Prüfung und kein Beleg.** Abweichung von Protokoll 5.6
(Fremdmodell als Autor einer Spezifikation), von Justus am 30.11.2026 entschieden. Nichts daraus trägt einen
Status. „BEWIESEN“ im Entwurf ist die Selbstauskunft des Modells.

## Anfrage

| Angabe | Wert |
|---|---|
| Weg | Gemini Bridge von Justus, `ask_openrouter` mit `batch: true` |
| Modell | `openai/gpt-6.2-astra`, Denkstufe `high`, Ausgabegrenze 65.536 Tokens |
| Abgegeben / fertig | 30.11.2026, 12:18 / 12:24 MEZ |
| Kennung | `openrouter:batch-1796037528-yXUI3KRUXZMHDGtwZIB7` |
| Eingabe (vom Standardzweig) | `behauptungen/b2-symbolschnitt-t-t2-q.md` (19.352 Zeichen), `behauptungen/b1-zaehlschranke-t-t2-q.md` (12.449 Zeichen) |
| Tokens | Eingabe 13.508, Ausgabe 10.045 (davon Denken 5.522) |
| Kosten | 0,25 US-$ (laut OpenRouter) |

### Systemrolle (wörtlich)

> Du bist ein forschender Kombinatoriker mit Erfahrung in Linear-Programming-Schranken der Codierungstheorie.
> Du schreibst Spezifikationen so genau, dass ein Programmierer sie ohne Rückfrage umsetzen kann, und du
> kennzeichnest ehrlich, welche Nebenbedingung bewiesen ist.

### Auftrag (wörtlich)

> Die beiden Dateien sind zwei Beweisketten für untere Schranken von CAN(t, t+2, q), t >= q: B1 (Kugeln,
> Bonferroni, Paarübereinstimmungen) und B2 (Symbolschnitt, besetzte Geraden und Flächen, Lochschranke). B2
> gibt CAN(4,6,4) >= 278 und ist in Lean bewiesen. Beide sind von Hand gewählte Kombinationen einfacher
> Zählungen.
>
> Aufgabe: Entwirf ein lineares (oder ganzzahliges) Programm, dessen Optimum eine untere Schranke für N in
> jedem CA(N; t, t+2, q) ist und das die Zählungen aus B1 und B2 und weitere gültige Ungleichungen GEMEINSAM
> ausnutzt, statt sie einzeln einzusetzen. Ziel ist, dass ein Rechner die beste Kombination findet.
>
> Anforderungen:
> 1. Variablen: genau definiert, so dass ihre Werte an einem konkreten Array ausgerechnet werden können. Die
>    Zahl der Variablen darf nicht mit q^k wachsen; arbeite mit Profilen (zum Beispiel: Anzahl der Flächen je
>    Orientierungstyp mit Belegung m und benutzten Werten a, b; Anzahl besetzter Geraden je Belegung;
>    Überschüsse e der Symbolschnitte je Spalte und Symbol; Zahl der Zeilenpaare mit Abstand 0, 1, 2; Zahl der
>    Wörter nach Überdeckungsgrad d). Sag, welche Symmetrisierung (Mittelung über Spalten und Symbole)
>    zulässig ist und warum.
> 2. Nebenbedingungen: jede als Formel, mit Beweis in wenigen Zeilen und Kennzeichnung BEWIESEN, PLAUSIBEL
>    (Lücke benannt) oder VERMUTUNG. Nur BEWIESENE dürfen in das Hauptprogramm; die anderen kommen in eine
>    getrennte Liste "optional". Jede Nebenbedingung muss einzeln an einem konkreten Array testbar sein.
> 3. Zielfunktion und Ablauf: für gegebenes (t, q) und gegebenes x das Programm auf Zulässigkeit prüfen, die
>    Schranke ist q^t plus das kleinste zulässige x. Sag, ob Ganzzahligkeit der Variablen gebraucht wird und
>    wo sie zusätzlich hilft.
> 4. Zertifikat: Erkläre, wie aus einer dualen Lösung eine von Hand prüfbare Ungleichung (Gewichte mal
>    Nebenbedingungen) wird, und was ein Programm dafür ausgeben muss.
> 5. Prüfe und, wenn richtig, nimm folgende Idee auf: B2 verrechnet in Glied 10 für EINEN Schnitt (Spalte c,
>    Symbol α) die Zeilen außerhalb des Schnitts mit dem Überschuss der n Projektionen T_j und gibt jeder das
>    volle Budget x. Betrachte stattdessen alle q Schnitte einer Spalte c zugleich. Eine Klasse von Zeilen,
>    die auf T_j übereinstimmen, ist eine Fläche des ganzen Arrays mit freien Stellen c und j; sie habe m
>    Zeilen, davon m_α im Schnitt α. Für das Zentrum α kann diese Klasse höchstens m − m_α Belastungen
>    liefern, wenn m_α >= 1, und keine über eine Schnittkugel, wenn m_α = 0. Summiert über alle Zentren α
>    liefert eine Klasse mit σ vertretenen Symbolen also höchstens (σ − 1) m statt q (m − 1). Ist das richtig,
>    und wie lautet die genaue Ungleichung einschließlich der Lochwörter? Wie koppelt man das mit den
>    Flächenprofilen (m, a, b) des ganzen Arrays und der Schnitte?
> 6. Messlatte: Das Optimum darf an keiner Zelle über dem wahren Wert liegen: CAN(2,4,2) = 5, CAN(3,5,2) = 10,
>    CAN(4,6,2) = 21, CAN(5,7,2) = 42, CAN(3,5,3) = 33; CAN(4,6,3) höchstens 111, CAN(4,6,4) höchstens 340. Wenn
>    du für eine Zelle von Hand zeigen kannst, was das Programm mindestens liefert, rechne es vor. Rechnen
>    wird sonst ein Programm auf unserer Seite; behaupte keine Zahlenwerte, die du nicht hergeleitet hast.
> 7. Ehrlichkeit: Wenn du erwartest, dass das Programm kaum über 278 hinauskommt, sag das und begründe es.
>    Erfinde keine Literatur.
>
> Antworte auf Deutsch, höchstens etwa 3500 Wörter. Gliederung: Übersicht, Variablen, Nebenbedingungen
> (Hauptprogramm), optionale Nebenbedingungen, Ablauf und Zertifikat, Antwort zu Punkt 5, Erwartung.

## Einordnung durch den Begleit-Chat

- **Aufbau des Entwurfs:** ein Block für das ganze Array (auf dem Träger, also ohne doppelte Zeilen) und je
  ein Block für jeden Symbolschnitt `(c, α)`. Sechs Familien von Nebenbedingungen, alle vom Modell als
  bewiesen gekennzeichnet; keine optionalen.
- **Punkt 5 (Idee des Begleit-Chats):** Das Modell bestätigt die Zählung `(σ − 1) m` als Zahl der
  Kandidateninzidenzen und gibt die Budgetzeile mit Lochwörtern an. Es warnt, dass der Wechsel zu
  ungewichteten Löchern nur auf dem Träger gilt, und gibt ein Gegenbeispiel für rohe Vielfachheiten.
- **Erwartung des Modells:** Ein Gewinn über 278 sei möglich, aus der Budgetersparnis allein aber nicht zu
  erwarten: Eine mit `q` Zeilen permutationsartig belegte Fläche bedient beide Abschätzungen günstig. Das
  deckt sich mit der eigenen Überschlagsrechnung des Begleit-Chats. Einen Zahlenwert leitet das Modell nicht
  her.
- **Ganzzahligkeit:** Laut Entwurf verliert die lineare Relaxierung die Restklassenwirkung aus B2; deshalb
  der Vorschlag, (1) aus B2 als Vorfilter hinzuzunehmen. Mit Vorfilter liefert das Programm für `(4, 6, 4)`
  per Konstruktion mindestens 278. Offen ist allein, ob es mehr liefert.
- **Gelesen, nicht geprüft:** Der Begleit-Chat hat den Entwurf einmal gelesen und keine der sechs Familien
  nachgerechnet. Die stärkste verfügbare Kontrolle ist die vom Modell selbst genannte: Der Träger jedes
  echten Covering Arrays muss ein zulässiger Punkt sein.
- **Größe:** Ohne Mittelung grob in der Größenordnung von 10^5 Variablen für `(4, 6, 4)` (Schätzung des
  Begleit-Chats, nicht gezählt). Als lineares Programm lösbar; als ganzzahliges Programm ungewiss.

## Bericht

**Ergebnis:** Eine umsetzbare Spezifikation eines linearen bzw. ganzzahligen Programms liegt vor. Ob es für
`(4, 6, 4)` mehr als 278 liefert, ist offen; das Modell selbst erwartet wenig.

**Belege:** `r13-astra-lp-entwurf.md` (Commit `031143c`), diese Notiz.

**Abweichungen und eigene Fehler:** Fremdmodell als Autor (5.6), von Justus entschieden; Anfrage vom
Begleit-Chat, außerhalb einer Runde. Fremdmodell-Anfrage unter Verbrauch in `STATUS.md` nicht nachgetragen.

**Offene Punkte:** Umsetzung, Kontrolle an echten Arrays, Rechnung an den Vergleichszellen und an `(4, 6, 4)`.

**Empfehlung:** eine Rechenrunde mit vorab festgelegter Schwelle (Entscheidung Justus: mindestens 285 für
`(4, 6, 4)`, sonst Meldeweg mit 278).
