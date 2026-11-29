# Prüfvermerk C: Lean-Aussage `Challenge.lean` gegen B1 (Fassung 2) und Steckbrief

Prüfer C, 29.11.2026, 22:05 bis 22:30 UTC. Kein Fremdmodell, keine Subagenten.

## Urteil

Die Aussage-Datei sagt für Glied 0, Folgerung 1, Folgerung 2, Folgerung 3 und den Steckbrief
dasselbe wie B1. Sie ist **nicht leer erfüllbar** und **nicht stärker** als B1. Sie ist an genau
einer Stelle **schwächer** als B1: Der allgemeine Satz (S) für `q > t + 1` ist nicht formalisiert
(Befund 1). Für die Zielzellen `(4, 6, 4)` und `(5, 7, 5)` spielt das keine Rolle.

Einschränkung: Lean konnte ich nicht bauen (Befund 7). Das Urteil beruht auf Lesen, nicht auf einem
Lauf. Wie Lean die Zeilen tatsächlich elaboriert, ist von mir **unbelegt**.

## Gelesen (nur Positivliste)

Zweig `claude/project-thread-pwe4wf`, Commit `1f5d51f52134f6839a9a688add19eac55307a973`.

| Datei | SHA-256 |
|---|---|
| `ziele/can-464/lean/Can464/Challenge.lean` | `0e2e68192895a70720e833c2af99799f7dd25804a564e3dd32374899de5dd2aa` |
| `ziele/can-464/behauptungen/b1-zaehlschranke-t-t2-q.md` | `17d4d1cf21509492cb24e1c4b8afdde6f1ee5743e452bfb39c4ff9fb7b035f68` |
| `ziele/can-464/ZIEL.md` (nur Abschnitt „Steckbrief“; ein `grep` nach „Steckbrief“ zeigte zusätzlich Zeile 87) | `24b61212139396d194133f30b34a937567a90e0aef757c0de5c408dab6de0914` |
| `PROTOKOLL.md` (nur Abschnitt 5) | `311fd311970eff5480afdbcd9beaa4f20e715bc4876b8e5c2aefcfc54967935e` |

Zusätzlich gelesen, um bauen zu können: `ziele/can-464/lean/lean-toolchain` und `lakefile.toml`
(Lean `v4.35.0`, Mathlib `v4.35.0`). Beim Anlegen des Zweigs hat `ls` die Dateinamen in
`lean/Can464/` und `pruefvermerke/` angezeigt; geöffnet habe ich davon nichts. Ins Projektgedächtnis
wurde mir nichts eingeblendet.

## Abgleich Zeile für Zeile

### Glied 0 gegen `IsCoveringArray` (Zeilen 38 bis 40)

| B1 | Lean | Urteil |
|---|---|---|
| 0.1 Zeilen `r_1, …, r_N` in `[q]^k`, `[q] = {0, …, q − 1}` | `A : Fin N → Fin k → Fin q` | gleich |
| 0.1 Spalten `{1, …, k}` | `Fin k = {0, …, k − 1}` | nur Umbenennung, gleich |
| 0.1 jede `t`-Teilmenge `T` der Spalten | `∀ T : Finset (Fin k), T.card = t →` | gleich; alle `t`-Mengen, keine Auswahl |
| 0.1 jedes `u in [q]^t` | `∀ u : T → Fin q` | gleich: Funktionen auf den `t` Spalten von `T` entsprechen eins zu eins den `t`-Tupeln |
| 0.1 ein Index `i` mit `r_i|T = u` | `∃ i : Fin N, ∀ c : T, A i c = u c` | gleich; `A i c` ist `A i` an der Spalte `c` (Koerzion `T → Fin k`) |
| Quantorenreihenfolge | `∀ T, ∀ u, ∃ i` | richtig: `i` darf von `T` und `u` abhängen |
| 0.2 doppelte Zeilen erlaubt | `A` muss nicht injektiv sein | gleich |
| 0.3 bis 0.5 (`d`, `B_i`, `I_ij`, `a_ij`, `C(n, m)`) | fehlen | richtig so: Hilfsbegriffe des Beweises, nicht der Aussage |
| 0.6 `CAN` und Lesart „jedes CA hat `N >= …`“ | `CAN` nicht definiert, Folgerungen als „jedes CA“ | gleich der Lesart 0.6 |

### Satz und Folgerung 1 gegen `count_bound` (Zeilen 50 bis 56)

- Voraussetzungen: `1 ≤ t`, `2 ≤ q`, `q ≤ t + 1`, `k = t + 2` fest eingesetzt. B1: Satz für `t >= 1`,
  `q >= 2`; Folgerung 1 zusätzlich `q <= t + 1`. Lean deckt Folgerung 1 ab, siehe Befund 1.
- Erster Teil `q ^ t ≤ N` (in `ℕ`, ohne Subtraktion): gleich „`N >= q^t`“ aus dem Satz.
- `b := 1 + (t + 2) * (q − 1)` in `ℤ`: gleich `b = 1 + k(q − 1)`, keine abschneidende Subtraktion.
- `C := (t + 2).choose t` (in `ℕ` berechnet, dann nach `ℤ`): gleich `C(t + 2, t)`. Keine Subtraktion.
- `x := N − q ^ t` in `ℤ`: gleich `x = N − q^t`. Durch den ersten Teil ist `x >= 0`; selbst ohne ihn wäre
  nichts abgeschnitten.
- Ungleichung `b * (q ^ t + x) − q ^ (t + 2) ≤ C * x * (x + 1)` in `ℤ`: Zeichen für Zeichen gleich (F)
  in B1, Zeile 33.
- Klammerung: `q ^ t ≤ N ∧ let …; ungleichung`; die `let`-Bindungen reichen bis zum Ende, gehören also
  zum zweiten Teil der Konjunktion. So gelesen ist es richtig. Ob Lean es so elaboriert: **unbelegt**
  (kein Bau, Befund 7).

### Folgerungen 2 und 3 (Zeilen 60 bis 67)

- `ca_4_6_4_ge_264`: für alle `N` und alle `A : Fin N → Fin 6 → Fin 4` mit `IsCoveringArray N 4 6 4 A`
  gilt `264 ≤ N`. Das ist Lesart 0.6 von Folgerung 2, kein Infimum, keine Existenzannahme.
- `ca_5_7_5_ge_3150`: ebenso für `(5, 7, 5)` und `3150`.
- Indizes: `t = 4, k = 6, q = 4` bzw. `t = 5, k = 7, q = 5`, in der Reihenfolge `N t k q` der Definition.
  Richtig eingesetzt.

### Steckbrief

Steckbrief: Tabelle mit `N` Zeilen, 6 Spalten, 4 Symbolen, in je 4 Spalten jedes der 256 Quadrupel;
gesucht `CAN(4, 6, 4) >= 257 + x` mit möglichst großem `x`. `ca_4_6_4_ge_264` ist das mit `x = 7`, in der
Lesart „jedes CA“. Weil ein `CA(N; 4, 6, 4)` existiert (siehe Leerheit), folgt daraus die Aussage über
`CAN`. Gleich.

## Leer erfüllbar?

Nein, nach Lesen:

- Die Voraussetzung `IsCoveringArray N 4 6 4 A` ist erfüllbar: Die Tabelle aller `4^6` Wörter ist ein
  CA (für jedes `T` und `u` nimmt man das Wort, das auf `T` gleich `u` und sonst `0` ist). Ebenso für
  `(5, 7, 5)`. Die Folgerungen sprechen also über nicht leere Objekte.
- Die Voraussetzung ist nicht trivial wahr: Bei `N = 0` gibt es `T = {0, 1, 2, 3}` mit 4 Elementen und
  keinen Index `i`; die Definition ist dann falsch. Sie ist auch nicht trivial falsch.
- `count_bound` hat erfüllbare Voraussetzungen (`t = 4, q = 4` usw.).

Einen Lean-Beleg dafür wollte ich mit einer eigenen Prüfdatei liefern (Beispiel-CA aus allen Wörtern,
`N = 0` ist kein CA, und „`count_bound` impliziert 264 und 3150“ per `interval_cases`). Sie wurde wegen
Befund 7 nicht gebaut und liegt nicht im Repo.

## Stimmigkeit der Folgerungen mit `count_bound` (Rechnung, Python)

Ob die Lean-Fassung von (F) die Zahlen 264 und 3150 wirklich trägt: Für jedes `N` von `q^t` bis eins
unter der Schranke ist (F) verletzt, an der Schranke erfüllt.

```
python3 -c "
from math import comb
for t,q,lim in [(4,4,264),(5,5,3150)]:
  b=1+(t+2)*(q-1); C=comb(t+2,t)
  bad=[N for N in range(q**t,lim) if b*N-q**(t+2) <= C*(N-q**t)*(N-q**t+1)]
  ok=b*lim-q**(t+2) <= C*(lim-q**t)*(lim-q**t+1)
  print(t,q,b,C,bad,ok)"
```

Ausgabe: `4 4 19 15 [] True` und `5 5 29 21 [] True`. Also folgen die Zeilen 60 bis 67 aus Zeile 50 bis 56
allein durch Rechnen mit ganzen Zahlen, wie B1 („Grenzen der Aussage“) sagt. Belegart: Rechnung, nicht
in Lean.

Plausibilität an kleinen Zellen (Kopfrechnung; die Vergleichswerte `CAN(3, 5, 2) = 10` und
`CAN(3, 5, 3) = 33` stammen aus meinem Gedächtnis und sind **unbelegt**): (F) schließt für `(3, 5, 2)`
`N = 8, 9` aus und lässt `N = 10` zu; für `(3, 5, 3)` liefert (F) `N >= 30`. Kein Widerspruch zu den
bekannten Werten, also kein Hinweis, dass die Lean-Aussage falsch ist.

## Befunde

1. **Schwächer als der Satz (Zeilen 42 bis 56).** B1 behauptet den Satz (S) für alle `q >= 2` mit
   `c = min{1/2, (t + 1)/q, C/b}` und `N >= q^t` ohne Bedingung an `q`. Lean nimmt `q ≤ t + 1` an und
   formalisiert nur (F), also Folgerung 1. Der Fall `q > t + 1` des Satzes fehlt ganz, auch `N >= q^t`.
   Der Docstring „B1, Satz together with Folgerung 1“ (Zeile 42) klingt nach mehr, als die Aussage
   enthält. Folgen: keine für Steckbrief und Folgerungen 2, 3 (dort `q = t`). Wer „der Satz aus B1 ist
   in Lean“ sagt, sagt zu viel. Vorschlag (nicht umgesetzt): Docstring auf „Folgerung 1 (and the part
   `N ≥ q^t` of the Satz for `q ≤ t + 1`)“ ändern oder (S) über `ℚ` getrennt aufnehmen.
2. **Spaltenzählung.** B1 zählt Spalten ab 1, Lean ab 0. Unerheblich.
3. **`u` als Funktion statt Tupel.** `u : T → Fin q` statt `u in [q]^t`. Gleichwertig, keine Lücke.
4. **Keine abschneidende Subtraktion.** Alle Subtraktionen (`q − 1`, `N − q^t`, `… − q^(t+2)`) stehen in
   `ℤ`; in `ℕ` stehen nur Voraussetzungen ohne Subtraktion und `(t + 2).choose t`. In Ordnung.
5. **Folgerungen als „jedes CA“.** Erfüllt, wie verlangt; kein Infimum, keine `sInf` über eine evtl. leere
   Menge.
6. **Formal-conjectures (Protokoll 5.1, Punkt 3).** 5.1 verlangt für Status geprüft, dass die bewiesene
   Aussage „die aus formal-conjectures, wörtlich“ ist. Die Datei sagt selbst (Zeile 7), sie sei eine
   eigene Formalisierung. Nach dem Wortlaut von 5.1 kann diese Aussage den Status geprüft so nicht
   erreichen. Ob für dieses Ziel eine Ausnahme gilt, steht nicht in meiner Positivliste; das muss der
   Koordinator bzw. Justus klären. Kein Fehler der Datei, aber ein offener Punkt.
7. **Lean nicht gebaut.** Lean 4.35.0 habe ich aus dem offiziellen GitHub-Release geladen
   (`https://github.com/leanprover/lean4/releases/download/v4.35.0/lean-4.35.0-linux.zip`,
   SHA-256 `c8531faaa4a93d5a4dae0c742cbc1bd42a2993594d02f93a9d629ebf299fb2c8`; Lean meldet Commit
   `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`). Der Mathlib-Cache (`lake exe cache get`) scheitert:
   `cache.mathlib.org` ist gesperrt (Proxy 403). Diese Sperre habe ich nicht umgangen. Mathlib aus den
   Quellen zu bauen dauert länger als ein Rechenblock (Regel 14). Damit ist **nicht belegt**, dass die
   Datei überhaupt kompiliert, dass `module`, `public import Mathlib` und `@[expose] public section`
   unter 4.35.0 so gehen und dass die Koerzion in `A i c` und die `let`-Klammerung wie gelesen
   elaborieren. Empfehlung: Bau in GitHub Actions mit `#print`-Ausgabe der drei Sätze.

## Ergebnis

Die Lean-Aussage trifft Glied 0, Folgerung 1, 2, 3 und den Steckbrief genau, ist nicht leer erfüllbar
und nicht stärker als B1; schwächer ist sie nur beim allgemeinen Satz für `q > t + 1` (Befund 1).
Gebaut ist sie nicht (Befund 7), das Urteil beruht auf Lesen und einer Python-Rechnung.

**Belege:** Dieser Vermerk; geprüfter Stand `1f5d51f`; Python-Rechnung oben. Keine Läufe in GitHub
Actions.

**Abweichungen und eigene Fehler:** Zweigname ist `claude/project-thread-72u5ei` (von der Plattform
vorgegeben), nicht `can-464/…`; der PR-Titel beginnt mit dem Kürzel. Zum Bauen habe ich
`lean-toolchain` und `lakefile.toml` gelesen, die nicht auf der Positivliste stehen. Ein
`lake exe cache get` hat rund 10 Minuten an der Sperre gehangen, bevor ich es abgebrochen habe.

**Offene Punkte:** Bau in GitHub Actions (Befund 7); Klärung von 5.1 Punkt 3 für eine eigene
Formalisierung (Befund 6); Docstring oder Umfang von `count_bound` (Befund 1).

**Empfehlung:** weiter. Die Aussage taugt als Ziel für die Lean-Beweise, sobald sie in Actions baut.
