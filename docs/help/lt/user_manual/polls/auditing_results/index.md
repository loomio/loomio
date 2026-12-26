---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: f1901bddfbd1c992
  before-voting-opens: fcc789d1f63f41f1
  who-can-audit: 76b8781b07b41a88
  scope-of-audit: 68ba798a673ea428
  auditing-tools: 0352dd4f99fcc634
  checking-eligibility-and-weights: efa51b367be2ec9d
  reconciling-totals: 5e4421f2c4958aee
  checking-the-vote-count: 2046b08a0807fc4b
title: Apklausos rezultatų auditas
title_source: e2e498696f185576
title_generated: fe3ca0c4427cddb8
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Apklausos rezultatų auditas

<!-- seo-description: Kaip patikrinti balsavimo teisę turinčius balsuotojus, užrakintus balsų svorius, dalyvavimo suvestines ir rezultatus vardinėse, anoniminėse, svertinėse ir STV apklausose sistemoje „Loomio“. -->

Auditas padeda grupei, valdybai ar stebėtojui įsitikinti, kad balsavimas vyko sąžiningai ir kad paskelbti rezultatai sutampa. Sistemoje „Loomio“ auditas atsako į keturis praktinius klausimus:

- **Balsavimo teisė:** Ar balsuotojų sąraše buvo tinkami žmonės ir ar kas nors buvo pridėtas jau atidarius balsavimą?
- **Svoriai:** Ar kiekvienas balsuotojas turėjo tinkamą balso svorį ir ar svoriai buvo užrakinti prasidėjus balsavimui?
- **Suderinimas:** Ar išduotų, atiduotų ir neatiduotų balsų (tiek balsuotojų, tiek balso svorio) sumos sutampa?
- **Skaičiavimo patikra:** Ką gali patikrinti savarankiškai skaičiuoklėje arba STV skaičiavimo įrankyje ir ką „Loomio“ slepia, kad apsaugotų balsuotojų anonimiškumą?

Kiek išsamus gali būti auditas, priklauso nuo to, ar apklausa yra vardinė, ar [anoniminė](/en/user_manual/polls/anonymous_voting), ar įjungtas [svertinis balsavimas](/en/user_manual/polls/weighted_voting), ir ar tai yra [STV rinkimai](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Audito įrankiai

Daugumai auditų naudojamos dvi vietos sistemoje „Loomio“ – puslapis **Balsai** ir apklausos skaičiuoklės eksportai – kartu su dviem papildomais eksportais peržiūrai prieš balsavimą ir STV rinkimams:

- **Puslapis „Balsai“ (`View votes`):** Rodo išduotų, atiduotų ir neatiduotų balsų sumas (įskaitant balsų svorių sumas svertinėse apklausose), pateikia visus balsavimo teisę turinčius balsuotojus nurodant, kas juos pakvietė ir kada jie prisijungė, pažymi visus pridėtus jau atidarius balsavimą (**Pridėta po atidarymo**) ir leidžia ieškoti arba filtruoti pagal **Balsavo** ir **Nebalsavo**.
- **Skaičiuoklės eksportai (`XLSX` ir `CSV`):** Pasiekiami per **Eksportuoti rezultatus** puslapyje **Peržiūrėti balsus** arba apklausos meniu **...** uždarius balsavimą (arba kol rezultatai matomi vardinėse apklausose). Kiekviename faile yra trys skiltys arba lapai: **Apklausa** (nustatymai, atidarymo ir uždarymo laikai, kvorumas bei išduotų, atiduotų ir neatiduotų balsų sumos), **Parinktys** (apskaičiuoti rezultatai) ir **Balsai** (vardinėms apklausoms) arba **Balsuotojai** (uždarytoms anoniminėms apklausoms), kad galėtum patikrinti sumas tiesiogiai programoje „Excel“ arba „Google Sheets“.
- **Balsuotojų sąrašo eksportas prieš balsavimą (`XLSX` ir `CSV`):** Pasiekiamas apklausos administratoriams per **Eksportuoti balsuotojų sąrašą** apklausos meniu **...** anoniminėse arba svertinėse apklausose prieš atidarant rezultatus, kad stebėtojas arba antrasis administratorius galėtų peržiūrėti balsavimo teisę turinčius balsuotojus ir nustatytus balsų svorius prieš prasidedant balsavimui. Jame niekada nerodoma, ar kas nors balsavo, ir nerodomi jokie rezultatai.
- **BLT biuletenių eksportas (tik STV rinkimams):** Pasiekiamas per **Eksportuoti rezultatus** puslapyje **Peržiūrėti balsus** arba apklausos meniu **...** uždarius STV rinkimus. Pateikia sugrupuotus kandidatų reitingus be balsuotojų tapatybių, kad bet kas galėtų perskaičiuoti rinkimus nepriklausomame STV skaičiavimo įrankyje.

![Uždarytos svertinės apklausos kortelė, kurioje apklausos meniu paryškinti punktai Peržiūrėti balsus ir Eksportuoti rezultatus](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Kas gali atlikti auditą

Kiekvienas, kas gali peržiūrėti uždarytos apklausos rezultatus, gali atidaryti **Peržiūrėti balsus** ir atsisiųsti jos **XLSX** arba **CSV** eksportą (ir **BLT** eksportą STV rinkimams).

- **Dalyvavimo būsena (kas balsavo):** Anoniminėse apklausose informacija, ar kiekvienas asmuo balsavo (`vote_cast`), rodoma tik tada, kai sudalyvauja pakankamai skirtingų žmonių: bent apklausos kvorumas (matuojamas balsuotojais), kitu atveju – bent pusė balsavimo teisę turinčių balsuotojų, ir niekada ne mažiau kaip trys balsuotojai.
- **Individualūs balsų svoriai:** Vardinėse svertinėse apklausose kiekvienas, kas gali peržiūrėti balsus, mato kiekvieno balsuotojo svorį. Uždarytose anoniminėse svertinėse apklausose administratoriai ir nariai turi vienodą prieigą prie rezultatų ir audito duomenų: pasiekus dalyvavimo ribą, kiekvienas grupės narys, apklausos balsuotojas ir apklausos administratorius mato kiekvieno balsuotojo užrakintą svorį, kad bet kas galėtų veikti kaip stebėtojas ir patikrinti svertines sumas. Nepasiekus šios ribos, kiekvienas balsuotojas mato tik savo svorį. Lankytojai, kurie nėra nei grupės nariai, nei viešos apklausos balsuotojai, mato tik vardus.
- **El. pašto adresai:** Rodomi tik grupės administratoriams, kad būtų galima atskirti žmones tuo pačiu vardu.

<!-- translation-section: before-voting-opens -->

## Prieš pradedant balsavimą

Formaliems balsavimams, komitetams ar visuotiniams metiniams susirinkimams paruošk ir išsaugok balsuotojų sąrašą prieš prasidedant balsavimui:

1. Sukurk apklausą ir pasirink **Išsaugoti kaip juodraštį (atidaryti vėliau)** arba nustatyk būsimą atidarymo laiką 3 žingsnyje (**Atidarymas ir uždarymas**).
2. Atidaryk **Tvarkyti balsuotojus**, kad patikrintum balsavimo teisę turinčius balsuotojus, pakoreguotum individualius balsų svorius ir patvirtintum bendrą išduotą balsų svorį.
3. Atidaryk apklausos meniu **...**, pasirink **Eksportuoti balsuotojų sąrašą** ir atsisiųsk **XLSX** arba **CSV** failą, kad išsaugotum balsavimo teisę turinčių balsuotojų ir jų nustatytų svorių kopiją prieš prasidedant balsavimui.
4. Paprašyk stebėtojo arba antrojo administratoriaus peržiūrėti eksportuotą sąrašą ir patvirtinti bendrą išduotą balsų svorį.
5. Atidaryk balsavimą, kai sąrašas suderintas.

![Dialogo langas Eksportuoti balsuotojų sąrašą su XLSX ir CSV atsisiuntimo parinktimis peržiūrai prieš balsavimą](pre-vote-voter-roll.png)

Anoniminėse apklausose anonimiškumas, svertinis balsavimas, balsuotojų šalinimas ir esami balsų svoriai užrakinami visam laikui, kai tik atidaromas balsavimas. Administratoriai vis dar gali pridėti balsuotojų, kol balsavimas atidarytas, ir bet kada iki uždarymo eksportuoti dabartinį balsuotojų sąrašą; prieš uždarymą eksportuotame balsuotojų sąraše niekada nerodoma, ar kas nors jau balsavo, ir nerodomi jokie rezultatai.

<!-- translation-section: checking-eligibility-and-weights -->

## Balsavimo teisės ir balsų svorių tikrinimas

Balsuotojų sąrašas tikrinamas taip pat visose apklausose – tiek vardinėse, tiek anoniminėse, tiek svertinėse, tiek nesvertinėse.

Atidaryk **Peržiūrėti balsus** arba atsisiųsk uždarytos apklausos **XLSX** (arba **CSV**) eksportą ir peržiūrėk lapą **Balsai** (vardinėse apklausose) arba lapą **Balsuotojai** (anoniminėse apklausose):

- Įsitikink, kad kiekviena eilutė atitinka balsavimo teisę turintį balsuotoją, ir patikrink, kas jį pakvietė bei kada jis buvo pridėtas.
- Peržiūrėk visus, pažymėtus žyma **Pridėta po atidarymo** (`added_after_open = TRUE` eksporte), kad įsitikintum, jog vėlesni pridėjimai buvo numatyti.
- Svertinėse apklausose patikrink kiekvieno balsuotojo `vote_weight`. Jei prieš atidarant balsavimą eksportavai balsuotojų sąrašą, palygink jį su uždarytos apklausos eksportu ir įsitikink, kad esamų balsuotojų svoriai nepasikeitė.

![Uždarytos anoniminės svertinės apklausos puslapis Balsai, kuriame rodomos išduotų, atiduotų ir neatiduotų balsų sumos, mygtukas Eksportuoti rezultatus, užrakinti balsų svoriai ir žyma Pridėta po atidarymo](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Išduotų, atiduotų ir neatiduotų balsų sumų suderinimas

Dalyvavimo duomenų suderinimas vyksta taip pat visų tipų apklausose. **XLSX** arba **CSV** eksporte palygink lapą **Balsai** (arba **Balsuotojai**) su suvestinės eilutėmis lape **Apklausa**:

- **Balsuotojų skaičius (visos apklausos):** Suskaičiuok eilutes tų, kurie balsavo – eilutes su `cast_at` laiko žyma vardinėse apklausose arba `vote_cast = TRUE` uždarytose anoniminėse apklausose, kai pasiekiama dalyvavimo riba – ir eilutes tų, kurie nebalsavo. Įsitikink, kad jie atitinka `vote_count_cast` ir `vote_count_uncast`, o `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Balsų svoriai (svertinės apklausos):** Susumuok `vote_weight` atiduotų ir neatiduotų balsų eilutėse, įsitikink, kad sumos atitinka `vote_weight_cast` ir `vote_weight_uncast`, ir patikrink, ar `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Pavyzdžiui, jei trys balsuotojai, kurių svoriai `2`, `1` ir `1`, balsuoja, o vienas balsuotojas, kurio svoris `2`, nebalsuoja, balsuotojų lape atiduotų balsų svorio suma yra `4`, o neatiduotų – `2` (iš viso `6` turintys balsavimo teisę), ir tai atitinka `vote_weight_cast = 4`, `vote_weight_uncast = 2` bei `vote_weight_eligible = 6` lape **Apklausa**.

<!-- translation-section: checking-the-vote-count -->

## Balsų skaičiavimo patikra

Tai, kaip tikrini parinkčių sumas lape **Parinktys**, priklauso nuo to, ar apklausa yra vardinė, anoniminė, ar STV rinkimai.

### Vardinės apklausos (nesvertinės ir svertinės)

Vardinėse apklausose lape **Balsai** prie kiekvieno balsuotojo tapatybės įrašomi jo pasirinkimai, laiko žymos ir balso svoris. Visą apklausą gali perskaičiuoti tiesiogiai skaičiuoklėje: perskaičiuok kiekvienos parinkties sumą iš atskirų parinkčių stulpelių lape **Balsai** (svertinėse apklausose kiekvieną pasirinkimą padaugindamas iš `vote_weight`) ir palygink savo sumas su lapu **Parinktys**.

### Anoniminės apklausos (nesvertinės ir svertinės)

Anoniminių apklausų eksportuose nėra individualių biuletenių. Anoniminėse nesvertinėse apklausose biuleteniai saugomi be balsuotojų tapatybių, laiko žymų ar pateikimo tvarkos. Anoniminėse svertinėse apklausose „Loomio“ apskritai nesaugo individualių svertinių biuletenių ar balsuotojų skaičiaus kiekvienai parinkčiai – biuletenio saugojimas kartu su išskirtiniu svoriu (pavyzdžiui, `12.375`) arba balsuotojų skaičiaus susiejimas su svertinėmis sumomis galėtų atskleisti, kaip balsavo konkretūs balsuotojai. Vietoj to kiekvienas balsas pateikimo metu tiesiogiai pridedamas prie pasirinktų parinkčių svertinių sumų.

Užuot perskaičiavus individualius biuletenius, suderink lapą **Parinktys** su apklausos **atiduotų balsų suma** – `vote_count_cast` nesvertinėse apklausose arba `vote_weight_cast` svertinėse apklausose (lyginant su svertiniu `score` stulpeliu):

- **Pasiūlymas ir vieno pasirinkimo kelių parinkčių apklausa:** Parinkčių sumų ir **Nė viena iš nurodytų** (`vote_weight_none_of_the_above` svertinėse apklausose, jei įjungta) suma lygi atiduotų balsų sumai.
- **Kelių pasirinkimų apklausa:** Kiekvienos parinkties suma yra ne didesnė už atiduotų balsų sumą, o visų parinkčių suma patenka tarp `choice_count_min × cast total` ir `choice_count_max × cast total`.
- **Taškų skirstymas:** Visų parinkčių suma yra ne didesnė už `points_per_voter × cast total`.
- **Vertinimo apklausa:** Kiekvienos parinkties bendras balas patenka tarp `score_min × cast total` ir `score_max × cast total` (o svertinėse apklausose jos svertinis `average` patenka tarp `score_min` ir `score_max`).
- **Reitingavimas:** Kai kiekvienas balsuotojas reitinguoja tą patį parinkčių skaičių `n`, visų parinkčių suma lygi `cast total × n × (n + 1) ÷ 2`.

Tęsiant ankstesnį svertinės apklausos pavyzdį, jei `vote_weight_cast` pasiūlyme yra `4`, svertiniai balsai už parinktis Pritariu, Nepritariu ir Susilaikau lape **Parinktys** sudarys `4`.

### STV rinkimų apklausos

[STV rinkimų](/en/user_manual/polls/stv) apklausos visada yra nesvertinės ir gali būti nepriklausomai perskaičiuotos iš eksportuotų biuletenių:

1. Pasirink **Eksportuoti rezultatus** puslapyje **Peržiūrėti balsus** arba apklausos meniu **...** ir atsisiųsk **BLT** eksportą. BLT faile pateikiami pagal vienodą tvarką sugrupuoti kandidatų reitingai su biuletenių skaičiais, be balsuotojų tapatybių, biuletenių ID ar pateikimo tvarkos.
2. Įsitikink, kad biuletenių skaičių suma BLT faile lygi `vote_count_cast` lape **Apklausa**.
3. Įkelk BLT failą į nepriklausomą STV skaičiavimo įrankį, sukonfigūruotą su tuo pačiu vietų skaičiumi, skaičiavimo metodu (Scottish STV arba Meek STV) ir kvota (Droop arba Hare), kad patikrintum išrinktus kandidatus ir balsų perkėlimus kiekviename ture.

<!-- translation-section: scope-of-audit -->

## Ką „Loomio“ auditas įrodo ir ko neįrodo

„Loomio“ auditas leidžia administratoriams ir nariams savarankiškai patikrinti:

- kas turėjo teisę balsuoti, kas juos pakvietė ir ar kas nors buvo pridėtas po atidarymo;
- tikslius balsų svorius, užrakintus kiekvienam balsuotojui;
- ar išduotų, atiduotų ir neatiduotų balsuotojų skaičiai bei balsų svoriai sutampa;
- ar parinkčių sumos ir kvorumo skaičiavimai sutampa su dalyvavimu; ir
- STV rinkimuose – ar nepriklausomas eksportuotų BLT reitingavimų perskaičiavimas duoda tuos pačius laimėtojus.

Anoniminėse apklausose „Loomio“ užtikrina programos lygmens atskyrimą tarp balsuotojų tapatybių ir pateiktų pasirinkimų. Jis neteikia kriptografinių įrodymų (pvz., nuo pradžios iki galo patikrinamų kvitų), kurie apsaugotų nuo serverio operatoriaus, turinčio tiesioginę prieigą prie duomenų bazės, atsarginių kopijų ar veikiančio kodo. Organizacijoms, kurioms teisės aktai numato kriptografinio tikrinimo reikalavimus, reikia specialiai tokiam modeliui sukurtos balsavimo sistemos.
