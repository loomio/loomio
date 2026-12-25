---
sections:
  introduction: f7b465eb1aff068d
  before-voting-opens: f9fb3c55d864a096
  what-every-audit-checks: 97ddc69b683aa6e9
  who-can-audit: 91452556c2dd9923
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
generated:
  introduction: e62b94c886914c38
  before-voting-opens: 831b520779746213
  what-every-audit-checks: 1f9c53fae65eb2db
  who-can-audit: 9fe3356c223b0fcf
  named-polls: e3ffa851ae889185
  anonymous-unweighted-polls: f44aa03d3c2d4476
  anonymous-weighted-polls: 13a0205c08394f95
  stv-elections: 0a109760b216beec
  scope-of-audit: 68ba798a673ea428
title: Apklausos rezultatų auditas
title_source: e2e498696f185576
title_generated: fe3ca0c4427cddb8
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
---

<!-- translation-section: introduction -->

# Apklausos rezultatų auditas

<!-- seo-description: Kaip patikrinti balsavimo teisę turinčius balsuotojus, užrakintus balsų svorius, dalyvavimo suvestines ir rezultatus vardinėse, anoniminėse, svertinėse ir STV apklausose sistemoje „Loomio“. -->

Uždarius apklausą, gali patikrinti, kas turėjo teisę balsuoti, įsitikinti, kad išduotų, atiduotų ir neatiduotų balsų sumos sutampa, ir patikrinti paskelbtus rezultatus puslapyje **Balsai** bei „Loomio“ skaičiuoklės eksportuose.

Kaip vyksta auditas, priklauso nuo to, ar apklausa yra vardinė, ar [anoniminė](/en/user_manual/polls/anonymous_voting), ar įjungtas [svertinis balsavimas](/en/user_manual/polls/weighted_voting), ir ar tai yra [STV rinkimai](/en/user_manual/polls/stv).

<!-- translation-section: before-voting-opens -->

## Prieš pradedant balsavimą

Formaliems balsavimams, komitetams ar visuotiniams metiniams susirinkimams paruošk balsuotojų sąrašą prieš prasidedant balsavimui:

1. Sukurk apklausą ir pasirink **Išsaugoti kaip juodraštį (atidaryti vėliau)** arba nustatyk būsimą atidarymo laiką 3 žingsnyje (**Atidarymas ir uždarymas**).
2. Atidaryk **Tvarkyti balsuotojus**, kad patikrintum balsavimo teisę turinčius balsuotojus ir pakoreguotum individualius balsų svorius.
3. Pasirink **Eksportuoti balsuotojų sąrašą (XLSX)** arba **Eksportuoti balsuotojų sąrašą (CSV)**, kad išsaugotum balsavimo teisę turinčių balsuotojų ir jų nustatytų svorių kopiją prieš prasidedant balsavimui.
4. Paprašyk stebėtojo arba antrojo administratoriaus peržiūrėti eksportuotą sąrašą ir patvirtinti bendrą išduotą balsų svorį.
5. Atidaryk balsavimą, kai sąrašas suderintas.

Anoniminėse apklausose anonimiškumas, svertinis balsavimas, balsuotojų šalinimas ir esami balsų svoriai užrakinami visam laikui, kai tik atidaromas balsavimas. Administratoriai vis dar gali pridėti balsuotojų, kol balsavimas atidarytas, ir bet kada iki uždarymo eksportuoti dabartinį balsuotojų sąrašą; prieš uždarymą eksportuotame balsuotojų sąraše niekada nerodoma, ar kas nors jau balsavo, ir nerodomi jokie rezultatai.

<!-- translation-section: what-every-audit-checks -->

## Ką tikrina kiekvienas auditas

Atidaryk uždarytą apklausą ir pasirink **Peržiūrėti balsus** arba atsisiųsk apklausos **XLSX** ar **CSV** eksportą iš **Peržiūrėti balsus** arba apklausos meniu. Kiekvienas auditas tikrina tris dalykus:

- **Teisė balsuoti ir kilmė:** Peržiūrėk sąrašą **Balsuotojai**, kad įsitikintum, jog visi jame esantys asmenys turėjo teisę balsuoti. Grupės nariai ir apklausos balsuotojai mato, kada kiekvienas asmuo prisijungė prie grupės, kas jį pakvietė ir kada jis buvo pakviestas; balsuotojai, pridėti atidarius balsavimą, pažymėti **Pridėta po atidarymo** (`added_after_open` eksportuose). Grupės administratoriai taip pat mato el. pašto adresus, kad galėtų atskirti žmones tuo pačiu vardu.
- **Išduotų, atiduotų ir neatiduotų balsų sumos:** Įsitikink, kad pagal balsuotojų skaičių galioja `cast + not voted = issued`, o (kai įjungtas svertinis balsavimas) `cast weight + uncast weight = eligible weight`.
- **Kvorumo ir balsų dalies taisyklės:** Eksporto lape **Apklausa** patikrink apklausos atidarymo ir uždarymo laikus, kvorumo ribą ir ar kvorumas buvo pasiektas.

<!-- translation-section: who-can-audit -->

## Kas gali atlikti auditą

Kiekvienas, kas gali peržiūrėti uždarytos apklausos rezultatus, gali atidaryti **Peržiūrėti balsus** ir atsisiųsti jos **XLSX** arba **CSV** eksportą (ir **BLT** eksportą STV rinkimams).

- **Dalyvavimo būsena (kas balsavo):** Anoniminėse apklausose informacija, ar kiekvienas asmuo balsavo (`vote_cast`), rodoma tik tada, kai sudalyvauja pakankamai skirtingų žmonių: bent apklausos kvorumas (matuojamas balsuotojais), kitu atveju – bent pusė balsavimo teisę turinčių balsuotojų, ir niekada ne mažiau kaip trys balsuotojai.
- **Individualūs balsų svoriai:** Vardinėse svertinėse apklausose kiekvienas, kas gali peržiūrėti balsus, mato kiekvieno balsuotojo svorį. Uždarytose anoniminėse svertinėse apklausose administratoriai ir nariai turi vienodą prieigą prie rezultatų ir audito duomenų: pasiekus dalyvavimo ribą, kiekvienas grupės narys, apklausos balsuotojas ir apklausos administratorius mato kiekvieno balsuotojo užrakintą svorį, kad bet kas galėtų veikti kaip stebėtojas ir patikrinti svertines sumas. Nepasiekus šios ribos, kiekvienas balsuotojas mato tik savo svorį. Lankytojai, kurie nėra nei grupės nariai, nei viešos apklausos balsuotojai, mato tik vardus.
- **El. pašto adresai:** Rodomi tik grupės administratoriams.

<!-- translation-section: named-polls -->

## Vardinės apklausos auditas

Vardinėse apklausose greta kiekvieno balsuotojo pasirinkimų, laiko žymų ir balso svorio įrašoma jo tapatybė.

1. Uždarius apklausą, atsisiųsk **XLSX** (arba **CSV**) eksportą.
2. Lape **Balsai** patvirtink, kad kiekviena eilutė atitinka balsavimo teisę turintį balsuotoją, ir patikrink jo `vote_weight` (svertinėse apklausose).
3. Suskaičiuok eilutes su `cast_at` laiko žyma ir patvirtink, kad suma atitinka `vote_count_cast` lape **Apklausa**. Svertinėse apklausose sudėk `vote_weight` atiduotų ir neatiduotų balsų eilutėse ir patvirtink, kad sumos atitinka `vote_weight_cast` ir `vote_weight_uncast`.
4. Perskaičiuok kiekvienos parinkties sumą tiesiogiai iš atskirų parinkčių stulpelių lape **Balsai** (svertinėse apklausose kiekvieną pasirinkimą padauginant iš `vote_weight`) ir palygink su lapu **Parinktys**.

<!-- translation-section: anonymous-unweighted-polls -->

## Anoniminės nesvertinės apklausos auditas

Anoniminėse nesvertinėse apklausose saugomi atskirti biuleteniai be balsuotojų tapatybių, laiko žymų ar pateikimo tvarkos. Eksportuose pateikiamas dalyvavimo sąrašas ir apibendrintos parinkčių sumos be individualių biuletenių.

1. Uždarius apklausą, atsisiųsk **XLSX** (arba **CSV**) eksportą.
2. Lape **Balsuotojai** patvirtink balsavimo teisę turinčių rinkėjų sąrašą ir patikrink visus balsuotojus, pažymėtus `added_after_open`.
3. Kai pasiekiama dalyvavimo riba, suskaičiuok `vote_cast = TRUE` ir `vote_cast = FALSE` eilutes ir patikrink, ar jos atitinka `vote_count_cast`, `vote_count_uncast` ir `vote_count_eligible` lape **Apklausa**.
4. Lape **Parinktys** sutikrink parinkčių sumas su `vote_count_cast`:
   - **Pasiūlymas** ir **vieno pasirinkimo kelių parinkčių apklausa:** Parinkčių balsų skaičiaus ir **Nė viena iš nurodytų** (jei įjungta) suma lygi `vote_count_cast`.
   - **Kelių pasirinkimų apklausa:** Kiekvienos parinkties skaičius yra ne didesnis už `vote_count_cast`, o bendras pasirinkimų skaičius patenka tarp minimalios ir maksimalios apklausos pasirinkimų ribų, padaugintų iš `vote_count_cast`.
   - **Taškų skirstymas:** Bendra taškų suma visose parinktyse yra ne didesnė už `points_per_voter × vote_count_cast`.
   - **Įvertinimo apklausa:** Kiekvienos parinkties bendras balas yra tarp `score_min × vote_count_cast` ir `score_max × vote_count_cast`.
   - **Reitingavimas:** Kai kiekvienas balsuotojas sureitinguoja tą patį parinkčių skaičių `n`, bendra taškų suma visose parinktyse lygi `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Anoniminės svertinės apklausos auditas

Anoniminėse svertinėse apklausose „Loomio“ niekada nesaugo individualių svertinių biuletenių ar balsuotojų skaičiaus pagal parinktis. Saugant biuletenį kartu su išskirtiniu svoriu (pvz., `12.375`) arba susiejant parinkties balsuotojų skaičių su svertinėmis sumomis, būtų galima atskleisti, kaip balsavo konkretūs balsuotojai. Vietoj to kiekvienas balsas pateikimo metu tiesiogiai pridedamas prie pasirinktų parinkčių svertinių sumų.

1. Palygink prieš atidarymą sudarytą balsuotojų sąrašą (jei jis buvo eksportuotas prieš prasidedant balsavimui) su lapu **Balsuotojai** uždarytos apklausos **XLSX** arba **CSV** eksporte, kad patvirtintum, jog esami svoriai nepasikeitė, ir nustatytum vėliau pridėtus balsuotojus (`added_after_open = TRUE`).
2. Lape **Balsuotojai** patikrink tiek balsuotojų skaičiaus, tiek svorių sumas:
   - Palygink `vote_cast = TRUE` ir `vote_cast = FALSE` eilučių skaičių su `vote_count_cast` ir `vote_count_uncast` lape **Apklausa**.
   - Sudėk `vote_weight`, kur `vote_cast = TRUE`, ir patvirtink, kad suma lygi `vote_weight_cast`.
   - Sudėk `vote_weight`, kur `vote_cast = FALSE`, ir patvirtink, kad suma lygi `vote_weight_uncast`.
   - Patvirtink, kad `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Lape **Parinktys** sutikrink svertinį stulpelį `score` su `vote_weight_cast`:
   - **Pasiūlymas** ir **vieno pasirinkimo kelių parinkčių apklausa:** Svertinių parinkčių balų ir `vote_weight_none_of_the_above` (jei įjungta) suma lygi `vote_weight_cast`.
   - **Kelių pasirinkimų apklausa:** Kiekvienos parinkties svertinis balas yra ne didesnis už `vote_weight_cast`, o svertinių parinkčių balų suma patenka į intervalą `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Taškų skirstymas:** Svertinių parinkčių balų suma yra ne didesnė už `points_per_voter × vote_weight_cast`.
   - **Įvertinimo apklausa:** Kiekvienos parinkties svertinis `average` yra tarp `score_min` ir `score_max`, o jos svertinis `score` yra tarp `score_min × vote_weight_cast` ir `score_max × vote_weight_cast`.
   - **Reitingavimas:** Kai kiekvienas balsuotojas sureitinguoja tą patį parinkčių skaičių `n`, svertinių parinkčių balų suma lygi `vote_weight_cast × n × (n + 1) ÷ 2`.

Pavyzdžiui, jei trys balsuotojai, kurių svoriai yra `2`, `1` ir `1`, balsuoja dėl Pasiūlymo (o vienas balsuotojas, kurio svoris yra `2`, nebalsuoja), lape **Balsuotojai** gaunama `4` atiduoto svorio ir `2` neatiduoto svorio (`6` balsavimo teisę turinčio svorio), o lape **Parinktys** svertinių balsų suma už Pritariu, Nepritariu ir Susilaikau lygi `4`.

<!-- translation-section: stv-elections -->

## STV rinkimų apklausos auditas

[STV rinkimų](/en/user_manual/polls/stv) apklausos visada yra nesvertinės ir jų auditą galima atlikti dviem žingsniais: patikrinti rinkėjų sąrašą, o tada savarankiškai perskaičiuoti biuletenius.

1. Atsisiųsk **XLSX** (arba **CSV**) eksportą ir patikrink lapą **Balsuotojai** (arba lapą **Balsai** vardinėse rinkimų apklausose), kad patvirtintum teisę balsuoti ir patikrintum `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Atsisiųsk **BLT** eksportą iš **Peržiūrėti balsus** arba apklausos meniu. BLT faile pateikiami kandidatų reitingavimai, sugrupuoti pagal vienodą tvarką su biuletenių skaičiais, be balsuotojų tapatybių, biuletenių ID ar pateikimo tvarkos.
3. Patvirtink, kad biuletenių skaičių suma BLT faile lygi `vote_count_cast` lape **Apklausa**.
4. Įkelk BLT failą į nepriklausomą STV skaičiavimo įrankį, sukonfigūruotą su tuo pačiu vietų skaičiumi, skaičiavimo metodu (Škotijos STV arba Meek STV) ir kvota (Droop arba Hare), kad patikrintum išrinktus kandidatus ir balsų perkėlimus kiekviename ture.

<!-- translation-section: scope-of-audit -->

## Ką „Loomio“ auditas įrodo ir ko neįrodo

„Loomio“ auditas leidžia administratoriams ir nariams savarankiškai patikrinti:

- kas turėjo teisę balsuoti, kas juos pakvietė ir ar kas nors buvo pridėtas po atidarymo;
- tikslius balsų svorius, užrakintus kiekvienam balsuotojui;
- ar išduotų, atiduotų ir neatiduotų balsuotojų skaičiai bei balsų svoriai sutampa;
- ar parinkčių sumos ir kvorumo skaičiavimai sutampa su dalyvavimu; ir
- STV rinkimuose – ar nepriklausomas eksportuotų BLT reitingavimų perskaičiavimas duoda tuos pačius laimėtojus.

Anoniminėse apklausose „Loomio“ užtikrina programos lygmens atskyrimą tarp balsuotojų tapatybių ir pateiktų pasirinkimų. Jis neteikia kriptografinių įrodymų (pvz., nuo pradžios iki galo patikrinamų kvitų), kurie apsaugotų nuo serverio operatoriaus, turinčio tiesioginę prieigą prie duomenų bazės, atsarginių kopijų ar veikiančio kodo. Organizacijoms, kurioms teisės aktai numato kriptografinio tikrinimo reikalavimus, reikia specialiai tokiam modeliui sukurtos balsavimo sistemos.
