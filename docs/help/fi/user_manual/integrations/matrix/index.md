---
title: Matrix
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: 49db776c0d2b631c
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
---

<!-- translation-section: introduction -->

# Matrix-integraatio

Loomio voi lähettää ilmoituksia Matrix-huoneeseen uusista keskusteluista, kyselyistä, kommenteista, äänistä ja johtopäätöksistä. Sinun on oltava ryhmän ylläpitäjä, jotta voit lisätä chat-integraation.

Toisin kuin Loomion muut chat-integraatiot, Matrix ei käytä webhookia. Sen sijaan Loomio muodostaa yhteyden Matrix-käyttäjätilin kautta, joka toimii bottina ja lähettää muotoiltuja viestejä huoneeseesi.

Tässä ohjeessa käytetään Element-sovellusta.

---

1. Luo Loomiolle Matrix-käyttäjätili, kirjaudu sillä sisään Elementiin ja kutsu tili Matrix-huoneeseen, johon haluat ilmoitukset. Pidä tämä istunto kirjautuneena sisään — uloskirjautuminen mitätöi käyttöoikeustunnuksen.

2. Avaa Loomio-ryhmäsi **asetukset**, valitse **Chat-integraatiot** ja lisää **Matriisi**-chat-integraatio.

   ![Matrix-chat-integraatiolomake, jossa näkyvät nimi-, kotipalvelimen URL-, käyttöoikeustunnus- ja huonetunnistekentät](loomio-matrix-bot-form.png)

3. Avaa Elementissä botin tilivalikko ja valitse **Kaikki asetukset**.

   ![Matrixin asetusvalikko](matrix-settings-menu.png)

4. Avaa **Ohje ja tietoja** ja vieritä kohtaan **Lisäasetukset**.

   ![Matrixin asetukset](matrix-settings.png)

5. Kopioi **Käyttöoikeustunnus** ja liitä se Loomion lomakkeeseen.

   ![Matrixin käyttöoikeustunnus](matrix-access-token.png)

6. Avaa huoneen **asetukset**-valikko ja siirry kohtaan **Lisäasetukset**.

   ![Matrix-huoneen asetukset](matrix-room-settings.png)

7. Kopioi **Huoneen sisäinen tunniste**, liitä se Loomion lomakkeeseen ja tallenna integraatio.

   ![Matrix-huoneen tunniste](matrix-room-id.png)
