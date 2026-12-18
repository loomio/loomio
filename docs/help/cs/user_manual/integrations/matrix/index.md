---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: beee3aae5c91d5f5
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

# Integrace s Matrixem

Loomio může posílat oznámení do místnosti v Matrixu při přidání nových diskusí, anket, komentářů, hlasů a závěrů. K přidání integrace s chatem potřebuješ oprávnění správce skupiny.

Na rozdíl od ostatních integrací Loomia s chatem Matrix nepoužívá webhook. Loomio se místo toho připojuje přes uživatelský účet v Matrixu, který funguje jako bot a posílá do tvé místnosti formátované zprávy.

Tento návod používá klienta Element.

---

1. Vytvoř pro Loomio uživatelský účet v Matrixu, přihlas se k němu v Elementu a pozvi tento účet do místnosti v Matrixu, kde se mají zobrazovat oznámení. Tuto relaci ponech přihlášenou — odhlášení zneplatní přístupový token.

2. Ve své skupině v Loomiu otevři **Nastavení**, vyber **Propojení s chatem** a přidej propojení s chatem **Matrix**.

   ![Formulář propojení s chatem Matrix s poli pro název, adresu URL domovského serveru, přístupový token a ID místnosti](loomio-matrix-bot-form.png)

3. V Elementu otevři nabídku účtu bota a vyber **Všechna nastavení**.

   ![Nabídka nastavení Matrixu](matrix-settings-menu.png)

4. Otevři **Nápověda a informace** a přejdi dolů k části **Pokročilé**.

   ![Nastavení Matrixu](matrix-settings.png)

5. Zkopíruj **Přístupový token** a vlož ho do formuláře v Loomiu.

   ![Přístupový token Matrixu](matrix-access-token.png)

6. Otevři nabídku **Nastavení** místnosti a přejdi do části **Pokročilé**.

   ![Nastavení místnosti v Matrixu](matrix-room-settings.png)

7. Zkopíruj **Interní ID místnosti**, vlož ho do formuláře v Loomiu a ulož integraci.

   ![ID místnosti v Matrixu](matrix-room-id.png)
