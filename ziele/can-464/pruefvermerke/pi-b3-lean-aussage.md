<!-- Prüfvermerk I, Runde 17 (01.12.2026). Eigener Kontext, nur mit Positivliste, ohne Herkunft und ohne erwünschtes
Ergebnis. Positivliste (Kopien im Prüferordner der Sitzung, Inhalt wörtlich):
1. PROTOKOLL.md, Abschnitt 5 (Zeilen 80–121, main @ 2cb8e99)
2. behauptungen/b3-radius2-q-ungerade.md, Zeilen 1–57 (Kopf, Satz B3, Glied 0) und 241–254 (Glied 10), main @ 2cb8e99
3. lean/Can464/B3Challenge.lean, main @ 2cb8e99 (SHA-256 b8853fdd…83d4)
4. Ausgabe des B3-Schritts aus Lauf 21 (runs/46581925351), abgelegt als versuche/r17-lauf21-b3-schritt.txt
Pfade im Text unten beziehen sich auf den Prüferordner der Sitzung; das Rechenskript liegt hier als pi_b3_nachrechnen.py. -->

# Prüfvermerk: Lean-Aussagen zu B3 gegen Satz B3, Glied 0 und Glied 10

## Urteil

Alle fünf Aussagen stimmen inhaltlich mit Satz B3, Glied 0 und Glied 10 überein: **B3Bound**, **B3StrictMono**, **B3Cell253**, **B3Cell475** und **B3Cell697**. Dasselbe gilt für die Definitionen IsCoveringArray, lhsB3 und rhsB3. Ich habe nur harmlose Abweichungen gefunden. Keine davon macht eine Aussage schwächer oder stärker. Laut Lauf 21 (Schritt 12) werden alle fünf Aussagen an Theoreme gebunden, die nur `propext`, `Classical.choice` und `Quot.sound` brauchen. Die Prüfsumme von Datei 3 stimmt mit dem Lauf überein. Punkt 5.1.3 ist **nicht erfüllt**: Die Aussage stammt nach eigener Angabe nicht aus formal-conjectures.

## Tabelle Zeile für Zeile

| # | Prosa (Satz B3 / Glied 0 / Glied 10) | Lean (B3Challenge.lean) | Befund |
|---|---|---|---|
| 1 | Alphabet `Q = {0,…,q−1}` | `Fin q` | gleich |
| 2 | CA ist eine Folge `w_1..w_P` in `Q^h`, Zeilen zählen als Indizes, wiederholte Zeilen erlaubt | `A : Fin N → Fin k → Fin q`, beliebige Funktion | gleich (gleiche Wörter an verschiedenen Indizes sind möglich) |
| 3 | Für jede `v`-elementige Spaltenmenge `T` und jedes `z ∈ Q^v` gibt es ein `i` mit `w_i|_T = z` | `∀ T : Finset (Fin k), T.card = t → ∀ u : T → Fin q, ∃ i : Fin N, ∀ c : T, A i c = u c` | gleich. Harmlose Formabweichung: In der Prosa ist `z` ein `v`-Tupel, in Lean ist `u` nach den Spalten von `T` indiziert. Über die Ordnung der Spalten entsprechen sich beide eins zu eins. |
| 4 | `q >= 3` ist eine ungerade **ganze** Zahl | `q : ℕ`, `3 ≤ q`, `Odd q` | gleich (wegen `q >= 3` macht ℕ statt ℤ keinen Unterschied) |
| 5 | `t = q − 1`, `k = q + 2` | `IsCoveringArray N (q - 1) (q + 2) q A`, `Fin (q + 2)` | gleich. `q - 1` ist eine Subtraktion in ℕ, wegen `q ≥ 3` wird nicht abgeschnitten. |
| 6 | „Für jedes `CA(N; t, k, q)`, auch mit wiederholten Zeilen“ | `∀ (q N : ℕ) … ∀ A, IsCoveringArray … →` | gleich |
| 7 | `N = q^t + x` mit ganzem `x >= 0` | erstes Konjunkt `q ^ (q - 1) ≤ N` (in ℕ) | gleich. `x` wird nicht als eigene Variable eingeführt. |
| 8 | `x := N − q^t` | `(N : ℤ) - (q : ℤ) ^ (q - 1)` in ℤ | gleich. Gerechnet wird in ℤ, also ohne abgeschnittene ℕ-Subtraktion. Im #print steht `↑q ^ (q-1)`, also `(↑q)^…`; das ist derselbe Wert wie `↑(q^…)`. |
| 9 | `n = k − 1 = q + 1`, `C(n, 2) − 1` | `(((q + 1).choose 2 : ℕ) : ℤ) - 1` | gleich. `n` wird direkt eingesetzt. Die Subtraktion geschieht in ℤ, ist aber wegen `C(q+1,2) ≥ 6` ohnehin unkritisch. |
| 10 | `y = floor(x/q)` | `x / (q : ℤ)` (ganzzahlige Division in ℤ) | gleich im benutzten Bereich. Siehe Hinweis A. |
| 11 | `q(3q − 4)·y²` | `(q:ℤ) * (3*(q:ℤ) - 4) * y ^ 2` | gleich. Rechnung in ℤ, Exponent 2. |
| 12 | `− (2q − 1)·y` | `- (2*(q:ℤ) - 1) * y` | gleich. Der Ausdruck wird als `(a + b) − c` gelesen, das stimmt mit der Prosa überein. |
| 13 | rechte Seite `q^(q−2)·(q − 1)` | `(q:ℤ) ^ (q - 2) * ((q:ℤ) - 1)` | gleich. `q - 2` ist eine Subtraktion in ℕ im Exponenten, wegen `q ≥ 3` wird nicht abgeschnitten. |
| 14 | `(B3)`: `L(x) >= rechte Seite` | `rhsB3 q ≤ lhsB3 q x` | gleich |
| 15 | `L` ist auf den ganzen Zahlen `x >= 0` streng steigend (für ungerades `q >= 3`) | `∀ q, 3 ≤ q → Odd q → StrictMonoOn (lhsB3 q) (Set.Ici (0:ℤ))` | gleich |
| 16 | `CAN(2, 5, 3) >= 11` | `∀ N A, IsCoveringArray N 2 5 3 A → 11 ≤ N` | gleich. Die Reihenfolge `(t,k,q)` ist richtig. „CAN ≥ b“ ist hier als „jedes CA hat mindestens b Zeilen“ formuliert, das ist gleichwertig. |
| 17 | `CAN(4, 7, 5) >= 640` | `IsCoveringArray N 4 7 5 A → 640 ≤ N` | gleich |
| 18 | `CAN(6, 9, 7) >= 117852` | `IsCoveringArray N 6 9 7 A → 117852 ≤ N` | gleich |
| 19 | Glied 0: `s`, `m`, `δ`, `B_1`, `S_2`, `V`, `d_2`, `H_2`, `P_δ`, `m_{B,z}`, `z_{B,z}`, `m_{A,z}`, `r_{A,z}`, `Q_3`, `Q_2` | nicht vorhanden | Diese Begriffe sind Hilfsgrößen des Beweises und kommen in der Aussage von Satz B3 nicht vor. Dass sie fehlen, ändert die Aussage nicht. |
| 20 | Glied 10 ist eine Tabelle mit `x_0` und `L(x_0−1)`, `L(x_0)` | nicht formalisiert. Nur die Endschranken stehen in den Cell-Aussagen. | Die Zwischenwerte sind keine Teile der Aussage. Die Cell-Aussagen werden eigenständig gestellt, nicht aus B3Bound abgeleitet. Das ist gleich stark wie das „Insbesondere“ im Satz. |

**Hinweis A (Division).** Laut Kommentar in der Datei ist `x / q` die Division `Int.ediv`. Aus den vier Dateien kann ich nicht feststellen, welche Division Lean für `/` auf ℤ wirklich benutzt, und der #print zeigt nur `/`. Für die Aussage spielt das keine Rolle. B3StrictMono betrachtet nur `x ≥ 0`. In B3Bound ist `x ≥ 0` durch das erste Konjunkt gesichert, das ebenfalls behauptet wird. Für `x ≥ 0` und `q > 0` liefern Abrunden (floor), Abschneiden und euklidische Division denselben Wert. Ich habe das für `q = 1..29` und `x = 0..1999` nachgerechnet. Belegart: Herleitung.

**Hinweis B (`let`/`have`).** In der Datei steht `let y := …`, im #print erscheint `have y := …`. Das ist eine Druckform von Lean für eine nicht abhängige lokale Definition. Der Wert ist derselbe, die Aussage bleibt gleich. Belegart: Herleitung.

**Nachrechnung Glied 10** (Skript `/tmp/claude-0/-home-user/77160513-0ffc-5526-ae65-277d245f8276/scratchpad/pruefer-i/nachrechnen_b3.py`, nur Standardbibliothek). Alle Tabellenwerte werden genau wiedergefunden:

- `q=3`: Koeffizienten 5, 15, 5; rechte Seite 6; `L(1)=5`, `L(2)=10`; `x_0=2`; `9+2=11`.
- `q=5`: Koeffizienten 14, 55, 9; rechte Seite 500; `L(14)=398`, `L(15)=678`; `x_0=15`; `625+15=640`.
- `q=7`: Koeffizienten 27, 119, 13; rechte Seite 100842; `L(202)=98386`, `L(203)=105183`; `x_0=203`; `117649+203=117852`.

Zusätzlich habe ich die strenge Monotonie stichprobenhaft geprüft: ungerade `q = 3..39`, `x = 0..5000`. Das ist eine Suche und kein Beweis. Die Negativkontrolle hat angeschlagen, eine fallende Funktion wird erkannt. Aus B3Bound und B3StrictMono folgen die drei Cell-Aussagen mit diesen Zahlen.

## Befunde zum Lauf (Datei 4)

1. **Prüfsumme:** `sha256sum B3Challenge.lean` ergibt bei mir `b8853fdd5bbeb57a3d9f6f521363c72437b4efcd64a9d8ce5a1eaa706e1e83d4`. Das ist dieselbe Zeile wie im Lauf für `Can464/B3Challenge.lean`. Der Schritt druckt die Prüfsumme nur aus und vergleicht sie mit keinem Sollwert. Den Vergleich habe ich hier gemacht.
2. **#print gegen Datei 3:** Alle acht ausgegebenen Fassungen (IsCoveringArray, lhsB3, rhsB3 und die fünf Aussagen) stimmen mit Datei 3 überein. Die Unterschiede sind nur Druckform: Typangaben wie `(1 : ℕ)` wegen `pp.numericTypes`, `↥T`/`↑c` als Koerzionen und `have` statt `let`.
3. **Bindung:** Die fünf Zeilen `example : Can464.B3.<Aussage> := Can464.B3.<theorem>` decken alle fünf Aussagen ab. Hätte ein Theorem einen anderen Typ, gäbe es einen Fehler, und der Schritt bräche mit `FAIL` ab. Der Schritt meldet 5 Axiomlisten und keinen Fehler.
4. **Axiome:** Bei allen fünf Theoremen stehen nur `propext`, `Classical.choice` und `Quot.sound`. Es gibt kein `sorryAx`, also hängt kein `sorry` an diesen fünf Theoremen. Es gibt kein `Lean.ofReduceBool`, also wurde kein `native_decide` benutzt. Es gibt kein eigenes `axiom`. Belegart: Herleitung. Sie beruht darauf, dass diese Konstrukte in `#print axioms` erscheinen würden.

**Was der Schritt belegt**, falls die Abschrift echt ist: Unter `main @ 2cb8e99` gibt es in der Umgebung von `Can464.B3Challenge` und `Can464.B3Chain` Theoreme mit genau den fünf geprüften Typen. Sie brauchen nur die drei Standardaxiome. Damit sind 5.1.1 (ohne `sorry`, in Actions) und 5.1.2 für diese fünf Theoreme gestützt.

**Was der Schritt nicht belegt:**

- dass der Beweis inhaltlich nachvollziehbar ist. Er liegt mir nicht vor. Für 5.1 ist das aber auch nicht nötig.
- dass der Lauf wirklich aus einem frischen Checkout stammt und erfolgreich war. Das sagt nur der Kopf der Abschrift. Die Build-Schritte und den Lauf selbst habe ich nicht gesehen.
- dass `B3Chain.lean` wirklich `Iff.rfl` gegen `Can464.IsCoveringArray` zeigt.
- dass die Aussage mit formal-conjectures übereinstimmt.

**Bewertung gegen 5.1:**

- 5.1.1: gestützt, soweit die Abschrift reicht.
- 5.1.2: erfüllt.
- 5.1.3: **nicht erfüllt.** Die Datei sagt selbst: „our own formalisation, not copied from formal-conjectures“. Einen Commit von formal-conjectures gibt es nicht. Der Vergleich Zeile für Zeile, den ich hier gemacht habe, geht gegen die Prosa-Behauptung und nicht gegen formal-conjectures. Ob das als Ersatz zählt, muss jemand anderes entscheiden.
- 5.1.4: Dieser Vermerk deckt den Vergleich der Aussagen und die Auswertung des Laufs ab. Den Beweis habe ich nicht geschrieben und nicht gesehen.

## Was ich nicht prüfen konnte

- Den Lauf selbst. Ich habe nur eine Abschrift von Schritt 12 und keinen Webzugriff. Ob der Lauf echt ist, ob er erfolgreich war und ob er von einem frischen Checkout lief, bleibt offen.
- Ob Datei 3 dem Stand auf `main @ 2cb8e99` entspricht. Belegt ist nur, dass die Prüfsumme mit der Abschrift übereinstimmt.
- `B3Chain.lean`, `B3Count.lean`, `Challenge.lean` und den Beweis.
- Welche Division Lean für `/` auf ℤ benutzt (siehe Hinweis A). Für die Aussage ist das ohne Folge.
- Ob die Prosa-Behauptung B3 mathematisch stimmt, also die Glieder 1 bis 9. Das war nicht gefragt und liegt mir nicht vor.

## Belegart je Teil

| Teil | Belegart |
|---|---|
| Vergleich Lean ↔ Prosa (Tabelle) | Herleitung (Lesen und Vergleich, nicht formal geprüft) |
| Zahlenwerte Glied 10 | voll (genau nachgerechnet, Python) |
| strenge Monotonie von `L` | Suche (Stichprobe). Der Beweis liegt in Lean, falls der Lauf echt ist. |
| floor = Division für `x ≥ 0` | Suche (Stichprobe) und Herleitung |
| Prüfsumme Datei 3 = Lauf | voll (Vergleich der Zeichenkette) |
| Bindung und Axiome | Herleitung aus der Abschrift des Laufs. Den Lauf selbst habe ich nicht gesehen. |

## Abweichungen und eigene Fehler

- Ich habe nur die vier Dateien der Positivliste gelesen. Zusätzlich habe ich ein eigenes Rechenskript angelegt und ausgeführt: `nachrechnen_b3.py` im Prüferordner.
- Die Aussage zur Division in Lean (Hinweis A) stützt sich auf mein Vorwissen und nicht auf eine Datei. Für das Urteil ist sie ohne Folge, weil sie nur Bereiche mit `x ≥ 0` betrifft.
- Eigene Fehler sind mir nicht bekannt.

## Eingeblendete Inhalte außerhalb der Positivliste

Mir wurde die Projektdatei `CLAUDE.md` eingeblendet, also die Arbeitsregeln für Sitzungen. Sie enthält keine Befunde, keinen Status und kein erwünschtes Ergebnis zu B3. Projektgedächtnis, `STATUS.md`, `versuche/` und `pruefvermerke/` wurden mir nicht eingeblendet.
