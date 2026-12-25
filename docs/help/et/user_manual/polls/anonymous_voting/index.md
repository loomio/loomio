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
  introduction: 0377e063b99be85e
  how-anonymous-voting-protects-voters: 1b4a01fc893034f0
  while-voting-is-open: 1db35bc0ba0d3002
  votes-cannot-be-changed: 4a0cd268957e24bb
  why-anonymous-votes-do-not-have-reasons: 373151905e1f4eed
  results-and-exports: cf4db2bd041e12a8
  participation-verification: 373458d0ea35db3f
  reminders: 42a673fb0ec9711e
  what-coordinators-and-administrators-can-see: a0105b80b71d0d8f
  limits-of-anonymous-voting: 4d8ffbb149f3f109
  questions: 01641f1ea7175b92
  can-a-coordinator-see-how-i-voted: b404f5052ac22245
  can-i-see-my-vote-after-submitting-it: 5604a31bdd189171
  can-i-change-or-withdraw-my-vote: ce8880cdce273a78
  will-i-receive-an-email-confirming-my-vote: 5cf4972e370c8bc0
  does-a-public-poll-reveal-more-information: 70010b4ab9670401
  is-anonymous-voting-suitable-for-every-election: 0f1f7ba6389dd5ea
title: Anonüümne hääletamine
title_source: 1bc4567506ad4d51
title_generated: eef0f924cd215439
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonüümne hääletamine

Anonüümne hääletamine (tuntud ka kui pimehääletamine) eraldab info selle kohta, kes hääletas, antud häältest endist. Pärast hääletuse sulgemist näeb igaüks, kellel on õigus tulemusi näha, kes hääletusel osales, kuid keegi Loomio kasutajatest ei saa ühendada häält selle andnud inimesega.

See leht selgitab, kuidas anonüümne hääletamine töötab, millist teavet säilitatakse ja millised on selle kaitse piirangud.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Kuidas anonüümne hääletamine hääletajaid kaitseb

Anonüümne hääletus hoiab kahte eraldi kirjete komplekti:

| Osalemiskirjed | Esitatud hääled |
| --- | --- |
| Kellel on õigus hääletada | Valitud valikud või punktid |
| Keda kutsuti ja kes kutsus | Hääletus, mille juurde hääl kuulub |
| Kas iga hääleõiguslik inimene on hääletanud | Nime ega kasutajakontot ei ole |
| Valitud valikuid ega punkte ei ole | Seos osalemiskirjega puudub |

Neid kirjeid ei ühenda ükski ühine ID. Esitatud häältest jäetakse välja ka esitamise kellaajad, kutse üksikasjad, hääle põhjendused, manused ja muud metaandmed, mis võiksid hääletaja tuvastada.

See eraldamine toimub hääle salvestamisel – see ei tugine pelgalt nimede peitmisele kasutajaliideses.

![Seade Anonüümne hääletamine hääletuse loomisel](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Kuni hääletamine on avatud

Tulemused jäävad kõigi eest peidetuks kuni hääletuse sulgemiseni, sealhulgas lõime administraatorite, grupi administraatorite ja instantsi administraatorite eest.

Kui keegi hääletab:

- tema hääl salvestatakse ilma nime ja osalemiskirjeta;
- tema osalemiskirje märgitakse hääletanuks;
- ei looda ühtegi hääletussündmust, teavitust, e-kirja, kommentaari ega tegevuskirjet;
- pärast esitamist ei tagastata tema valikute koopiat; ja
- ekraanil kinnitatakse ainult, et tema hääl on salvestatud.

![Avatud anonüümne hääletus, mis kinnitab sinu hääle salvestamist, tulemused peidetud kuni sulgemiseni](anonymous_vote_recorded.png)

Osalemiskirje ei salvesta täpset aega, millal inimene hääletas, ja esitatud hääli ei järjestata esitamise aja järgi.

<!-- translation-section: votes-cannot-be-changed -->

## Hääli ei saa muuta

Iga hääleõiguslik inimene saab hääletada ühe korra. Esitatud anonüümset häält ei saa üle vaadata, muuta, tagasi võtta ega asendada – seda ei saa teha isegi administraator.

Hääle leidmine või asendamine eeldaks seost inimese ja tema hääle vahel, mida anonüümne hääletamine tahtlikult väldib.

Vaata oma valikud enne esitamist hoolikalt üle.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Miks anonüümsetel häältel ei ole põhjendusi

Anonüümsed hääled ei saa sisaldada hääle põhjendust ega manust. Põhjendused võivad sisaldada nimesid, isikuandmeid, kirjutamisstiili või mainimisi, mis aitavad hääletajat tuvastada ning muudaksid üksikute häälte eristamise tulemustest lihtsamaks.

Osalejad saavad hääletust siiski selle lõimes arutada. Need kommentaarid on tavalised nimelised kaastööd ega ole seotud anonüümse häälega.

<!-- translation-section: results-and-exports -->

## Tulemused ja eksportimine

Pärast hääletuse sulgemist arvutab Loomio tulemused eraldatud häälte põhjal ja kuvab selle hääletustüübi koondtulemused.

Loomio ei avalda häälte ID-sid, esitamise järjekorda ega esitamise aegu. Hääletuse CSV- ja XLSX-eksportfailid sisaldavad koondtulemusi ja hääleõiguslike hääletajate osalejate nimekirja, mitte iga hääle kohta eraldi rida. Ainus erand on suletud STV-valimised, mida saab ülelugemiseks eksportida ka BLT-vormingus. BLT-eksport loetleb kandidaatide pingeread (grupeerituna, kui mitu sedelit kattuvad) ilma hääletajate isikuandmete või sedeli metaandmeteta. Samm-sammulised kontrollimisjuhised leiad lehelt [Hääletuse tulemuste auditeerimine](/en/user_manual/polls/auditing_results).

Kui anonüümsel hääletusel on lubatud ka [kaalutud hääletamine](/en/user_manual/polls/weighted_voting), saad enne hääletamise avamist vaates **Halda hääletajaid** individuaalseid kaale muuta või hääletajaid eemaldada. Kui hääletamine avatakse, lukustuvad hääle kaalud jäädavalt ja iga esitatud hääl liidetakse otse iga valiku kaalutud kogusummale, mitte ei salvestata üksiku sedelina; kõik hääletamise ajal lisatud hääletajad saavad oma praeguse grupi hääle kaalu (või `1`, kui nad ei ole grupi liikmed). Pärast hääletuse sulgemist näitavad tulemused ainult kaalutud kogusummasid, ilma hääletajate arvuta valikute kaupa.

Anonüümset hääletust ei saa pärast sulgemist uuesti avada.

<!-- translation-section: participation-verification -->

## Kes osales

Pärast anonüümse hääletuse sulgemist näeb igaüks, kellel on õigus tulemusi näha, kes hääletusel osales. Kuni hääletamine on avatud, ei näe seda keegi.

Loendi vaatamiseks vali **Vaata hääli**. See näitab alati, kellel oli õigus hääletada, ega näita kunagi, kuidas või millal keegi hääletas. Info selle kohta, kas iga inimene hääletas, kuvatakse ainult siis, kui osales piisavalt inimesi: vähemalt hääletuse kvoorumi jagu (kui see on määratud), vastasel juhul vähemalt pooled hääleõiguslikest hääletajatest, kuid mitte kunagi vähem kui kolm häält.

![Suletud anonüümse hääletuse osalejate loend Vaata hääli, mis näitab hääleõiguslikke hääletajaid ilma nende valikuid avaldamata](anonymous_view_votes.png)

Grupi liikmed ja hääletuse hääletajad näevad ka seda, millal iga inimene grupiga liitus ja kes ta kutsus. Grupi administraatorid näevad ka e-posti aadresse, et eristada samanimelisi inimesi. Suletud kaalutud anonüümsetel hääletustel näevad pärast osaluslävendi saavutamist grupi liikmed, hääletuse hääletajad ja hääletuse administraatorid iga hääletaja lukustatud kaalu, et igaüks grupis saaks kaalutud summasid kontrollida; sellest lävendist allpool näeb iga hääletaja ainult oma kaalu.

Kuna kõik, kes näevad tulemusi, näevad ka seda, kes hääletas, võib ühepoolne tulemus paljastada, kuidas inimesed hääletasid. Näiteks kui kõik hääled on Nõus, siis nõustusid kõik, kes hääletasid.

Administraatorid saavad lisada hääleõiguslikke hääletajaid enne hääletamise avamist või seni, kuni hääletamine on avatud, isegi pärast seda, kui teised on juba hääletanud. Hääletajaid saab anonüümsest hääletusest eemaldada ainult enne hääletamise avamist.

<!-- translation-section: reminders -->

## Meeldetuletused

Kui anonüümne hääletus kestab vähemalt 24 tundi, saavad hääleõiguslikud inimesed, kes ei ole hääletanud, viimase 24 tunni jooksul ühe automaatse meeldetuletuse.

Loomio valib saajad ainult osalemiskirjete põhjal, kontrollimata esitatud hääli.

Hääletuste puhul, mille hääletamisperiood on lühem kui 24 tundi, seda automaatset meeldetuletust ei saadeta.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Mida administraatorid näevad

Rakenduse kaudu võib lõime administraator, grupi administraator või instantsi administraator näha järgmist:

- hääletust ja selle hääleõiguslikke hääletajaid;
- kas iga hääleõiguslik inimene on hääletanud (kui tema roll lubab ligipääsu ja piisavalt inimesi on hääletanud); ja
- koondtulemusi pärast hääletuse sulgemist.

Nad ei saa rakenduse kaudu näha:

- millised valikud kuuluvad konkreetsele inimesele;
- üksikuid hääli ega hääletusmustreid;
- millal hääl esitati; ega
- häälega seotud põhjendust, manust, sündmust või teavitust.

<!-- translation-section: limits-of-anonymous-voting -->

## Anonüümse hääletamise piirangud

Anonüümne hääletamine takistab Loomio kasutajatel hääle sidumist hääletajaga. See ei ole krüptograafiline kaitse serveri halduri vastu, kes pääseb ligi andmebaasile, varukoopiatele, serveri logidele, protsessimälule, võrguliiklusele või muudetud koodile.

Ka tulemused ise võivad anda vihjeid. Väike grupp, üksmeelne hääletus, ainulaadne valikute kombinatsioon, eristuvad või suured hääle kaalud või väljaspool hääletust jagatud kommentaarid võivad muuta inimese hääle tuletamise lihtsamaks.

Enne rakenduse tasemel anonüümsele hääletamisele tuginemist kaalu grupi suurust ja otsuse tundlikkust.

<!-- translation-section: questions -->

## Küsimused

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Kas keegi näeb, kuidas ma hääletasin?

Ei. Keegi Loomio kasutajatest ei saa sind sinu häälega siduda. Kui piisavalt inimesi on hääletanud, näeb igaüks, kellel on õigus tulemusi näha, kas sa osalesid. Enne selle lävendi saavutamist jääb peidetuks isegi see, kas sa hääletasid.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Kas ma saan oma häält pärast esitamist näha?

Ei. Loomio kinnitab, et sinu hääl on salvestatud, ja tühjendab sinu valikud ekraanilt. See ei saa sinu häält tagasi tuua ilma seost loomata, mida anonüümne hääletamine väldib.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Kas ma saan oma häält muuta või tagasi võtta?

Ei. Kuna sinu ja sinu hääle vahel puudub seos, ei saa Loomio kindlaks teha, millist häält muuta või eemaldada.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Kas ma saan e-kirja, mis kinnitab minu häält?

Ei. Hääletamine kuvab ainult ekraanil oleva kinnituse ja uuendab sinu osalemiskirjet. See ei saada e-kirja ega loo teavitust ega tegevuse kirjet.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Kas avalik hääletus avaldab rohkem teavet?

Pärast avaliku hääletuse sulgemist näeb igaüks selle tulemusi ja seda, kes osales. Nad ei näe üksikuid hääli ega liikmelisuse ja kutse üksikasju.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Kas anonüümne hääletamine sobib igaks valimiseks?

Ei. See pakub rakenduse tasemel eraldatust hääletajate ja häälte vahel. Valimised, mis nõuavad kaitset serverihaldajate eest või sõltumatut krüptograafilist kontrolli, vajavad nendele nõuetele loodud süsteemi.
