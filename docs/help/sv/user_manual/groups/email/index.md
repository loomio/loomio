---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 28e77e65e7d5948e
  preventing-unauthorized-emails: b33e98607ac6f92a
title: E-postadress
title_source: f2488fd4ef4adbc6
title_generated: 638765c89fcf0fbb
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Gruppens e-postadress

Varje Loomio-grupp har en egen e-postadress. Du kan skicka eller vidarebefordra ett e-postmeddelande till den här adressen för att starta en ny tråd i gruppen.

Du hittar gruppens e-postadress under **Inställningar** på gruppsidan:

![E-postadressens placering under Inställningar på gruppsidan](email_email_button.png)

När du skickar ett e-postmeddelande till den här adressen skapar Loomio en ny tråd. Meddelandets ämne blir trådens rubrik, meddelandetexten blir trådens beskrivning och eventuella bifogade filer läggs till i tråden.

Loomio använder e-postmeddelandets ”Från”-adress för att koppla avsändaren till en gruppmedlem och ange medlemmen som trådens författare.

<!-- translation-section: preventing-unauthorized-emails -->

## Förhindra obehöriga e-postmeddelanden

För att förhindra att personer som inte är medlemmar startar trådar kräver Loomio att ”Från”-adressen i ett inkommande e-postmeddelande matchar en gruppmedlems e-postadress.

Om en medlem skickar ett e-postmeddelande från en okänd adress håller Loomio kvar meddelandet och meddelar gruppens admin. På gruppens sida **Mottagna e-postmeddelanden** klickar du på ett kvarhållet e-postmeddelande för att markera det och väljer sedan **Godkänn** för att lägga till adressen som ett alias för medlemmen, eller markerar ett eller flera e-postmeddelanden och väljer **Blockera adress** för att avvisa framtida e-postmeddelanden från dessa adresser.

När ett alias har lagts till startar framtida e-postmeddelanden från den adressen trådar direkt.

![Knapparna Godkänn och Blockera adress i åtgärdsfältet för ett markerat e-postmeddelande från en okänd adress](email_unreleased_emails.png)
