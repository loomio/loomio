---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 2d37e7ff7e5d1fbf
  preventing-unauthorized-emails: 67e6429c70e09587
title: Starta trådar via e-post
title_source: 237fd6ba6dc97991
title_generated: bf98647d05a5e598
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Starta trådar via e-post

Varje Loomio-grupp har en e-postadress som du kan skicka eller vidarebefordra e-postmeddelanden till för att starta en ny tråd.

Öppna **Inställningar** på gruppsidan och välj **Starta trådar via e-post** (eller besök `/<your-group-handle>/settings/email`) för att visa och kopiera adressen.

![Placering av Starta trådar via e-post under Inställningar på gruppsidan](email_email_button.png)

När du skickar eller vidarebefordrar ett e-postmeddelande till den här adressen skapar Loomio en ny diskussionstråd i gruppen. E-postmeddelandets ämne blir trådens rubrik, brödtexten blir trådens beskrivning och bifogade filer inkluderas. Att skicka e-post till den här adressen startar alltid en diskussionstråd snarare än en omröstning.

Loomio matchar e-postmeddelandets ”Från”-adress mot en gruppmedlem och anger den medlemmen som trådens författare.

För att ändra eller korta ner adressen kan en gruppadmin redigera gruppens handle i [Grupprofil](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Förhindra obehöriga e-postmeddelanden

För att förhindra att personer som inte är medlemmar startar trådar kräver Loomio att ”Från”-adressen i ett inkommande e-postmeddelande matchar en gruppmedlems e-postadress eller ett godkänt alias för den gruppen.

Om någon skickar ett e-postmeddelande från en okänd adress håller Loomio kvar meddelandet och meddelar gruppadmin. På gruppens sida **Inställningar** → **Starta trådar via e-post** ser gruppadmin **E-postmeddelanden som inte har släppts** och **Alias och ignorerade adresser**. Markera ett kvarhållet e-postmeddelande och välj **Godkänn** för att släppa det och lägga till avsändarens adress som ett alias för en gruppmedlem, eller markera ett eller flera e-postmeddelanden och välj **Blockera adress** för att avvisa framtida e-postmeddelanden från dessa adresser.

När ett alias har godkänts för en grupp startar framtida e-postmeddelanden från den adressen trådar direkt. Gruppadmin kan när som helst ta bort ett alias eller avblockera en adress under **Alias och ignorerade adresser** på samma sida.

![Knapparna Godkänn och Blockera adress i åtgärdsfältet för ett markerat e-postmeddelande från en okänd adress](email_unreleased_emails.png)
