# R2-01 Stand-Wache vor Runde 2 (Stufe 1)

- **Datum:** 29.11.2026, etwa 18:09–18:15 UTC. Allein und vor allen anderen Aufträgen der Runde
  (Protokoll 7, Entscheidung Justus 29.11.2026, Punkt 3a). Zeitbelege in Abschnitt 6. In der ersten
  Fassung stand hier „etwa 18:10–18:40 UTC“; das war falsch geschätzt.
- **Gelesene Stände:** `chrispbsmolen/ca-tools @ f5af2d9` (frischer Klon, HEAD am 29.11.2026, 11:32 −0600,
  unverändert gegenüber der Gegenprüfung vom selben Tag); `Justus42/covering-arrays-theory @ 968376d`
  (`origin/main`; 4 Commits nach `da671a1`, alle zu Primzahl-Aussagen in Phase 8, keiner zu unteren
  Schranken in der Spalte `k = t + 2`).
- **Hilfsmittel:** Websuche (8 Anfragen), alphaXiv (2 Volltexte, 1 Suche), GitHub-Suche (`gh api search`).
  Suchmaschinen-Antworten zählen nur als Suchspur.

## Ergebnis

**Weder die Schranke 264 noch das Zählargument steht in den erreichten Quellen. Keine Abbruchregel
greift.** Vorbehalt: Zwei Arbeiten zu „surjective codes“ (Abschnitt 2) liegen auf einer gesperrten Domain
und sind ungelesen. **Nachtrag (Abschnitt 7):** Quistorff–Schlage-Puchta ist jetzt im Volltext
gelesen; Zählargument und 264 stehen dort nicht (für `(4, 6, 4)`: „257 − 375“). Haas–Schlage-Puchta bleibt
ungelesen (Radius `s − 2`, nicht `r = 0`).

## 1. Hiess–Kampel, arXiv `2510.17596` (Vormerkung 1)

**Lesestand: Volltext gelesen** (arXiv `v1` vom 20.10.2025, 14 Seiten, über alphaXiv als Rohtext).

Inhalt: `CAK(17; 3, 2) = 16` per Rechnersuche über balancierte Covering Arrays (Laufzeit laut Text
„about 12284 hours“), daraus `CAN(3, k, 2) = 18` für `k = 17..20` und `CAN(4, 18, 2) = 36` über die
Ungleichung `CAN(t − 1, k − 1, v) <= CAN(t, k, v) / v`. Nur binär. Kein Zählargument über Kugeln oder
übereinstimmende Zeilenpaare. Wörtlich (S. 3): „all known CANs have been established in a constructive
manner, in the sense that a construction or computation of an optimal CA was used to establish them.“

Nebenbefund für die Positivkontrollen: S. 4 nennt `CAN(3, 6, 3) = 33` (Chateauneuf–Colbourn–Kreher
1999, aus `CAN(2, 5, 3) >= 11` und der Ungleichung oben). Für `(3, 5, 3)` folgt daraus nur `CAN(3, 5, 3) <= 33`; die
Ungleichung gibt unten nur `3 * CAN(2, 4, 3) = 27`. Den Wert `CAN(3, 5, 3) = 33` führt ca-tools als
Seed (`table/lower_bound_seeds.csv`, Zeile `3,3,5,33,1`, Quelle „SBA balca (CAK(32;3,3)=4); Chateauneuf,
Colbourn, Kreher 1999“). Gelesen nur diese Zeile.

## 2. Suche unter „surjective codes“ (Vormerkung 2)

**Positivkontrolle bestanden:** Die Suche `"surjective codes" covering arrays radius-covering` fand CKRS
2010 (bekannter Fall, Abstract „covering arrays (equivalently, surjective codes)“) an erster Stelle wieder.

Treffer (je Lesestand):

| Quelle | Lesestand | Inhalt laut Treffer |
|---|---|---|
| J. Quistorff, J.-C. Schlage-Puchta, „On generalized surjective codes“, Studia Sci. Math. Hungar. 48 (2011), Heft 1, 75–92, doi `10.1556/sscmath.48.2011.1.1140` (Zeitschrift, Jahr, Seiten und DOI nur laut Suchtreffer Semantic Scholar/ResearchGate, nicht am Original geprüft; keine arXiv-Nummer gefunden) | Suchspur, ungelesen | Schranken für `sigma_q(n, s; r)`, kleinster `q`-ärer Code der Länge `n`, `s`-surjektiv mit Radius `r`. `r = 0` wäre `CAN(s, n, q)`. Ob `r = 0` behandelt wird, zeigt der Auszug nicht. |
| Haas, Schlage-Puchta, „Lower bounds on covering codes via partition matrices“ (`Codes_via_Partitions.pdf`, Universität Rostock) | Suchspur, ungelesen | Radius `s − 2`, `K_q(n, n − 2)`. Laut Auszug nicht `r = 0`. |
| Haas, Halupczok, Schlage-Puchta, Electron. J. Combin. 2009, doi `10.37236/222` | Suchspur, ungelesen | `K_q(n, n − k)`, Überdeckungsradius groß. Nicht `r = 0`. |
| Chee, Etzion, Ta, Vu, arXiv `2502.08424` | Suchspur, ungelesen | Konstruktionen, obere Schranken. |

**Gesperrt:** Beide Rostocker PDFs. `curl` an
`https://www.mathematik.uni-rostock.de/storages/uni-rostock/Alle_MNF/Mathematik/Struktur/Lehrstuehle/Algebra/papers/generalized.surjective.pdf`
(Quistorff–Schlage-Puchta) und an `…/papers/Codes_via_Partitions.pdf` (Haas–Schlage-Puchta) scheitert mit
`CONNECT tunnel failed, response 403` (wie in R1-01). Nicht umgangen. Auch `emis.univie.ac.at`
(Honkala 1992) gab 403.

Einordnung (Herleitung, nicht geprüft): Die Treffer betreffen nach den Auszügen den Radius `r >= 1`. Für
`r = 0` ist der Quistorff–Schlage-Puchta-Text die einzige offene Stelle. **Offener Punkt für Justus:** das
PDF besorgen, wie bei CKRS.

## 3. Lesestände der vier Vormerkungen

| Quelle | Lesestand | Ergebnis |
|---|---|---|
| Choi, Kim, Oh, „Structures and lower bounds for binary covering arrays“, arXiv `1111.0587` (Zeitschrift: Discrete Math. 312 (2012) 2958–2968 laut ca-tools) | **Volltext gelesen** (arXiv `v1`, 16 S.) | Nur binär. Thm. 4.7/4.8 verbessern Roux für `t = 3`, `q = 2` (Residualmatrizen, Abstandssummen, Rangargument). Thm. 5.1/Kor. 5.2 zitieren Johnson–Entringer: `CAN(n − 2, n, 2) = floor(2^n/3)` mit der Deutung „Teilmenge des `n`-Würfels, die jeden `(n − t)`-Teilwürfel trifft“. Kein `q`-äres Zählargument, nichts zu `t >= q >= 3`. |
| Kostochka, „Piercing the edges of the n-dimensional unit cube“, Diskret. Analiz 28 (1976) 55–64 (Angabe nach Literaturliste bei Alon–Krech–Szabó) | Suchspur, ungelesen | Russisch, kein Volltext gefunden. Laut Zitaten binär (Würfel). |
| Kounias, Petros, Sankhya Ser. B 37 (1975) 228–240 | Suchspur, ungelesen | Keine erreichbare Fassung gefunden. Laut ca-tools (R14) Nichtexistenz von OA vom Index 1, also Schranken der Form `+1`. |
| Bai, „Covering arrays from line-polychromatic colourings of affine planes“, Preprint 30.10.2026 | Volltext in Teilen (laut Register des CA-Projekts, `docs/LITERATURE.md` Zeile 19; hier nicht erneut gelesen) | Konstruktionen, obere Schranken. Die alphaXiv-Kurzfassung (Suche, 29.11.) sagt: „With one column more, no array of index one is known …“, also nichts über untere Schranken jenseits von `+1`. |

## 4. Protokoll 7, Punkte 1 bis 5

1. **formal-conjectures:** entfällt, das Ziel stammt nicht von dort (`ZIEL.md`).
2. **Palomar:** nicht geprüft, aus demselben Grund.
3. **arXiv und Web, letzte 90 Tage:** alphaXiv-Suche (Sortierung nach Neuheit) zu „covering array“,
   „lower bound“, „orthogonal array“: neu nur Bai 30.10.2026 (bekannt) und eine Arbeit zum
   Überdeckungsradius binärer OA (`2605.03589`, Mai 2026, anderes Thema). Websuche zu
   `CAN(t, t+2, …)`: nur Hiess–Kampel und ältere Arbeiten.
4. **Fremde Repos:** GitHub-Suche („covering array lower bound“, „covering arrays“, „covering-array“,
   „surjective code“, „CAN(4,6,4)“). Treffer mit Bezug: `chrispbsmolen/ca-tools` (Tabelle),
   `Justus42/covering-arrays-theory` (eigenes Projekt), `ugroempi/CAs` (R-Paket, geklont, letzter Commit
   `7f5eb90` vom 29.11.2026: nur Konstruktionen; `lower bound` kommt nur als Abbruchkriterium der
   Nachoptimierung vor). Kein Projekt zu unteren Schranken in dieser Spalte. Kein Aufruf zur Mitarbeit
   gesehen, weil nichts Passendes da ist.
5. **Zielspezifisch:**
   - ca-tools `@ f5af2d9`, `table/lower_bounds.csv`: `(4, 6, 4)` 257 (R13), `(5, 7, 5)` 3126 (R13),
     unverändert. `table/ca_frame.csv`: bester Wert 340 bzw. 4250, unverändert.
   - ca-tools, offene Issues: #85, #86 („Wanted: arrays …“). Offene PRs: #106–#110, alle Einreichungen
     von Arrays (obere Schranken). Suche nach „lower bound“ in Issues/PRs: nur #96 (geschlossen, obere
     Schranken). Nur Titel gelesen.
   - covering-arrays-theory `@ 968376d`: `git grep` nach „264“, „3150“, „Bonferroni“, „Zählargument“,
     „surjective“, „Hiess“ in `docs/`: kein Treffer zum Argument.

**Nicht erreicht:** `www.mathematik.uni-rostock.de` und `emis.univie.ac.at` (Proxy 403), Kounias–Petros und
Kostochka (kein Volltext gefunden), Text von Issues und PRs (nur Titel), Palomar (entfällt).

## 5. Folgerung für die Runde

Abbruchregel 4 aus `ZIEL.md` greift nicht (keine Schranke `>= 264` für die Zelle gefunden). Abbruchregel 3
des Protokolls greift nicht (niemand sichtbar mit demselben Ansatz). Die übrigen Aufträge der Runde dürfen
beginnen. Das „nicht gefunden“ bleibt vorläufig, solange Quistorff–Schlage-Puchta ungelesen ist.

## 6. Zeitbelege: lief die Stand-Wache zuerst und allein?

Belegt sind nur Commit-Zeiten (Autorzeit, UTC); die Reihenfolge der Arbeitsschritte zwischen den Commits
ist meine eigene Angabe.

| Zeit (UTC) | Ereignis | Beleg |
|---|---|---|
| 18:08:27 | Start der Sitzung (Auftrag des Koordinators) | Zeitstempel im Thread |
| 18:09:16 | Status-PR (R2-00) committet, danach Beginn der Stand-Wache | Commit `9d1a90a` |
| 18:15:10 | Stand-Wache committet | Commit `15ebff0`, auf `main`-Zweig neu angewandt als `de85d04` |
| 18:18:04 | Beweiskette, Programm 1, Glied-Kontrolle committet | Commit `0567b6f`, neu angewandt als `e32168f` |

Die Dateien der Beweiskette und der Programme habe ich erst nach dem Commit `15ebff0` angelegt. Ein
unabhängiger Beleg dafür fehlt; die Commit-Zeiten zeigen nur die Reihenfolge der Commits. Programm 2 lief
in einer anderen Sitzung, nicht in dieser.

## 7. Nachtrag 29.11.2026, etwa 19:05 UTC: Quistorff–Schlage-Puchta gelesen

Justus hat das PDF hochgeladen (`generalized.surjective.pdf`, 18 Seiten, PDF-Titel `Quistorff_1140.dvi`,
erzeugt 02.07.2009, SHA-256 `fa1a2a9ffcee3ce53f6d8b0511c39c0fd258547d543040066051556221ede71b`). Die Domain
wurde nicht freigegeben, nichts umgangen.

**Lesestand: Volltext gelesen** (alle 18 Seiten, als Text aus dem PDF).

**Ergebnis: Das Zählargument steht dort nicht, 264 auch nicht. Für `CAN(4, 6, 4)` nennt die Arbeit
`257 − 375`.** Die Antwort „nicht gefunden“ bleibt; der Vorbehalt aus Abschnitt 2 entfällt für diese
Quelle.

- **Bezeichnung** (S. 2): „σq (n, s; 0) = CAN (s, n, q)“. Gesucht wäre also `σ_4(6, 4; 0)`.
- **Tabelle 3, „Bounds on σ4 (n, s; r)“, S. 16**, Zeile `6, 4`, Spalte `r = 0`: „257 − 375“, ohne Kennbuchstaben,
  also laut Schlüssel (S. 13: „Unmarked – [5], Theorem 8, 11 and 12, [14]“) aus der Colbourn-Tabelle bzw.
  Satz 8. Zeile `7, 4`: „257 − 482“. `(5, 7, 5)` liegt außerhalb der Tabellen („We restrict our tables
  for σq (n, s; r) on q + n ≦ 11“, S. 13).
- **Satz 8, S. 5**: „If there exists a q-ary (n, k) MDS code then σq (n, k; 0) = q^k, otherwise
  σq (n, k; 0) > q^k.“ Das ist nur `+1`.
- **Abschnitt 4 „Lower bounds“, S. 6–7**: nur Radius `r >= 1` (Partitionsmatrizen, „σq (n, s; s − 2)“,
  Sätze 14–16) und die binäre Schranke (11). Für `r = 0` sonst nur Satz 6, S. 4: „σq (n, s, 0) ≧ q · σq (n − 1,
  s − 1, 0)“ (Symbolfixieren).
- Kein Argument über Kugeln vom Radius 1, Paarzählung oder Bonferroni in der Arbeit.
- Nebenbefund für die Kontrollen: Tabelle 2, S. 15, `σ3(5, 3; 0)` = „28 − 33“ (Stand 2009). Unsere Schranke
  gibt 30, der heutige Wert ist 33.

**Quellenangabe, am PDF belegt bzw. berichtigt:**

- Am PDF belegt: Titel „On generalized surjective codes“, Autoren Jörn Quistorff und Jan-Christoph
  Schlage-Puchta, Zeitschrift „Studia Scientiarum Mathematicarum Hungarica“ (Kopfzeile S. 1), „Received
  May 15, 2008; accepted February 6, 2009“, „© 2009 Akadémiai Kiadó, Budapest“.
- **Berichtigung:** Das PDF trägt die DOI `10.1556/SScMath.2009.1140` (Online-Vorabfassung). Die in
  Abschnitt 2 genannte DOI `10.1556/sscmath.48.2011.1.1140` mit Band 48 (2011), Heft 1, S. 75–92 steht nicht
  im PDF; sie stammt nur aus Suchtreffern und bleibt unbelegt. Das PDF ist die Vorabfassung (Seiten 1–18),
  nicht die gedruckte Fassung.
