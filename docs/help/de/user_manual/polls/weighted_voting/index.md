---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: 72ce6e7a8128153e
  results: 4a9b3c6cd193b136
generated:
  introduction: dc8571803812d9b6
  set-members-vote-weights: e9f77a9fb4733baa
  use-weighted-voting-in-a-poll: e96205987f1ed804
  results: 5c7ecfb095fd7d78
title: Gewichtete Abstimmung
title_source: 0b971991dfcacbab
title_generated: b8d6b85d250e6095
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
needs_review:
  introduction: use "Stimme" instead of "Abstimmung" for "vote"
---

<!-- translation-section: introduction -->

# Gewichtete Abstimmung

Bei einer gewichteten Abstimmung zählen manche Stimmen mehr als andere, indem jeder abstimmenden Person ein Stimmgewicht zugewiesen wird. Zum Beispiel:

- Eine Wohngemeinschaft gibt jeder Wohneinheit eine Stimme. Ein Mitglied, das drei Wohneinheiten vertritt, hat ein Stimmgewicht von `3`.
- Eine Arbeitergenossenschaft gewährt Stimmrechte nach einer festgelegten Dauer der Mitgliedschaft. Neuere Mitglieder erhalten ein Stimmgewicht von `0`, sodass sie an der Diskussion teilnehmen und probeweise abstimmen können, ohne das Ergebnis zu beeinflussen.
- Ein Unternehmen gibt Anteilseignenden Stimmen entsprechend ihrem Eigentumsanteil. Wer 12,5 % der Anteile besitzt, hat ein Stimmgewicht von `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Stimmgewichte der Mitglieder festlegen

Ein Admin der Gruppe kann die Seite **Mitglieder** der Gruppe öffnen und **Stimmgewichte bearbeiten** auswählen. Gib die Stimmgewichte ein (`0` oder höher, mit bis zu drei Nachkommastellen) und wähle **Stimmengewichte speichern**. Du kannst nach Namen oder E-Mail-Adresse suchen, um eine Person zu finden, oder **Alle Stimmgewichte festlegen** auswählen, um jedem Mitglied dasselbe Stimmgewicht zu geben.

![Stimmgewichte der Gruppenmitglieder](member-weights.png)

Das Stimmgewicht eines Mitglieds wird in jede Abstimmung übernommen, zu der das Mitglied hinzugefügt wird. Eine spätere Änderung wirkt sich nicht auf bestehende Abstimmungen aus.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Gewichtete Abstimmung in einer Abstimmung verwenden

Wähle im Abstimmungsformular **Gewichtete Abstimmung verwenden**. Du kannst die gewichtete Abstimmung auch nach Beginn der Stimmabgabe ein- oder ausschalten. Wenn du sie ausschaltest, werden alle Stimmgewichte in der Abstimmung auf `1` zurückgesetzt. Alle individuellen Stimmgewichte für diese Abstimmung gehen dabei verloren.

Wenn deine Gruppe für einen regelmäßigen Ablauf gewichtete Abstimmungen verwendet, aktiviere **Gewichtete Abstimmung verwenden** in einer [Abstimmungsvorlage](/en/user_manual/polls/poll_templates). Abstimmungen, die mit dieser Vorlage gestartet werden, verwenden standardmäßig gewichtete Abstimmung.

![Die Einstellung Gewichtete Abstimmung verwenden in einer Abstimmung](poll-setting.png)

Gewichtete Abstimmung funktioniert mit diesen Abstimmungstypen: [Vorschlag](/en/user_manual/polls/proposals), [Mehrfachauswahl](/en/user_manual/polls/choose), [Punktabstimmung](/en/user_manual/polls/allocate), [Bewertungsabstimmung](/en/user_manual/polls/score) und [Rangfolge](/en/user_manual/polls/rank).

Du kannst gewichtete Abstimmung in denselben Abstimmungstypen mit [anonymer Stimmabgabe](/en/user_manual/polls/anonymous_voting) kombinieren. Wenn beide Einstellungen aktiviert sind, richte die Abstimmung wie folgt ein:

1. Aktiviere in Schritt 1 (**Details**) sowohl **Stimmabgaben sind anonym** als auch **Gewichtete Abstimmung verwenden**.
2. Wähle in Schritt 2 (**Abstimmende**) aus, wer abstimmen darf.
3. Wähle in Schritt 3 (**Öffnen & beenden**) **Als Entwurf speichern (später öffnen)**, wenn du einzelne Stimmgewichte abweichend von den Standardwerten deiner Gruppe anpassen musst.
4. Öffne im Entwurf der Abstimmung **Abstimmende verwalten**, um einzelne Stimmgewichte anzupassen oder Abstimmende zu entfernen, und wähle dann **Abstimmung öffnen**.

Sobald die Stimmabgabe beginnt, werden die Stimmgewichte dauerhaft gesperrt und jede Stimme wird direkt zu den gewichteten Summen hinzugerechnet, statt als einzelner Stimmzettel gespeichert zu werden. Das Ergebnis zeigt nur die gewichteten Summen, ohne die Anzahl der Abstimmenden pro Option.

Wähle **Abstimmende verwalten** und anschließend das Stimmgewicht neben dem Namen einer Person, um deren Stimmgewicht zu ändern, oder wähle **Alle Stimmgewichte festlegen**, um die Stimmgewichte aller Abstimmenden zu ändern. Du kannst das Stimmgewicht jedes Mitglieds aus der Gruppe übernehmen oder allen denselben Wert geben. Abstimmende, die keine Gruppenmitglieder sind, erhalten ein Stimmgewicht von `1`. Bei anonymen gewichteten Abstimmungen können die Stimmgewichte nur vor Beginn der Stimmabgabe geändert werden.

![Abstimmende mit individuellen Stimmgewichten in einer Abstimmung](poll-voter-weights.png)

<!-- translation-section: results -->

## Ergebnis

Bei namentlichen Abstimmungen zeigt das Ergebnis die ungewichteten und die gewichteten Summen nebeneinander:

- Abstimmungen der Typen Vorschlag und Mehrfachauswahl zeigen **Abstimmungsbeiträge** und **Gewichtete Stimmen**.
- Abstimmungen der Typen Punktabstimmung, Bewertungsabstimmung und Rangfolge zeigen **Punkte** und **Gewichtete Punkte**.

Bei anonymen gewichteten Abstimmungen zeigt das Ergebnis nur die gewichteten Summen und Prozentwerte, sodass die Anzahl der Abstimmenden pro Option nicht mit den gewichteten Summen kombiniert werden kann, um einzelne Abstimmende zu identifizieren.

Das Diagramm zeigt das gewichtete Ergebnis. Wähle eine Spaltenüberschrift, um stattdessen die Werte dieser Spalte im Diagramm anzuzeigen. Wer die Stimmen sehen kann, kann auch das Stimmgewicht jeder abstimmenden Person sehen.

Bei Abstimmungen der Typen Vorschlag und Mehrfachauswahl zeigt **Nicht abgestimmt** unter **Abstimmungsbeiträge** die Anzahl der Personen, die noch nicht abgestimmt haben, und unter **Gewichtete Stimmen** deren gesamtes Stimmgewicht. Diese Spalten und **% des Stimmgewichts der Stimmberechtigten** berücksichtigen im Diagramm auch diejenigen, die noch nicht abgestimmt haben. Bei **% des abgegebenen Stimmgewichts** bleibt **Nicht abgestimmt** leer und wird im Diagramm nicht berücksichtigt.

Stimmgewichte gelten auch für das [Quorum](/en/user_manual/polls/quorum) und die [Anforderungen an den Stimmenanteil](/en/user_manual/polls/vote_share_requirements).

Im folgenden Beispiel stimmt Mateo mit dem Stimmgewicht `2` für **Zustimmung**. Drei Personen stimmen mit den Stimmgewichten `1`, `0` und `0` für **Widerspruch**. Zwei Personen mit den Stimmgewichten `2` und `1` haben noch nicht abgestimmt.

Auf Zustimmung entfällt eine der vier abgegebenen Stimmen, aber zwei Drittel des abgegebenen Stimmgewichts. Die Hälfte des stimmberechtigten Stimmgewichts hat sich beteiligt, daher wurde das Quorum von 60 Prozent nicht erreicht.

![Das Ergebnis eines Vorschlags mit Stimmen und gewichteten Stimmen](weighted-proposal-result.png)
