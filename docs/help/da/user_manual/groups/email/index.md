---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: 03653afd4f6a619c
  preventing-unauthorized-emails: 7c219bf7a7ac3610
title: E-mailadresse
title_source: f2488fd4ef4adbc6
title_generated: 4a575ba3632d9714
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Gruppens e-mailadresse

Hver Loomio-gruppe har sin egen e-mailadresse. Du kan sende eller videresende en e-mail til denne adresse for at starte en ny tråd i gruppen.

Du finder gruppens e-mailadresse under **Indstillinger** på gruppesiden:

![E-mailadressens placering under Indstillinger på gruppesiden](email_email_button.png)

Når du sender en e-mail til denne adresse, opretter Loomio en ny tråd. E-mailens emne bliver trådens titel, indholdet bliver trådens beskrivelse, og eventuelle vedhæftede filer føjes til tråden.

Loomio bruger e-mailens "Fra"-adresse til at finde det gruppemedlem, der matcher afsenderen, og angive medlemmet som trådens forfatter.

<!-- translation-section: preventing-unauthorized-emails -->

## Forebyg uautoriserede e-mails

For at forhindre personer, der ikke er medlemmer, i at starte tråde kræver Loomio, at "Fra"-adressen i en indgående e-mail matcher et gruppemedlems e-mailadresse.

Hvis et medlem sender en e-mail fra en ukendt adresse, tilbageholder Loomio e-mailen og giver gruppens admins besked. En gruppeadmin kan godkende e-mailen og tilføje adressen som et alias for medlemmet eller afvise fremtidige e-mails fra adressen.

Når et alias er tilføjet, starter fremtidige e-mails fra adressen straks nye tråde.

![Knapper til at godkende og afvise en e-mail fra en ukendt adresse](email_unreleased_emails.png)
