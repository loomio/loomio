---
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: fe0ad2a630502b28
  example-scenario: f77952c31c469e17
title: Kvorumas
title_source: 18ed8b6c5ab90343
title_generated: 5f90df87c117af3b
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Kvorumas

Kvorumas yra minimali teisę balsuoti turinčių balsuotojų procentinė dalis, kuri turi dalyvauti, kad apklausa būtų priimta. Naudok jį, kai tavo sprendimų priėmimo procesui reikia minimalaus aktyvumo lygio.

Taikant [svertinį balsavimą](/en/user_manual/polls/weighted_voting), kvorumui naudojamas balso svoris. Pavyzdžiui, Mateo svoris yra `2`, Ryan svoris yra `1`, o Jo svoris yra `1`. Jei balsuoja tik Mateo, dalyvavo pusė viso leistino balso svorio. Jei balsuoja ir Ryan, dalyvavimas pasiekia 75 procentus ir atitinka 60 procentų kvorumą.

Kuriant apklausą, atverk **Daugiau nustatymų**, skiltyje **Kvorumas** pasirink **Bent** arba **Daugiau nei** ir įvesk reikiamą procentą. Naudok **Bent**, kai kvorumui pasiekti pakanka tikslaus procento (pavyzdžiui, 60 procentų ar daugiau), arba **Daugiau nei**, kai dalyvavimas turi būti griežtai didesnis už nurodytą procentą (pavyzdžiui, daugiau nei 50 procentų absoliučiai daugumai). Palik procento laukelį tuščią, kai kvorumas nereikalingas.

![Kvorumo nustatymas su 60 procentų dalyvavimo kvorumu](./quorum-section.png)

Kvorumą taip pat gali nustatyti [apklausos šablone](/en/user_manual/polls/poll_templates/), kad pagal tą šabloną sukurtos apklausos jį naudotų pagal numatytuosius nustatymus.

Jei apklausa uždaroma nepasiekus kvorumo, „Loomio“ parodo, kad kvorumas nebuvo pasiektas. Apklausa automatiškai nepratęsiama ir neatšaukiama – gijos administratorius gali vėl atidaryti apklausą (jei tai leidžiama) arba pasidalinti išvada, paaiškinančia, kas vyks toliau.

<!-- translation-section: example-scenario -->

## Pavyzdinis scenarijus

„All Hands Sailing Club“ balsuoja dėl 2 800 $ skyrimo iš klubo regatos rezervo regioniniam pakrantės čempionatui.

Mateo pasirenka **Pradėti balsavimą**, pasirenka pasiūlymo šabloną, užpildo pavadinimą, išsamią informaciją, parinktis ir trukmę, skiltyje **Daugiau nustatymų** ties **Kvorumas** įveda **60** su parinktimi **Bent**, pradeda pasiūlymą ir skiltyje **Tvarkyti balsuotojus** pakviečia penkis komiteto narius, atsakingus už regatos finansavimą.

Mateo ir Ryan pritaria. Diagrama atsinaujina, tačiau du iš penkių teisę balsuoti turinčių balsuotojų sudaro tik 40 procentų dalyvavimo, todėl kvorumas dar nepasiektas.

![Atiduoti du iš penkių balsų ir kvorumas dar nepasiektas](pie-chart-40.png)

Tada Jo pritaria. Dalyvavo trys iš penkių teisę balsuoti turinčių balsuotojų, taip pasiekiant 60 procentų kvorumą. Prie reikalavimo dabar rodoma žalia varnelė. Mateo gali uždaryti apklausą anksčiau arba palaukti likusių balsuotojų.

![Atiduoti trys iš penkių balsų ir 60 procentų kvorumas pasiektas](pie-chart-60.png)
