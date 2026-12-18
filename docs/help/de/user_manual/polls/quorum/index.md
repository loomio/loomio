---
title: Quorum
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 29de4ca9b9bec3f5
  example-scenario: 7b5d2c46d35ffdbc
title_source: 18ed8b6c5ab90343
title_generated: 18ed8b6c5ab90343
---

<!-- translation-section: introduction -->

# Quorum

Ein Quorum ist der Mindestprozentsatz der stimmberechtigten Abstimmenden, die teilnehmen müssen, damit eine Abstimmung gültig ist. Nutze es, wenn dein Entscheidungsverfahren eine Mindestbeteiligung erfordert.

Bei einer [gewichteten Abstimmung](/en/user_manual/polls/weighted_voting) berücksichtigt das Quorum die Stimmgewichte. Zum Beispiel hat Mateo das Stimmgewicht `2`, Ryan das Stimmgewicht `1` und Jo das Stimmgewicht `1`. Wenn nur Mateo abstimmt, ist die Hälfte des stimmberechtigten Stimmgewichts vertreten. Wenn auch Ryan abstimmt, erreicht die Beteiligung 75 Prozent und erfüllt damit ein Quorum von 60 Prozent.

Öffne beim Erstellen einer Abstimmung **Weitere Einstellungen** und gib unter **Quorum** den erforderlichen Prozentsatz ein. Lass das Feld leer, wenn kein Quorum erforderlich ist.

![Die Quorum-Einstellung mit einem Teilnahmequorum von 60 Prozent](./quorum-section.png)

Du kannst auch in einer [Abstimmungsvorlage](/en/user_manual/polls/poll_templates/) ein Quorum festlegen, damit Abstimmungen aus dieser Vorlage es standardmäßig verwenden.

Wenn eine Abstimmung endet, ohne das Quorum zu erreichen, zeigt Loomio an, dass das Quorum nicht erfüllt wurde. Die Abstimmung wird weder automatisch verlängert noch abgebrochen. Ein Thread-Admin kann die Abstimmung wieder öffnen, sofern dies erlaubt ist, oder ein Fazit teilen, das die nächsten Schritte erklärt.

<!-- translation-section: example-scenario -->

## Beispielszenario

Der All Hands Sailing Club stimmt über 2.800 $ aus der Club-Regatta-Rücklage für die Regional Coastal Championships ab.

Mateo wählt **Jetzt abstimmen**, wählt eine Vorschlagsvorlage aus, füllt Titel, Details, Optionen und Dauer aus und beschränkt die Stimmabgabe auf die fünf Ausschussmitglieder, die für die Regatta-Finanzierung zuständig sind. Da der Club für Ausgaben aus der Rücklage eine Beteiligung von 60 Prozent verlangt, trägt Mateo unter **Weitere Einstellungen** bei **Quorum** den Wert **60** ein und startet den Vorschlag.

Mateo und Ryan stimmen zu. Das Diagramm wird aktualisiert, aber zwei von fünf stimmberechtigten Abstimmenden entsprechen nur einer Beteiligung von 40 Prozent. Das Quorum ist daher noch nicht erreicht.

![Zwei von fünf Stimmen abgegeben und das Quorum noch nicht erreicht](pie-chart-40.png)

Jo stimmt anschließend zu. Drei von fünf stimmberechtigten Abstimmenden haben teilgenommen. Damit ist das Quorum von 60 Prozent erreicht. Die Anforderung wird nun mit einem grünen Häkchen angezeigt. Mateo kann die Abstimmung vorzeitig beenden oder auf die übrigen Abstimmenden warten.

![Drei von fünf Stimmen abgegeben und das Quorum von 60 Prozent erreicht](pie-chart-60.png)
