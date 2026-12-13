---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: 372092265a0cef6d
  example-scenario: 584f50e6bbd0bb54
title: Kvorumas
title_source: 18ed8b6c5ab90343
title_generated: 5f90df87c117af3b
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Kvorumas

Kvorumas yra minimali teisę balsuoti turinčių balsuotojų procentinė dalis, kuri turi dalyvauti, kad apklausa būtų priimta. Naudok jį, kai tavo sprendimų priėmimo procesui reikia minimalaus aktyvumo lygio.

Taikant [svertinį balsavimą](/en/user_manual/polls/weighted_voting), kvorumui naudojamas balso svoris. Pavyzdžiui, Jamie svoris yra `2`, Samira svoris yra `1`, o Alex svoris yra `1`. Jei balsuoja tik Jamie, dalyvavo pusė viso leistino balso svorio. Jei balsuoja ir Samira, dalyvavimas pasiekia 75 procentus ir atitinka 60 procentų kvorumą.

Kuriant apklausą, atverk **Daugiau nustatymų** ir laukelyje **Kvorumas** įvesk reikiamą procentą. Palik laukelį tuščią, kai kvorumas nereikalingas.

![Kvorumo nustatymas su 60 procentų dalyvavimo kvorumu](./quorum-section.png)

Kvorumą taip pat gali nustatyti [apklausos šablone](/en/user_manual/polls/poll_templates/), kad pagal tą šabloną sukurtos apklausos jį naudotų pagal numatytuosius nustatymus.

Jei apklausa uždaroma nepasiekus kvorumo, „Loomio“ parodo, kad kvorumas nebuvo pasiektas. Apklausa automatiškai nepratęsiama ir neatšaukiama – gijos administratorius gali vėl atidaryti apklausą (jei tai leidžiama) arba pasidalinti išvada, paaiškinančia, kas vyks toliau.

<!-- translation-section: example-scenario -->

## Pavyzdinis scenarijus

„Oatmilk Cooperative“ diskutuoja apie šešių savaičių grąžinamų butelių bandymą ir turi patvirtinti bandymo biudžetą.

Jamie pasirenka **Pradėti balsavimą**, pasirenka pasiūlymo šabloną ir užpildo pavadinimą, išsamią informaciją, parinktis, trukmę bei balsuotojų nustatymus.

![Pasiūlymo pavadinimas, išsami informacija, parinktys, trukmė ir balsuotojų nustatymai](proposal-options.png)

Jamie apriboja balsavimą iki penkių žmonių, atsakingų už bandymo biudžetą. Kadangi kooperatyvas reikalauja 60 procentų dalyvavimo priimant svarbius sprendimus, Jamie laukelyje **Kvorumas** įveda **60** ir pradeda pasiūlymą.

Prieš kam nors balsuojant, rezultatų skydelyje rodoma, kad kvorumas nepasiektas.

![Balsų dar neatiduota ir 60 procentų kvorumas dar nepasiektas](pie-chart-0.png)

Jamie pritaria, o Samira nepritaria. Diagrama atsinaujina, tačiau du iš penkių teisę balsuoti turinčių balsuotojų sudaro tik 40 procentų dalyvavimo, todėl kvorumas vis dar nepasiektas.

![Atiduoti du iš penkių balsų ir kvorumas dar nepasiektas](pie-chart-40.png)

Tada Alex pritaria. Dalyvavo trys iš penkių teisę balsuoti turinčių balsuotojų, taip pasiekiant 60 procentų kvorumą. Prie reikalavimo dabar rodoma žalia varnelė. Jamie gali uždaryti apklausą anksčiau arba palaukti likusių balsuotojų.

![Atiduoti trys iš penkių balsų ir 60 procentų kvorumas pasiektas](pie-chart-60.png)
