---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 15231f4c665c0b2c
  set-members-vote-weights: 1af72470e11a6204
  use-weighted-voting-in-a-poll: 60a030206ba83d09
  results: 96421ab718d6577a
title: Svertinis balsavimas
title_source: 0b971991dfcacbab
title_generated: b0bab86206ea101e
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Svertinis balsavimas

Svertinis balsavimas leidžia vieniems balsams turėti didesnę vertę nei kitiems, kiekvienam balsuotojui priskiriant balso svorį. Pavyzdžiui:

- Būsto bendrija kiekvienam nekilnojamojo turto objektui skiria po vieną balsą. Narys, atstovaujantis trims objektams, turi `3` balso svorį.
- Darbuotojų kooperatyvas suteikia balsavimo teisę po tam tikro narystės laikotarpio. Naujesni nariai gauna `0` balso svorį, todėl gali dalyvauti diskusijoje ir išbandyti balsavimą nedarydami įtakos rezultatams.
- Įmonė suteikia akcininkams balsus pagal jų nuosavybės dalį. Asmuo, kuriam priklauso 12,5 % akcijų, turi `12.5` balso svorį.

<!-- translation-section: set-members-vote-weights -->

## Nustatyk narių balsų svorius

Grupės administratorius gali atidaryti grupės kortelę **Nariai**, pasirinkti **Veiksmai** ir tada **Redaguoti balsų svorius**. Įvesk svorius (`0` arba didesnius, iki trijų skaitmenų po kablelio) šalia kiekvieno nario ir pasirink **Išsaugoti balsų svorius**. Gali ieškoti pagal vardą arba el. pašto adresą, kad rastum konkretų asmenį, arba pasirinkti **Nustatyti visus balsų svorius**, kad nustatytum numatytąjį balso svorį visiems grupės nariams.

![Grupės narių balsų svoriai](member-weights.png)

Nario balso svoris nukopijuojamas į kiekvieną apklausą, kai jis į ją įtraukiamas. Vėlesnis jo pakeitimas neturi įtakos esamoms apklausoms.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Naudok svertinį balsavimą apklausoje

Apklausos formoje pasirink **Naudoti svertinį balsavimą**. Vardinėse apklausose svertinį balsavimą gali įjungti arba išjungti ir prasidėjus balsavimui (anoniminėse apklausose jis užrakinamas prasidėjus balsavimui). Jį išjungus, visų balsų svoris apklausoje atstatomas į `1`, o visi individualūs tos apklausos svoriai prarandami.

Jei tavo grupė naudoja svertinį balsavimą įprastam procesui, įjunk **Naudoti svertinį balsavimą** [apklausos šablone](/en/user_manual/polls/poll_templates). Pagal tą šabloną pradėtose apklausose svertinis balsavimas bus naudojamas pagal numatytuosius nustatymus.

![Nustatymas „Naudoti svertinį balsavimą“ apklausoje](poll-setting.png)

Svertinis balsavimas veikia su šiais apklausų tipais: [Pasiūlymas](/en/user_manual/polls/proposals), [Keli pasirinkimai](/en/user_manual/polls/choose), [Taškų skirstymas](/en/user_manual/polls/allocate), [Vertinimo apklausa](/en/user_manual/polls/score) ir [Reitingavimas](/en/user_manual/polls/rank).

Svertinį balsavimą gali derinti su [anoniminiu balsavimu](/en/user_manual/polls/anonymous_voting) tuose pačiuose apklausų tipuose. Kai įjungti abu nustatymai, nustatyk apklausą taip:

1. 1 žingsnyje (**Detalės**) įjunk ir **Balsai yra anoniminiai**, ir **Naudoti svertinį balsavimą**.
2. 2 žingsnyje (**Balsuotojai**) pasirink, kas balsuos.
3. 3 žingsnyje (**Atidarymas ir uždarymas**) pasirink **Išsaugoti kaip juodraštį (atidaryti vėliau)**, jei reikia pakoreguoti individualius balsų svorius, kurie skiriasi nuo numatytųjų tavo grupės nustatymų.
4. Juodraštinėje apklausoje atidaryk **Tvarkyti balsuotojus**, kad pakoreguotum individualius svorius, pašalintum balsuotojus arba eksportuotum balsuotojų sąrašą peržiūrai prieš pradedant balsavimą, tada pasirink **Atidaryti balsavimą**.

Prasidėjus balsavimui, balsų svoriai užrakinami visam laikui ir kiekvienas balsas pridedamas tiesiai prie svertinių sumų, o ne saugomas kaip atskiras balsas. Rezultatuose rodomos tik svertinės sumos, be balsuotojų skaičiaus prie kiekvienos parinkties.

Vis dar gali pridėti balsuotojų skiltyje **Tvarkyti balsuotojus**, kol anoniminė svertinė apklausa yra atidaryta. Kiekvienas po atidarymo pridėtas balsuotojas gauna savo dabartinį grupės balso svorį (arba `1`, jei nėra grupės narys), ir vėliau to svorio apklausoje pakeisti nebegalima. Jei kas nors prisijungia prie grupės prasidėjus balsavimui ir reikia individualaus svorio, nustatyk jo svorį grupės puslapyje **Nariai** prieš pridedant prie apklausos ir palik nepažymėtą parinktį **Suteikti balsus ir vėliau prie šios grupės prisijungusiems žmonėms**, kad nebūtų automatiškai pridėtas su `1` svoriu.

Pasirink **Tvarkyti balsuotojus**, tada pasirink svorį šalia kieno nors vardo, kad pakeistum vieno balsuotojo svorį, arba pasirink **Nustatyti visus balsų svorius**, kad pakeistum visų svorius. Gali nukopijuoti kiekvieno nario svorį iš grupės arba visiems suteikti tą pačią reikšmę. Balsuotojai, kurie nėra grupės nariai, gauna `1` svorį. Anoniminėse svertinėse apklausose balsų svorius galima keisti tik prieš pradedant balsavimą.

![Apklausos balsuotojai su individualiais balsų svoriais](poll-voter-weights.png)

<!-- translation-section: results -->

## Rezultatai

Vardinėse apklausose rezultatuose greta rodomos paprastos ir svertinės sumos:

- Pasiūlymo ir kelių pasirinkimų apklausose rodomi **Balsai** ir **Svertiniai balsai**.
- Taškų skirstymo, vertinimo ir reitingavimo apklausose rodomi **Taškai** ir **Svertiniai taškai**.

Anoniminėse svertinėse apklausose rezultatuose rodomos tik svertinės sumos ir procentai, kad balsuotojų skaičiaus prie kiekvienos parinkties nebūtų galima suderinti su svertinėmis sumomis ir taip atpažinti atskirų balsuotojų. Taškų skirstymo ir reitingavimo apklausose taip pat nerodomi atskirų parinkčių vidurkiai; vertinimo apklausose išlaikomi svertiniai vidurkiai.

Diagramoje rodomas svertinis rezultatas. Pasirink stulpelio antraštę, kad diagramoje būtų rodomas tas stulpelis. Vardinėse apklausose kiekvienas, kuris gali matyti balsus, gali matyti ir kiekvieno balsuotojo svorį. Uždarytose anoniminėse svertinėse apklausose, kai sudalyvauja pakankamai skirtingų balsuotojų, kiekvienas grupės narys, apklausos balsuotojas ir apklausos administratorius mato kiekvieno balsuotojo užrakintą svorį, kad bet kas galėtų patikrinti sumas; nesiekus šios ribos, kiekvienas balsuotojas mato tik savo svorį. Kaip patikrinti suteiktus, atiduotus ir neatiduotus balsų svorius, žiūrėk skiltyje [Apklausos rezultatų auditas](/en/user_manual/polls/auditing_results).

Pasiūlymo ir kelių pasirinkimų apklausose **Nebalsavo** rodo likusį balsuotojų skaičių skiltyje **Balsai** ir likusį svorį skiltyje **Svertiniai balsai**. Šie stulpeliai ir **% galimo balso svorio** įtraukia nebalsavusius žmones į diagramą. **% atiduoto balso svorio** palieka eilutę **Nebalsavo** tuščią ir neįtraukia jos į diagramą.

Balsų svoriai taip pat taikomi [kvorumui](/en/user_manual/polls/quorum) ir [balsų dalies reikalavimams](/en/user_manual/polls/vote_share_requirements).

Žemiau pateiktame pavyzdyje Mateo balsuoja **Pritariu** su `2` svoriu. Trys žmonės balsuoja **Nepritariu** su `1`, `0` ir `0` svoriais. Du žmonės, kurių svoriai `2` ir `1`, nebalsavo.

„Pritariu“ gavo vieną iš keturių atiduotų balsų, bet du trečdalius atiduoto balso svorio. Dalyvavo pusė galimo balso svorio, todėl 60 procentų kvorumas nebuvo pasiektas.

![Pasiūlymo rezultatas su balsais ir svertiniais balsais](weighted-proposal-result.png)
