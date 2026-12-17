---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: '050183e60ec27608'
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

# Matrix-integration

Loomio kan skicka notiser till ett Matrix-rum när nya diskussioner, omröstningar, kommentarer, röster och slutsatser tillkommer. Du måste vara gruppadmin för att lägga till en chattintegration.

Till skillnad från Loomios andra chattintegrationer använder Matrix ingen webhook. I stället ansluter Loomio via ett Matrix-användarkonto som fungerar som en bot och skickar formaterade meddelanden till ditt rum.

Den här guiden använder klienten Element.

---

1. Skapa ett Matrix-användarkonto för Loomio, logga in på det i Element och bjud in kontot till det Matrix-rum där du vill att notiserna ska visas. Håll den här sessionen inloggad — om du loggar ut blir din åtkomsttoken ogiltig.

2. Öppna **Inställningar** i din Loomio-grupp, välj **Chattintegrationer** och lägg till en chattintegration av typen **Matris**.

   ![Formuläret för Matrix-chattintegration som visar fälten för namn, hemserver-URL, åtkomsttoken och rums-ID](loomio-matrix-bot-form.png)

3. Öppna botkontots meny i Element och välj **Alla inställningar**.

   ![inställningsmeny i Matrix](matrix-settings-menu.png)

4. Öppna **Hjälp och om** och bläddra till avsnittet **Avancerat**.

   ![inställningar i Matrix](matrix-settings.png)

5. Kopiera **Access Token** och klistra in den i Loomio-formuläret.

   ![åtkomsttoken i Matrix](matrix-access-token.png)

6. Öppna rummets meny **Inställningar** och gå till **Avancerat**.

   ![rumsinställningar i Matrix](matrix-room-settings.png)

7. Kopiera **Internt rums-ID**, klistra in det i Loomio-formuläret och spara integrationen.

   ![rums-ID i Matrix](matrix-room-id.png)
