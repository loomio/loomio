---
title: Rollen und Berechtigungen
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 780d8dae29812d95
  group-admin: f921c5d73eda888a
  moderator: b1060f3f70700114
  member: d80a4dd1cb36d3e6
  comparing-roles: 4f353c7ee1ab6ce4
  group-permissions: dc7028959587aeca
  changing-roles: f7df18f83737b796
title_source: 17060310ffb1e91b
title_generated: 0a55901e69427f65
---

<!-- translation-section: introduction -->

# Rollen und Berechtigungen

Gruppen haben drei Mitgliedschaftsrollen: **Gruppen-Admin**, **Moderator** und **Mitglied**. Rollen und Berechtigungen wirken zusammen, sodass du Moderations- und Begleitungsaufgaben teilen kannst, ohne allen volle Verwaltungsrechte zu geben.

<!-- translation-section: group-admin -->

## Gruppen-Admin

Gruppen-Admins haben die volle Kontrolle über die Gruppe, einschließlich Profil, Privatsphäre, Berechtigungen, Abonnements, Mitgliederrollen, Entfernen von Admins oder Moderatoren, E-Mail-Adressen im Mitgliederverzeichnis, Stimmgewichten, Chatbots, Datenexport und Löschung. Gruppen-Admins können außerdem alle Aktionen ausführen, die Moderatoren und Mitgliedern zur Verfügung stehen.

Wir empfehlen, mindestens zwei Gruppen-Admins zu haben, damit die Gruppe jederzeit verwaltet werden kann.

<!-- translation-section: moderator -->

## Moderator

Moderatoren begleiten die täglichen Diskussionen und Entscheidungen in der Gruppe. Ein Moderator hat **Thread-Admin**-Berechtigungen für jeden Thread und jede Abstimmung in der Gruppe und kann immer Threads starten, Abstimmungen starten, Ankündigungen senden, Gäste einladen, Schlagwörter erstellen und Vorlagen erstellen – selbst wenn diese Berechtigungen für reguläre Mitglieder deaktiviert sind.

Moderatoren können keine Gruppeneinstellungen oder Berechtigungen ändern, keine Rollen anderer Personen ändern, keine Gruppen-Admins oder anderen Moderatoren entfernen, keine E-Mail-Adressen von Mitgliedern im Verzeichnis einsehen, keine Stimmgewichte der Gruppe festlegen, keine Abrechnungen verwalten und die Gruppe weder exportieren noch löschen. Die meisten Aktionen zum Entfernen von Inhalten in Threads und Abstimmungen verwerfen Einträge, anstatt sie dauerhaft zu löschen, was die Moderation risikoarm hält.

Standardmäßig können nur Gruppen-Admins neue Mitglieder einladen, Beitrittsanfragen genehmigen und Mitglieder entfernen. Gruppen-Admins können Moderatoren (oder allen Mitgliedern) in den Berechtigungseinstellungen unten erlauben, Einladungen und Beitrittsanfragen zu verwalten; wenn Moderatoren diese Berechtigung haben, können sie auch reguläre Mitglieder entfernen und ausstehende Einladungen stornieren.

Wenn jemand nur eine einzelne Diskussion oder Abstimmung statt der gesamten Gruppe verwalten soll, mache die Person in diesem Thread zum **Thread-Admin** statt zum Moderator der Gruppe.

<!-- translation-section: member -->

## Mitglied

Mitglieder nehmen an Diskussionen, Kommentaren und Abstimmungen teil. Was Mitglieder erstellen oder verwalten können – zum Beispiel Threads starten, Abstimmungen starten, Diskussionen bearbeiten oder Ankündigungen senden –, wird über die Berechtigungseinstellungen unten gesteuert.

<!-- translation-section: comparing-roles -->

## Rollen im Vergleich

| Funktion | Gruppen-Admin | Moderator | Mitglied |
| --- | --- | --- | --- |
| Gruppeneinstellungen, Privatsphäre, Berechtigungen, Rollen, Abrechnung, Chatbots, Stimmgewichte verwalten oder die Gruppe exportieren und löschen | Immer | Nein | Nein |
| Gruppen-Admins oder Moderatoren entfernen | Immer | Nein | Nein |
| Reguläre Mitglieder entfernen und ausstehende Einladungen stornieren | Immer | Wenn berechtigt, Mitglieder einzuladen | Nur eigene Einladungen |
| Mitglieder einladen und Beitrittsanfragen genehmigen | Immer | Unten konfigurierbar | Unten konfigurierbar |
| Beliebige Threads, Kommentare oder Abstimmungen in der Gruppe moderieren (überall Thread-Admin) | Immer | Immer | Nur eigene Threads |
| Threads und Abstimmungen starten, Ankündigungen senden, Gäste hinzufügen, Schlagwörter und Vorlagen erstellen | Immer | Immer | Unten konfigurierbar |
| In Gruppen-Threads und -Abstimmungen lesen, kommentieren und abstimmen | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppenberechtigungen

Öffne auf der Gruppenseite **Einstellungen** und wähle **Berechtigungen**, um festzulegen, wer Mitglieder einladen kann, was reguläre Mitglieder tun dürfen und (bei nicht geheimen Gruppen) ob Nichtmitglieder Diskussionen starten können.

![Einstellungen für Gruppenberechtigungen](group_group_settings_permissions.png)

Lege unter **Wer Mitglieder einladen und Anfragen genehmigen kann** fest, ob Einladungen und Beitrittsanfragen von **Alle Mitglieder**, **Moderatoren und Gruppen-Admins** oder **Nur Gruppen-Admins** verwaltet werden. Wenn Moderatoren Mitglieder einladen dürfen, können sie auch reguläre Mitglieder entfernen und ausstehende Einladungen stornieren (nur Gruppen-Admins können Gruppen-Admins oder Moderatoren entfernen).

Weitere Berechtigungen legen fest, ob reguläre Mitglieder Folgendes tun können:

- Gäste einladen
- Ankündigungen senden
- Untergruppen erstellen
- Diskussionen starten und verwalten
- Schlagwörter erstellen und verwalten
- Kommentare bearbeiten oder löschen, sofern die Einstellung dies erlaubt
- Vorschläge und Abstimmungen starten
- Vorlagen für Diskussionen und Abstimmungen erstellen

Bei nicht geheimen Gruppen können Gruppen-Admins auch Nichtmitgliedern erlauben, Diskussionen zu starten. Ein Nichtmitglied, das eine Diskussion startet, wird zum Gast in diesem Thread, wird aber weder Mitglied der Gruppe noch erhält es Zugang zu anderen privaten Diskussionen.

Die Einstellung **Admins können Kommentare von Mitgliedern bearbeiten** erlaubt Gruppen-Admins, Inhalte zu bearbeiten, die Mitglieder verfasst haben. Aktiviere sie nur, wenn deine Gruppe vereinbart hat, dass Gruppen-Admins Kommentare von Mitgliedern ändern dürfen.

<!-- translation-section: changing-roles -->

## Rolle eines Mitglieds ändern

Um die Rolle einer Person zu ändern, öffne den Tab **Mitglieder** auf der Gruppenseite, öffne das Aktionsmenü neben ihrem Namen und wähle unter **Rolle** **Admin**, **Moderator** oder **Mitglied**.

Gruppen-Admins und Moderatoren können auch ihr eigenes Aktionsmenü öffnen, um zu einer niedrigeren Rolle zurückzustufen. In einer nicht geheimen Untergruppe kann ein Admin der Hauptgruppe, der der Untergruppe beitritt, das eigene Aktionsmenü öffnen und **Admin** wählen, um Admin der Untergruppe zu werden.
