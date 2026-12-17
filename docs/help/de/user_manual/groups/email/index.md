---
title: E-Mail-Adresse
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: 63e705302331c0d3
  preventing-unauthorized-emails: 9a7418111d0446f1
title_source: f2488fd4ef4adbc6
title_generated: c2f9765ad5cefe3a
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

Wenn ein Mitglied eine E-Mail von einer unbekannten Adresse sendet, hält Loomio die E-Mail zurück und benachrichtigt die Gruppen-Admins. Ein Gruppen-Admin kann die E-Mail genehmigen und die Adresse als Alias für dieses Mitglied hinzufügen oder weitere E-Mails von dieser Adresse ablehnen.

Sobald ein Alias hinzugefügt wurde, starten künftige E-Mails von dieser Adresse sofort neue Threads.

![Schaltflächen zum Genehmigen und Ablehnen einer E-Mail von einer unbekannten Adresse](email_unreleased_emails.png)
