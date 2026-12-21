---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 207239e4ca6efbba
  preventing-unauthorized-emails: 41681d9ab49d259d
title: E-postadresse
title_source: f2488fd4ef4adbc6
title_generated: 8b57546bc9508799
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Gruppens e-postadresse

Hver Loomio-gruppe har sin egen e-postadresse. Du kan sende eller videresende en e-post til denne adressen for å starte en ny tråd i gruppen.

Du finner gruppens e-postadresse under **Innstillinger** på gruppesiden:

![Plasseringen av e-postadressen under Innstillinger på gruppesiden](email_email_button.png)

Når du sender en e-post til denne adressen, oppretter Loomio en ny tråd. E-postens emne blir trådens tittel, innholdet blir trådens beskrivelse, og eventuelle vedlegg legges til i tråden.

Loomio bruker e-postens «Fra»-adresse til å knytte avsenderen til et gruppemedlem og angi medlemmet som trådens forfatter.

<!-- translation-section: preventing-unauthorized-emails -->

## Hindre uautoriserte e-poster

For å hindre at personer som ikke er medlemmer, starter tråder, krever Loomio at «Fra»-adressen i en innkommende e-post samsvarer med e-postadressen til et gruppemedlem.

Hvis et medlem sender en e-post fra en ukjent adresse, holder Loomio e-posten tilbake og varsler gruppens administratorer. På gruppens side **Mottatte e-poster** klikker du på en tilbakeholdt e-post for å velge den, og velger deretter **Godkjenn** for å legge til adressen som et alias for medlemmet, eller velger én eller flere e-poster og velger **Blokker adresse** for å avvise flere e-poster fra disse adressene.

Når et alias er lagt til, starter fremtidige e-poster fra denne adressen tråder umiddelbart.

![Knappene Godkjenn og Blokker adresse i handlingslinjen for en valgt e-post fra en ukjent adresse](email_unreleased_emails.png)
