---
title: Wahl
source_revision: 1de7c0a3b40114e2b45d8096cc3ef0799fd05ab7
source_file: docs/help/en/user_manual/polls/stv/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  exporting-ballots: e8609ddd8913e9c6
  share-an-outcome: fb4f8a3fd4f4322a
generated:
  introduction: d7dae201e7c0d021
  when-to-use-stv: 07745b80cb4b4531
  creating-an-stv-election: 190f2528ad909888
  number-of-seats: 8a0edc4390ad4ad8
  counting-method: 93e9aa71254df7f2
  quota-type: 40cade293e4f407e
  how-voting-works: 45f9d167db625f95
  how-counting-works: 2276fea0469e04ce
  understanding-results: 32edb2da76c0e85b
  method-and-quota: 5fd11096fe63313e
  elected-candidates: 1f60b374dbc6d9bd
  round-by-round-details: 06e99ac5e0657ee4
  exporting-ballots: 83303351415d1187
  share-an-outcome: b4028ac7f52dae31
title_source: 4e5c805d417e4c1e
title_generated: a9985530aa4e7e54
---

<!-- translation-section: introduction -->

# Wahl

Loomios Abstimmung **Wahl** verwendet **Single Transferable Vote (STV)**, eine Abstimmungsart mit Rangfolge, bei der eine oder mehrere Personen aus einem Kreis von Kandidierenden gewählt werden. Bei Wahlen mit mehreren zu wählenden Personen sorgt sie für eine proportionale Vertretung, sodass die gewählten Personen die Vielfalt der Ansichten unter den Abstimmenden widerspiegeln. Wenn nur eine Person gewählt wird, funktioniert sie als Wahl mit integrierter Stichwahl.

<!-- translation-section: when-to-use-stv -->

## Wann du eine Wahl verwenden solltest

Verwende eine Wahl, wenn du:

- einen **Ausschuss, einen Vorstand oder eine Gruppe von Delegierten** aus vorgeschlagenen Personen wählen möchtest
- eine **proportionale Vertretung** sicherstellen möchtest, bei der Minderheiten Sitze entsprechend ihrer Unterstützung gewinnen können
- **eine einzelne Person** mit integrierter Stichwahl wählen möchtest, bei der Stimmen für die Option mit den wenigsten Stimmen auf die nächsten Präferenzen der Abstimmenden übertragen werden, bis eine Option eine Mehrheit erreicht

>[!NOTE]
>STV ist **nicht** dasselbe wie Loomios [Rangfolge-Abstimmung](/en/user_manual/polls/rank). Die Rangfolge addiert die Punkte aller gewählten Optionen zu einer Gesamtrangfolge. STV verwendet Ausschlussrunden und Stimmenübertragungen und eignet sich sowohl für Wahlen mit einer als auch mit mehreren zu wählenden Personen.

<!-- translation-section: creating-an-stv-election -->

## Eine Wahl erstellen

Wähle beim Starten einer Abstimmung **Wahl** als Abstimmungstyp und füge die Kandidierenden als Optionen hinzu. Du kannst die Wahl anpassen, indem du die **Anzahl der Sitze**, die **Auszählungsmethode** und den **Quotentyp** festlegst.

In diesem Beispiel wählt All Hands Sailing Club drei Ausschussmitglieder für eine zweijährige Amtszeit. Das Formular beschreibt die Aufgabe, listet fünf Kandidierende auf und verwendet Scottish STV mit der Droop-Quote.

![Das Formular für die Wahl mit drei Sitzen, Scottish STV, Droop-Quote und fünf Kandidierenden](form.png)

<!-- translation-section: number-of-seats -->

### Anzahl der Sitze

Wie viele Personen gewählt werden sollen. Die Anzahl muss mindestens 1 betragen und kleiner sein als die Anzahl der Kandidierenden. Setze sie auf 1 für eine Wahl mit integrierter Stichwahl, bei der eine einzelne Person gewählt wird.

<!-- translation-section: counting-method -->

### Auszählungsmethode

Es gibt zwei Methoden zur Auszählung der Stimmen:

Scottish STV
  : Empfohlen. Die Weighted Inclusive Gregory Method (WIGM), die seit 2007 bei schottischen Kommunalwahlen verwendet wird. Klar definierte, einfache Regeln. Für die meisten Organisationen am besten geeignet.
  
Meek STV
  : Eine genauere Methode, deren Auszählung nur ein Computer durchführen kann. Wenn eine kandidierende Person gewählt wird, gibt Meek den nicht benötigten Anteil jeder Stimme weiterhin an die nachfolgenden Präferenzen der abstimmenden Person weiter. Das gilt auch für Stimmen, die die gewählte Person erst später in der Auszählung erreichen. Wenn eine kandidierende Person ausscheidet, werden die Stimmen erneut ausgezählt, als hätte diese Person nie kandidiert. Weniger Stimmen bleiben ungenutzt als bei Scottish STV, aber die Auszählung lässt sich nicht von Hand überprüfen.

<!-- translation-section: quota-type -->

### Quotentyp

Die Quote ist die Mindestanzahl an Stimmen, die eine kandidierende Person benötigt, um einen Sitz zu gewinnen. Es gibt zwei Möglichkeiten:

Droop
  : Empfohlen. Die Standardquote für STV-Wahlen, die in Irland, Australien und Schottland verwendet wird. Sie ist die kleinste Quote, die höchstens so viele Kandidierende erreichen können, wie Sitze zu vergeben sind. Eine Gruppe von Abstimmenden, die ihre eigenen Kandidierenden an erster Stelle einordnet, gewinnt mindestens so viele Sitze, wie ihre Stimmen vollständige Quoten ergeben. Sie wird so berechnet:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Eine größere Quote. Gruppen mit vielen Stimmen benötigen für jeden gewonnenen Sitz mehr davon, sodass kleinere Gruppen eher die letzten Sitze gewinnen können. Sie wird so berechnet:
    \\[ \frac{votes}{seats}\\]

In beiden Formeln ist *votes* die Anzahl der Stimmzettel, auf denen mindestens eine kandidierende Person eingeordnet ist.

Meek STV berechnet die Quote ohne Rundung, bei Droop als votes ÷ (seats + 1). Die Quote wird in jeder Runde anhand der Stimmen neu berechnet, die noch auf Kandidierende entfallen. Eine kandidierende Person muss die Quote überschreiten, um gewählt zu werden.
  
  >[!TIP]
  > Die Droop-Quote ergibt immer eine kleinere Stimmenzahl als die Hare-Quote. Bei 100 Stimmen und vier Sitzen beträgt die Droop-Quote 21 und die Hare-Quote 25. Bei 100 Stimmen und einem Sitz beträgt die Droop-Quote 51 (eine Mehrheit, mehr als 50 %) und die Hare-Quote 100. Deshalb ist Droop die richtige Wahl, wenn eine einzelne Person gewählt werden soll.

<!-- translation-section: how-voting-works -->

## So funktioniert die Stimmabgabe

In diesem Beispiel wählt All Hands Sailing Club drei Mitglieder in seinen ehrenamtlichen Ausschuss. Abstimmende ziehen die Kandidierenden über die Linie und ordnen sie nach ihrer Präferenz:

![Ein STV-Stimmzettel mit Kandidierenden, die nach Präferenz über die Linie gezogen wurden](stv-vote-in-progress.png)

- **Ordnen 1** = bevorzugte kandidierende Person
- **Ordnen 2** = zweite Wahl
- Ordne so viele Kandidierende, wie du möchtest

Abstimmende müssen mindestens eine kandidierende Person einordnen, aber nicht alle. Die Anzahl der Kandidierenden, die eine abstimmende Person einordnen kann, ist nicht durch die Anzahl der Sitze begrenzt: Auch bei einer Wahl mit nur einem zu vergebenden Sitz können Abstimmende weitere Präferenzen bis hin zu allen Kandidierenden angeben. Nicht eingeordnete Kandidierende erhalten keinen Anteil der Stimme dieser abstimmenden Person.

STV-Abstimmungen haben keine integrierte Option zur Enthaltung. Mitglieder, die sich enthalten möchten, können einfach nicht abstimmen. Vermeide es, „Enthaltung“ als Kandidatenoption hinzuzufügen, es sei denn, du musst Enthaltungen auf dem Stimmzettel erfassen. Loomio zählt diese Option wie jede kandidierende Person: Stimmzettel, auf denen sie eingeordnet ist, zählen bei der Berechnung der Quote mit. Wenn genügend Abstimmende sie an erster Stelle einordnen, kann sie länger als andere Optionen im Rennen bleiben oder diese besiegen.

<!-- translation-section: how-counting-works -->

## So funktioniert die Auszählung
Die Auszählung läuft wie folgt ab:

1. Eine **Quote** wird berechnet (die Mindestanzahl an Stimmen, die nötig ist, um einen Sitz zu gewinnen).
2. **Erste Präferenzen** werden für alle Kandidierenden gezählt.
3. Jede kandidierende Person, die die Quote erreicht, ist **gewählt**. Ihre überschüssigen Stimmen (oberhalb der Quote) werden mit einem anteiligen Wert an die nächsten Präferenzen der Abstimmenden **übertragen**, beginnend mit dem größten Überschuss. Stimmen werden nur an Kandidierende übertragen, die noch in der Auszählung sind.
4. Wenn kein Überschuss mehr übertragen werden kann, **scheidet die kandidierende Person mit den wenigsten Stimmen aus**. Ihre Stimmen werden mit ihrem vollen Wert an die nächsten Präferenzen der Abstimmenden übertragen.
5. Wenn die Anzahl der verbleibenden Kandidierenden der Anzahl der noch zu besetzenden Sitze entspricht, sind sie alle gewählt, auch wenn sie die Quote nicht erreicht haben.
6. Andernfalls wird die Auszählung ab Schritt 3 wiederholt, bis alle Sitze besetzt sind.

Durch den anteiligen Wert werden nur die Stimmen weitergegeben, die eine gewählte Person nicht benötigt. Wenn die Quote beispielsweise 26 beträgt und eine kandidierende Person 40 Stimmen hat, beträgt ihr Überschuss 14. Jeder ihrer 40 Stimmzettel wird an die nächste Präferenz weitergegeben und zählt dort mit einem Wert von 14 ÷ 40 = 0,35 einer Stimme.

Bei Scottish STV wird der Wert jeder übertragenen Stimme auf fünf Nachkommastellen abgerundet, wie bei schottischen Kommunalwahlen.

Wenn zwei oder mehr Kandidierende die wenigsten Stimmen haben, scheidet die Person aus, die in der letzten vorherigen Runde mit unterschiedlichen Stimmenzahlen weniger Stimmen hatte.

>[!TIP]
>Ein Stimmzettel zählt nur, solange darauf eine kandidierende Person eingeordnet ist, die noch in der Auszählung ist. Wenn keine mehr übrig ist, ist der Stimmzettel „erschöpft“ und zählt nicht mehr.

<!-- translation-section: understanding-results -->

## Das Ergebnis verstehen

Nachdem die Abstimmung beendet ist, wird das Ergebnis in mehreren Abschnitten angezeigt. Bei dieser Wahl besetzen Mei-Ling Zhou, Priya Nair und Mateo Silva die drei Ausschusssitze:

![Zusammenfassung des STV-Ergebnisses mit Scottish STV, der Droop-Quote und den drei gewählten Kandidierenden](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Methode und Quote

Oben siehst du die Auszählungsmethode (Scottish STV oder Meek STV) und den Quotentyp (Droop oder Hare) sowie die Quote: die Anzahl an Stimmen, die eine kandidierende Person benötigte, um einen Sitz zu gewinnen.

<!-- translation-section: elected-candidates -->

### Gewählte Personen

Eine Übersichtstabelle der gewählten Personen mit fünf Spalten:

| Spalte | Bedeutung |
|--------|---------|
| **Kandidat** | Der Name der gewählten Person |
| **Runde gewählt** | Die Auszählungsrunde, in der die Person die Quote erreicht und einen Sitz gewonnen hat. Runde 1 bedeutet, dass sie allein durch erste Präferenzen gewonnen hat; in späteren Runden benötigte sie übertragene Stimmen von ausgeschiedenen Kandidierenden oder aus Überschüssen. |
| **Erste Präferenzen** | Wie viele Abstimmende diese Person als erste Wahl eingeordnet haben. Das zeigt ihre direkte Unterstützung vor jeder Stimmenübertragung. |
| **Endergebnis** | Die Stimmenzahl der Person zum Zeitpunkt ihrer Wahl. Durch Stimmenübertragungen ist sie oft höher als die Anzahl ihrer ersten Präferenzen. |
| **Überschuss** | Um wie viel das Endergebnis der Person die Quote überschritten hat (Endergebnis minus Quote). Ein größerer Überschuss bedeutet mehr Unterstützung über die für die Wahl benötigte Stimmenzahl hinaus. Bei Scottish STV wird dieser Überschuss an die nächsten Präferenzen der Abstimmenden weitergegeben. |

Manchmal lässt sich ein Gleichstand auch anhand früherer Runden nicht auflösen. Wenn der Gleichstand keinen Einfluss darauf hat, wer gewählt wird, läuft die Auszählung weiter. Andernfalls endet sie in dieser Runde. Kandidierende, die unabhängig von der Auflösung des Gleichstands gewinnen, werden als gewählt angezeigt. Kandidierende, die je nach Auflösung des Gleichstands gewinnen oder verlieren könnten, werden in einer separaten Tabelle angezeigt. Loomio zeigt ihren Gleichstand an, statt eine Person zufällig auszuwählen.

<!-- translation-section: round-by-round-details -->

### Details zu jeder Runde

Klappe **Details zu jeder Runde** auf, um Stimmenübertragungen und das Ausscheiden von Kandidierenden zu sehen. Jede Zeile steht für eine kandidierende Person und jede Spalte für eine Auszählungsrunde. Jede Zahl gibt die Stimmen an, die die Person zu Beginn dieser Runde hatte:

![Aufgeklappte Tabelle mit Details zu jeder Runde einer STV-Wahl mit Überschussübertragungen und Ausscheidungsrunden](stv-results.png)

Die grüne Markierung zeigt, wann eine kandidierende Person gewählt wurde, die rote, wann sie ausgeschieden ist, und die orange, wann ein Gleichstand vorlag.

<!-- translation-section: share-an-outcome -->

## Ein Fazit teilen

Teile ein Fazit, wenn die Wahl beendet ist. Nenne die gewählten Personen und gib an, wann ihre Amtszeit beginnt. Unter [Ein Fazit teilen](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) erfährst du, wie Fazits funktionieren.

<!-- translation-section: exporting-ballots -->

## Stimmzettel exportieren

Nachdem die Wahl beendet ist, können Personen, die das Ergebnis sehen dürfen, die Stimmzettel im BLT-Format für eine unabhängige Nachzählung oder Prüfung exportieren. Der Export enthält die Rangfolgen der Kandidierenden und fasst identische Rangfolgen in einer einzigen Zeile mit der Anzahl der Stimmzettel zusammen. Bei anonymen Wahlen enthält er keine Identitäten der Abstimmenden, Stimmzettelkennungen, Abgabezeitpunkte oder Angaben zur Reihenfolge der Abgabe. Unter [Abstimmungsergebnisse prüfen](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) erfährst du, wie du die Liste der Abstimmenden und den BLT-Export bei einer Prüfung kombinierst.
