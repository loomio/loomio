---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: ce66f01c363a15be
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

Loomio kan sende notifikationer til et Matrix-rum, når der kommer nye diskussioner, afstemninger, kommentarer, stemmer og konklusioner. Du skal være gruppeadmin for at tilføje en chatintegration.

I modsætning til Loomios andre chatintegrationer bruger Matrix ikke en webhook. I stedet opretter Loomio forbindelse via en Matrix-brugerkonto, der fungerer som en bot og sender formaterede beskeder til dit rum.

Denne vejledning bruger Element-klienten.

---

1. Opret en Matrix-brugerkonto til Loomio, log ind på den i Element, og inviter kontoen til det Matrix-rum, hvor du vil modtage notifikationer. Lad denne session være logget ind — hvis du logger ud, bliver adgangstokenet ugyldigt.

2. Åbn **Indstillinger** i din Loomio-gruppe, vælg **Chatintegrationer**, og tilføj en **Matrix**-chatintegration.

   ![Formularen til Matrix-chatintegration, der viser felterne til navn, homeserver-URL, adgangstoken og rum-ID](loomio-matrix-bot-form.png)

3. Åbn botkontoens menu i Element, og vælg **Alle indstillinger**.

   ![Matrix-indstillingsmenu](matrix-settings-menu.png)

4. Åbn **Hjælp og om**, og rul ned til afsnittet **Avanceret**.

   ![Matrix-indstillinger](matrix-settings.png)

5. Kopiér **Adgangstoken**, og indsæt det i Loomio-formularen.

   ![Matrix-adgangstoken](matrix-access-token.png)

6. Åbn rummets menu **Indstillinger**, og gå til **Avanceret**.

   ![Indstillinger for Matrix-rum](matrix-room-settings.png)

7. Kopiér **Internt rum-ID**, indsæt det i Loomio-formularen, og gem integrationen.

   ![Matrix-rummets ID](matrix-room-id.png)
