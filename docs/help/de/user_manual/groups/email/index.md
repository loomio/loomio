---
title: Threads per E-Mail starten
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 4594dca17776bc4f
  preventing-unauthorized-emails: 225f293c6f3543c5
title_source: 237fd6ba6dc97991
title_generated: d95966c804e4ce42
needs_review:
  preventing-unauthorized-emails: use "Veto" instead of "sperren" for "block"
---

<!-- translation-section: introduction -->

# Threads per E-Mail starten

Jede Loomio-Gruppe hat eine E-Mail-Adresse, an die du E-Mails senden oder weiterleiten kannst, um einen neuen Thread zu starten.

Öffne **Einstellungen** auf der Gruppenseite und wähle **Threads per E-Mail starten** (oder besuche `/<your-group-handle>/settings/email`), um die Adresse anzuzeigen und zu kopieren.

![Position von „Threads per E-Mail starten“ unter „Einstellungen“ auf der Gruppenseite](email_email_button.png)

Wenn du eine E-Mail an diese Adresse sendest oder weiterleitest, erstellt Loomio einen neuen Diskussions-Thread in der Gruppe. Der Betreff der E-Mail wird zum Titel des Threads, der Text wird zur Beschreibung des Threads und angehängte Dateien werden übernommen. Eine E-Mail an diese Adresse startet immer einen Diskussions-Thread und keine Abstimmung.

Loomio ordnet die Absenderadresse der E-Mail einem Gruppenmitglied zu und legt dieses Mitglied als verfassende Person des Threads fest.

Um die Adresse zu ändern oder zu kürzen, kann ein Gruppen-Admin das Handle der Gruppe unter [Gruppenprofil](/en/user_manual/groups/settings/profile#handle) bearbeiten.

<!-- translation-section: preventing-unauthorized-emails -->

## Unberechtigte E-Mails verhindern

Damit Personen außerhalb der Gruppe keine Threads starten können, muss die Absenderadresse („Von“) einer eingehenden E-Mail mit der E-Mail-Adresse eines Gruppenmitglieds oder einem genehmigten Alias für diese Gruppe übereinstimmen.

Wenn jemand eine E-Mail von einer unbekannten Adresse sendet, hält Loomio die E-Mail zurück und benachrichtigt die Gruppen-Admins. Auf der Gruppenseite **Einstellungen** → **Threads per E-Mail starten** sehen Gruppen-Admins **Unveröffentlichte E-Mails** und **Aliase und ignorierte Adressen**. Wähle eine zurückgehaltene E-Mail aus und klicke auf **Zustimmen**, um sie freizugeben und die Absenderadresse als Alias für ein Gruppenmitglied hinzuzufügen, oder wähle eine oder mehrere E-Mails aus und klicke auf **Adresse sperren**, um künftige E-Mails von diesen Adressen abzulehnen.

Sobald ein Alias für eine Gruppe genehmigt wurde, starten künftige E-Mails von dieser Adresse sofort neue Threads. Gruppen-Admins können auf derselben Seite unter **Aliase und ignorierte Adressen** jederzeit einen Alias entfernen oder eine abgelehnte Adresse wieder freigeben.

![Schaltflächen „Zustimmen“ und „Adresse sperren“ in der Aktionsleiste für eine ausgewählte E-Mail von einer unbekannten Adresse](email_unreleased_emails.png)
