---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: f234b86bbb047a81
  preventing-unauthorized-emails: 0b42ecaa6de6ff90
title: Start tråder via e-post
title_source: 237fd6ba6dc97991
title_generated: c8767886fb5fcbaa
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Start tråder via e-post

Hver Loomio-gruppe har en e-postadresse som du kan sende eller videresende e-poster til for å starte en ny tråd.

Åpne **Innstillinger** på gruppesiden og velg **Start tråder via e-post** (eller gå til `/<your-group-handle>/settings/email`) for å se og kopiere adressen.

![Plasseringen av Start tråder via e-post under Innstillinger på gruppesiden](email_email_button.png)

Når du sender eller videresender en e-post til denne adressen, oppretter Loomio en ny diskusjonstråd i gruppen. E-postens emne blir trådens tittel, innholdet blir trådens beskrivelse, og vedlagte filer inkluderes. E-poster til denne adressen starter alltid en diskusjonstråd, ikke en avstemning.

Loomio knytter e-postens «Fra»-adresse til et gruppemedlem og angir dette medlemmet som trådens forfatter.

For å endre eller forkorte adressen kan en gruppeadmin redigere gruppens kortnavn i [Gruppeprofil](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Hindre uautoriserte e-poster

For å hindre at personer som ikke er medlemmer, starter tråder, krever Loomio at «Fra»-adressen i en innkommende e-post samsvarer med e-postadressen til et gruppemedlem eller et godkjent alias for gruppen.

Hvis noen sender en e-post fra en ukjent adresse, holder Loomio e-posten tilbake og varsler gruppens administratorer. På gruppens side **Innstillinger** → **Start tråder via e-post** ser gruppens administratorer **E-poster som venter på frigivelse** og **Aliaser og ignorerte adresser**. Velg en tilbakeholdt e-post og velg **Godkjenn** for å frigi den og legge til avsenderens adresse som et alias for et gruppemedlem, eller velg én eller flere e-poster og velg **Blokker adresse** for å avvise fremtidige e-poster fra disse adressene.

Når et alias er godkjent for en gruppe, starter fremtidige e-poster fra den adressen tråder umiddelbart. Gruppens administratorer kan når som helst fjerne et alias eller oppheve blokkeringen av en adresse fra **Aliaser og ignorerte adresser** på den samme siden.

![Knappene Godkjenn og Blokker adresse i handlingslinjen for en valgt e-post fra en ukjent adresse](email_unreleased_emails.png)
