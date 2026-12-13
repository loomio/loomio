---
sections:
  introduction: 31651f229b065ec2
generated:
  introduction: f8eae34bb2ef15c8
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Matrix integracija

Loomio gali siųsti pranešimus į Matrix kambarį, kai atsiranda naujų diskusijų, apklausų, komentarų, balsų ir išvadų. Kad galėtum pridėti pokalbių integraciją, turi turėti grupės administratoriaus teises.

Skirtingai nei kitos Loomio pokalbių integracijos, Matrix nenaudoja žiniatinklio kablio (webhook). Vietoj to Loomio jungiasi per Matrix naudotojo paskyrą, kuri veikia kaip botas ir skelbia suformatuotus pranešimus tavo kambaryje.

Šiame vadove naudojama Element programa.

---

1. Sukurk Matrix naudotojo paskyrą, skirtą Loomio, prisijunk prie jos programoje Element ir pakviesk šią paskyrą į Matrix kambarį, kuriame nori matyti pranešimus. Neatsijunk nuo šios sesijos — atsijungus prieigos raktas tampa negaliojantis.

2. Savo Loomio grupėje atidaryk **Nustatymai**, pasirink **Pokalbių integracijos** ir pridėk **Matrix** pokalbių integraciją.

   ![Loomio Matrix boto meniu](loomio-add-matrix-bot.png)

   ![Loomio Matrix boto forma](loomio-matrix-bot-form.png)

3. Programoje Element atidaryk boto paskyros meniu ir pasirink **Visi nustatymai**.

   ![Matrix nustatymų meniu](matrix-settings-menu.png)

4. Atidaryk **Pagalba ir apie** ir slink žemyn iki skilties **Išplėstiniai**.

   ![Matrix nustatymai](matrix-settings.png)

5. Nukopijuok **Prieigos raktą** ir įklijuok jį į Loomio formą.

   ![Matrix prieigos raktas](matrix-access-token.png)

6. Atidaryk kambario meniu **Nustatymai** ir eik į **Išplėstiniai**.

   ![Matrix kambario nustatymai](matrix-room-settings.png)

7. Nukopijuok **Vidinį kambario ID**, įklijuok jį į Loomio formą ir išsaugok integraciją.

   ![Matrix kambario ID](matrix-room-id.png)
