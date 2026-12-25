---
sections:
  introduction: ffcecd2f4297c47d
  how-anonymous-voting-protects-voters: 9573be85521a9f50
  while-voting-is-open: 773cce0aefa7c05f
  votes-cannot-be-changed: 3a99e6c3f48e10ee
  why-anonymous-votes-do-not-have-reasons: 4027d6c1fbf4d29c
  results-and-exports: 54ec14dcdb1ca9a3
  participation-verification: e7bfa5263dde4a0b
  reminders: f711a180ae7c948f
  what-coordinators-and-administrators-can-see: d873cd48677fc324
  limits-of-anonymous-voting: 63bad9a15d9c04f2
  questions: 60cc6f1a0163ec5d
  can-a-coordinator-see-how-i-voted: bfa1baf48f41cdd1
  can-i-see-my-vote-after-submitting-it: 435010e0c2ecf488
  can-i-change-or-withdraw-my-vote: 676d5401bf4d73cc
  will-i-receive-an-email-confirming-my-vote: 9660f10e8ffb9f9c
  does-a-public-poll-reveal-more-information: '087defb00bb8b99f'
  is-anonymous-voting-suitable-for-every-election: 9fae56c0661f0ec9
generated:
  introduction: 4273570553ae26be
  how-anonymous-voting-protects-voters: 2183ad5bd45691aa
  while-voting-is-open: acd5c89a62f35fe8
  votes-cannot-be-changed: ef13382e9084667e
  why-anonymous-votes-do-not-have-reasons: '0964036291bf4edd'
  results-and-exports: d79c148edc22392f
  participation-verification: 5af578ab39ee0c1f
  reminders: e5344614e9b52224
  what-coordinators-and-administrators-can-see: 53c9d4baf88e32f0
  limits-of-anonymous-voting: eacce02a548cdbf0
  questions: '0596ae8895979a0d'
  can-a-coordinator-see-how-i-voted: 7209232e9ba170d8
  can-i-see-my-vote-after-submitting-it: b2fd6565f30f788b
  can-i-change-or-withdraw-my-vote: 772ccdd25820108d
  will-i-receive-an-email-confirming-my-vote: 0ba98198e671e639
  does-a-public-poll-reveal-more-information: be4bc015df69dc3b
  is-anonymous-voting-suitable-for-every-election: a1b416637e90b027
title: Anoniminis balsavimas
title_source: 1bc4567506ad4d51
title_generated: 98df6e37cb94228b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anoniminis balsavimas

Anoniminis balsavimas (taip pat vadinamas slaptu balsavimu) atskiria įrašą apie tai, kas balsavo, nuo pačių balsų. Uždarius apklausą, kiekvienas, galintis matyti rezultatus, gali matyti, kas dalyvavo, tačiau niekas, naudojantis „Loomio“, negali susieti balso su jį atidavusiu asmeniu.

Šiame puslapyje paaiškinama, kaip veikia anoniminis balsavimas, kokia informacija saugoma ir kokios yra šios apsaugos ribos.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Kaip anoniminis balsavimas apsaugo balsuotojus

Anoniminėje apklausoje saugomi du atskiri įrašų rinkiniai:

| Dalyvavimo įrašai | Pateikti balsai |
| --- | --- |
| Kas turi teisę balsuoti | Pasirinktos parinktys arba balai |
| Kas buvo pakviestas ir kieno | Kuri apklausa susijusi su balsu |
| Ar kiekvienas teisę turintis asmuo balsavo | Jokių vardų ar naudotojo paskyrų |
| Jokių pasirinktų parinkčių ar balų | Jokios sąsajos su dalyvavimo įrašu |

Šių įrašų nejungia joks bendras ID. Pateiktuose balsuose taip pat nėra pateikimo laiko, kvietimo informacijos, balso priežasčių, priedų ar kitų metaduomenų, pagal kuriuos būtų galima atpažinti balsuotoją.

Šis atskyrimas įvyksta išsaugant balsą – jis nesiremia vien tik vardų paslėpimu sąsajoje.

![Nustatymas „Anoniminis balsavimas“ kuriant apklausą](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Kol vyksta balsavimas

Rezultatai lieka paslėpti nuo visų, kol apklausa neuždaroma, įskaitant gijos administratorius, grupės administratorius ir egzemplioriaus administratorius.

Kai kas nors balsuoja:

- balsas išsaugomas be vardo ar dalyvavimo įrašo;
- dalyvavimo įraše pažymima, kad asmuo balsavo;
- nesukuriamas joks balsavimo įvykis, pranešimas, el. laiškas, komentaras ar veiklos įrašas;
- pateikus balsą, pasirinkimų kopija negrąžinama; ir
- ekrane tik patvirtinama, kad balsas užfiksuotas.

![Atvira anoniminė apklausa, patvirtinanti, kad tavo balsas užfiksuotas, o rezultatai paslėpti iki uždarymo](anonymous_vote_recorded.png)

Dalyvavimo įraše nesaugomas tikslus laikas, kada asmuo balsavo, o pateikti balsai nėra rikiuojami pagal pateikimo laiką.

<!-- translation-section: votes-cannot-be-changed -->

## Balsų negalima keisti

Kiekvienas teisę turintis asmuo gali balsuoti vieną kartą. Pateikto anoniminio balso negalima peržiūrėti, pakeisti, atšaukti ar pakeisti kitu – to negali padaryti net administratorius.

Norint leisti asmeniui peržiūrėti ar pakeisti savo balsą, reikėtų sąsajos tarp to asmens ir jo balso, o anoniminis balsavimas to sąmoningai vengia.

Prieš pateikdamas atidžiai peržiūrėk savo pasirinkimus.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Kodėl anoniminiai balsai neturi priežasčių

Prie anoniminių balsų negalima pridėti balso priežasties ar priedo. Priežastyse gali būti vardų, asmeninės informacijos, rašymo stiliaus požymių ar paminėjimų, kurie atskleistų balsuotoją ir leistų lengviau atpažinti atskirus balsus rezultatuose.

Dalyviai vis tiek gali aptarti apklausą jos gijoje. Tie komentarai yra įprasti vardiniai įrašai ir nėra susieti su anoniminiu balsu.

<!-- translation-section: results-and-exports -->

## Rezultatai ir eksportavimas

Uždarius apklausą, „Loomio“ apskaičiuoja rezultatus iš atskirtų balsų ir parodo tam apklausos tipui skirtas sumas.

„Loomio“ neskelbia balsų ID, pateikimo tvarkos ar pateikimo laiko. Apklausų CSV ir XLSX eksportuose yra apibendrinti rezultatai ir teisę balsuoti turinčių balsuotojų dalyvavimo sąrašas, o ne po eilutę kiekvienam balsui. Vienintelė išimtis – uždaryti STV rinkimai, kuriuos taip pat galima eksportuoti BLT formatu perskaičiavimui. BLT eksporte pateikiami kandidatų reitingai (sugrupuoti, kai keli biuleteniai sutampa) be balsuotojų tapatybių ar biuletenių metaduomenų. Žr. [Apklausos rezultatų auditas](/en/user_manual/polls/auditing_results), kur pateiktos nuoseklios patikrinimo instrukcijos.

Kai anoniminėje apklausoje taip pat įjungtas [svertinis balsavimas](/en/user_manual/polls/weighted_voting), prieš prasidedant balsavimui skiltyje **Tvarkyti balsuotojus** gali koreguoti individualius svorius arba pašalinti balsuotojus. Prasidėjus balsavimui, balsų svoriai užrakinami visam laikui, o kiekvienas pateiktas balsas pridedamas tiesiogiai prie kiekvienos parinkties svertinių sumų, užuot saugojus jį kaip atskirą biuletenį; visi balsuotojai, pridėti vykstant balsavimui, gauna savo dabartinį grupės balso svorį (arba `1`, jei nėra grupės nariai). Uždarius apklausą, rezultatuose rodomos tik svertinės sumos, be balsuotojų skaičiaus prie kiekvienos parinkties.

Uždarytos anoniminės apklausos negalima vėl atidaryti.

<!-- translation-section: participation-verification -->

## Kas dalyvavo

Uždarius anoniminę apklausą, kiekvienas, galintis matyti jos rezultatus, gali matyti, kas dalyvavo. Kol vyksta balsavimas, to nemato niekas.

Pasirink **Peržiūrėti balsus**, kad pamatytum sąrašą. Jame visada rodoma, kas turėjo teisę balsuoti, ir niekada nerodoma, kaip ar kada kas nors balsavo. Tai, ar kiekvienas asmuo balsavo, rodoma tik tuo atveju, jei dalyvavo pakankamai žmonių: bent apklausos kvorumas (jei nustatytas), kitu atveju – bent pusė teisę turinčių balsuotojų, ir niekada ne mažiau nei trys balsai.

![Dalyvavimo sąrašas „Peržiūrėti balsus“ uždarytoje anoniminėje apklausoje, rodantis teisę turinčius balsuotojus neatskleidžiant jų pasirinkimų](anonymous_view_votes.png)

Grupės nariai ir apklausos balsuotojai taip pat mato, kada kiekvienas asmuo prisijungė prie grupės ir kas jį pakvietė. Grupės administratoriai taip pat mato el. pašto adresus, kad galėtų atskirti žmones tuo pačiu vardu. Uždarytose svertinėse anoniminėse apklausose, pasiekus dalyvavimo slenkstį, grupės nariai, apklausos balsuotojai ir apklausos administratoriai mato kiekvieno balsuotojo užrakintą svorį, kad bet kuris grupės narys galėtų patikrinti svertines sumas; nepasiekus šio slenksčio, kiekvienas balsuotojas mato tik savo svorį.

Kadangi visi, matantys rezultatus, mato ir kas balsavo, vienpusis rezultatas gali atskleisti, kaip žmonės balsavo. Pavyzdžiui, jei kiekvienas balsas yra „Pritariu“, vadinasi, pritarė visi balsavusieji.

Administratoriai gali pridėti teisę turinčių balsuotojų prieš prasidedant balsavimui arba jam vykstant, net jei kiti jau balsavo. Balsuotojus iš anoniminės apklausos galima pašalinti tik prieš prasidedant balsavimui.

<!-- translation-section: reminders -->

## Priminimai

Jei anoniminė apklausa trunka bent 24 valandas, teisę turintys asmenys, kurie nebalsavo, paskutinėmis 24 valandomis gauna vieną automatinį priminimą.

„Loomio“ parenka gavėjus tik pagal dalyvavimo įrašus, netikrindama pateiktų balsų.

Apklausoje, kurios balsavimo laikotarpis trumpesnis nei 24 valandos, šis automatinis priminimas nesiunčiamas.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Ką gali matyti administratoriai

Programoje gijos administratorius, grupės administratorius arba egzemplioriaus administratorius gali matyti:

- apklausą ir jos teisę turinčius balsuotojus;
- ar kiekvienas teisę turintis asmuo balsavo (kai jo vaidmuo suteikia prieigą ir balsavo pakankamai žmonių); ir
- apibendrintus rezultatus uždarius apklausą.

Programoje jie negali matyti:

- kurie pasirinkimai priklauso konkrečiam asmeniui;
- atskirų balsų ar balsavimo tendencijų;
- kada balsas buvo pateiktas; arba
- balso priežasties, priedo, įvykio ar pranešimo, susieto su balsu.

<!-- translation-section: limits-of-anonymous-voting -->

## Anoniminio balsavimo ribos

Anoniminis balsavimas neleidžia „Loomio“ naudotojams susieti balso su balsuotoju. Tai nėra kriptografinė apsauga nuo serverio operatoriaus, galinčio tikrinti duomenų bazę, atsargines kopijas, serverio žurnalus, procesų atmintį, tinklo srautą ar pakeistą kodą.

Patys rezultatai taip pat gali suteikti užuominų. Maža grupė, vieningas balsavimas, unikalus pasirinkimų derinys, išskirtiniai ar dideli balsų svoriai arba komentarai, pasidalyti už apklausos ribų, gali padėti lengviau nuspėti asmens balsą.

Prieš pasikliaudamas programos lygmens anoniminiu balsavimu, įvertink grupės dydį ir sprendimo jautrumą.

<!-- translation-section: questions -->

## Klausimai

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Ar kas nors gali matyti, kaip aš balsavau?

Ne. Niekas, naudojantis „Loomio“, negali susieti tavęs su tavo balsu. Kai balsuoja pakankamai žmonių, kiekvienas, galintis matyti rezultatus, gali matyti, ar dalyvavai. Kol ši riba nepasiekta, net tai, ar balsavai, lieka paslėpta.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Ar galiu pamatyti savo balsą jį pateikus?

Ne. Loomio patvirtina, kad tavo balsas įrašytas, ir išvalo tavo pasirinkimus iš ekrano. Sistema negali atkurti tavo balso nesukurdama ryšio, kurio anoniminis balsavimas vengia.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Ar galiu pakeisti arba atsiimti savo balsą?

Ne. Kadangi tarp tavęs ir tavo balso nėra jokio ryšio, Loomio negali nustatyti, kurį balsą pakeisti ar pašalinti.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Ar gausiu el. laišką, patvirtinantį mano balsą?

Ne. Balsavimas parodo tik patvirtinimą ekrane ir atnaujina tavo dalyvavimo įrašą. El. laiškas nesiunčiamas, o pranešimas ar veiklos įrašas nesukuriamas.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Ar vieša apklausa atskleidžia daugiau informacijos?

Uždarius viešą apklausą, bet kas gali matyti jos rezultatus ir kas joje dalyvavo. Jie negali matyti atskirų balsų, narystės ar kvietimo duomenų.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Ar anoniminis balsavimas tinka visiems rinkimams?

Ne. Jis užtikrina programos lygmens atskyrimą tarp balsuotojų ir balsų. Rinkimams, kuriems reikalinga apsauga nuo serverio operatorių arba nepriklausomas kriptografinis patikrinimas, būtina šiems reikalavimams sukurta sistema.
