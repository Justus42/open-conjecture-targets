# `CAN(4, 6, 4)`, Runde 1 (Stufe 0, nur Lesen)

Eine Sitzung, ein Auftrag. Kein Beweis- und kein Rechenversuch. Danach anhalten und an Justus
berichten.

## R1-01 Stand-Wache und Literatur

**Ausgangspunkt.** Lies zuerst `ZIEL.md` und im Repo `Justus42/covering-arrays-theory`
(`main @ da671a1`, nur lesen) die Dateien `docs/LITERATURE_CHECK_CAN_QPLUS2.md` und
`docs/LITERATURE_CHECK_T4_NEARBUSH.md`. Was dort mit Lesestand „Volltext gelesen“ steht, liest du
nicht noch einmal. Die Schrankenregeln von ca-tools liest du nicht neu aus. Ist das Repo nicht
erreichbar, endet der Auftrag mit diesem Befund.

**Frage 1, zuerst:** Ist das Zählargument aus `ZIEL.md` bekannt? Suche in beiden Sprachen:

- Covering Arrays: untere Schranken für Stärke `t >= 3`, `k = t + 2`, „Bush bound“,
  fast-orthogonale Arrays, Arrays mit Index knapp über 1.
- Codes: Kugelpackungsschranke, MDS-Codes mit Minimalabstand 3, Stabilität dieser Schranken,
  Überdeckungs- und Packungsargumente mit Radius 1.

Ergebnis ist genau eine von drei Antworten, je mit Fundstelle und Lesestand: „steht so in der
Literatur“, „folgt aus einem bekannten Satz“ (welcher, wie), „nicht gefunden“ (wo gesucht).

**Frage 2:** Gibt es für `(4, 6, 4)`, `(5, 7, 5)` oder allgemein `CAN(t, t + 2, q)` mit `t >= q`
eine veröffentlichte untere Schranke über `q^t + 1`? Wenn ja: Wert, Quelle, Methode.

**Frage 3:** Arbeitet jemand sichtbar an unteren Schranken in diesem Bereich? Prüfe arXiv der
letzten 12 Monate, offene Pull Requests und Issues von ca-tools und fremde Repos.

**Frage 4:** Nimmt ca-tools neue untere Schranken von außen an? Lies dazu nur die Stellen zu
Beiträgen (`CONTRIBUTING`, `table/CONVENTIONS.md`), nicht die Regeln selbst.

**Regeln für das Lesen.**

- Je Quelle genau ein Lesestand: „Volltext gelesen“, „nur Abstract oder Review gelesen“,
  „Suchspur, ungelesen“.
- Zusammenfassungen eines Hilfsmodells gelten nicht als gelesen. Zitiere die Stelle wörtlich, wenn
  eine Antwort an ihr hängt.
- Gesperrte Quellen nicht umgehen, im Bericht nennen.

**Zieldatei:** `versuche/r1-01-literatur.md`, dazu die Zeile der Stand-Wache in `STATUS.md`.

**Bericht** nach Regel 16 der `CLAUDE.md`, mit einer Empfehlung: ruhen, Stufe 1 (264 sauber
aufschreiben und prüfen) oder gleich Stufe 2 (über 264 hinaus).
