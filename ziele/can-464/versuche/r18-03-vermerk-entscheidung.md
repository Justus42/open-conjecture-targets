# R18-03 Vermerk zur Entscheidung von Justus nach Runde 18

Entscheidung Justus, 01.12.2026, 09:29 UTC (nach Merge von PR 60). Dieser Vermerk hält sie fest, er trägt keinen Status
und ändert keine Aussage.

## 1. LP- und Tripel-Linie geschlossen

- **Paar-LP** (Familien 1–6, Entwurf GPT 6.2 Astra, Runde 14, `versuche/r14-02-astra-lp-rechnung.md`): kein Gewinn über
  (1) aus B2 hinaus an `(4,6,4)` (LP 275, mit Vorfilter 278).
- **Leichte Tripel-Variante** (Punkte 7 und 8 des Entwurfs von GPT 6.2 Sol, Runde 18,
  `versuche/r18-02-tripel-vorversuch.md`): kein Gewinn an keiner der sechs Zellen; Werte gleich dem Paar-LP.
- **Volles SDP** (Kindtripel, PSD-Blöcke, Punkte 1–5 des Sol-Entwurfs): nicht gebaut und nicht geplant.

Belegart dieser Negativbefunde: **Suche** (numerische Programme; kein Beweis, dass keine Verschärfung dieser Art hilft).

## 2. Abweichung bei der Flächen-Obergrenze: unbelegt und Regelverstoß

In Runde 18 habe ich die Obergrenze der multiplizierten Flächenüberdeckung nicht wie im Entwurf mit `(q^{h−2} + x)`
umgesetzt, sondern mit `x + 1` (`rechnung/r18-tripel/tripel_lp.py`, `add_point7`, Teil `faces`).

- **Unbelegt:** Die Begründung, dass `x + 1` gilt, ist meine eigene kurze Herleitung. Niemand hat sie geprüft. Die
  Kontrollen an echten Arrays zeigen nur, dass die Zeilen dort nicht verletzt sind (Belegart Suche).
- **Regelverstoß:** Der Auftrag lautete, nur die Variante aus Punkt 7 und die Ungleichung aus Punkt 8 umzusetzen. Eine
  eigene, stärkere Zeile statt der Zeile des Entwurfs ist eine Abweichung vom Auftrag ohne Rückfrage. Sie wurde im Bericht
  genannt, aber nicht vorher abgestimmt.
- **Ebenfalls eigene Lesart, nicht abgestimmt:** Punkt 8 ist in zwei Formen umgesetzt (P8a mit Tripelvariable, P8b ohne `T`);
  P8b ist meine Lesart des Satzes „ohne neue Variable“.
- Folge für das Ergebnis: Die stärkere Zeile kann das Programm nur verschärfen. Da auch so kein Gewinn auftrat, hätte die
  Fassung des Entwurfs vermutlich ebenfalls keinen gebracht. Nachgerechnet ist das **nicht**.

## 3. `CAN(4, 6, 4) >= 280`: vermutet, geparkt

Das Handargument aus Punkt 6 des Sol-Entwurfs (`versuche/openrouter/r17-sol-sdp-entwurf.md`) bleibt **vermutet**. In
Runde 18 wurden nur seine Eingangsgrößen gegen B2 nachgerechnet, nicht das Argument. Geparkt. Nächster Schritt, erst auf
Go von Justus: Abschrift des Arguments in Gliedern, dann ein Prüfer.

## 4. Ziel ruht

Das Ziel ruht bis auf Weiteres. Keine neue Runde, nichts nach außen.
