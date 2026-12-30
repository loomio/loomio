---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: ba9c9a383d470aac
  group-admin: a893d30a6b143d12
  moderator: 573f2b108f8a0191
  member: 001d0cf33d3905b2
  thread-admin: e866266a4942c829
  guest: 3ad4fa54c56a1b7b
  comparing-roles: 172bcfb04e785279
  changing-roles: 6cf68f458e1162b3
title: Rollen
title_source: c25337055464f8d3
title_generated: 74fa1b2d740dc4da
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Gruppenrollen

Gruppen haben drei Mitgliedschaftsrollen: **Gruppen-Admin**, **Moderator** und **Mitglied**. An einzelnen Diskussionen und Abstimmungen können außerdem **Thread-Admins** (die einen einzelnen Thread verwalten) und **Gäste** (Nicht-Mitglieder, die zu einem bestimmten Thread oder einer bestimmten Abstimmung eingeladen wurden) beteiligt sein. Mit Rollen kannst du Moderations- und Verwaltungsaufgaben teilen, ohne allen die volle administrative Kontrolle über die Gruppe zu geben.

Verwende die [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions) zusammen mit den Rollen, um festzulegen, was reguläre Mitglieder tun dürfen und ob Moderatoren Mitgliedschaften verwalten können.

<!-- translation-section: group-admin -->

## Gruppen-Admin

Gruppen-Admins haben die volle Kontrolle über die Gruppe: Profil, Privatsphäre, Berechtigungen, Funktionen, Abonnements, Rollen, Entfernen von Mitgliedern, E-Mail-Adressen im Mitgliederverzeichnis, Stimmgewichte, delegierte Abstimmende, Untergruppen, Chat-Integrationen, Datenexport und Löschen der Gruppe. Admins der übergeordneten Gruppe verwalten außerdem die Kategorie-Schlagwörter der Organisation.

Gruppen-Admins verfügen zudem in jedem Thread und jeder Abstimmung der Gruppe über alle Fähigkeiten von Moderatoren und Thread-Admins. Wir empfehlen mindestens zwei Gruppen-Admins, damit immer jemand die Gruppe verwalten kann.

<!-- translation-section: moderator -->

## Moderator

Moderatoren kümmern sich um die tägliche Moderation in der gesamten Gruppe. Sie haben **Thread-Admin**-Zugriff auf jeden Thread und jede Abstimmung in der Gruppe und können immer Diskussionen und Abstimmungen starten, alle in der Gruppe benachrichtigen, Gäste einladen (wenn der Tarif der Gruppe Gäste unterstützt), beim Verschlagworten von Einträgen neue Schlagwörter erstellen sowie eigene Diskussions- und Abstimmungsvorlagen erstellen, bearbeiten, ausblenden oder löschen – selbst wenn diese Berechtigungen für Mitglieder deaktiviert sind.

Moderatoren können keine Gruppeneinstellungen, Privatsphäre, Berechtigungen, Rollen, Abonnements, delegierte Abstimmende, Stimmgewichte oder Chat-Integrationen bearbeiten; keine E-Mail-Adressen von Mitgliedern einsehen; ausstehende Einladungen nicht erneut senden; die Gruppe nicht exportieren oder löschen; Vorlagen nicht neu anordnen und keine integrierten Standard-Abstimmungsvorlagen ausblenden; und Kategorie-Schlagwörter nicht umbenennen, umfärben, zusammenführen oder löschen. Moderatoren können außerdem keine Untergruppen erstellen, es sei denn, [Mitglieder können Untergruppen erstellen](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) ist aktiviert, und Moderatoren der übergeordneten Gruppe haben keine erweiterten Rechte in Untergruppen.

Moderatoren können jeden Kommentar in einem nicht gesperrten Thread verwerfen, wiederherstellen oder dauerhaft löschen. Sie können den Kommentar einer anderen Person nur bearbeiten, wenn [Admins können Kommentare von Mitgliedern bearbeiten](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) aktiviert ist.

Unter [Wer kann Mitglieder einladen und Anfragen genehmigen](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) können Gruppen-Admins Moderatoren außerdem erlauben, Personen einzuladen, Beitrittsanfragen zu prüfen, reguläre Mitglieder zu entfernen und ausstehende Einladungen zurückzuziehen. Nur Gruppen-Admins können Gruppen-Admins oder andere Moderatoren entfernen.

<!-- translation-section: member -->

## Mitglied

Mitglieder lesen, kommentieren und stimmen in Threads und Abstimmungen der Gruppe ab. Verwende die [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions), um festzulegen, was Mitglieder erstellen oder verwalten dürfen, zum Beispiel Diskussionen starten, Abstimmungen starten, alle in der Gruppe benachrichtigen, Gäste einladen oder Schlagwörter und Vorlagen erstellen.

<!-- translation-section: thread-admin -->

## Thread-Admin

Ein **Thread-Admin** verwaltet eine einzelne Diskussion oder Abstimmung, ohne eine gruppenweite Rolle zu haben. Wenn du einen Thread startest, wirst du automatisch Thread-Admin dieses Threads. Gruppen-Admins, Moderatoren oder bestehende Thread-Admins können weitere Teilnehmende über die Mitgliederliste des Threads zu Thread-Admins ernennen.

Thread-Admins können Thread-Einstellungen ändern, den Thread anheften, verschieben, sperren, entsperren oder löschen, Einträge zwischen von ihnen verwalteten Threads verschieben, Gäste entfernen, Abstimmungen im Thread verwalten sowie Kommentare darin verwerfen, wiederherstellen oder dauerhaft löschen (und Kommentare anderer bearbeiten, wenn [Admins können Kommentare von Mitgliedern bearbeiten](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) aktiviert ist).

Wenn jemand nur eine bestimmte Diskussion oder Abstimmung moderieren soll statt der gesamten Gruppe, mache die Person in diesem Thread zum Thread-Admin statt zum Moderator.

<!-- translation-section: guest -->

## Gast

Ein **Gast** ist eine Person außerhalb der Gruppe, die zu einer bestimmten Diskussion oder Abstimmung eingeladen wurde – oder die eine Diskussion startet, wenn [Nicht-Mitglieder können Diskussionen starten](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) aktiviert ist. Um Gäste zu einem Gruppen-Thread oder einer Abstimmung einzuladen, ist ein Tarif erforderlich, der Gastzugänge unterstützt, und die Einstellung [Mitglieder können Gäste einladen](/en/user_manual/groups/settings/permissions#members-can-invite-guests) muss entsprechend gesetzt sein.

Gäste können den Thread (einschließlich früherer Kommentare) lesen, Kommentare und Antworten schreiben sowie in Abstimmungen abstimmen, zu denen sie eingeladen wurden (einschließlich offener Abstimmungen, die so eingestellt sind, dass neue Thread-Mitglieder Stimmrechte erhalten). Ob sie eigene Kommentare bearbeiten oder dauerhaft löschen können, richtet sich nach den Kommentarberechtigungen der Gruppe.

Gäste werden keine Gruppenmitglieder, sehen keine anderen privaten Threads und nicht das Mitgliederverzeichnis der Gruppe und können weder Personen einladen, die ganze Gruppe benachrichtigen, Schlagwörter erstellen noch Abstimmungen starten (es sei denn, sie werden in diesem Thread zum Thread-Admin gemacht). Gruppen-Admins, Moderatoren und Thread-Admins können einen Gast jederzeit aus einem Thread entfernen. Siehe [Personen zu einer Diskussion einladen](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Rollen im Vergleich

| Fähigkeit | Gruppen-Admin | Moderator | Mitglied | Gast |
| --- | --- | --- | --- | --- |
| Gruppeneinstellungen, Rollen, Abrechnung, Stimmgewichte, Delegierte, Chat-Integrationen bearbeiten oder Gruppe exportieren und löschen | Immer | Nein | Nein | Nein |
| Kategorie-Schlagwörter umbenennen, umfärben, zusammenführen oder löschen | Admin der übergeordneten Gruppe | Nein | Nein | Nein |
| Untergruppen erstellen | Immer | Konfigurierbar in den [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Konfigurierbar in den [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Nein |
| Gruppen-Admins oder Moderatoren entfernen | Immer | Nein | Nein | Nein |
| Reguläre Mitglieder entfernen und ausstehende Einladungen zurückziehen | Immer | Wenn Einladen von Mitgliedern erlaubt ist | Nur eigene ausstehende Einladungen | Nein |
| Mitglieder einladen und Beitrittsanfragen prüfen | Immer | Konfigurierbar in den [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Konfigurierbar in den [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Nein |
| Threads anheften, verschieben, sperren oder löschen, Abstimmungen verwalten sowie Kommentare verwerfen oder löschen | Immer | Immer | Nur Thread-Admins (einschließlich selbst gestarteter Threads) | Nur Thread-Admins |
| Kommentare einer anderen Person bearbeiten | Wenn [Admins können Kommentare von Mitgliedern bearbeiten](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) aktiviert ist | Wenn [Admins können Kommentare von Mitgliedern bearbeiten](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) aktiviert ist | Nur Thread-Admins, wenn die Einstellung aktiviert ist | Nur Thread-Admins, wenn die Einstellung aktiviert ist |
| Threads und Abstimmungen starten, alle in der Gruppe benachrichtigen, Gäste einladen, Schlagwörter und eigene Vorlagen erstellen | Immer | Immer | Konfigurierbar in den [Gruppenberechtigungen](/en/user_manual/groups/settings/permissions) | Nein (außer Abstimmungen als Thread-Admin) |
| Lesen, kommentieren und abstimmen | Alle Threads und Abstimmungen der Gruppe | Alle Threads und Abstimmungen der Gruppe | Alle Threads und Abstimmungen der Gruppe | Nur eingeladene Threads und Abstimmungen |

<!-- translation-section: changing-roles -->

## Rolle eines Mitglieds ändern

Um die Rolle einer Person zu ändern, öffne den Tab **Mitglieder** auf der Gruppenseite, wähle **Aktionen** (oder klicke auf die Avatare der Mitglieder), wähle ein oder mehrere Mitglieder aus und wähle **Rolle → Admin**, **Moderator** oder **Mitglied**. Eine Gruppe muss mindestens einen Gruppen-Admin behalten.

Gruppen-Admins und Moderatoren können auch sich selbst auswählen und **Rolle** öffnen, um auf eine niedrigere Rolle zurückzutreten. In einer nicht geheimen Untergruppe kann ein Admin der übergeordneten Gruppe, der der Untergruppe beitritt, sich selbst auswählen und **Rolle → Admin** wählen, um Admin der Untergruppe zu werden.
