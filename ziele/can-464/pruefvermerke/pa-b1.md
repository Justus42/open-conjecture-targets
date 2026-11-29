# Prüfvermerk A zu B1 (Zählschranke `CAN(t, t + 2, q)`)

Prüfer A, 29.11.2026. Geprüft: `ziele/can-464/behauptungen/b1-zaehlschranke-t-t2-q.md` auf `main`,
Commit `be1a586`. Gelesen nur diese Datei und `PROTOKOLL.md` Abschnitt 5 (Positivliste). Kein
Projektgedächtnis eingeblendet. Keine Literatur, kein Fremdmodell, keine Subagenten.

Dieser Vermerk ist eine Prüfung der Prosa-Kette. Er ersetzt nicht die Prüfung nach 5.1 (Lean) oder 5.2
(zwei unabhängige Programme); einen Status setzt nur der Koordinator.

## Ergebnis

Alle Glieder 0 bis 16 gelten. Ich habe keinen logischen Fehler und keine tragende Lücke gefunden. Die
Rechnungen in 14 bis 16 stimmen, auch nachgerechnet. Die Gegenbeispielsuche für Glied 4, 5 und 10 an
kleinen Fällen war erfolglos (Belegart: Suche bzw. für die erschöpfenden Gitter voll für genau diese
Parameter). Zwei formale Schönheitsfehler ohne Folgen für die Gültigkeit (unten, Hinweise H1 und H2).

## Urteil je Glied

| Glied | Urteil | Begründung |
|---|---|---|
| 0 | gilt (H1) | Definitionen klar; doppelte Zeilen ausdrücklich erlaubt, Zählung über Indizes. `CAN` selbst ist nicht definiert (H1). |
| 1 | gilt | `r_i` plus `k(q − 1)` Wörter mit genau einer Abweichung, alle verschieden. |
| 2 | gilt | `n − C(n,2)` ist `0, 1, 1` für `n = 0, 1, 2` und `n(3 − n)/2 <= 0` für `n >= 3`; Zählung über `w` korrekt, Duplikate unschädlich. Zusätzlich 2000 Zufallsfamilien mit Duplikaten ohne Verstoß. |
| 3 | gilt | Direkte Anwendung von 1 und 2. |
| 4 | gilt | Vorbemerkung korrekt (eine Abweichung außerhalb `D` verbraucht das Budget gegen beide Zeilen). Fälle `d = 1, 2` sauber hergeleitet. Erschöpfend nachgerechnet, siehe unten. |
| 5 | gilt | `r_i|T = r_j|T` genau dann, wenn `T ∩ D = ∅`; Zählung `C(k − d, t)`, Werte für `k = t + 2` richtig. Erschöpfend nachgerechnet. |
| 6 | gilt | Je Abstand wird nur `c <=` des passenden Bruchs bzw. `c <= 1/2` benutzt. |
| 7 | gilt (H2) | `C/b >= 1/2` ⇔ `(t + 2)(t + 2 − q) >= 1` ⇔ `q <= t + 1` (Ganzzahligkeit korrekt genutzt). Gitter `t < 60`, `q < 3t + 10` nachgerechnet. Wortwahl „Startlinie“ siehe H2. |
| 7a | gilt | `(t+1)/q > 1`, `(t + 2)(t + 2 − q) >= 2(t + 2) >= 8`. Die Bemerkung stimmt: für `q > t + 1` ist (S) bei `x = 0` erfüllt, für `q = t + 1` ist `D = 0`. |
| 8 | gilt | Summe von 6, dann 3; `c > 0`, da alle drei Kandidaten positiv sind. |
| 9 | gilt | Standard-Doppelzählung über (`{i, j}`, `T`); Duplikate auf beiden Seiten gleich. An allen geprüften Feldern `A` beidseitig berechnet, stets gleich. |
| 10 | gilt | `m_{T,u} >= 1`, `Σ m = N`; `f(a + b) − f(a) − f(b) = ab` nachgerechnet; Induktion korrekt. Gegenbeispielsuche erfolglos, siehe unten. |
| 11 | gilt | Anzahl der `t`-Mengen ist `C(k, t) = C`. |
| 12 | gilt | 8 und 11 verketten sich über dasselbe `A`. |
| 13 | gilt | Mit `c = 1/2`, mal 2, `N = q^t + x`: genau (F). |
| 14 | gilt | `b − q^2 = (q − 1)(t + 1 − q)` nachgerechnet; `g(x) = Cx(x + 1) − bx − D` ist (F) umgestellt; Konvexitätsschluss korrekt, Voraussetzung `D > 0` wird für `g(0) < 0` gebraucht und ist genannt. |
| 15 | gilt | `b = 19`, `C = 15`, `D = 768`, `g(7) = −61`, `g(8) = 160`. Kleinstes `x` mit `g(x) >= 0` ist 8, also `N >= 264`. Von Hand und im Programm. |
| 16 | gilt | `b = 29`, `C = 21`, `D = 12500`, `g(24) = −596`, `g(25) = 425`. Kleinstes `x` ist 25, also `N >= 3150`. Von Hand und im Programm. |

## Nachrechnung 14 bis 16 (von Hand)

- 15: `15 · 7 · 8 = 840`, `19 · 7 = 133`, `840 − 133 − 768 = −61`. `15 · 8 · 9 = 1080`, `19 · 8 = 152`,
  `1080 − 152 − 768 = 160`. `D`: `19 · 256 = 4864`, `4^6 = 4096`, Differenz `768 = 256 · 3 · 1`.
- 16: `21 · 24 · 25 = 12600`, `29 · 24 = 696`, `12600 − 696 − 12500 = −596`. `21 · 25 · 26 = 13650`,
  `29 · 25 = 725`, `13650 − 725 − 12500 = 425`. `D`: `29 · 3125 = 90625`, `5^7 = 78125`, Differenz
  `12500 = 3125 · 4 · 1`.

## Gegenbeispielsuche und Kontrollen

Programm: `ziele/can-464/pruefvermerke/pa_b1_check.py` (Python 3.13, exakte Ganzzahl- und
Bruchrechnung, Zufallssaat 20261129). Lauf 29.11.2026 19:43:58 bis 19:44:12 UTC, 14 s auf 1 Kern,
Ergebnis `FAILURES: 0`.

- **Positivkontrolle:** Erschöpfende Suche über alle Multimengen von Zeilen für `(t, k, q) = (2, 4, 2)`
  findet kein CA mit `N = 4` und 16 mit `N = 5`, also `CAN(2, 4, 2) = 5`. Das ist der bekannte Wert
  (Kleitman–Spencer; aus meinem Gedächtnis, hier nicht nachgeschlagen). Die Schranke liefert ebenfalls 5.
- **Glied 4:** alle geordneten Wortpaare für `k <= 5`, `q <= 4` (15 Gitter, bis `4^5`), `|B_i ∩ B_j|`
  direkt gezählt: 0 Abweichungen. Negativkontrolle (falscher Wert `I = 1` bei `d = 2`): 1944 Treffer,
  schlägt an.
- **Glied 5:** alle geordneten Paare für `t = 1, 2, 3`, `k = t + 2`, `q <= 4` (bei `t = 3`: `q <= 3`),
  137 315 Paare: 0 Abweichungen. Negativkontrolle (falsche Formel `C(k − d, t − 1)`) schlägt an.
- **Glied 10 (und 3, 8, 9, 11, (S)):** an echten CAs geprüft, nicht nur an Zahlvektoren:
  erschöpfend alle CA-Multimengen für `(2, 4, 2)` mit `N = 5, 6` und `(1, 3, 3)` mit `N = 3..5`
  (zusammen 34 582 Felder), dazu 1060 zufällig erzeugte CAs für `(3,5,2)`, `(2,4,3)`, `(3,5,3)`,
  `(2,4,4)`, `(1,3,5)` mit bis zu 4 Zusatz- bzw. Doppelzeilen, dazu OA(9; 2, 4, 3) mit 0 bis 4
  Doppelzeilen (der Grenzfall für Glied 10). Kein Verstoß. Negativkontrolle: 5 gleiche Zeilen (kein CA)
  verletzen Glied 10 und 11, schlägt an.
- Belegart: für die genannten Gitter in Glied 4 und 5 „voll“ (nur für diese Parameter), sonst „Suche“.

Nebenbei ausgegeben (nicht Auftrag): Schranke für `(3,5,2)` ist 10, für `(3,5,3)` ist 30. Dass
`CAN(3,5,2) = 10` bekannt ist und `(3,5,3)` bekannt bei 33 liegt, weiß ich nur aus dem Gedächtnis;
**unbelegt**. Ein Widerspruch zu bekannten Werten ist mir nicht aufgefallen.

## Hinweise (keine Lücken)

- **H1:** `CAN(t, k, q)` wird in den Folgerungen 2 und 3 benutzt, aber in Glied 0 nicht definiert. Gemeint
  ist offensichtlich das kleinste `N`, für das ein `CA(N; t, k, q)` existiert; dann folgen 2 und 3 sofort
  aus Glied 14. Für eine Lean-Fassung muss die Definition aus formal-conjectures wörtlich genommen und
  verglichen werden (5.1 Punkt 3); das habe ich nicht geprüft, sie lag nicht auf meiner Positivliste.
- **H2:** Glied 7 spricht von „den beiden Bedingungen aus der Startlinie“. Der Begriff ist in der Datei nicht
  erklärt (Bezug nach außen). Inhaltlich ohne Folgen, die Aussage steht vollständig im Glied.

## Bericht

**Ergebnis:** Die Kette B1 hält in allen 17 Gliedern (0 bis 16); `CAN(4,6,4) >= 264` und
`CAN(5,7,5) >= 3150` folgen, soweit eine Prosaprüfung das zeigen kann. Keine Gegenbeispiele.

**Belege:** dieser Vermerk und `pa_b1_check.py` auf Zweig `claude/project-thread-jgubc1`; Lauf lokal
(kein Actions-Lauf), 14 s.

**Abweichungen und eigene Fehler:** Zweigname folgt der Vorgabe der Plattform, nicht dem Schema
`can-464/…` aus `CLAUDE.md` Punkt 4; der PR-Titel beginnt mit `can-464/PA-B1`. Werte aus der Literatur
nur aus dem Gedächtnis, als unbelegt markiert.

**Offen:** Prüfung nach 5.1 (Lean, wörtlicher Vergleich mit formal-conjectures) und, falls die Zahlen als
endliche Werte gemeldet werden, 5.2. Die Prosaprüfung ersetzt beides nicht.

**Empfehlung:** weiter (Formalisierung in Lean).
