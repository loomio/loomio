---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: bfb0d5d68aa17af5
  example-scenario: 782bec02e7cc6358
title: Kvorumas
title_source: 18ed8b6c5ab90343
title_generated: 5f90df87c117af3b
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Kvorumas

Kvorumas yra minimali teisę balsuoti turinčių balsuotojų procentinė dalis, kuri turi dalyvauti, kad apklausa būtų priimta. Naudok jį, kai tavo sprendimų priėmimo procesui reikia minimalaus aktyvumo lygio.

Taikant [svertinį balsavimą](/en/user_manual/polls/weighted_voting), kvorumui naudojamas balso svoris. Pavyzdžiui, Mateo svoris yra `2`, Ryan svoris yra `1`, o Jo svoris yra `1`. Jei balsuoja tik Mateo, dalyvavo pusė viso leistino balso svorio. Jei balsuoja ir Ryan, dalyvavimas pasiekia 75 procentus ir atitinka 60 procentų kvorumą.

Kuriant apklausą, atverk **Daugiau nustatymų** ir laukelyje **Kvorumas** įvesk reikiamą procentą. Palik laukelį tuščią, kai kvorumas nereikalingas.

![Kvorumo nustatymas su 60 procentų dalyvavimo kvorumu](./quorum-section.png)

Kvorumą taip pat gali nustatyti [apklausos šablone](/en/user_manual/polls/poll_templates/), kad pagal tą šabloną sukurtos apklausos jį naudotų pagal numatytuosius nustatymus.

Jei apklausa uždaroma nepasiekus kvorumo, „Loomio“ parodo, kad kvorumas nebuvo pasiektas. Apklausa automatiškai nepratęsiama ir neatšaukiama – gijos administratorius gali vėl atidaryti apklausą (jei tai leidžiama) arba pasidalinti išvada, paaiškinančia, kas vyks toliau.

<!-- translation-section: example-scenario -->

## Pavyzdinis scenarijus

„All Hands Sailing Club“ balsuoja dėl 2 800 $ skyrimo iš klubo regatos rezervo regioniniam pakrantės čempionatui.

Mateo pasirenka **Pradėti balsavimą**, pasirenka pasiūlymo šabloną, užpildo pavadinimą, išsamią informaciją, parinktis ir trukmę bei apriboja balsavimą iki penkių komiteto narių, atsakingų už regatos finansavimą. Kadangi klubas reikalauja 60 procentų dalyvavimo rezervo lėšų naudojimui, Mateo skiltyje **Daugiau nustatymų** laukelyje **Kvorumas** įveda **60** ir pradeda pasiūlymą.

Mateo ir Ryan pritaria. Diagrama atsinaujina, tačiau du iš penkių teisę balsuoti turinčių balsuotojų sudaro tik 40 procentų dalyvavimo, todėl kvorumas dar nepasiektas.

![Atiduoti du iš penkių balsų ir kvorumas dar nepasiektas](pie-chart-40.png)

Tada Jo pritaria. Dalyvavo trys iš penkių teisę balsuoti turinčių balsuotojų, taip pasiekiant 60 procentų kvorumą. Prie reikalavimo dabar rodoma žalia varnelė. Mateo gali uždaryti apklausą anksčiau arba palaukti likusių balsuotojų.

![Atiduoti trys iš penkių balsų ir 60 procentų kvorumas pasiektas](pie-chart-60.png)
