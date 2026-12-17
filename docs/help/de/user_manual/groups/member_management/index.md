---
title: Mitglieder verwalten
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 28d077be7bb4c288
  administering-your-group: b021e4679c9bd1cd
  managing-subgroups: 326b81f9b09c2e7a
  removing-members: 9565a8ccd12bf7c3
  leaving-group: 3a5e6f1543290db0
  set-title: 3ffc8f442a04c75d
  member-email-addresses: 10e30dea503a52ae
title_source: 23ac3a7fe9ee72a2
title_generated: 86b1e1341b307b0b
---

<!-- translation-section: introduction -->

# Mitglieder verwalten

Im Tab **Mitglieder** auf der Gruppenseite kannst du das Mitgliederverzeichnis einsehen, Personen filtern und suchen sowie Mitgliedschaftseinstellungen verwalten:

- **[Rollen und Berechtigungen](/en/user_manual/groups/settings/permissions):** Weise über das Aktionsmenü einer Person die Rolle **Admin**, **Moderator** oder **Mitglied** zu und vergleiche, was jede Rolle tun kann.
- **[Personen einladen](/en/user_manual/groups/inviting_people):** Lade neue Mitglieder per E-Mail oder teilbarem Link ein, sende ausstehende Einladungen erneut und prüfe Beitrittsanfragen.
- **[Delegierte Abstimmende](/en/user_manual/groups/delegated_voters):** Markiere Mitglieder als Delegierte, damit sie als Gruppe von Abstimmenden eingeladen werden können.
- **[Gewichtete Abstimmung](/en/user_manual/polls/weighted_voting):** Verwende **Stimmgewichte bearbeiten**, um Standard-Stimmgewichte für Mitglieder festzulegen.
- **Titel, E-Mail-Adressen und Entfernen:** Lege Mitgliedertitel fest, suche nach E-Mail-Adressen oder entferne Personen mit den unten beschriebenen Aktionen aus der Gruppe.

![Aktionsmenü für Mitglieder auf der Mitgliederseite der Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Deine Gruppe verwalten

Eine Loomio-Gruppe hat drei Rollen: **Gruppenadmin**, **Moderator** und **Mitglied**. Unter [Rollen und Berechtigungen](/en/user_manual/groups/settings/permissions) findest du einen vollständigen Vergleich, was jede Rolle tun kann.

Gruppenadmins können Mitglieder hinzufügen und entfernen, Mitgliederberechtigungen verwalten, die Privatsphäre-Einstellungen der Gruppe ändern, Abonnements verwalten, die E-Mail-Adressen der Mitglieder sehen und Gruppendaten exportieren. Moderatorinnen und Moderatoren können Threads und Abstimmungen starten sowie jeden Thread und Kommentar in der Gruppe moderieren, ohne Zugang zur Gruppenverwaltung zu haben.

Wer eine Gruppe erstellt, ist standardmäßig Gruppenadmin. Wir empfehlen mindestens zwei Gruppenadmins, damit immer jemand die Gruppe verwalten kann. Eine Gruppe kann so viele Gruppenadmins und Moderatorinnen und Moderatoren haben, wie du benötigst.

Um die Rolle einer Person zu ändern, öffne das Aktionsmenü neben ihrem Namen im Tab **Mitglieder** und wähle **Mitglied**, **Moderator** oder **Admin**.

![Aktion „Zum Admin machen“ im Menü eines Mitglieds](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Untergruppen verwalten

Admins einer Hauptgruppe können jeder ihrer nicht geheimen Untergruppen beitreten und sich anschließend selbst zu Admins dieser Untergruppen machen.

Wähle **Gruppe beitreten** auf der Untergruppenseite.

![Schaltfläche „Gruppe beitreten“ in einer geschlossenen Untergruppe der Oatmilk Cooperative](member_join_subgroup.png)

Sobald du Mitglied der Untergruppe bist, öffne auf deren Tab **Mitglieder** das Aktionsmenü neben deinem Namen und wähle **Admin**.

>[!Note]
>Dies gilt nicht für [Untergruppen mit der Einstellung **Geheim**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Mitglieder entfernen

Gruppenadmins können jede Person aus der Gruppe entfernen. Moderatorinnen und Moderatoren mit der Berechtigung, Mitglieder einzuladen und Beitrittsanfragen zu genehmigen, können ebenfalls reguläre Mitglieder entfernen und ausstehende Einladungen zurückziehen, aber nur Gruppenadmins können Gruppenadmins oder Moderatorinnen und Moderatoren entfernen.

Um eine Person zu entfernen, öffne das Aktionsmenü neben ihrem Namen und wähle **Aus der Gruppe entfernen**.

![Aktion „Aus der Gruppe entfernen“ im Menü eines Mitglieds](member_remove.png)

Wenn eine Person aus einer Gruppe entfernt wird:

- Die Person verliert den Zugriff auf die Gruppe und ihre Untergruppen und erhält keine Benachrichtigungen mehr aus der Gruppe.
- Ihre vorhandenen Kommentare und Stimmen bleiben erhalten.
- Private Abstimmungen verschwinden aus ihrer Übersicht und ihrer Abstimmungsliste. Öffentliche Abstimmungen bleiben lesbar, aber die Person kann erst wieder abstimmen, wenn sie erneut eingeladen wird. Wer die Gruppe verlässt, während eine Abstimmung beendet ist, behält dadurch kein Stimmrecht, wenn die Abstimmung wieder geöffnet wird.

Du kannst entfernte Mitglieder später wieder hinzufügen. Wenn sie der Gruppe wieder beitreten, werden ihr Zugriff und ihre vorhandenen Stimmen in laufenden Abstimmungen wiederhergestellt.

<!-- translation-section: leaving-group -->

## Gruppe verlassen

Um eine Gruppe zu verlassen, öffne **Einstellungen** auf der Gruppenseite und wähle **Gruppe verlassen**.

Wenn du die Gruppe verlässt, hat das dieselben Auswirkungen auf deinen Zugriff auf die Gruppe und ihre Untergruppen wie das Entfernen durch einen Gruppenadmin.

![Aktion „Gruppe verlassen“ auf der Einstellungsseite der Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Titel eingeben

Der Titel eines Mitglieds zeigt dessen Rolle in der Gruppe oder die Organisation, die es vertritt. Du oder ein Gruppenadmin kann deinen Titel festlegen oder ändern, indem du oder der Gruppenadmin im Aktionsmenü neben deinem Namen im Tab **Mitglieder** die Aktion **Titel eingeben** wählt.

![Aktion „Titel eingeben“ im Menü eines Mitglieds](member_set_title.png)

Du kannst in verschiedenen Untergruppen unterschiedliche Titel haben.

<!-- translation-section: member-email-addresses -->

## E-Mail-Adressen der Mitglieder

Nur Gruppenadmins können die E-Mail-Adressen der Mitglieder sehen.

Um alle E-Mail-Adressen der Mitglieder in der Gruppe und ihren Untergruppen einzusehen, [exportiere die Gruppendaten](/en/user_manual/groups/data_export) als CSV-Datei und öffne sie in Microsoft Excel oder Google Sheets.

Du kannst im Tab **Mitglieder** auch anhand der E-Mail-Adresse nach Mitgliedern suchen, um eine bestimmte Person zu finden und zu verwalten.
