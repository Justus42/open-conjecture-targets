> **OpenRouter-Antwort**
>
> - Modell: openai/gpt-6.2-astra
> - Betreiber: OpenAI (laut OpenRouter)
> - Datum: 30.11.2026, 00:02
> - Batch: Auftrag openrouter:batch-1795992380-THgewFO6MRc7jgsoRhtt, abgegeben 29.11.2026, 23:46, fertig 29.11.2026, 23:52
> - Eingelesene Dateien: speichert OpenRouter nicht (siehe Abgabe-Meldung)
> - Tokens: Eingabe 8.451 · Ausgabe 12.718 (davon Denken 10.491) · gesamt 21.169
> - Kosten laut OpenRouter: 0,29 US-$
> - Datenregel: Batch: laut OpenRouter kein Training (Konto-Regel und Betreiber aus provider.only); kein ZDR, 30 Tage gespeichert, USA
> - Denkstufe: high
> - finish_reason: stop

---

**1. Kugelüberlappung an den Überschuss besetzter Flächen verrechnen, dann auf einen kleinen Symbolschnit﻿t anwenden. — BEWIESEN (vollständig hier)**

Das ergibt insbesondere **\(CAN(4,6,4)\ge279\)** und **\(CAN(5,7,5)\ge3295\)**. Der Unterschied zu B1: Eine Fläche mit \(m\) Zeilen erzeugt nicht beliebig viele verschiedene Überlappungswörter, selbst wenn sie viele Zeilenpaare enthält.

Die neue Ungleichung für \(t\ge q\) lautet, mit \(n=k-1,\ J=\binom n2,\ s=q-1,\ D=q^t(q-1)(t+1-q)\),
\[
 t x+(qJ-ns)y-Jr(s-r)\ \ge\ D/q,\qquad
 y=\lfloor x/q\rfloor,\quad r=y\bmod s. \tag{1}
\]
Sie ersetzt Glieder 2–12; unverändert bleiben die Definitionen, die Kugelgröße (1 in B1) und die Überschussidentität aus Glied 10. Für die untere Schranke darf man ein minimales Array, also verschiedene Zeilen, annehmen.

**Flächenrechnung.** Betrachte zunächst ein Array in \(n\) Dimensionen von Stärke \(n-2\), mit \(M=q^{n-2}+e\) Zeilen. Sei \(H\) die Zahl der Wörter außerhalb aller Einskugeln. Für \(n-1\ge q\) gilt
\[
 H\le q^n-(1+ns)M+J\,[qe-r_e(s-r_e)],\qquad r_e=e\bmod s. \tag{2}
\]
Zum Beweis sei \(L\) die Summe von „Belegung minus eins“ über alle **besetzten** Achsengeraden. Es gibt \(nM-L\) solche Geraden. Durch ein Nicht-Zeilenwort mögen \(d\) besetzte Geraden laufen. Summiert über Nicht-Zeilenwörter ist \(\sum d=q(nM-L)-nM\). Die Mehrfachzählung beim Übergang zur Vereinigung ist höchstens \(\sum\binom d2\).

In einer zweidimensionalen Koordinatenfläche mit \(m\ge1\) Zeilen und \(a,b\) benutzten Werten auf den beiden Achsen kommen genau \(ab-m\) Beiträge zu dieser Paarsumme vor. Außerdem summiert sich \(2m-a-b\) über alle Flächen zu \((n-1)L\ge qL\): Jede Gerade wird in \(n-1\) Flächen berücksichtigt. Damit ist
\[
 H\le q^n-(1+ns)M+\sum_{\rm Flächen}\big[(a-1)(b-1)+m-1\big].
\]
Setze \(z=m-1\). Der Summand ist höchstens \(\min(z,s)^2+z\). Bei fester Orientierung summieren sich die \(z\) zu \(e\). Für die Quadratsumme darf man jedes \(z>s\) in Blöcke der Größe höchstens \(s\) zerlegen; danach maximiert Auffüllen möglichst vieler voller Blöcke die Quadratsumme. Sie beträgt also höchstens \(se-r_e(s-r_e)\). Das beweist (2).

**Symbolschnitt.** Fixiere in einer Spalte das seltenste Symbol. Sein Schnitt hat \(M=q^{t-1}+e\) Zeilen, \(e\le y\). Von den \(N-M\) übrigen Zeilen lassen sich nach Streichen dieser Spalte alle bis auf höchstens \(H\) wie folgt verrechnen: Liegt das Restwort in einer Schnittkugel, stimmt es außerhalb einer weiteren Spalte \(j\) mit einer Schnittzeile überein. Bei Restwörtern in Kugellöchern verrechne alle bis auf das erste Vorkommen mit einem früheren identischen Restwort. Für jedes \(j\) verbraucht das höchstens \(x\) Überschusseinheiten der entsprechenden \(t\)-Projektion: Bei Anordnung der Schnittzeilen zuerst wird nur ein nicht-erstes Vorkommen belastet. Also \(N-M-H\le nx\). Einsetzen von (2) gibt (1) zunächst mit \(e\) statt \(y\). Erhöhen von \(e\) um eins erhöht die linke Seite um mindestens \(qJ-ns-J(s-1)=2J-ns>0\).

Hier die ganzzahlige Auswertung. Die beiden Prüfwerte sind die linken Seiten von (1) bei \(x_0-1,x_0\); Monotonie schließt alle kleineren Werte aus.

| \((t,k,q)\) | \(D/q\) | Prüfwerte | erstes \(x_0\) | Schranke dieser Methode |
|---|---:|---:|---:|---:|
| \(2,4,2\) | 2 | 0, 2 | 1 | 5 |
| \(3,5,2\) | 8 | 3, 14 | 2 | 10 |
| \(4,6,2\) | 24 | 23, 27 | 3 | 19 |
| \(5,7,2\) | 64 | 39, 68 | 4 | 36 |
| \(3,5,3\) | 18 | 16, 19 | 5 | 32 |
| \(4,6,4\) | 192 | 189, 193 | 22 | **279** (Zusatz unten) |
| \(5,7,5\) | 2500 | 2483, 2524 | 170 | **3295** |

**Gemeinsame Projektionskontrolle für \(q=4,x=22\).** Der seltenste Schnitt muss \(e=5\) haben; bei \(e=4\) wäre die linke Seite nur \(88+100-20=168\). Bei \(e=5\) bleibt genau eine Einheit Spielraum (\(193-192\)). In *jeder* Dreierprojektion dieses fünfdimensionalen Schnitts muss der Überschuss daher als \(3+2\) verteilt sein: Nur diese Partition von 5 erreicht \(\sum\min(z,3)^2=13\), alle anderen erreichen höchstens 11. In beiden schweren Flächen müssen die Zeilen auf **beiden** freien Achsen verschiedene Werte haben; andernfalls verliert \((a-1)(b-1)\) mindestens zwei weitere Einheiten.

Wähle in einer solchen Dreierprojektion zwei Spalten, die das schwere Tupel mit Überschuss 3 vom Tupel mit Überschuss 2 trennen, und fixiere die Werte des ersteren. Der entstehende dreidimensionale Kasten enthält \(4+3=7\) Zeilen. Für jede seiner drei Achsen liegt der Überschuss 3 in einer einzigen Ebene senkrecht zu dieser Achse: Die zugehörige Dreierprojektion hat ja ebenfalls das Profil \(3+2\), und nur der Teil 3 kann im Kasten liegen. Das gibt drei Ebenen mit je vier Zeilen. Zwei davon teilen höchstens eine Zeile, nach der Verschiedenheit auf den freien Achsen. Ihre Vereinigung enthält somit mindestens \(12-3=9\) Zeilen, Widerspruch. Also \(x\ge23\).

**2. Binäre Gleichheitsfälle der Symbolrekursion koppeln. — BEWIESEN (vollständig hier)**

Die zusätzliche Ungleichung ist
\[
 CAN(4,6,2)\ge 2\,CAN(3,5,2)+1.
\]
Sonst verwende ich \(CAN(t,k,q)\ge q\,CAN(t-1,k-1,q)\): Jeder Symbolschnitt ist selbst ein Covering Array. Das ergänzt die erste Methode; aus B1 sind hierfür nur die Definition und die Ausgangsschranke 5 nötig.

In einem binären Vier-Spalten-Array der Stärke 2 mit fünf Zeilen hat nach Spaltenkomplementierung jede Spalte Gewicht zwei: Beide Symbolklassen brauchen mindestens zwei Zeilen. Die vier Zweiermengen der Einspositionen schneiden einander in genau einem Element, wegen der vier verlangten Symbolpaare. Vier solche Kanten bilden einen Stern (ohne gemeinsamen Punkt sind höchstens die drei Dreieckskanten möglich). Der Zeilensatz besteht also normalisiert aus \(1111\) und den vier Einheitswörtern. Insbesondere ist er durch die vier Spaltensummen eindeutig bestimmt.

Bei zehn Zeilen in fünf Spalten und Stärke 3 hat jeder Symbolschnitt genau fünf Zeilen; jede Spalte ist folglich ausgeglichen. Die zwei Schnitte an einer Spalte haben in den restlichen Spalten komplementäre Summen, sind nach der Eindeutigkeit also wortweise Komplemente voneinander. Der Fünf-Spalten-Zeilensatz ist antipodal. Bei zwanzig Zeilen in sechs Spalten wäre daher der Zeilensatz unter jedem Flip „alle Bits außer \(i\)“ invariant. Diese sechs Flips erzeugen sämtliche Einzelflips (ihr Produkt flippt alle Bits), also müsste der Satz den ganzen Würfel enthalten.

Damit ergeben sich kombiniert in der verlangten Reihenfolge **\(5,10,21,42,32,279,3295\)**: binär \(5,2\cdot5,2\cdot10+1,2\cdot21\); sonst bleiben die Tabellenwerte. Kein Vergleichswert wird überschritten. Der binäre Zusatz beruht auf der Eindeutigkeit eines minimalen Schnitts aus seinen Spaltensummen, nicht allein auf dem Verbot leerer Flächen; eine entsprechende Eindeutigkeit für \(q\ge3\) setze ich nicht voraus.

Für \(CAN(4,6,4)\) halte ich mit weiter gekoppelten Schnitt- und Flächenprofilen eine Schranke im Bereich **280–300** für ein sinnvolles Arbeitsziel, nicht für bewiesen. Der Ausschluss von 278 zeigt konkret, dass getrennt fast scharfe Projektionsprofile miteinander unverträglich sein können; einen vergleichbaren Hebel bis nahe 340 sehe ich aus dieser Rechnung nicht.
