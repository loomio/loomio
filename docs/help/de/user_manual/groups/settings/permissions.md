---
title: Rollen und Berechtigungen
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: fffb51aafd97c7e2
  group-admin: d3d7f919c6e6e25d
  moderator: dc869f324ca78765
  member: 42a6b4c30f8e819d
  comparing-roles: 458d4d15f5d11c71
  group-permissions: ac06423b276219b4
  changing-roles: f291d6a1eebc8b44
title_source: 17060310ffb1e91b
title_generated: 0a55901e69427f65
---

<!-- translation-section: introduction -->

# Rollen und Berechtigungen

Gruppen haben drei Rollen: **Admin**, **Moderator** und **Mitglied**.

<!-- translation-section: group-admin -->

## Admin

Admins haben die volle Kontrolle über die Gruppe: Einstellungen, Privatsphäre, Berechtigungen, Rollen, Abonnements, E-Mail-Adressen im Mitgliederverzeichnis, Stimmgewichte, Chatbots, Datenexport und Löschung.

Wir empfehlen, mindestens zwei Admins zu haben, damit die Gruppe jederzeit verwaltet werden kann.

<!-- translation-section: moderator -->

## Moderator

Moderatoren können immer Threads und Abstimmungen starten, Ankündigungen senden, Gäste einladen, Schlagwörter und Vorlagen erstellen sowie jeden Thread, Kommentar und jede Abstimmung in der Gruppe bearbeiten, verschieben, anheften, beenden oder entfernen – selbst wenn diese Berechtigungen für Mitglieder deaktiviert sind.

Moderatoren können keine Gruppeneinstellungen bearbeiten, keine E-Mail-Adressen von Mitgliedern einsehen, keine Stimmgewichte festlegen, keine Abrechnungen verwalten, die Gruppe weder exportieren noch löschen und keine anderen Personen zu Admins oder Moderatoren machen.

Unter **Berechtigungen** unten können Admins Moderatoren außerdem erlauben, Personen einzuladen, Beitrittsanfragen zu prüfen und Mitglieder zu entfernen. Nur Admins können Admins oder andere Moderatoren entfernen.

<!-- translation-section: member -->

## Mitglied

Mitglieder lesen, kommentieren und stimmen in Gruppen-Threads und -Abstimmungen ab. Nutze die Berechtigungseinstellungen unten, um festzulegen, was Mitglieder erstellen oder verwalten können.

<!-- translation-section: comparing-roles -->

## Rollen im Vergleich

| Funktion | Admin | Moderator | Mitglied |
| --- | --- | --- | --- |
| Gruppeneinstellungen, Rollen, Abrechnung, Stimmgewichte, Chatbots bearbeiten oder die Gruppe exportieren und löschen | Immer | Nein | Nein |
| Admins oder Moderatoren entfernen | Immer | Nein | Nein |
| Mitglieder entfernen und ausstehende Einladungen stornieren | Immer | Wenn berechtigt, Mitglieder einzuladen | Nur eigene Einladungen |
| Mitglieder einladen und Beitrittsanfragen genehmigen | Immer | Unten konfigurierbar | Unten konfigurierbar |
| Beliebige Threads, Kommentare oder Abstimmungen bearbeiten, verschieben, anheften, beenden oder entfernen | Immer | Immer | Nur eigene Threads |
| Threads und Abstimmungen starten, Ankündigungen senden, Gäste einladen, Schlagwörter und Vorlagen erstellen | Immer | Immer | Unten konfigurierbar |
| In Gruppen-Threads und -Abstimmungen lesen, kommentieren und abstimmen | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppenberechtigungen

Öffne auf der Gruppenseite **Einstellungen** und wähle **Berechtigungen**, um festzulegen, wer Mitglieder einladen kann, was Mitglieder tun dürfen und (bei nicht geheimen Gruppen) ob Nichtmitglieder Diskussionen starten können.

![Einstellungen für Gruppenberechtigungen](group_group_settings_permissions.png)

Lege unter **Wer Mitglieder einladen und Anfragen genehmigen kann** fest, ob Einladungen und Beitrittsanfragen von **Alle Mitglieder**, **Moderatoren und Gruppen-Admins** oder **Nur Gruppen-Admins** verwaltet werden. Wenn Moderatoren Mitglieder einladen dürfen, können sie auch Mitglieder entfernen und ausstehende Einladungen stornieren (nur Admins können Admins oder Moderatoren entfernen).

Weitere Berechtigungen legen fest, ob Mitglieder Folgendes tun können:

- Gäste einladen
- Alle in der Gruppe über einen Thread oder durch `@mentioning` der Gruppe benachrichtigen (wer eine Abstimmung startet, kann Abstimmende bei dieser Abstimmung immer einladen und benachrichtigen)
- Untergruppen erstellen
- Diskussionen starten und verwalten
- Schlagwörter erstellen und verwalten
- Kommentare bearbeiten oder löschen, sofern die Einstellung dies erlaubt
- Vorschläge und Abstimmungen starten
- Vorlagen für Diskussionen und Abstimmungen erstellen

Bei nicht geheimen Gruppen können Admins auch Nichtmitgliedern erlauben, Diskussionen zu starten. Ein Nichtmitglied, das eine Diskussion startet, wird zum Gast in diesem Thread, wird aber weder Mitglied der Gruppe noch erhält es Zugang zu anderen privaten Diskussionen.

Die Einstellung **Admins können Kommentare von Mitgliedern bearbeiten** erlaubt Admins, Inhalte zu bearbeiten, die Mitglieder verfasst haben. Aktiviere sie nur, wenn deine Gruppe vereinbart hat, dass Admins Kommentare von Mitgliedern ändern dürfen.

<!-- translation-section: changing-roles -->

## Rolle eines Mitglieds ändern

Um die Rolle einer Person zu ändern, öffne den Tab **Mitglieder** auf der Gruppenseite, wähle ein oder mehrere Mitglieder aus, indem du auf ihre Avatare klickst, und wähle **Rolle → Admin**, **Moderator** oder **Mitglied**. Eine Gruppe muss mindestens einen Admin behalten.

Admins und Moderatoren können auch ihren eigenen Avatar auswählen und **Rolle** öffnen, um zu einer niedrigeren Rolle zurückzustufen. In einer nicht geheimen Untergruppe kann ein Admin der Hauptgruppe, der der Untergruppe beitritt, den eigenen Avatar auswählen und **Rolle → Admin** wählen, um Admin der Untergruppe zu werden.
