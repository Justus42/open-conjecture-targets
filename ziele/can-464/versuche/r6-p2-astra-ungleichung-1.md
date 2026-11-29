# Runde 6, Programm 2: Ungleichung (1) der Astra-Antwort ausgewertet

Auftrag: Entscheidung Justus vom 30.11.2026, Punkt 3b (Falsifikationstest, kein Beweisversuch, keine Reparatur).
Sitzung: Thread „Programm 2: Astra-Ungleichung auswerten“, 29.11.2026, 23:11–23:25 UTC.
Gelesen: `CLAUDE.md`, `PROTOKOLL.md` (Abschnitt 5), aus `versuche/openrouter/r5-astra-ideen.md` nur Abschnitt 1
(Zeilen 16–56). Nicht gelesen: B1, Programm 1, Zweig `claude/project-thread-uqjjd6`, andere Berichte.
Offenlegung: Ich habe Abschnitt 1 ganz gelesen, also auch die Herleitung von (2) und den „Zusatz“ für `q = 4`,
nicht nur Formel, Definitionen und Tabelle. In die Rechnung geht nur Formel (1) ein.

Die Ungleichung ist eine Idee eines Fremdmodells, kein Beleg. „BEWIESEN“ in der Antwort ist Selbstauskunft des
Modells. Die Zahlen in der Spalte „Schranke“ unten sind Ausgaben der Formel, keine Aussagen über `CAN`.

## Ergebnis

**Test: kein Gegenbeispiel gefunden (Belegart Suche).** In keiner der 44 Zellen `(t, t+2, q)` mit
`2 ≤ q ≤ 9`, `q ≤ t ≤ 10` liegt die Schranke aus (1) über einer bekannten oberen Schranke, und (1) schlägt für
kein `N` an oder über einer bekannten oberen Schranke fehl. Verglichen wurde in 19 Zellen mit ca-tools, in allen
44 mit der einfachen oberen Schranke `q^(t+1)`. Die Werte der Astra-Tabelle für (1) stimmen in allen sieben Zeilen
überein.

## Was gerechnet wurde

Formel (1) wörtlich: `n = k−1`, `J = C(n,2)`, `s = q−1`, `D = q^t (q−1)(t+1−q)`,
`t·x + (qJ − ns)·y − J·r(s−r) ≥ D/q` mit `y = ⌊x/q⌋`, `r = y mod s`.
Schranke der Methode = `q^t + x0`, `x0` das kleinste `x ≥ 0`, das (1) erfüllt (so liest auch die Astra-Tabelle,
siehe unklare Stelle 1). Nur ganze Zahlen, `D/q` als `q·LHS ≥ D`.

Alle `x` werden erfasst, ohne Monotonie in `x` anzunehmen: Mit `x = q·y + i` (`0 ≤ i < q`) und festem
`r = y mod s` ist die linke Seite in `y` streng steigend (Steigung `tq + qJ − ns > 0`, im Programm geprüft). Je
Klasse `(r, i)` sind die verletzenden `y` daher genau ein Anfangsstück, das das Programm exakt ausrechnet. Daraus
folgen `x0`, die Zahl aller verletzenden `x` und das größte verletzende `x`. Unabhängig davon prüft das Programm in
34 kleinen Zellen jedes `x` bis zu einer Schranke `X*`, ab der (1) sicher gilt, einmal ganzzahlig und einmal mit
Brüchen; beide stimmen mit der Klassenrechnung überein.

Vergleichsdaten: kleinste `N` über Zeilen der Stufen `CITED` und `VERIFIED` in `table/ca_table.csv`, für Spalten
`k' ≥ k` (Spalten streichen erhält ein Covering Array); untere Schranke aus `table/lower_bounds.csv`. Zusätzlich
die obere Schranke `q^(t+1)`: Der Nullsummen-Code über `Z_q` (letzte Spalte = minus Summe der übrigen) ist ein
`CA(q^(t+1); t, t+2, q)`; das ist eigene Herleitung, im Programm an sechs kleinen Fällen durchgezählt.

Zwei Widerlegungsarten werden je Zelle geprüft:

- **A** (Lesart „gilt für ein minimales Array“): Schranke `q^t + x0` größer als eine bekannte obere Schranke.
- **B** (Lesart „gilt für jedes Array mit verschiedenen Zeilen“): (1) falsch für ein `x` mit `q^t + x` ≥ bekannter
  oberer Schranke. Solche Arrays gibt es für jedes `N` zwischen `CAN` und `q^k`, weil man an ein minimales Array
  neue verschiedene Zeilen anhängen kann.

## Tabelle

Vollständige Ausgabe: `rechnung/r6-p2/ausgabe.txt`. „x > x0 falsch“: Zahl der `x` oberhalb von `x0`, an denen (1)
wieder verletzt ist.

| (t,k,q) | D/q | LHS(x0−1), LHS(x0) | x0 | Schranke | untere (ca-tools) | obere (ca-tools) | x > x0 falsch |
|---|---:|---:|---:|---:|---:|---:|---|
| (2,4,2) | 2 | 0, 2 | 1 | 5 | 5 | 5 | keine |
| (3,5,2) | 8 | 3, 14 | 2 | 10 | 10 | 10 | keine |
| (4,6,2) | 24 | 23, 27 | 3 | 19 | 21 | 21 | keine |
| (5,7,2) | 64 | 39, 68 | 4 | 36 | 42 | 42 | keine |
| (6,8,2) | 160 | 147, 188 | 8 | 72 | 85 | 85 | keine |
| (7,9,2) | 384 | 379, 434 | 14 | 142 | 170 | 170 | keine |
| (8,10,2) | 896 | 877, 948 | 24 | 280 | 341 | 341 | keine |
| (9,11,2) | 2048 | 1969, 2058 | 42 | 554 | 682 | 682 | keine |
| (10,12,2) | 4608 | 4532, 4641 | 78 | 1102 | 1365 | 1365 | keine |
| (3,5,3) | 18 | 16, 19 | 5 | 32 | – | 33 (aus k=6) | keine |
| (4,6,3) | 108 | 94, 128 | 12 | 93 | 99 | 111 | keine |
| (5,7,3) | 486 | 485, 490 | 32 | 275 | 297 | 351 | keine |
| (6,8,3) | 1944 | 1934, 2010 | 90 | 819 | 891 | 1134 | keine |
| (4,6,4) | 192 | 189, 193 | 22 | 278 | 257 | 340 | keine |
| (5,7,4) | 1536 | 1535, 1582 | 104 | 1128 | 1028 | 1408 | keine |
| (6,8,4) | 9216 | 9198, 9267 | 428 | 4524 | 4112 | 5632 | keine |
| (5,7,5) | 2500 | 2483, 2524 | 170 | 3295 | 3126 | 4250 | keine |
| (6,8,5) | 25000 | 24978, 25082 | 1175 | 16800 | 15630 | 25000 | keine |
| (6,8,6) | 38880 | 38875, 38881 | 1845 | 48501 | 47952 | 70761 | keine |

Die übrigen 25 Zellen (`t ≥ 7` für `q ≥ 3`, außerdem `q = 7, 8, 9`) haben in ca-tools keinen Eintrag; dort liegt
die Schranke jeweils deutlich unter `q^(t+1)`, und (1) ist für kein `x > x0` verletzt (Ausgabe, Zeilen mit
„ok (nur q^(t+1))“).

Knappste Stelle: `(3,5,3)` mit Schranke 32 gegen obere Schranke 33 (Zeile `k = 6`, Chateauneuf–Kreher). In den
binären Zellen liegt die Schranke unter den bekannten unteren Schranken, ab `q = 4` darüber. Das ist eine
Beobachtung über die Formel, keine Aussage über `CAN`.

## Abgleich mit der Astra-Tabelle

Alle sieben Zeilen gleich in `D/q`, beiden Prüfwerten und `x0`. Einziger Unterschied: `(4,6,4)` hat aus (1) die
Schranke 278, die Tabelle nennt 279 mit dem Vermerk „Zusatz unten“. Der Zusatz ist ein eigenes Argument außerhalb
von (1) und wurde hier nicht ausgewertet. Die Behauptung der Antwort, die linke Seite sei monoton („Monotonie schließt
alle kleineren Werte aus“), trifft in allen 44 Zellen zu, soweit es die Verletzungsmenge betrifft: Oberhalb von `x0`
gibt es kein verletzendes `x`. Das ist durchgerechnet (Belegart voll, nur für diese 44 Zellen).

## Kontrollen

Positivkontrollen (alle OK, `rechnung/r6-p2/ausgabe.txt`):

- P0: Nullsummen-Code als `CA(q^(t+1); t, t+2, q)` durchgezählt für `(t,q) = (2,2), (3,2), (3,3), (4,3), (4,4), (5,5)`.
- P1: linke Seite von Hand nachgerechnet: `(2,4,2)` bei `x = 0, 1` gibt 0, 2; `(4,6,4)` bei `x = 21, 22` gibt
  `84+125−20 = 189` und `88+125−20 = 193`.
- P2: Die Formel gibt für `(2,4,2)` die Schranke 5, bekannt `CAN(2,4,2) = 5`.
- P3: Datenlesen findet die bekannten Werte 340, 4250, 5 (obere) und 257, 3126 (untere) aus der Stand-Wache von Runde 5.
- P4: Klassenrechnung gleich Durchzählen aller `x` (ganzzahlig und mit Brüchen) in 34 Zellen.

Negativkontrollen (alle schlagen an, `rechnung/r6-p2/negativ.txt`):

- N1: rechte Seite absichtlich mit `q` multipliziert: Widerlegungsmelder schlägt in 6 Zellen an.
- N2: falsche obere Schranke 270 für `(4,6,4)` eingesetzt: Melder schlägt an.
- N3: eine Zeile der Astra-Tabelle verfälscht: Abweichung wird gemeldet.
- N4: Spielprädikat mit Lücke oberhalb des ersten Treffers: die Lücke wird gefunden.

## Unklare Stellen der Antwort

Nicht durch eigene Lesart ersetzt; wo zwei Lesarten möglich sind, sind beide gerechnet.

1. `x` ist in Abschnitt 1 nicht definiert; die Antwort verweist auf „Definitionen“ und die „Überschussidentität aus
   Glied 10“ von B1, das ich nicht lesen sollte. Gerechnet ist `N = q^t + x`; so passt es zu jeder Zeile der
   Astra-Tabelle. Ob `x` in B1 anders gemeint ist, ist offen.
2. Geltungsbereich: „Für die untere Schranke darf man ein minimales Array, also verschiedene Zeilen, annehmen.“ Ob (1)
   für jedes Array mit verschiedenen Zeilen behauptet wird oder nur für ein minimales, sagt die Antwort nicht.
   Beide Lesarten geprüft (A und B oben), kein Fehlschlag.
3. Bereich von `k`: (1) ist mit `n = k − 1` allgemein geschrieben, die Herleitung braucht aber Stärke `n − 2 = t − 1`
   im Schnitt, also `k = t + 2`. Nur `k = t + 2` ausgewertet, wie beauftragt. Was (1) für andere `k` bedeuten soll,
   ist unklar.
4. In (1) steht `y = ⌊x/q⌋` an der Stelle, wo die Herleitung den Überschuss `e` des seltensten Schnitts hat
   (`e ≤ y`), dazu „Erhöhen von e … erhöht die linke Seite“. Ob (1) also nur bei `e = y` gemeint ist oder für jedes
   zulässige `e`, ist nicht ausgesprochen. Gerechnet ist (1) wörtlich mit `y`.
5. Die Spalte „Prüfwerte“ nennt die linken Seiten bei `x0 − 1` und `x0`; die Monotonie in `x` wird nur behauptet.
   Hier durchgerechnet, siehe oben.

## Abweichungen und eigene Fehler

- **Datenstand:** Beauftragt war ca-tools `chrispbsmolen/ca-tools @ 6e43245`. Diese Sitzung hat GitHub-Zugriff nur
  auf `Justus42/ca-tools` (Abzweig); dort fehlt `6e43245`, `main` steht auf `083a093` (25.11.2026). Ich habe
  nicht versucht, das fremde Repo auf anderem Weg zu holen. Benutzt habe ich stattdessen Commit `28a6823`
  (29.11.2026, 17:02 UTC, Merge von PR #98 `smolen-2026-11-cyclo-2` durch Christopher P. B. Smolen), der im
  Abzweig auf zwei Zweigen liegt. Prüfsummen der gelesenen Dateien:
  `table/ca_table.csv` `f8b0f577…78251`, `table/lower_bounds.csv` `bcfb39fa…dabfb` (volle Werte in
  `rechnung/r6-p2/LAUF.md`). Laut Stand-Wache Runde 5 änderte `6e43245` nur Arrays mit `t = 3, 4` und großem `k`
  und ließ `lower_bounds.csv` unverändert; die Kontrollwerte 340, 4250, 257, 3126 stimmen. Dass `28a6823` für die
  hier benutzten Zellen dieselben Werte wie `6e43245` hat, ist **unbelegt**.
- Erste Programmfassung prüfte jedes `x` einzeln und war für große `q, t` zu langsam (abgebrochen nach rund
  2 Minuten). Ersetzt durch die Klassenrechnung; das Durchzählen bleibt als Gegenprobe für kleine Zellen.
- Zweigname folgt der Vorgabe der Plattform (`claude/project-thread-jjo442`), nicht `can-464/R6-P2`; der PR-Titel
  beginnt mit `can-464/R6-P2`.

## Verbrauch

Eine Sitzung, keine Subagenten, keine Fremdmodell-Anfragen. 23:11–23:25 UTC. Rechenzeit: Hauptlauf 7,5 s,
Negativkontrollen 0,2 s, abgebrochener erster Lauf rund 2 min (1 Kern).

## Offene Punkte

- Abgleich mit `6e43245` selbst, sobald eine Sitzung das fremde Repo lesen darf.
- Programm 1 (Wörter nachzählen) ist der schärfere Test; diese Auswertung prüft nur, ob (1) mit bekannten Zahlen
  kollidiert. Ein Fehler in der Herleitung, der nur zu schwache Schranken liefert, bleibt hier unsichtbar.
- Für 25 Zellen gibt es nur die grobe Vergleichsschranke `q^(t+1)`.

## Empfehlung

Weiter mit Programm 1 und der Lesesitzung. Aus Programm 2 allein folgt weder, dass (1) stimmt, noch, dass sie falsch
ist.

## Bericht-Schluss

- **Ergebnis:** Ungleichung (1) kollidiert in keiner der 44 Zellen mit bekannten oberen Schranken (Test: kein
  Gegenbeispiel gefunden, Belegart Suche). Die Astra-Tabelle für (1) ist richtig gerechnet; die 279 für `(4,6,4)`
  stammt nicht aus (1), (1) allein gibt 278.
- **Belege:** Commit auf Zweig `claude/project-thread-jjo442`, `rechnung/r6-p2/astra_eq1.py`, `ausgabe.txt`,
  `negativ.txt`, `LAUF.md`.
- **Abweichungen:** Datenstand `28a6823` statt `6e43245`; ganzer Abschnitt 1 gelesen.
- **Offen:** siehe oben.
- **Empfehlung:** weiter.
