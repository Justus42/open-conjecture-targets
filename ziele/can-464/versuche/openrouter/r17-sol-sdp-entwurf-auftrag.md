# Begleitnotiz zum Entwurf einer Tripel-Verschärfung (SDP) von GPT 6.2 Sol (nach Runde 17)

Abgelegt vom Begleit-Chat am 01.12.2026 auf ausdrückliche Bitte von Justus („Go“ zum Vorversuch „SDP über
Tripel“, Stufe 1: eine Sol-Anfrage). Der Entwurf steht wortgetreu in `r17-sol-sdp-entwurf.md` im selben Ordner; die
Bridge hat ihn gespeichert (Commit `29c2c56`).

**Das ist der Entwurf eines Fremdmodells, keine Prüfung und kein Beleg.** Nichts daraus trägt einen Status.
„BEWIESEN“ im Entwurf ist die Selbstauskunft des Modells. Das gilt ausdrücklich auch für die drei Handargumente in
Punkt 6 des Entwurfs, darunter die Behauptung `CAN(4, 6, 4) >= 280`: **unbelegt**, von niemandem nachgerechnet.

## Anfrage

| Angabe | Wert |
|---|---|
| Modell | `openai/gpt-6.2-sol`, Betreiber OpenAI (laut OpenRouter) |
| Weg | Batch `openrouter:batch-1796113745-dFcxikTPPBnwkDsDwWsy`, abgegeben 01.12.2026, 09:29, fertig 09:32 |
| Denkstufe | xhigh, `max_output_tokens` 65.536 |
| Eingelesen | vier Dateien, 67.606 Zeichen, Stand `main @ 37720c8`: `versuche/openrouter/r13-astra-lp-entwurf.md`, `rechnung/r14-astra-lp/astra_lp.py`, `versuche/r14-02-astra-lp-rechnung.md`, `behauptungen/b2-symbolschnitt-t-t2-q.md` |
| Tokens | Eingabe 24.475, Ausgabe 17.969 (davon Denken 13.752), gesamt 42.444 |
| Kosten | 0,11 US-$ laut OpenRouter |
| Datenregel | Batch: kein Training, kein ZDR, 30 Tage gespeichert, USA |

**Fehlversuch davor:** Dieselbe Anfrage als Sofort-Auftrag mit `save_to` lief um etwa 09:20 in die Zeitgrenze der
Bridge (230 s). Der Zweig wurde angelegt, eine Antwort wurde nicht gespeichert. Ob OpenRouter dafür etwas
berechnet hat, ist **unbekannt**.

## System-Rolle

```
Du bist ein sorgfältiger Mathematiker für Kombinatorik und konvexe Optimierung. Du schreibst einen Bauplan für einen anderen Bearbeiter. Du kennzeichnest jede Aussage als BEWIESEN, PLAUSIBEL oder UNSICHER und behauptest nichts ohne Begründung.
```

## Auftrag

```
Thema: untere Schranken für Covering Arrays CAN(t, k, q) mit k = t + 2. Angehängt sind (a) der Entwurf eines linearen Programms, (b) das Programm dazu, (c) die Ergebnisnotiz mit Tabelle, (d) die Beweiskette B2 mit der Ungleichung (1).

Befund bisher: Das LP (Familien 1 bis 6, darunter die Delsarte-Ungleichungen für die Abstandsverteilung der Zeilen) bleibt an mehreren Zellen unter der Wahrheit oder unter (1): (4,6,2) LP 20, wahr 21; (3,5,3) LP 30, (1) gibt 32, wahr 33; (4,6,4) LP 275, (1) gibt 278.

Auftrag: Entwirf die nächste Stufe, eine Verschärfung um Bedingungen auf Tripeln von Zeilen (semidefinite Programmierung im Sinn von Schrijver bzw. Gijswijt, Schrijver, Tanaka), angepasst an Covering Arrays. Beachte die Unterschiede zu Codes: Zeilen dürfen mehrfach vorkommen, es geht um Überdeckung statt Packung, die Zeilenzahl N = q^t + x ist ein Parameter, und gefragt ist wie im LP die Zulässigkeit für gegebenes x.

Liefere einen Bauplan, kein fertiges Programm:
1. Variablen (Zählgrößen für Tripel-Konfigurationen), Symmetriereduktion, positiv semidefinite Blöcke, mit Formeln für Blockgrößen und Variablenzahl in Abhängigkeit von (t, q).
2. Für jede neue Familie von Bedingungen eine Begründung, warum jedes Covering Array (Zeilen mit Vielfachheit) einen zulässigen Punkt liefert. Kennzeichne jede Familie als BEWIESEN, PLAUSIBEL oder UNSICHER.
3. Einbettung: Wie liegen die Familien 1 bis 6 des vorhandenen LP im neuen Programm, so dass der neue Wert nie unter dem LP-Wert liegt?
4. Größen für die Zellen (2,4,2), (3,5,2), (4,6,2), (3,5,3), (4,6,3), (4,6,4): Variablenzahl und Blockgrößen. Empfehlung für die Numerik in Python (per pip installierbar), Toleranzen, und wie man "unzulässig für x" belastbar von "numerisch unklar" trennt.
5. Kontrollen, die die Umsetzung bestehen muss: nie über den wahren Werten 5, 10, 21, 33 der ersten vier Zellen; nie unter den LP-Werten 5, 10, 20, 30, 92, 275.
6. Ehrliche Erwartung: Schließen die Tripel-Bedingungen die Lücke bei (4,6,2) und (3,5,3)? Was erwartest du bei (4,6,4)? Mit Begründung.
7. Falls der volle Ansatz zu schwer ist: die einfachste korrekte Tripel-Verschärfung, die sich in einer Sitzung umsetzen lässt, und um wie viel schwächer sie vermutlich ist.
8. Welche einzelne Tripel-Ungleichung würdest du als Kandidaten für einen Beweis von Hand ansehen, falls das Programm einen Gewinn zeigt?

Ausgabe auf Deutsch, gegliedert nach den Punkten 1 bis 8, höchstens 2500 Wörter, Pseudocode erlaubt.
```

## Einordnung des Begleit-Chats (nur überflogen, nichts nachgerechnet)

- Zum reinen SDP-Gewinn schreibt der Entwurf selbst „UNSICHER“ (Punkt 6).
- Punkt 6 enthält stattdessen drei Handargumente vom Typ Starrheit: Ausschluss von 20 bei `(4,6,2)`, von 32 bei
  `(3,5,3)` (beide Werte sind als wahr bekannt) und von 278 und 279 bei `(4,6,4)`.
- Punkt 7 nennt eine Variante für eine Sitzung, Punkt 8 eine einzelne Ungleichung, die ohne neue Variable in das
  vorhandene LP passt.
