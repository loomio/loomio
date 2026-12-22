---
title: Stimmenanteilsanforderungen
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: 67c7bdab669646b8
  eligible-voters-and-votes-cast: 9535e64ef16f18b4
  different-vote-share-requirements: 5fad6458d05d2f91
  detailed-example: e14fa765d86d6fda
  exclude-from-votes-cast: 728c87358eaa113d
title_source: a654891ca817844e
title_generated: 35ba3ce6df488414
---

<!-- translation-section: introduction -->

# Stimmenanteilsanforderungen

Lege für eine Option eine Stimmenanteilsanforderung fest, wenn ein Vorschlag einen Mindestprozentsatz an Zustimmung erhalten oder unter einem Höchstprozentsatz an Widerspruch bleiben muss, um angenommen zu werden.

Du kannst Stimmenanteilsanforderungen mit einem [Quorum](/en/user_manual/polls/quorum/) kombinieren, um sowohl eine ausreichende Beteiligung als auch eine bestimmte Verteilung der Stimmen vorauszusetzen.

Wähle im Vorschlagsformular das Bearbeitungssymbol neben einer Option.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Wahlberechtigte und abgegebene Stimmen

Der Prozentsatz kann sich entweder auf **Abgegebene Stimmen** oder auf **Wahlberechtigte** beziehen, mit einem von vier Vergleichen: **Mindestens**, **Mehr als**, **Nicht mehr als** oder **Weniger als**.

**Wahlberechtigte** bezeichnet alle Personen, die über den Vorschlag abstimmen können. **Abgegebene Stimmen** bezeichnet nur die Stimmen, die bereits abgegeben wurden.

Eine Anforderung von **Mindestens 75 %** der Wahlberechtigten ist erfüllt, wenn 75 Prozent oder mehr aller Wahlberechtigten diese Option wählen. Eine Anforderung von **Mehr als 50 %** der abgegebenen Stimmen erfordert streng mehr als die Hälfte der abgegebenen Stimmen, sodass ein genaues Verhältnis von 50 zu 50 nicht ausreicht.

Eine Anforderung auf Basis der abgegebenen Stimmen wertet nur abgegebene Stimmen aus, unabhängig von der Gesamtbeteiligung. Füge ein [Quorum](/en/user_manual/polls/quorum/) hinzu, wenn dein Verfahren auch eine Mindestbeteiligung voraussetzt.

Bei der [gewichteten Abstimmung](/en/user_manual/polls/weighted_voting) verwenden beide Bezugsgrößen Stimmgewichte. **Abgegebenes Stimmgewicht** vergleicht die gewichtete Gesamtzahl einer Option mit dem gesamten abgegebenen Stimmgewicht. **Stimmgewicht der Stimmberechtigten** vergleicht sie mit dem Stimmgewicht aller Wahlberechtigten, einschließlich der Personen, die noch nicht abgestimmt haben. Beispielsweise kann eine abstimmende Person mit 70 von 100 wahlberechtigten Stimmgewichtseinheiten eine Anforderung von 60 Prozent Zustimmung auf Basis des Stimmgewichts der Stimmberechtigten erfüllen.

<!-- translation-section: exclude-from-votes-cast -->

## Eine Option von abgegebenen Stimmen ausschließen

Aktiviere **Nur für das Quorum zählen** bei einer Option **Enthaltung**, wenn deine Regeln Enthaltungen bei der Beteiligung und beim Quorum mitzählen, ohne den Prozentsatz der abgegebenen Stimmen für andere Optionen zu verwässern.

Beispiel: Bei einem Vorschlag mit **Ja**, **Nein** und **Enthaltung** bedeutet der Ausschluss von **Enthaltung** von den abgegebenen Stimmen und die Einstellung **Mehr als 50 % der abgegebenen Stimmen** für **Ja**, dass der Vorschlag immer dann angenommen wird, wenn mehr Personen für **Ja** als für **Nein** stimmen, unabhängig davon, wie viele **Enthaltung** wählen. Wer mit **Enthaltung** stimmt, zählt weiterhin für die Beteiligung und das Quorum.

Eine von abgegebenen Stimmen ausgeschlossene Option kann selbst nicht gegen **Abgegebene Stimmen** (oder **Abgegebenes Stimmgewicht**) geprüft werden, wohl aber gegen **Wahlberechtigte** (oder **Stimmgewicht der Stimmberechtigten**).

<!-- translation-section: different-vote-share-requirements -->

## Unterschiedliche Stimmenanteilsanforderungen

Ein Vorschlag kann Anforderungen für mehrere Optionen haben. Zum Beispiel:

- Zustimmung muss mindestens 75 Prozent der Wahlberechtigten erreichen.
- Enthaltung darf nicht mehr als 30 Prozent der abgegebenen Stimmen ausmachen.
- Veto darf nicht mehr als 0 Prozent der abgegebenen Stimmen ausmachen.

Eine Option auf **Nicht mehr als 0 %** zu setzen, ist eine gängige Vorgehensweise. Das bedeutet, dass der Vorschlag nicht angenommen werden kann, wenn jemand diese Option auswählt. Verwende diese Einstellung für **Veto**, damit ein einziges Veto den Vorschlag stoppt. Die integrierte Vorlage **Mehrheitlich** verwendet **Mehr als 50 % der abgegebenen Stimmen** für **Ja**.

Bei gewichteter Abstimmung überschreitet nur ein Veto mit einem positiven Stimmgewicht eine Anforderung von 0 Prozent. Ein Veto mit dem Stimmgewicht `0` fügt dem Ergebnis kein Stimmgewicht hinzu.

Du kannst auch einer [Abstimmungsvorlage](/en/user_manual/polls/poll_templates/) Anforderungen hinzufügen, damit neue Vorschläge aus dieser Vorlage sie standardmäßig verwenden.

<!-- translation-section: detailed-example -->

## Ausführliches Beispiel

Der All Hands Sailing Club stimmt über einen Satzungsantrag ab, die Jahresbeiträge für 2026–27 auf 165 $ (regulär) und 75 $ (Studierende und Härtefälle) festzulegen. Fünf Ausschussmitglieder sind wahlberechtigt.

Die Satzung des Clubs erfordert ein **Quorum von 60 Prozent** (mindestens drei von fünf Mitgliedern müssen abstimmen) und **mindestens 75 Prozent der abgegebenen Stimmen** als Zustimmung. Ryan bearbeitet die Option **Zustimmung** des Vorschlags, aktiviert die Stimmenanteilsanforderung und setzt sie auf **Mindestens 75% der abgegebenen Stimmen**.

![Die Option Zustimmung mit einer Anforderung von mindestens 75 Prozent der abgegebenen Stimmen und der Auswahl zwischen abgegebenen Stimmen und Wahlberechtigten](./agree-vote-option.png)

Ryan legt außerdem ein Quorum von 60 Prozent fest. Ryan und Jo stimmen zu. **Zustimmung** erreicht 100 Prozent der abgegebenen Stimmen – womit die Stimmenanteilsanforderung von 75 Prozent erfüllt ist –, aber die Beteiligung liegt nur bei 40 Prozent, sodass das Quorum von 60 Prozent noch nicht erreicht ist.

![Zwei von fünf Personen haben zugestimmt und damit die Stimmenanteilsanforderung von 75 Prozent erfüllt, aber nicht das Quorum von 60 Prozent](./first-vote-breakdown.png)

Anschließend stimmen Hannah und Tessa zu, während Liam widerspricht. Alle fünf Personen haben abgestimmt (100 Prozent Beteiligung, womit das Quorum von 60 Prozent erreicht ist), und vier von fünf abgegebenen Stimmen stimmen zu (80 Prozent, womit die Stimmenanteilsanforderung von 75 Prozent übertroffen wird), sodass beide Anforderungen mit grünen Häkchen angezeigt werden.

![Alle fünf Personen haben abgestimmt und beide Anforderungen sind erfüllt](./final-vote-breakdown.png)
