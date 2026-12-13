---
sections:
  introduction: cbaf41b11886d669
  eligible-voters-and-votes-cast: 1eace7b24593e671
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: bd9380153211ad27
generated:
  introduction: 5c8e34468ca69281
  eligible-voters-and-votes-cast: f1d09b359d6aacdd
  different-vote-share-requirements: cb23ce4388832ca9
  detailed-example: f8172448111b452f
title: Balsų dalies reikalavimai
title_source: a654891ca817844e
title_generated: 7096936a9c776bce
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Balsų dalies reikalavimai

Nustatyk parinkties balsų dalies reikalavimą, kai pasiūlymui priimti reikia minimalios palaikymo procentinės dalies arba kai prieštaravimas negali viršyti maksimalios procentinės dalies.

Balsų dalies reikalavimus gali derinti su [kvorumu](/en/user_manual/polls/quorum/), kad būtų reikalaujama tiek pakankamo dalyvavimo, tiek konkretaus balsų pasiskirstymo.

Pasiūlymo formoje pasirink redagavimo piktogramą šalia parinkties.

![Redagavimo piktograma šalia parinkties Pritariu](edit-highlight-on-option.png)

<!-- translation-section: eligible-voters-and-votes-cast -->

## Teisę balsuoti turintys balsuotojai ir atiduoti balsai

Procentinė dalis gali būti skaičiuojama nuo **Atiduotų balsų** arba nuo **Teisę balsuoti turinčių balsuotojų**.

![Pasirinkimas, ar balsų dalies reikalavimas skaičiuojamas nuo atiduotų balsų, ar nuo teisę balsuoti turinčių balsuotojų](./eligible-vs-cast.png)

**Teisę balsuoti turintys balsuotojai** reiškia visus, kurie gali balsuoti dėl pasiūlymo. **Atiduoti balsai** reiškia tik pateiktus balsus.

Reikalavimas gauti 75 procentus pritarimo iš teisę balsuoti turinčių balsuotojų įvykdomas tik tada, kai šią parinktį pasirenka bent 75 procentai visų teisę balsuoti turinčių balsuotojų.

Reikalavimas gauti 60 procentų pritarimo iš atiduotų balsų įvykdomas tada, kai šią parinktį palaiko 60 procentų pateiktų balsų, nepriklausomai nuo bendro aktyvumo. Pridėk kvorumą, jei tavo procesui taip pat reikia minimalaus dalyvavimo lygio.

Naudojant [svertinį balsavimą](/en/user_manual/polls/weighted_voting), abiem atvejais naudojami balsų svoriai. **Atiduotų balsų svoris** palygina parinkties svertinę sumą su visu atiduotų balsų svoriu. **Teisę balsuoti turinčių balsų svoris** palygina ją su visų teisę balsuoti turinčių balsuotojų svoriu, įskaitant žmones, kurie nebalsavo. Pavyzdžiui, vienas balsuotojas, turintis 70 iš 100 teisę balsuoti turinčių balsų svorio, gali įvykdyti 60 procentų pritarimo reikalavimą, pagrįstą teisę balsuoti turinčių balsų svoriu.

<!-- translation-section: different-vote-share-requirements -->

## Skirtingi balsų dalies reikalavimai

Pasiūlymas gali turėti reikalavimus daugiau nei vienai parinkčiai. Pavyzdžiui:

- Pritarimas turi sudaryti bent 75 procentus teisę balsuoti turinčių balsuotojų.
- Susilaikymas negali viršyti 30 procentų atiduotų balsų.
- Blokavimas negali viršyti 0 procentų atiduotų balsų.

Parinkties nustatymas į **Ne daugiau kaip 0 %** yra dažnas sprendimas. Tai reiškia, kad pasiūlymas negali būti priimtas, jei kas nors pasirenka šią parinktį. Naudok tai parinkčiai **Blokuoju**, kad vienas blokavimas sustabdytų pasiūlymą.

Naudojant svertinį balsavimą, 0 procentų reikalavimą viršija tik blokavimas, turintis teigiamą balso svorį. Blokavimas, kurio svoris yra `0`, rezultatui svorio neprideda.

Reikalavimus taip pat gali pridėti prie [apklausos šablono](/en/user_manual/polls/poll_templates/), kad nauji pasiūlymai, sukurti pagal tą šabloną, juos naudotų pagal numatytuosius nustatymus.

<!-- translation-section: detailed-example -->

## Išsamus pavyzdys

„Oatmilk Cooperative“ sprendžia, ar vykdyti šešių savaičių grąžinamų butelių bandymą. Balsuoti turi teisę penki žmonės.

Kooperatyvo procesas reikalauja, kad pritartų bent 75 procentai teisę balsuoti turinčių balsuotojų. Jamie redaguoja pasiūlymo parinktį **Pritariu**, įjungia jos balsų dalies reikalavimą ir nustato jį į **Bent 75 % teisę balsuoti turinčių balsuotojų**.

![Parinktis Pritariu, reikalaujanti bent 75 procentų teisę balsuoti turinčių balsuotojų](./agree-vote-option.png)

Jamie taip pat nustato 60 procentų kvorumą. Jamie ir Samira balsuoja už pritarimą. Visi pateikti balsai palaiko pasiūlymą, tačiau jie sudaro tik 40 procentų teisę balsuoti turinčių balsuotojų, todėl nė vienas reikalavimas nėra pasiektas.

![Du iš penkių žmonių balsavo už pritarimą ir nė vienas reikalavimas nėra pasiektas](./first-vote-breakdown.png)

Tada Alex ir Morgan pritaria, o Taylor nepritaria. Balsavo visi penki žmonės, todėl kvorumas pasiektas, o keturi iš penkių teisę balsuoti turinčių balsuotojų pritaria. 80 procentų pritarimas viršija 75 procentų balsų dalies reikalavimą, todėl prie abiejų reikalavimų rodomos žalios varnelės.

![Balsavo visi penki žmonės ir pasiekti abu reikalavimai](./final-vote-breakdown.png)
