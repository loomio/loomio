---
sections:
  introduction: 31651f229b065ec2
generated:
  introduction: 7f0b317c9e6fb034
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Matrix-integrasjon

Loomio kan sende varsler til et Matrix-rom når det kommer nye diskusjoner, avstemninger, kommentarer, stemmer og konklusjoner. Du må være gruppeadmin for å legge til en chatintegrasjon.

I motsetning til Loomios andre chatintegrasjoner bruker ikke Matrix en webhook. Loomio kobler seg i stedet til via en Matrix-brukerkonto som fungerer som en bot og legger ut formaterte meldinger i rommet ditt.

Denne veiledningen bruker Element-klienten.

---

1. Opprett en Matrix-brukerkonto for Loomio, logg inn på den i Element, og inviter kontoen til Matrix-rommet der du vil at varslene skal vises. Hold denne økten innlogget — hvis du logger ut, blir tilgangstokenet ugyldig.

2. Åpne **Innstillinger** i Loomio-gruppen din, velg **Chatintegrasjoner**, og legg til en **Matrix**-chatintegrasjon.

   ![Meny for Loomios Matrix-bot](loomio-add-matrix-bot.png)

   ![Skjema for Loomios Matrix-bot](loomio-matrix-bot-form.png)

3. Åpne menyen for botkontoen i Element og velg **Alle innstillinger**.

   ![Innstillingsmeny i Matrix](matrix-settings-menu.png)

4. Åpne **Hjelp og om** og bla til delen **Avansert**.

   ![Innstillinger i Matrix](matrix-settings.png)

5. Kopier **Tilgangstoken** og lim det inn i Loomio-skjemaet.

   ![Tilgangstoken for Matrix](matrix-access-token.png)

6. Åpne rommets **Innstillinger**-meny og gå til **Avansert**.

   ![Rominnstillinger i Matrix](matrix-room-settings.png)

7. Kopier **Intern rom-ID**, lim den inn i Loomio-skjemaet, og lagre integrasjonen.

   ![Rom-ID i Matrix](matrix-room-id.png)
