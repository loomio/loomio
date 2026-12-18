---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: f84b18f12e504c37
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

# Matrix integracija

Loomio gali siųsti pranešimus į Matrix kambarį, kai atsiranda naujų diskusijų, apklausų, komentarų, balsų ir išvadų. Kad galėtum pridėti pokalbių integraciją, turi turėti grupės administratoriaus teises.

Skirtingai nei kitos Loomio pokalbių integracijos, Matrix nenaudoja žiniatinklio kablio (webhook). Vietoj to Loomio jungiasi per Matrix naudotojo paskyrą, kuri veikia kaip botas ir skelbia suformatuotus pranešimus tavo kambaryje.

Šiame vadove naudojama Element programa.

---

1. Sukurk Matrix naudotojo paskyrą, skirtą Loomio, prisijunk prie jos programoje Element ir pakviesk šią paskyrą į Matrix kambarį, kuriame nori matyti pranešimus. Neatsijunk nuo šios sesijos — atsijungus prieigos raktas tampa negaliojantis.

2. Savo Loomio grupėje atidaryk **Nustatymai**, pasirink **Pokalbių integracijos** ir pridėk **Matrix** pokalbių integraciją.

   ![Matrix pokalbių integracijos forma, kurioje rodomi pavadinimo, pagrindinio serverio URL, prieigos rakto ir kambario ID laukai](loomio-matrix-bot-form.png)

3. Programoje Element atidaryk boto paskyros meniu ir pasirink **Visi nustatymai**.

   ![Matrix nustatymų meniu](matrix-settings-menu.png)

4. Atidaryk **Pagalba ir apie** ir slink žemyn iki skilties **Išplėstiniai**.

   ![Matrix nustatymai](matrix-settings.png)

5. Nukopijuok reikšmę **Prieigos raktas** ir įklijuok ją į Loomio formą.

   ![Matrix prieigos raktas](matrix-access-token.png)

6. Atidaryk kambario meniu **Nustatymai** ir eik į **Išplėstiniai**.

   ![Matrix kambario nustatymai](matrix-room-settings.png)

7. Nukopijuok **Vidinį kambario ID**, įklijuok jį į Loomio formą ir išsaugok integraciją.

   ![Matrix kambario ID](matrix-room-id.png)
