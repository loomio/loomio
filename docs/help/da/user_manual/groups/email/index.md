---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 03653afd4f6a619c
  preventing-unauthorized-emails: 2c9464959c5f2c01
title: E-mailadresse
title_source: f2488fd4ef4adbc6
title_generated: 4a575ba3632d9714
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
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

Hvis et medlem sender en e-mail fra en ukendt adresse, tilbageholder Loomio e-mailen og giver gruppens admins besked. Gå til gruppens side **Modtagne e-mails**, klik på en tilbageholdt e-mail for at vælge den, og vælg derefter **Godkend** for at tilføje adressen som et alias for medlemmet, eller vælg en eller flere e-mails og vælg **Bloker adresse** for at afvise fremtidige e-mails fra disse adresser.

Når et alias er tilføjet, starter fremtidige e-mails fra adressen straks nye tråde.

![Knapperne Godkend og Bloker adresse i handlingslinjen for en valgt e-mail fra en ukendt adresse](email_unreleased_emails.png)
