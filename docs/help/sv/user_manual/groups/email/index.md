---
sections:
  introduction: 36b06c5b4604ac74
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: 9745a28559f3c8cf
  preventing-unauthorized-emails: 30fccd338668253d
title: E-postadress
title_source: f2488fd4ef4adbc6
title_generated: 638765c89fcf0fbb
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Skicka ett e-postmeddelande för att starta en tråd i din grupp

Varje Loomio-grupp har en egen e-postadress. Du kan skicka eller vidarebefordra ett e-postmeddelande till den här adressen för att starta en ny tråd i gruppen.

Du hittar gruppens e-postadress under **Inställningar** på gruppsidan:

![E-postadressens placering under Inställningar på gruppsidan](email_email_button.png)

När du skickar ett e-postmeddelande till den här adressen skapar Loomio en ny tråd. Meddelandets ämne blir trådens rubrik, meddelandetexten blir trådens beskrivning och eventuella bifogade filer läggs till i tråden.

Loomio använder e-postmeddelandets ”Från”-adress för att koppla avsändaren till en gruppmedlem och ange medlemmen som trådens författare.

<!-- translation-section: preventing-unauthorized-emails -->

## Förhindra obehöriga e-postmeddelanden

För att förhindra att personer som inte är medlemmar startar trådar kräver Loomio att ”Från”-adressen i ett inkommande e-postmeddelande matchar en gruppmedlems e-postadress.

Om en medlem skickar ett e-postmeddelande från en okänd adress håller Loomio kvar meddelandet och meddelar gruppens admin. En gruppadmin kan godkänna meddelandet och lägga till adressen som ett alias för medlemmen, eller avvisa framtida e-postmeddelanden från den adressen.

När ett alias har lagts till startar framtida e-postmeddelanden från den adressen trådar direkt.

![Knappar för att godkänna och avvisa ett e-postmeddelande från en okänd adress](email_unreleased_emails.png)
