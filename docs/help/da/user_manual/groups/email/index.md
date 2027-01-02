---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 2442568e42e3525a
  preventing-unauthorized-emails: dd94ad88fea0f7c7
title: Start tråde via e-mail
title_source: 237fd6ba6dc97991
title_generated: 3a6fc5ec5986ed4c
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Start tråde via e-mail

Hver Loomio-gruppe har en e-mailadresse, du kan sende eller videresende e-mails til for at starte en ny tråd.

Åbn **Indstillinger** på gruppesiden og vælg **Start tråde via e-mail** (eller gå til `/<your-group-handle>/settings/email`) for at se og kopiere adressen.

![Placering af Start tråde via e-mail under Indstillinger på gruppesiden](email_email_button.png)

Når du sender eller videresender en e-mail til denne adresse, opretter Loomio en ny diskussionstråd i gruppen. E-mailens emne bliver trådens titel, indholdet bliver trådens beskrivelse, og vedhæftede filer inkluderes. En e-mail til denne adresse starter altid en diskussionstråd i stedet for en afstemning.

Loomio matcher e-mailens "Fra"-adresse med et gruppemedlem og angiver medlemmet som trådens forfatter.

For at ændre eller forkorte adressen kan en gruppeadmin redigere gruppens handle i [Gruppeprofil](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Forebyg uautoriserede e-mails

For at forhindre personer, der ikke er medlemmer, i at starte tråde kræver Loomio, at "Fra"-adressen i en indgående e-mail matcher et gruppemedlems e-mailadresse eller et godkendt alias for gruppen.

Hvis nogen sender en e-mail fra en ukendt adresse, tilbageholder Loomio e-mailen og giver gruppens admins besked. På gruppens side **Indstillinger** → **Start tråde via e-mail** ser gruppens admins **Ikke-udgivne e-mails** og **Aliaser og ignorerede adresser**. Vælg en tilbageholdt e-mail, og vælg **Godkend** for at frigive den og tilføje afsenderens adresse som et alias for et gruppemedlem, eller vælg en eller flere e-mails, og vælg **Bloker adresse** for at afvise fremtidige e-mails fra disse adresser.

Når et alias er godkendt for en gruppe, starter fremtidige e-mails fra adressen straks nye tråde. Gruppens admins kan til enhver tid fjerne et alias eller ophæve blokeringen af en adresse under **Aliaser og ignorerede adresser** på samme side.

![Knapperne Godkend og Bloker adresse i handlingslinjen for en valgt e-mail fra en ukendt adresse](email_unreleased_emails.png)
