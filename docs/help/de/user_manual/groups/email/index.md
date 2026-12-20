---
title: E-Mail-Adresse
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 63e705302331c0d3
  preventing-unauthorized-emails: 7a5a769cda3b7726
title_source: f2488fd4ef4adbc6
title_generated: c2f9765ad5cefe3a
needs_review:
  preventing-unauthorized-emails: use "Veto" instead of "sperren" for "block"
---

<!-- translation-section: introduction -->

# E-Mail-Adresse der Gruppe

Jede Loomio-Gruppe hat eine eigene E-Mail-Adresse. Du kannst eine E-Mail an diese Adresse senden oder weiterleiten, um einen neuen Thread in der Gruppe zu starten.

Du findest die E-Mail-Adresse der Gruppe unter **Einstellungen** auf der Gruppenseite:

![Position der E-Mail-Adresse unter Einstellungen auf der Gruppenseite](email_email_button.png)

Wenn du eine E-Mail an diese Adresse sendest, erstellt Loomio einen neuen Thread. Der Betreff der E-Mail wird zum Titel des Threads, der Text wird zur Beschreibung des Threads und alle angehängten Dateien werden dem Thread hinzugefügt.

Anhand der Absenderadresse der E-Mail ordnet Loomio die absendende Person einem Gruppenmitglied zu und legt dieses als verfassendes Mitglied des Threads fest.

<!-- translation-section: preventing-unauthorized-emails -->

## Unberechtigte E-Mails verhindern

Damit nur Gruppenmitglieder Threads per E-Mail starten können, muss die Absenderadresse einer eingehenden E-Mail mit der E-Mail-Adresse eines Gruppenmitglieds übereinstimmen.

Wenn ein Mitglied eine E-Mail von einer unbekannten Adresse sendet, hält Loomio die E-Mail zurück und benachrichtigt die Gruppen-Admins. Klicke auf der Gruppenseite **Empfangene E-Mails** auf eine zurückgehaltene E-Mail, um sie auszuwählen, und wähle dann **Zustimmen**, um die Adresse als Alias für dieses Mitglied hinzuzufügen, oder wähle eine oder mehrere E-Mails aus und wähle **Adresse sperren**, um weitere E-Mails von diesen Adressen abzulehnen.

Sobald ein Alias hinzugefügt wurde, starten künftige E-Mails von dieser Adresse sofort neue Threads.

![Schaltflächen „Zustimmen“ und „Adresse sperren“ in der Aktionsleiste für eine ausgewählte E-Mail von einer unbekannten Adresse](email_unreleased_emails.png)
