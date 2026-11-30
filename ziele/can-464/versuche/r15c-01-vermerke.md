# R15c-01 Vermerke (Entscheidungen Justus, 30.11.2026)

- **A3 (Formel (F) aus B1): geparkt.** Kein Lean dafür. Einschätzung: `versuche/r15b-01-nachtrag.md`, Punkt 5.
- **Paar-LP mit Delsarte-Ungleichungen: nicht weiterverfolgt.** Das LP aus Runde 14 (`rechnung/r14-astra-lp/`,
  Familie 3 mit den Krawtchouk-Ungleichungen) blieb für `(4, 6, 4)` unter B2: 275 gegen 278
  (`versuche/r14-02-astra-lp-rechnung.md`).
- **SDP über Tripel: offen, nicht begonnen.** Kein Auftrag, kein Versuch.

# Teil d) für `q = 5`, zweiter und letzter Versuch (Runde 15c)

**Ergebnis:** Der Lauf hat für jedes `e` einen Wert geliefert, aber keinen brauchbaren: Die Suche hat das
Start-OA praktisch nie verlassen, `H_2` blieb überall 0. Die Lochschranke für `q = 5`, `e > 0` an Mengen fern vom
RS-Array bleibt eine **ungetestete Lücke**. Nach der Regel von Justus gibt es keinen dritten Versuch.

- Code: `rechnung/r15c-d-oa/lokal_oa.py` (aus `r15b-d-lokal/lokal.py`, nur Start und Ausgabe geändert). Start:
  doppelt erweiterter RS-Code `[6, 3, 4]_5` (= `OA(125; 3, 6, 5)`) plus `e` zufällige Wörter. Tauschzüge, simulierte
  Abkühlung auf `H_2`, Halt bei `H_2 > F(e)`.
- Vortest (`vortest.txt`, 0,5 s): Für jedes `e = 1..12` entsteht eine Startmenge mit Stärke 3 und `H_2 = 0`, und ein
  Tauschzug ist möglich.
- Lauf (`lauf_q5.txt`): 19:57:36–20:15:36 UTC (18 Minuten, ein Kern, `timeout 1200` im Aufruf, nicht ausgelöst),
  Startwert 20261130, je `e` drei Starts und 90 s, zusammen gut 10 Millionen Züge. Kein Halt.

| `e` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `F(e)` | 45 | 200 | 465 | 840 | 1325 | 1920 | 2625 | 3440 | 4365 | 5400 | 6545 | 7800 |
| größtes `H_2 / F(e)` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Startwörter am Ende (je Start) | 125, 125, 125 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125 ×3 | 125, 124, 125 |

**Warum der Lauf nichts aussagt:** Solange alle 125 OA-Wörter in der Menge sind, ist jedes Wort im Abstand höchstens 2
von ihr (Runde 15, Teil c: `H_2` des OA ist 0), also `H_2 = 0` von selbst. Ein OA-Wort lässt sich erst streichen, wenn
alle seine 20 Tripel von anderen Wörtern gedeckt sind; dafür braucht es mehrere passende Zusatzwörter gleichzeitig.
Die Suche bewertet nur `H_2`, das auf dem ganzen Weg 0 bleibt; sie hat also kein Gefälle, das vom OA wegführt.
Das ist eine Einschätzung, nicht weiter untersucht.
