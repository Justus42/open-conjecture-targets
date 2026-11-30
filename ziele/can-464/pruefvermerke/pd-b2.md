# Prüfvermerk D zu Behauptung B2 (Symbolschnitt-Schranke)

**Geprüfte Datei:** `ziele/can-464/behauptungen/b2-symbolschnitt-t-t2-q.md` am Commit
`297e032626a3d0ddd8e593aa29368c6058927792`, gelesen mit `git show`.
**SHA-256:** `220a5a5e5d68050b2d8c7d5590b6c7433af6bdca500a7c5800d009a08e1f4e64` (stimmt mit dem Auftrag überein).
**Grundlage:** nur diese Datei und `PROTOKOLL.md` Abschnitt 5 von `main @ 12b6378`.
**Code:** `pd_b2_check.py` (SHA-256 `a934c210…842f`), `pd_b2_brute.c` (SHA-256 `69572842…c92c`), beide in diesem Ordner.
**Prüfer:** Claude-Sitzung, 30.11.2026, hat B2 nicht geschrieben.

## Ergebnis

Alle 15 Glieder (0 bis 14) gelten nach meiner Prüfung. Ich habe keine Lücke gefunden, die den Schluss trägt, nur
zwei stillschweigende Kleinschritte (unten). Die Suche nach Gegenbeispielen zu Glied 4, 5, 6, 7 und 10 war an
allen getesteten kleinen Fällen erfolglos. Die Zahlen in Glied 12 bis 14 stimmen. Belegart für die Glieder 0 bis 11:
**Herleitung** (Prosa-Prüfung, kein Lean) plus **Suche** (schließt nichts aus). Für Glied 12 bis 14: **voll**
nachgerechnet, aber nur in einer Sitzung, also nicht nach 5.2 geprüft.

## Urteil je Glied

| Glied | Urteil | Begründung |
|---|---|---|
| 0 | gilt | Reine Definitionen, eindeutig. Zählung nach Indizes ist sauber festgelegt. |
| 1 | gilt | Jeder Index gehört zu genau einem Tupel, je Tupel genau ein erstes Vorkommen; Summe = P − q^v. |
| 2 | gilt | Nachgerechnet: P(u+1)−P(u) = s−2v−1 für v<s−1 und = −(s−1) für v=s−1, beides ≤ s−1. Also Differenz von G ≥ qJ−ns−J(s−1) = 2J−ns = n(n−1)−n(q−1) = n(n−q) ≥ n wegen n−1 ≥ q. A(x+1)−A(x) ≥ t. Fall s=1 (P≡0) gedeckt. |
| 3 | gilt | Streichen von Duplikaten erhält die Stärke. x' ≥ 0 folgt aus Glied 1 am verkleinerten Array (stillschweigend, aber trivial). Rechte Seite von (2) = q^n−(1+ns)q^{n−2}+G(e)−e nachgerechnet; Zuwachs ≥ n(n−q)−1 ≥ n−1 > 0. U und H ändern sich nicht. |
| 4 | gilt | Σc_g = nM, ℓ = nM−L, Σ_w d(w) = qℓ, d(w)=n auf U: korrekt bei verschiedenen Zeilen. Kugel ⇔ besetzte Gerade: beide Richtungen stimmen. 1_{d>0} ≥ d−C(d,2) für ganze d ≥ 0 stimmt. Einsetzen ergibt genau (3) mit Koeffizient +q bei L. |
| 5 | gilt | m_F ≥ 1 aus Stärke n−2. Paar (w,{g1,g2}) bestimmt eine Fläche. Stillschweigend benutzt, aber richtig: jede besetzte Gerade durch einen Punkt von F in einer der beiden freien Richtungen liegt ganz in F, ihre Besetzung kommt also nur aus Zeilen in F. Kreuzungen ab, davon m Zeilenpunkte (Verschiedenheit nötig). |
| 6 | gilt | Je Fläche Σ(c−1) = m−a bzw. m−b; jede Gerade liegt in genau n−1 Flächen. qL ≤ (n−1)L wegen L ≥ 0 und n−1 ≥ q. Algebra (2m−a−b)+(ab−m) = (a−1)(b−1)+m−1 stimmt. Das Beispiel 000,000,111 (H=0, rechte Seite −1) nachgerechnet und vom Programm bestätigt. |
| 7 | gilt | Σz_F = e (Zerlegung in q^{n−2} Flächen, jede belegt). a,b ≤ min(m,q) ⇒ (a−1)(b−1) ≤ min(z,s)². Austauschargument: Zuwachs 2(v−u)+2 > 0, beschränkt durch se, endet mit höchstens einem nichtvollen Teil; Endsumme ⌊e/s⌋s²+r_e² = se−P(e). Gilt auch für e=0 und s=1. |
| 8 | gilt | Je Orientierung ≤ se−P(e)+e = qe−P(e), mal J Orientierungen; Duplikate über Glied 3. |
| 9 | gilt | Schnitt hat Stärke t−1 auf n=t+1 Spalten (Tupel plus α in c ist ein t-Tupel). Minimum der q Häufigkeiten ≤ ⌊N/q⌋ = q^{t−1}+⌊x/q⌋. |
| 10 | gilt | Fall Kugel: bezeugende Schnittzeile steht früher und hat dasselbe T_j-Tupel ⇒ kein erstes Vorkommen. Fall Loch: frühere Zeile mit gleichem Restwort ⇒ gleiches Tupel auf T_{min R}. Unbelastet höchstens ein Index je vorkommendem Lochwort ≤ H. Je j höchstens x Belastungen (Glied 1 am ganzen Array, |T_j| = t). Das Verfahren habe ich wörtlich programmiert und für jede Spalte c und **jedes** Symbol α geprüft. |
| 11 | gilt | Einsetzen nachgerechnet: q^t+nsq^{t−1}−q^{t+1} = q^{t−1}s(n−q) = D/q; rechts (n−1)x+G(e) = tx+G(e). G(e) ≤ G(y) aus e ≤ y und Glied 2. Ergibt genau (1). |
| 12 | gilt | Selbst nachgerechnet (Hand und Programm): A(21)=189 < 192 ≤ 193 = A(22); x₀ = 22, N ≥ 278. |
| 13 | gilt | A(169)=845+1683−45=2483 < 2500 ≤ 2524 = 850+1734−60 = A(170); x₀ = 170, N ≥ 3295. |
| 14 | gilt | Alle Spalten J, qJ−ns, D/q, A(x₀−1), A(x₀), x₀, q^t+x₀ in allen fünf Zeilen nachgerechnet, alle gleich. Spalte „wahrer Wert“ nicht geprüft (Literatur ausgeschlossen); siehe aber Brute Force unten für (2,4,2) und (3,5,2). |

## Gegenbeispielsuche (Glied 4, 5, 6, 7, 10)

Programm `pd_b2_check.py`, Lauf mit Seed 1, 30.11.2026 00:40:50–00:41:04 UTC (13,4 s, 1 Kern). Geprüft werden alle
Größen und (Un-)Gleichungen der Glieder 4 bis 8 einzeln (ℓ, Σd, (3), m_F ≥ 1, Glied-5-Identität,
Glied-6-Identität, (4), alle drei Aussagen von Glied 7, (2)) sowie Glied 9 bis 11, (S) und das Belastungsverfahren
von Glied 10 Schritt für Schritt (keine Belastung auf ein erstes Vorkommen, je j ≤ x, unbelastet ≤ H).

| Fall | Umfang | Verstöße |
|---|---|---|
| Schnitt n=3, q=2 | alle 193 CAs (alle Teilmengen) | keine |
| Schnitt n=4, q=2 | alle 27 535 CAs (alle Teilmengen) | keine |
| Schnitt n=4,q=3 / 5,2 / 5,3 / 5,4 / 6,3 / 6,5 | 300 / 300 / 80 / 15 / 10 / 2 Zufalls-CAs, je zur Hälfte mit Duplikaten | keine |
| ganz (2,4,2) | alle 14 442 CAs mit N ≤ 9 | keine |
| ganz (2,4,2) / (3,5,2) / (3,5,3) / (4,6,2) / (4,6,3) / (4,6,4) | 300 / 200 / 40 / 40 / 6 / 2 Zufalls-CAs, teils mit Duplikaten | keine |

Zusätzlich `pd_b2_brute.c` (vollständige Suche über alle Zeilenmengen, 00:41:08 UTC, unter 1 s):
CA(4;2,4,2) existiert nicht, CA(5;2,4,2) existiert; **CA(9;3,5,2) existiert nicht**, CA(10;3,5,2) existiert. Die
Schranke aus (1) ist in beiden Zellen also erreicht und nicht überschritten.

**Kontrollen (Regel 8):** Positiv: Brute Force (Python und C) findet den bekannten Fall CAN(2,4,2)=5 wieder.
Negativ: Die Prüfung von (4) schlägt am Beispiel 000,000,111 aus Glied 6 an; die Ganzarray-Prüfung meldet (1) und
„kein CA“ an einem Scheinarray mit 4 Zeilen; `is_ca` verwirft ein Nicht-CA.

**Schwäche der Suche:** Die Zufalls-CAs der größeren Zellen liegen weit über der Schranke (z. B. (4,6,4): N ≈ 535
statt 278). Für Ungleichung (1) selbst sind sie deshalb ein schwacher Test; aussagekräftig sind dort nur die
vollständigen Fälle (2,4,2) und (3,5,2). Glieder 4 bis 7 und 10 sind als Identitäten bzw. Ungleichungen für
**jedes** Array formuliert und wurden auch an kleinen Arrays mit kleinem e getestet.

## Befunde

1. Kein Glied gilt nicht; keine Lücke im Schluss gefunden.
2. Zwei stillschweigende, aber triviale Schritte: x' ≥ 0 bzw. e' ≥ 0 in Glied 3 (Glied 1 am verkleinerten Array)
   und in Glied 5, dass besetzte Geraden durch Punkte von F in den beiden freien Richtungen ganz in F liegen.
3. Die Spalte „wahrer Wert“ in Glied 14 ist nicht geprüft. Selbst bestätigt nur 5 und 10 per Brute Force.
4. Nach 5.1 ist B2 damit **nicht** geprüft: Es gibt keinen Lean-Beweis. Dieser Vermerk ist eine Prosa-Prüfung.

## Offenlegung (Regel 12)

- Automatisch eingeblendet und gelesen, obwohl nicht auf der Positivliste: `CLAUDE.md` des Repos und die
  Projektanweisungen. Inhalt zu B2 stand dort nicht.
- Projektgedächtnis war leer.
- Beim Anlegen des Zweigs habe ich die Dateinamen in `ziele/can-464/` und `ziele/can-464/pruefvermerke/` gesehen
  (nur `ls`, keinen Inhalt geöffnet).
- Der Kopf der geprüften Datei nennt ein Fremdmodell als Autor; das habe ich zur Kenntnis genommen, es spielt für das
  Urteil keine Rolle.

## Abschluss

**Ergebnis:** Alle Glieder 0 bis 14 gelten; Zahlen in 12 bis 14 stimmen; keine Gegenbeispiele an kleinen Fällen.
B2 bleibt ohne Lean-Beweis im Status, den der Koordinator setzt.
**Belege:** Lauf `pd_b2_check.py 1` (00:40:50–00:41:04 UTC), `pd_b2_brute` (00:41:08 UTC), Commit dieses Vermerks.
**Abweichungen und eigene Fehler:** Zweigname `claude/project-thread-6hm98s` statt `can-464/…`, weil die Plattform
nur diesen Zweig zum Pushen zulässt; PR-Titel beginnt mit `can-464/pd-b2`. Zahlen nur in einer Sitzung
nachgerechnet (Hand und ein Programm), nicht zwei unabhängige Programme nach 5.2.
**Offen:** Lean-Formalisierung; Gegenprüfung der Zahlen nach 5.2; schärfere Suche nahe der Schranke für (3,5,3) und
(4,6,2).
**Empfehlung:** weiter (Formalisierung oder zweite Zahlenprüfung), nicht abbrechen.
