---
title: Abstimmende verwalten
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 5ac35cba6ef1b172
  invite-people-to-vote-in-a-poll: d56ef572ae54cb5e
  invite-guests-or-experts: 159ea5d47dbcd5b4
  remove-people-from-the-poll: 16fd5e47b4a4d751
  remind-people-to-vote: 9938f850d3d6df74
  view-notification-history: f8d807530e130e8b
  choose-an-audience: 173dbb5431b3e51a
  check-your-recipients: 2a21cacc988d27de
  new-members-setting: 21b25273c4040eda
  manage-voters-after-saving: 7d2a1023d8034184
  adding-voters-before-vs-after-opening: e176c067112b5da8
  remind: b2675efba362f714
title_source: 10858faa0464257e
title_generated: 91a81313c5851d9a
---

<!-- translation-section: introduction -->

# Abstimmende verwalten

Wähle beim Erstellen eines Vorschlags oder einer Abstimmung in Schritt 2 (**Abstimmende**) aus, wer abstimmen darf, und öffne **Abstimmende verwalten** anschließend jederzeit wieder in der Abstimmung, um Abstimmende zu prüfen, Personen hinzuzufügen oder zu entfernen oder Stimmgewichte anzupassen.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Abstimmende auswählen

Wenn du eine Abstimmung erstellst, ist Schritt 2 (**Abstimmende**) bereits mit dem Standardkreis der Abstimmenden aus der Vorlage vorausgefüllt – deiner Gruppe (oder deinem Thread), ihren [Delegierten](/en/user_manual/groups/delegated_voters) oder leer, damit du bestimmte Personen auswählen kannst. Es wird erst in Schritt 3 (**Öffnen & beenden**) etwas gespeichert oder gesendet.

<!-- translation-section: choose-an-audience -->

### Einen Personenkreis auswählen

Wähle das leere Feld **Abstimmende finden oder einladen** aus, um Vorschläge anzuzeigen. Sie erscheinen in dieser Reihenfolge:

- deine Gruppe
- **Delegierte von** deiner Gruppe, wenn deine Gruppe [delegierte Abstimmende](/en/user_manual/groups/delegated_voters) hat
- verbundene Chatrooms, etwa Slack oder Microsoft Teams
- Untergruppen und die Hauptgruppe
- einzelne Mitglieder

In einem [direkten Thread](/en/user_manual/discussions/direct_discussions) bietet die Liste **Jeder in der Diskussion** anstelle einer Gruppe an.

![Das Fenster „Abstimmende verwalten“ mit Vorschlägen für die Gruppe, ihre Delegierten, einen Chatroom und eine Untergruppe](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Wähle einen Personenkreis aus, um diese Personen gemeinsam einzubeziehen. Wenn du beispielsweise **All Hands Sailing Club** auswählst, werden alle Personen in dieser Gruppe einbezogen. Du kannst auch einen verbundenen Chatroom auswählen, um die Einladung dort zu veröffentlichen – eine Veröffentlichung in einem Chatroom fügt dessen Mitglieder nicht als Abstimmende hinzu.

<!-- translation-section: check-your-recipients -->

### Prüfen, wer einbezogen ist

Nachdem du einen Personenkreis ausgewählt hast, zeigt das Feld dessen Namen und die Anzahl der einbezogenen Personen an. Prüfe diese Anzahl, bevor du fortfährst.

Wähle den Namen des Personenkreises aus, um die einzelnen Personen anzuzeigen. Du kannst dann **×** neben einer Person auswählen, um sie von dieser Abstimmung auszunehmen. Dadurch wird sie nicht aus der Gruppe entfernt.

![Der Personenkreis der Gruppe ist in einzelne Personen mit Namen aufgeklappt, jeweils mit einer Schaltfläche zum Entfernen](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Personen über Namen oder E-Mail-Adresse hinzufügen

Du kannst auch den Namen einer Person eingeben und sie aus den Vorschlägen auswählen oder eine E-Mail-Adresse eingeben, um eine neue Person einzuladen. Du kannst mehrere Personen gleichzeitig hinzufügen.

![Eine Einladung an ein Gruppenmitglied und einen Gast per E-Mail, mit einer Nachricht zum Senden](proposal_invite_guest.png)

Gäste erhalten Zugriff auf diese Abstimmung. Wenn die Abstimmung Teil eines Threads ist, können sie auch diesen Thread und seine Kommentare lesen. Die Einladung berechtigt sie nicht dazu, im Thread zu kommentieren, an anderen Abstimmungen darin teilzunehmen oder andere Threads der Gruppe zu sehen.

<!-- translation-section: new-members-setting -->

### Automatische Stimmen für neue Mitglieder

Wenn die eigene Gruppe deiner Abstimmung (oder der Thread in einem direkten Thread) ausgewählt ist, ist **Stimmen auch an Personen vergeben, die dieser Gruppe später beitreten** (oder **diesem Thread später**) standardmäßig aktiviert, sodass künftige Mitglieder automatisch eine Stimme erhalten. Deaktiviere diese Option, wenn du eine feste Liste der Abstimmenden möchtest, etwa für eine Wahl mit Stichtag. Wenn du Delegierte oder einzelne Personen einlädst, erhalten neue Gruppenmitglieder nicht automatisch eine Stimme.

Wähle beim Erstellen einer Abstimmung **Weiter: Öffnen & beenden**, um die Abstimmung jetzt zu öffnen, eine Startzeit zu planen oder **Als Entwurf speichern (später öffnen)** auszuwählen (beispielsweise, wenn du vor dem Öffnen individuelle [Stimmgewichte](/en/user_manual/polls/weighted_voting) anpassen möchtest). Siehe [Schritt 3: Öffnen & beenden](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Abstimmende in einer gespeicherten Abstimmung verwalten

Wähle in einem Entwurf, einer geplanten oder einer offenen Abstimmung **Abstimmende verwalten**, um die aktuelle Liste der Abstimmenden anzuzeigen, Abstimmende hinzuzufügen oder zu entfernen oder Stimmgewichte anzupassen. Bereits hinzugefügte Abstimmende erscheinen mit den zuletzt hinzugefügten Personen zuerst; gib einen Namen in **Abstimmende finden oder einladen** ein, um die Liste zu filtern, oder nutze die Seitensteuerung, um längere Listen durchzublättern.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Abstimmende vor dem Öffnen oder während einer offenen Abstimmung hinzufügen

- **Vor dem Öffnen der Abstimmung (Entwurf oder geplant):** Wenn du in **Abstimmende verwalten** Personen hinzufügst, werden sie stillschweigend ohne Benachrichtigungen hinzugefügt (**Abstimmende hinzufügen**). Wenn du bereit bist, Abstimmende zu benachrichtigen und die Abstimmung zu starten, verwende **Abstimmung öffnen** oder **Öffnen & beenden** in der Abstimmung.
- **Während die Abstimmung offen ist:** Wähle Personen oder Personenkreise aus, füge optional eine Nachricht hinzu, die erklärt, worüber entschieden wird, und wähle **Einladen**. Lasse **Benachrichtigungen senden** aktiviert, um die eingeladenen Personen zu benachrichtigen, oder deaktiviere die Option, um sie ohne Benachrichtigung hinzuzufügen.

Wenn die automatische Stimmvergabe für neue Mitglieder aktiviert ist, können Thread-Admins sie auch in **Abstimmende verwalten** deaktivieren.

<!-- translation-section: remove-people-from-the-poll -->

### Abstimmende entfernen und Stimmgewichte bearbeiten

Wähle die Papierkorb-Schaltfläche neben einer Person und bestätige mit **Abstimmende entfernen**, um ihr das Stimmrecht in dieser Abstimmung zu entziehen. Beispielsweise kann sich eine Person, die eine Vorstandsabstimmung einrichtet, selbst entfernen, wenn sie nicht zur Stimmabgabe berechtigt ist.

![Das Fenster „Abstimmende verwalten“ zeigt bereits hinzugefügte Abstimmende, wobei die Papierkorb-Schaltfläche einer Person hervorgehoben ist](proposal_invite_remove.png)

Nach dem Öffnen einer anonymen Abstimmung können Abstimmende nicht mehr entfernt werden.

Bei Abstimmungen mit [gewichteter Abstimmung](/en/user_manual/polls/weighted_voting) können Thread-Admins das Stimmgewicht neben dem Namen jeder abstimmenden Person auswählen, um es zu bearbeiten, oder **Alle Stimmgewichte festlegen** wählen, um das Stimmgewicht für alle zurückzusetzen. Bei anonymen gewichteten Abstimmungen können Stimmgewichte nur vor dem Öffnen bearbeitet werden.

<!-- translation-section: remind-people-to-vote -->

## Abstimmende erinnern und Verlauf prüfen

<!-- translation-section: remind -->

### Personen an die Stimmabgabe erinnern

Wähle in einer offenen Abstimmung **Erinnern**, wähle die empfangenden Personen aus (etwa **Alle, die noch nicht abgestimmt haben**), füge eine Nachricht hinzu und wähle zum Senden **Erinnern**.

Um Abstimmende in mehreren offenen Abstimmungen gleichzeitig zu erinnern, öffne den Tab **Abstimmungen**, wähle die Abstimmungssymbole der Abstimmungen aus, die du einbeziehen möchtest, und wähle **Erinnern**. Du kannst Personen erinnern, die noch nicht abgestimmt haben, oder alle, die zur Stimmabgabe eingeladen wurden; ist eine der ausgewählten Abstimmungen anonym, können Erinnerungen nur an alle gesendet werden, die zur Stimmabgabe eingeladen wurden.

![Eine Erinnerung an Personen, die noch nicht abgestimmt haben, mit einer Nachricht zur Entscheidungsfrist](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Benachrichtigungsverlauf anzeigen

Öffne das Drei-Punkte-Menü (**⋯**) der Abstimmung und wähle **Benachrichtigungsverlauf**, um zu sehen, wer eingeladen wurde, wann die einzelnen Einladungen gesendet wurden und ob sie gelesen wurden, sofern diese Information verfügbar ist.

![Benachrichtigungsverlauf mit den empfangenden Personen einer Abstimmungseinladung](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Wie du eine Abstimmung öffnest, neu planst, vorzeitig beendest oder wieder öffnest, erfährst du unter [Abstimmung verwalten](../settings/#open-reschedule-close-or-reopen).
