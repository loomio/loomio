---
title: Berechtigungen
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 6cba913af98d287f
  who-can-invite-members-and-approve-requests: 78595f446c86bb8f
  members-can-invite-guests: 608b274ac8082afe
  members-can-notify-everyone-in-the-group: '03091f8fe3529509'
  members-can-create-subgroups: 4b82ac15a24c0597
  members-can-start-new-discussions: 6f6c10136f7253f3
  non-members-can-start-discussions: 6be15e517ec9c700
  members-can-manage-discussions-and-comments: e937b92e38a83284
  members-can-create-tags: c71e496340c0e8df
  members-can-edit-their-own-comments: 875159b75bb61181
  members-can-delete-their-own-comments: a8ca0b2951a52acf
  members-can-start-polls: e9d7ce0ea28bd05f
  members-can-create-templates: 702bb3513ff56e08
  admins-can-edit-members-comments: f12def65cf162045
  parent-group-members-can-see-private-threads: c11a906622db7ca1
title_source: abccc78cc93c0793
title_generated: 036b749f611832b5
---

<!-- translation-section: introduction -->

# Gruppenberechtigungen

Gruppenberechtigungen steuern, wer Mitglieder einladen darf, was Mitglieder erstellen oder verwalten können und (bei nicht geheimen Gruppen) ob Nicht-Mitglieder Diskussionen starten können. Öffne auf der Gruppenseite **Einstellungen** und wähle **Berechtigungen**.

![Einstellungen für Gruppenberechtigungen](group_group_settings_permissions.png)

Gruppen-Admins behalten immer den vollen Verwaltungszugriff, und Moderatoren behalten immer den Zugriff für Moderation und Thread-Verwaltung. Unter [Gruppenrollen](/en/user_manual/groups/roles) kannst du die Rollen **Gruppen-Admin**, **Moderator**, **Mitglied**, **Thread-Admin** und **Gast** vergleichen.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Wer Mitglieder einladen und Anfragen genehmigen darf

Steuert, wer neue Personen in die Gruppe einladen, den wiederverwendbaren Gruppeneinladungslink teilen oder zurücksetzen sowie Beitrittsanfragen genehmigen, ablehnen oder ignorieren darf:

- **Nur Gruppen-Admins:** Nur Gruppen-Admins können Mitglieder einladen und Beitrittsanfragen prüfen.
- **Moderatoren und Gruppen-Admins:** Moderatoren können ebenfalls Mitglieder einladen, Beitrittsanfragen prüfen, reguläre Mitglieder entfernen und jede ausstehende Einladung abbrechen. Nur Gruppen-Admins können Gruppen-Admins oder andere Moderatoren entfernen, ausstehende Einladungen erneut senden oder den Zustellverlauf von Einladungen einsehen.
- **Alle Mitglieder:** Jedes Mitglied kann neue Personen einladen, Beitrittsanfragen prüfen und selbst gesendete ausstehende Einladungen abbrechen. Moderatoren können außerdem reguläre Mitglieder entfernen und jede ausstehende Einladung abbrechen.

Siehe [Mitglieder](/en/user_manual/groups/member_management) für die Abläufe bei Einladungen und Beitrittsanfragen.

<!-- translation-section: members-can-invite-guests -->

## Mitglieder können Gäste einladen

Ermöglicht es Mitgliedern, Personen außerhalb der Gruppe als Gäste zu bestimmten Diskussionen oder Abstimmungen einzuladen, sofern der Tarif der Gruppe den Gastzugang unterstützt. Gäste können nur an den Threads oder Abstimmungen teilnehmen, zu denen sie eingeladen wurden, und können keine anderen privaten Diskussionen in der Gruppe sehen.

Gruppen-Admins und Moderatoren können immer Gäste einladen, wenn der Tarif dies unterstützt. Siehe [Gast](/en/user_manual/groups/roles#guest) und [Leute zu einer Diskussion einladen](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Mitglieder können alle in der Gruppe benachrichtigen

Ermöglicht es Mitgliedern, alle in der Gruppe zu benachrichtigen, wenn sie eine Diskussion starten oder bearbeiten, **Leute einladen** in einem Thread verwenden oder die Gruppe in einem Kommentar über `@mentioning` erwähnen. Gruppen-Admins und Moderatoren können die Gruppe immer benachrichtigen.

Diese Einstellung gilt nicht für Abstimmungen: Alle, die eine Abstimmung starten können, können Abstimmende zu dieser Abstimmung einladen und benachrichtigen.

<!-- translation-section: members-can-create-subgroups -->

## Mitglieder können Untergruppen erstellen

Nur in Hauptgruppen verfügbar. Ermöglicht es Mitgliedern und Moderatoren, neue Untergruppen unterhalb der Hauptgruppe zu erstellen und Gruppen-Admins der von ihnen erstellten Untergruppen zu werden. Wenn diese Option deaktiviert ist, können nur Admins der Hauptgruppe Untergruppen erstellen. Siehe [Untergruppen](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Mitglieder können neue Diskussionen starten

Ermöglicht es Mitgliedern, neue Diskussionen in der Gruppe zu starten und Threads von anderswo in die Gruppe zu verschieben. Wenn diese Option deaktiviert ist, können nur Gruppen-Admins und Moderatoren neue Diskussionen starten, während Mitglieder in bestehenden Threads weiterhin lesen, kommentieren und abstimmen können.

<!-- translation-section: non-members-can-start-discussions -->

## Nicht-Mitglieder können Diskussionen starten

Nur in offenen und geschlossenen Gruppen verfügbar (nicht verfügbar für geheime Gruppen). Ermöglicht es angemeldeten Loomio-Nutzenden außerhalb der Gruppe, eine Diskussion mithilfe einer der Diskussionsvorlagen der Gruppe zu starten. Die einreichende Person tritt diesem Thread als Gast bei, ohne Gruppenmitglied zu werden oder Zugriff auf andere private Diskussionen zu erhalten. Siehe [Private Beiträge sammeln](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Mitglieder können Diskussionen und Kommentare verwalten

Ermöglicht es Mitgliedern, Titel und Kontext jeder nicht gesperrten Diskussion in der Gruppe zu bearbeiten, Kategorie-Schlagwörter zu beliebigen Threads, Kommentaren, Abstimmungen oder Fazits hinzuzufügen oder zu entfernen sowie Fazits zu beendeten Abstimmungen zu teilen oder zu bearbeiten.

Das Anheften, Verschieben, Sperren, Entsperren oder Löschen von Threads, das Ändern von Thread-Einstellungen, das Verschieben von Elementen zwischen Threads sowie das Verwerfen oder Löschen von Kommentaren anderer Personen bleibt Gruppen-Admins, Moderatoren und [Thread-Admins](/en/user_manual/groups/roles#thread-admin) vorbehalten.

<!-- translation-section: members-can-create-tags -->

## Mitglieder können Schlagwörter erstellen

Ermöglicht es Mitgliedern, beim Verschlagworten von Threads, Abstimmungen, Fazits oder Kommentaren neue Kategorie-Schlagwörter zu erstellen. Wenn diese Option deaktiviert ist, können Mitglieder nur bestehende Organisations-Schlagwörter und Standard-Schlagwörter aus den Vorlagen der Gruppe anwenden, während Gruppen-Admins und Moderatoren beim Verschlagworten weiterhin neue Schlagwörter erstellen können.

Das Umbenennen, Umfärben, Zusammenführen und Löschen von Organisations-Schlagwörtern ist immer den Admins der Hauptgruppe vorbehalten. Siehe [Kategorie-Schlagwörter](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Mitglieder können ihre eigenen Kommentare bearbeiten

Ermöglicht es Mitgliedern, ihre eigenen Kommentare in nicht gesperrten Threads jederzeit zu bearbeiten, wobei ein Änderungsverlauf für jede Bearbeitung gespeichert wird. Schalte dies aus, wenn deine Gruppe möchte, dass Kommentare nach dem Veröffentlichen unverändert bleiben. Siehe [Kommentare](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Mitglieder können ihre eigenen Kommentare löschen

Ermöglicht es Mitgliedern, ihre eigenen verworfenen Kommentare dauerhaft zu löschen, wenn niemand darauf geantwortet hat. Selbst wenn diese Option deaktiviert ist, können Mitglieder ihre eigenen Kommentare weiterhin verwerfen und wiederherstellen, und Gruppen-Admins, Moderatoren sowie Thread-Admins können jeden verworfenen Kommentar ohne Antworten dauerhaft löschen. Siehe [Kommentare](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Mitglieder können Abstimmungen starten

Ermöglicht es Mitgliedern, Vorschläge und Abstimmungen innerhalb von Gruppendiskussionen oder direkt in der Gruppe zu starten. Gruppen-Admins, Moderatoren und Thread-Admins (innerhalb ihrer Threads) können immer Abstimmungen starten.

<!-- translation-section: members-can-create-templates -->

## Mitglieder können Vorlagen erstellen

Ermöglicht es Mitgliedern, Diskussions- und Abstimmungsvorlagen zu erstellen – einschließlich des Speicherns einer bestehenden Diskussion oder Abstimmung als Vorlage – sowie selbst erstellte Vorlagen zu bearbeiten, auszublenden oder zu löschen. Gruppen-Admins und Moderatoren können immer eigene Vorlagen erstellen und verwalten, während nur Gruppen-Admins Vorlagen neu anordnen oder integrierte Standard-Abstimmungsvorlagen ausblenden können. Siehe [Diskussionsvorlagen](/en/user_manual/discussions/templates) und [Abstimmungsvorlagen](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Admins können Kommentare von Mitgliedern bearbeiten

Ermöglicht es Gruppen-Admins, Moderatoren und Thread-Admins, Kommentare anderer Personen in nicht gesperrten Threads zu bearbeiten, wobei jede Änderung im Bearbeitungsverlauf des Kommentars festgehalten wird. Deaktiviere diese Option, wenn deine Gruppe sich einig ist, dass nur die ursprünglich verfassende Person ihren Kommentartext bearbeiten können soll.

Selbst wenn diese Option deaktiviert ist, können Gruppen-Admins, Moderatoren und Thread-Admins Kommentare weiterhin verwerfen, wiederherstellen oder löschen.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Mitglieder der Hauptgruppe können private Threads sehen

Verfügbar in Untergruppen mit der Privatsphäre-Einstellung **Geschlossen** oder **Für die übergeordnete Gruppe sichtbar**. Ermöglicht es Mitgliedern der Hauptgruppe, die privaten Threads und Abstimmungen der Untergruppe zu lesen, ohne der Untergruppe beizutreten. Lesende aus der Hauptgruppe werden dadurch keine Mitglieder der Untergruppe und erhalten ohne Einladung keine Kommentar- oder Stimmrechte. Siehe [Untergruppen](/en/user_manual/groups/subgroups#permissions).
