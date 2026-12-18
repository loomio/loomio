---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: 14c4af17a41ef597
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Matrix-integrasjon

Loomio kan sende varsler til et Matrix-rom når det kommer nye diskusjoner, avstemninger, kommentarer, stemmer og konklusjoner. Du må være gruppeadmin for å legge til en chatintegrasjon.

I motsetning til Loomios andre chatintegrasjoner bruker ikke Matrix en webhook. Loomio kobler seg i stedet til via en Matrix-brukerkonto som fungerer som en bot og legger ut formaterte meldinger i rommet ditt.

Denne veiledningen bruker Element-klienten.

---

1. Opprett en Matrix-brukerkonto for Loomio, logg inn på den i Element, og inviter kontoen til Matrix-rommet der du vil at varslene skal vises. Hold denne økten innlogget — hvis du logger ut, blir tilgangstokenet ugyldig.

2. Åpne **Innstillinger** i Loomio-gruppen din, velg **Chatintegrasjoner**, og legg til en **Matrix**-chatintegrasjon.

   ![Skjemaet for Matrix-chatintegrasjon som viser feltene for navn, hjemmeserver-URL, tilgangstoken og rom-ID](loomio-matrix-bot-form.png)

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
