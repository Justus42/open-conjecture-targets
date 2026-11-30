# Prüfvermerk E: Aussage-Datei und Lean-Gerüst gegen Behauptung B2

**Prüfer:** E (eigene Sitzung, Runde 8, Punkt 2e). Ich habe weder B2 noch die Lean-Dateien geschrieben.
**Datum:** 30.11.2026.
**Auftrag:** Je Lean-Satz feststellen, ob er der Aussage seines Glieds entspricht; jede Abweichung in
Voraussetzungen, Zahlbereichen oder Lesart melden. Nichts reparieren.

## Ergebnis

Alle Lean-Aussagen in `Challenge.lean` und `B2Chain.lean` entsprechen der Aussage ihres Glieds bzw. des
Satzes B2. Ich habe keine Abweichung gefunden, die den Inhalt verfälscht oder eine Aussage falsch macht.
Gefunden habe ich sieben kleine Abweichungen (A1 bis A7): Verallgemeinerungen, eine schwächere Fassung,
fehlende Verbindungsstücke. Keine davon blockiert die späteren Runden. Dazu kommt ein Formfehler in der
B2-Datei selbst (F1).

## Geprüfte Dateien

Zweig `claude/project-thread-ddne1w` @ `e5f0094976f8834b9fccada85eec939e4cdcd553` (PR #36).

| Datei | Zeilen | SHA-256 |
|---|---:|---|
| `ziele/can-464/lean/Can464/Challenge.lean` | 121 | `6dfc2c1f78d0ff039adde9b37193389abd678aa425fd226dd5f2b3ad22633672` |
| `ziele/can-464/lean/Can464/B2Chain.lean` | 291 | `1355422306ea080f86eaf9ae75aa03389fbf849bc0cba571d8a9d85547b783e6` |
| `ziele/can-464/lean/Can464/B2Checks.lean` | 91 | `e17972869b0a38aabcac332d264535dd0ccd23d55206fba3c6c55ae7e452b919` |
| `ziele/can-464/behauptungen/b2-symbolschnitt-t-t2-q.md` | 312 | `ef39fab1e7ef1ccaadc4481bf9ad3c6ba638eef0c8849e3413e9d4024874e205` |
| `PROTOKOLL.md` (nur Abschnitt 5 gelesen) | 233 | `311fd311970eff5480afdbcd9beaa4f20e715bc4876b8e5c2aefcfc54967935e` |

Actions-Lauf 7 (`can-464 Lean build`, ID 46335099935, Job 141573508806) lief auf Commit `331d8be`, nicht
auf `e5f0094`. Geprüft: `git diff 331d8be e5f0094 -- ziele/can-464/lean ziele/can-464/behauptungen .github`
ist leer. Der einzige Commit dazwischen (`e5f0094`, Bericht und Status) ändert keine geprüfte Datei. Der Lauf
gilt also für den geprüften Stand.

## Satz B2 und Aussage-Datei (`Challenge.lean`)

| Lean | B2 | Urteil |
|---|---|---|
| `IsCoveringArray N t k q A` | Glied 0: Folge von Wörtern, jede `t`-Menge `T`, jedes `u`, ein Index | entspricht. Zeilen über `Fin N` indiziert, gleiche Wörter erlaubt, alle `T` mit `T.card = t`. |
| `lhsB2 t q x` | linke Seite von (1) | entspricht. `n = t+1`, `s = q−1`, `J = C(t+1,2)`, `y = x / q`, `r = y % s`, alles in `ℤ`. Für `x ≥ 0`, `q ≥ 2` sind `Int.ediv`/`Int.emod` gleich `⌊x/q⌋` bzw. `y mod s`. |
| `dB2 t q` | `D = q^t s (n−q)` | entspricht. |
| `b2_bound` | Satz B2, (1) | entspricht. Voraussetzungen `2 ≤ q`, `q ≤ t`, `k = t+2`, wiederholte Zeilen erlaubt. „`x ≥ 0`“ als `q^t ≤ N`; (1) als `D ≤ q · A(x)`, gleichwertig wegen `q > 0` (und `D/q` ist ganz, da `t ≥ 1`). |
| `lhsB2_strictMonoOn` | „streng steigend auf den ganzen `x ≥ 0`“ | entspricht (`StrictMonoOn … (Set.Ici 0)`). |
| `ca_4_6_4_ge_278` | Satz, Glied 12 | entspricht. Statt `CAN(4,6,4) ≥ 278` die Form „jedes `CA(N;4,6,4)` hat `N ≥ 278`“, wie von Justus verlangt; ganze Zahlen, kein Infimum. |
| `ca_5_7_5_ge_3295` | Satz, Glied 13 | entspricht, wie oben. |
| `ca_4_6_4_ge_264`, `ca_5_7_5_ge_3150` | alte Aussagen aus B1 | Herleitung aus 278 bzw. 3295 per `le_trans`/`norm_num`, im Log sichtbar. Wortlaut von B1 **nicht geprüft** (B1 nicht auf meiner Positivliste). |
| `count_bound` | nicht Teil von B2 | im Docstring klar als „not pursued“ gekennzeichnet. Erfüllt die Vorgabe „aus dem Build nehmen oder klar kennzeichnen“ (zweite Möglichkeit). |

## Gerüst (`B2Chain.lean`), Glied für Glied

| Glied | Lean | Urteil |
|---|---|---|
| 0 | `mult`, `IsFirst`, `holes`, `Line`, `OnLine`, `occ`, `Lsum`, `deg`, `Orient`, `Face`, `OnFace`, `faceRows`, `mF`, `aF`, `bF`, `holeRhs` | entspricht. `holes` = Wörter mit Hamming-Abstand `> 1` zu jeder Zeile, also das Komplement der Kugelvereinigung; hängt nur von der Wortmenge ab. Gerade = freie Stelle plus Werte an den übrigen Stellen; Fläche = Paar `p < h'` plus Werte an den übrigen `n−2` Stellen; `a`, `b` = Zahl der benutzten Werte an `p` bzw. `h'`. `holeRhs n q e` = rechte Seite von (2) mit `M = q^(n−2) + e`. |
| 1 | `glied1` | entspricht: alle `m_{T,u} ≥ 1`, `∑ (m_{T,u} − 1) = P − q^v`, Zahl der Nicht-Erstvorkommen `= P − q^v`, `q^v ≤ P`. Siehe A1 (Reihenfolge). |
| 2 | `Pfun`, `Gfun`, `glied2_step`, `lhsB2_eq`, `glied2_lhs` | entspricht. `glied2_step`: `n(n−q) ≤ G(u+1) − G(u)` und `n ≤ n(n−q)` für `u ≥ 0`, `n − 1 ≥ q ≥ 2`. Die Zwischengleichung `2J − ns = n(n−q)` steht nicht eigens da; sie ist eine Rechenidentität und für die Kette nicht nötig. `lhsB2_eq`: `A(x) = t x + G(⌊x/q⌋)`. `glied2_lhs`: `A(x+1) − A(x) ≥ t`. Siehe A5. |
| 3 | `glied3_dedup`, `glied3_holes`, `glied3_lhs`, `holeRhs_eq`, `glied3_holeRhs` | entspricht im Inhalt. Siehe A2 (Streichung ohne Reihenfolge) und A3 (Monotonie nur `≤`). `holeRhs_eq` ist die Umformung `q^n − (1+ns)q^(n−2) + G(e) − e`, ohne Voraussetzung (gilt als Identität). |
| 4 | `glied4` | entspricht: `ℓ = nM − L`, `∑_{w∉U} d(w) = q(nM − L) − nM`, (3). Verschiedene Zeilen als `Function.Injective B`. Siehe A4 (CA-Voraussetzung fehlt). |
| 5 | `glied5` | entspricht: `m_F ≥ 1` für alle Flächen, `∑_{w∉U} C(d,2) = ∑_F (a_F b_F − m_F)`. Voraussetzungen: verschiedene Zeilen, Stärke `n − 2`. Siehe A4. |
| 6 | `glied6` | entspricht: `∑_F (2m − a − b) = (n−1)L`, `qL ≤ (n−1)L`, (4). Voraussetzungen: verschiedene Zeilen, Stärke `n − 2`, `n − 1 ≥ q`. Siehe A4. |
| 7 | `glied7_faces`, `glied7_sq` | entspricht. `glied7_faces`: Summe von `m_F − 1` über die Flächen einer Orientierung `= M − q^(n−2)`, und `(a−1)(b−1) ≤ min(m−1, s)^2` für jede Fläche. `glied7_sq`: für natürliche `z_i` mit Summe `e` gilt `∑ min(z_i, s)^2 ≤ s e − P(e)`, `s = q − 1 ≥ 1`. Siehe A4 und A6. |
| 8 | `glied8` | entspricht: jedes `CA(M; n−2, n, q)`, wiederholte Zeilen erlaubt, `n − 1 ≥ q ≥ 2`, `H ≤ holeRhs n q (M − q^(n−2))`. |
| 9 | `cutRows`, `cut`, `symCount`, `glied9` | entspricht. Schnitt = Zeilen mit `α` in Spalte `c`, in ursprünglicher Reihenfolge (`orderEmbOfFin`), Spalte `c` gestrichen (`succAbove`). `glied9`: Schnitt ist `CA(M; t−1, t+1, q)`, `M ≥ q^(t−1)`, und bei seltenstem `α` gilt `M − q^(t−1) ≤ (N − q^t)/q`. Beliebige Spalte, beliebiger Gleichstand: wie B2. |
| 10 | `glied10` | entspricht: `N − M − H ≤ (t+1)(N − q^t)` für jede Spalte und jedes Symbol, wiederholte Zeilen erlaubt, keine Seltenheit verlangt. Siehe A1. |
| 11 | `glied11_e`, `glied11_y` | entspricht: `D ≤ q (t x + G(e))` für den tatsächlichen Überschuss `e`; bei seltenstem `α` (1). |
| Zusammenbau | `b2_bound_of_glieder` | Beweis ohne `sorry` (keine `sorry`-Warnung in Zeile 281 im Log), nutzt nur `glied1` und `glied11_y`. Aussage wörtlich gleich `b2_bound`. Siehe A7. |

Glieder 12 bis 14 haben kein Gerüst. Das verlangt der Auftrag (Punkt 2c: Glieder 1 bis 11) auch nicht.
Die Zahlen der Glieder 12 und 13 (`D`, `A(21)`, `A(22)`, `A(169)`, `A(170)`) sind in `B2Checks.lean`
per `decide +kernel` gegengeprüft, mit je einer Negativkontrolle.

## Abweichungen

- **A1 (Glied 1, Glied 10), Reihenfolge.** B2 Glied 1 gilt für „beliebige feste Reihenfolge“, Glied 10
  ordnet die Zeilen um (Schnittzeilen zuerst). `glied1` ist nur für die Reihenfolge von `Fin P` formuliert.
  Das reicht, weil `glied1` für jedes Array gilt: Ein umgeordnetes Array `A ∘ σ` ist wieder ein CA. Der
  Beweis von `glied10` muss diesen Schritt selbst machen. Kein Inhaltsfehler, Hinweis für Runde 11.
- **A2 (Glied 3), Streichung.** B2 streicht „alle Vorkommen außer dem ersten“. `glied3_dedup` verlangt nur
  irgendein Array mit verschiedenen Zeilen, gleicher Wortmenge, `N' ≤ N` und gleicher Stärke. Die
  Reihenfolge wird in Glied 3 nicht gebraucht. Gleichwertig für die Kette.
- **A3 (Glied 3), schwächere Monotonie.** B2 sagt, die rechte Seite von (2) wächst je Schritt in `e` um
  mindestens `n − 1`. `glied3_holeRhs` sagt nur `e' ≤ e ⇒ holeRhs e' ≤ holeRhs e`. Schwächer, reicht für die
  Übertragung. Die Schrittgröße `n − 1` ist nicht formalisiert.
- **A4 (Glieder 4 bis 7), weniger Voraussetzungen.** B2 stellt die Glieder 4 bis 7 unter die Voraussetzung
  „Array der Flächenrechnung“ (`CA(M; n−2, n, q)` mit `n − 1 ≥ q`). In Lean fehlen Teile davon:
  `glied4` ohne CA und ohne `n − 1 ≥ q`; `glied5` ohne `n − 1 ≥ q`; `glied6` ohne `q ≥ 2`;
  `glied7_faces` ohne `q ≥ 2` und ohne `n − 1 ≥ q`, und der zweite Teil gilt für alle Flächen, nicht nur
  die der Orientierung `o`. Damit sind die Lean-Sätze stärker als die Glieder. Gefahr: ein stärkerer Satz
  könnte in Randfällen falsch sein. Ich habe das nachgerechnet (siehe „Gegenrechnung“): kein Gegenbeispiel,
  auch nicht bei `n ≤ 1`, `q = 1` oder ohne CA. Belegart **Suche** für die Randfälle, nicht voll.
- **A5 (Glied 2), Bereich.** `lhsB2_eq` und `holeRhs_eq` gelten in Lean für alle ganzen `x` bzw. `e`, B2
  braucht sie nur für `x, e ≥ 0`. Als Identitäten sind sie überall richtig. Kein Problem.
- **A6 (Glied 7), allgemeinere Summe.** `glied7_sq` gilt für beliebige endliche Familien natürlicher Zahlen,
  B2 nur für die `z_F` einer Orientierung. Die Nichtnegativität `z_F ≥ 0` folgt erst aus `m_F ≥ 1`
  (`glied5`, erster Teil); der Beweis von `glied8` muss das verbinden.
- **A7 (Zusammenbau), fehlende Verbindungen.** `Challenge.b2_bound` wird nicht aus
  `b2_bound_of_glieder` bewiesen (das ginge nicht direkt, weil `B2Chain` die Datei `Challenge` importiert).
  Ebenso fehlen Verbindungen von `glied2_lhs` zu `lhsB2_strictMonoOn` und von `b2_bound` zu
  `ca_4_6_4_ge_278` / `ca_5_7_5_ge_3295` (Glieder 12, 13). Für Runde 13 muss diese Verbindung hergestellt
  werden, sonst bleiben die Aussagen der Aussage-Datei mit `sorry`.

## Formfehler in B2 (nicht in Lean)

- **F1.** `b2-symbolschnitt-t-t2-q.md`, Zeile 31: übrig gebliebenes Bruchstück
  ``<!-- Beginn Entwurf -->$/,$p' behauptungen/b2-symbolschnitt-t-t2-q.md | tail -n +2)` (keine Ausgabe).``
  Vermutlich (unbelegt, Fassung 1 nicht gelesen) ein Rest der alten Zeile „Nachprüfbar mit …“. Es widerspricht Zeile 28 („Die Ausgabe
  zeigt genau die zwei geänderten Zeilen“). Den in Zeile 28 genannten `diff` stört es nicht: Das Muster
  `^<!-- Beginn Entwurf -->$` trifft Zeile 31 nicht, weil sie nach dem Kommentar weitergeht; der `diff`
  beginnt erst bei Zeile 33. Den `diff` selbst habe ich nicht ausgeführt, weil der Entwurf unter
  `versuche/` nicht auf meiner Positivliste steht. Nur Form, kein Inhalt.

## Build-Log (Lauf 7)

- Ergebnis `success`, Ereignis `workflow_dispatch`, frischer Checkout (`--depth=1` auf `331d8be`),
  Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- Schritt „Forbid native_decide“ grün (grep ohne Treffer).
- `sorry`-Warnungen: 5 in `Challenge.lean` (Zeilen 72, 79, 84, 89, 112) und 19 in `B2Chain.lean` (alle
  Glied-Sätze). Das stimmt mit den Dateien überein: genau die Sätze mit `sorry` im Quelltext, keine in
  `B2Checks.lean`, keine in `b2_bound_of_glieder`.
- Die von Lean ausgegebenen Aussagen (`#print`) von `lhsB2`, `dB2`, `b2_bound`, `lhsB2_strictMonoOn`,
  `ca_4_6_4_ge_278`, `ca_5_7_5_ge_3295`, `ca_4_6_4_ge_264`, `ca_5_7_5_ge_3150`, `IsCoveringArray`,
  `count_bound` stimmen mit dem Quelltext überein.
- Axiome: alle B2-Aussagen und `b2_bound_of_glieder` zeigen `sorryAx` (erwartet, offen). Die Kontrollen
  `lhs_4_4_22`, `lhs_5_5_170` ohne Axiome, `holes_row000`, `cutRows_ca5` nur `propext`, `Classical.choice`,
  `Quot.sound`.
- Am Rande: Der Workflow lädt den elan-Installer von `raw.githubusercontent.com/leanprover/elan/master`,
  also ohne feste Version. Die Lean-Version selbst ist durch `lean-toolchain` festgelegt. Für 5.1 Punkt 1
  kein Hindernis, aber nicht reproduzierbar im strengen Sinn.

## Gegenrechnung (Prüfwerkzeug, Belegart Suche)

Zwei kleine Python-Skripte, nur in meiner Arbeitsumgebung, nicht eingecheckt:
`chk.py` (SHA-256 `361edc46be5f0314132b53b3ce606d68fea684e4cf69d19c95a69de5a3703505`) und `chk910.py`
(SHA-256 `ba064e23e07ef0c9027525a9b4b04479fc7a2c27eeea7fd3bfe656ba9f3ac90f`). Sie werten die
Lean-Aussagen in Python nach, nicht die Lean-Definitionen selbst.

- **Kontrolle, die anschlagen muss:** das Beispiel aus B2 Glied 6 (`000, 000, 111`, `n = 3`, `q = 2`)
  verletzt (4) bei wiederholten Zeilen. Das Skript meldet die Verletzung. Zweite Negativkontrolle:
  `glied9` dritter Teil ohne die Bedingung „seltenstes Symbol“ schlägt in 2850 Fällen an.
- **Glieder 4 bis 7 (mit den schwächeren Lean-Voraussetzungen, A4):** alle Mengen verschiedener Zeilen
  für `n ≤ 3`, `q ≤ 3` (bei `n = 3, q = 3` nur bis 4 Zeilen); dazu 36 zufällige `CA(M; 2, 4, 2)`, davon 24
  mit wiederholten Zeilen, für Glied 8. Kein Verstoß.
- **Glied 2:** `glied2_step` für `2 ≤ q ≤ 7`, `q+1 ≤ n ≤ 11`, `0 ≤ u < 200`; `glied2_lhs` für
  `2 ≤ q ≤ 6`, `q ≤ t ≤ 9`, `0 ≤ x < 300`. Kein Verstoß.
- **Glied 7, `glied7_sq`:** alle Familien mit bis zu 4 Werten in `0..8`, `2 ≤ q ≤ 5`. Kein Verstoß.
- **Glieder 9, 10:** 1617 zufällige `CA(N; t, t+2, q)` für `(t, q)` in `(0,2), (1,2), (1,3), (2,2), (2,3), (3,2)`,
  wiederholte Zeilen erlaubt, jede Spalte, jedes Symbol. Kein Verstoß gegen (S) oder `glied9`.
- **Zahlen:** kleinstes `x` mit (1) ist 22 bei `(4,4)` und 170 bei `(5,5)`, also 278 und 3295.

Das beweist nichts. Es senkt nur die Gefahr, dass ein Lean-Satz in einem Randfall falsch formuliert ist.

## Was ich nicht geprüft habe

- Ob die Prosa-Begründungen von B2 stimmen. Das war nicht der Auftrag; die Kette ist „behauptet“.
- Den Wortlaut von B1 und die Herkunft der alten Aussagen 264 und 3150.
- 5.1 Punkt 3 (Vergleich mit formal-conjectures): `Challenge.lean` sagt selbst, die Aussage sei eine eigene
  Formalisierung und nicht aus formal-conjectures übernommen.
- Den `diff` aus Zeile 28 der B2-Datei (Entwurf nicht auf der Positivliste).

## Bericht

**Ergebnis.** Aussage-Datei und Gerüst entsprechen B2 Glied für Glied; keine Abweichung, die den Inhalt
verfälscht. Sieben kleine Abweichungen (A1 bis A7, meist stärkere oder allgemeinere Lean-Sätze und
fehlende Verbindungsstücke) und ein Formfehler in der B2-Datei (F1).

**Belege.** Geprüfter Stand `e5f0094` (PR #36), Hashes oben; Actions-Lauf 7 (ID 46335099935) auf `331d8be`,
gleiche Lean-Dateien.

**Abweichungen und eigene Fehler.** Zweigname: Die Plattform gibt mir den Zweig
`claude/project-thread-mlmxx5` vor; er beginnt nicht mit `can-464/…` (CLAUDE.md Regel 4). Der PR-Titel
trägt das Kürzel. Die Gegenrechnung ist ein neues Prüfwerkzeug; Negativkontrollen siehe oben. Sonst keine.

**Offene Punkte.** A7 (Verbindung `b2_bound` zu den Zahlaussagen) muss bis Runde 13 erledigt sein. F1
kann der Koordinator in einer Formkorrektur beheben lassen. A1 und A6 sind Hinweise für die Beweisrunden.

**Empfehlung.** Weiter mit Runde 9 auf diesem Gerüst.
