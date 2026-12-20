---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: f2a44f2792f5bdce
  eligible-voters-and-votes-cast: 620336730aaa937b
  different-vote-share-requirements: 581d2b2ed28c3bc7
  detailed-example: e94e09ab642a6d28
  exclude-from-votes-cast: b303d0cfb2419486
title: Balsų dalies reikalavimai
title_source: a654891ca817844e
title_generated: 7096936a9c776bce
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Balsų dalies reikalavimai

Nustatyk parinkties balsų dalies reikalavimą, kai pasiūlymui priimti reikia minimalios palaikymo procentinės dalies arba kai prieštaravimas negali viršyti maksimalios procentinės dalies.

Balsų dalies reikalavimus gali derinti su [kvorumu](/en/user_manual/polls/quorum/), kad būtų reikalaujama tiek pakankamo dalyvavimo, tiek konkretaus balsų pasiskirstymo.

Pasiūlymo formoje pasirink redagavimo piktogramą šalia parinkties.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Turintys teisę balsuoti ir atiduoti balsai

Procentinė dalis gali būti skaičiuojama nuo **Atiduotų balsų** arba nuo **Turinčių teisę balsuoti**, naudojant vieną iš keturių palyginimų: **Bent**, **Daugiau nei**, **Ne daugiau kaip** arba **Mažiau nei**.

**Turintys teisę balsuoti** reiškia visus, kurie gali balsuoti dėl pasiūlymo. **Atiduoti balsai** reiškia tik pateiktus balsus.

Reikalavimas **Bent 75 %** turinčių teisę balsuoti įvykdomas tada, kai šią parinktį pasirenka 75 procentai ar daugiau visų turinčių teisę balsuoti. Reikalavimas **Daugiau nei 50 %** atiduotų balsų reikalauja griežtai daugiau nei pusės pateiktų balsų, todėl lygus pasiskirstymas 50–50 nepraeina.

Reikalavimas, pagrįstas atiduotais balsais, vertina tik pateiktus balsus, nepriklausomai nuo bendro aktyvumo. Pridėk [kvorumą](/en/user_manual/polls/quorum/), kai tavo procesui taip pat reikia minimalaus dalyvavimo lygio.

Naudojant [svertinį balsavimą](/en/user_manual/polls/weighted_voting), abiem atvejais naudojami balsų svoriai. **Atiduotas balso svoris** palygina parinkties svertinę sumą su visu atiduotu balso svoriu. **Galimas balso svoris** palygina ją su visų turinčių teisę balsuoti svoriu, įskaitant žmones, kurie nebalsavo. Pavyzdžiui, vienas balsuotojas, turintis 70 iš 100 galimo balso svorio, gali įvykdyti 60 procentų pritarimo reikalavimą, pagrįstą galimu balso svoriu.

<!-- translation-section: exclude-from-votes-cast -->

## Parinkties neįtraukimas į atiduotus balsus

Pažymėk **Neįtraukti į atiduotus balsus** prie atsakymo parinkties – dažniausiai **Susilaikau** – kai tavo taisyklėse susilaikymai įskaičiuojami į dalyvavimą ir kvorumą, bet neįtraukiami į atiduotų balsų procentinę dalį.

Pavyzdžiui, pasiūlyme su parinktimis **Taip**, **Ne** ir **Susilaikau**, neįtraukus **Susilaikau** į atiduotus balsus ir nustačius parinkčiai **Taip** reikalavimą **Daugiau nei 50 % atiduotų balsų**, pasiūlymas priimamas tada, kai daugiau žmonių balsuoja **Taip** nei **Ne**, nepriklausomai nuo to, kiek jų pasirenka **Susilaikau**. Kiekvienas, kuris balsuoja **Susilaikau**, vis tiek įskaičiuojamas į dalyvavimą ir kvorumą.

Parinkties, neįtrauktos į atiduotus balsus, negalima tikrinti pagal rodiklį **Atiduoti balsai** (arba **Atiduotas balso svoris**), tačiau ją vis tiek galima tikrinti pagal rodiklį **Turintys teisę balsuoti** (arba **Galimas balso svoris**).

<!-- translation-section: different-vote-share-requirements -->

## Skirtingi balsų dalies reikalavimai

Pasiūlymas gali turėti reikalavimus daugiau nei vienai parinkčiai. Pavyzdžiui:

- Pritarimas turi sudaryti bent 75 procentus teisę balsuoti turinčių balsuotojų.
- Susilaikymas negali viršyti 30 procentų atiduotų balsų.
- Blokavimas negali viršyti 0 procentų atiduotų balsų.

Parinkties nustatymas į **Ne daugiau kaip 0 %** yra dažnas sprendimas. Tai reiškia, kad pasiūlymas negali būti priimtas, jei kas nors pasirenka šią parinktį. Naudok tai parinkčiai **Blokuoju**, kad vienas blokavimas sustabdytų pasiūlymą. Integruotas šablonas **Dauguma** parinkčiai **Taip** naudoja reikalavimą **Daugiau nei 50 % atiduotų balsų**.

Naudojant svertinį balsavimą, 0 procentų reikalavimą viršija tik blokavimas, turintis teigiamą balso svorį. Blokavimas, kurio svoris yra `0`, rezultatui svorio neprideda.

Reikalavimus taip pat gali pridėti prie [apklausos šablono](/en/user_manual/polls/poll_templates/), kad nauji pasiūlymai, sukurti pagal tą šabloną, juos naudotų pagal numatytuosius nustatymus.

<!-- translation-section: detailed-example -->

## Išsamus pavyzdys

„All Hands Sailing Club“ balsuoja dėl įstatų pakeitimo pasiūlymo nustatyti 2026–27 m. metinį nario mokestį: 165 $ standartinį ir 75 $ studentams bei patiriantiems finansinių sunkumų. Balsuoti turi teisę penki komiteto nariai.

Klubo įstatai reikalauja, kad pritartų bent 75 procentai turinčių teisę balsuoti. Ryan redaguoja pasiūlymo parinktį **Pritariu**, įjungia jos balsų dalies reikalavimą ir nustato jį į **Bent 75 % turinčių teisę balsuoti**.

![Parinktis Pritariu, reikalaujanti bent 75 procentų turinčių teisę balsuoti, rodanti parinkiklį Turintys teisę balsuoti ir Atiduoti balsai](./agree-vote-option.png)

Ryan taip pat nustato 60 procentų kvorumą. Ryan ir Jo balsuoja už pritarimą. Visi pateikti balsai palaiko pasiūlymą, tačiau jie sudaro tik 40 procentų turinčių teisę balsuoti, todėl nė vienas reikalavimas nėra pasiektas.

![Du iš penkių žmonių balsavo už pritarimą ir nė vienas reikalavimas nėra pasiektas](./first-vote-breakdown.png)

Tada Hannah ir Tessa pritaria, o Liam nepritaria. Balsavo visi penki žmonės, todėl kvorumas pasiektas, o keturi iš penkių turinčių teisę balsuoti pritaria. 80 procentų pritarimas viršija 75 procentų balsų dalies reikalavimą, todėl prie abiejų reikalavimų rodomos žalios varnelės.

![Balsavo visi penki žmonės ir pasiekti abu reikalavimai](./final-vote-breakdown.png)
