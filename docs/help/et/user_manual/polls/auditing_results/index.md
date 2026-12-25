---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: b0169d8809624abe
  before-voting-opens: c43a24afe9c9ef4f
  who-can-audit: 14d3793f7594bf3f
  named-polls: 04135b8e25da2b89
  anonymous-unweighted-polls: 27fcaee2b53ce591
  anonymous-weighted-polls: e5bca7ed1446e3af
  stv-elections: 52bd1e495583652c
  scope-of-audit: 8815d7893d78b432
  auditing-tools: 0cbff1b7fa5a0d42
title: Hääletuse tulemuste auditeerimine
title_source: e2e498696f185576
title_generated: a694905eea8a249e
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Hääletuse tulemuste auditeerimine

<!-- seo-description: Kuidas kontrollida hääleõiguslikke hääletajaid, lukustatud häälte kaale, osaluse kogusummasid ja tulemusi nimelistel, anonüümsetel, kaalutud ja STV-hääletustel Loomios. -->

Loomio pakub liikmetele ja administraatoritele sisseehitatud tööriistu, millega kontrollida, kellel oli hääleõigus, kinnitada, et väljastatud, antud ja andmata häälte kogusummad klapivad, ning veenduda avaldatud tulemuste õigsuses.

Auditi ulatus sõltub sellest, kas hääletus on nimeline või [anonüümne](/en/user_manual/polls/anonymous_voting), kas [kaalutud hääletamine](/en/user_manual/polls/weighted_voting) on lubatud ja kas tegemist on [STV-valimistega](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Auditeerimistööriistad

Enamikus auditites kasutatakse Loomios kahte kohta – lehte **Hääled** ja hääletuse tabelieksporte – ning kahte valikulist eksporti hääletuseelseks ülevaatuseks ja STV-valimiste jaoks:

- **Leht Hääled (`View votes`):** Kuvab väljastatud, antud ja hääletamata kogusummad (sh häälte kaalu kogusummad kaalutud hääletustel), loetleb kõik hääleõiguslikud hääletajad koos sellega, kes nad kutsus ja millal nad liitusid, märgib ära kõik pärast hääletamise avamist lisatud inimesed (**Lisatud pärast avamist**) ning võimaldab otsida või filtreerida oleku **Hääletanud** ja **Ei ole hääletanud** järgi.
- **Tabeliekspordid (`XLSX` ja `CSV`):** Saadaval vaates **Vaata hääli** või hääletuse menüüs pärast hääletuse sulgemist (või nimelistel hääletustel seni, kuni tulemused on nähtavad). Iga fail sisaldab kolme jaotist või lehte: **Hääletus** (seaded, avamis- ja sulgemisaeg, kvoorum ning väljastatud, antud ja andmata kogusummad), **Valikud** (arvutatud tulemused) ja **Hääled** (nimelised hääletused) või **Hääletajad** (suletud anonüümsed hääletused), et saaksid summasid otse Excelis või Google Sheetsis kontrollida.
- **Hääletuseelne hääletajate nimekirja eksport (`XLSX` ja `CSV`):** Saadaval hääletuse administraatoritele jaotises **Halda hääletajaid** enne hääletuse sulgemist, et häältelugeja või teine administraator saaks enne hääletamise algust üle vaadata hääleõiguslikud hääletajad ja määratud häälte kaalud. See ei sisalda kunagi teavet selle kohta, kas keegi on hääletanud, ega tulemusi.
- **BLT-sedelite eksport (ainult STV-valimised):** Saadaval vaates **Vaata hääli** või hääletuse menüüs pärast STV-valimiste sulgemist. Loetleb grupeeritud kandidaatide paremusjärjestused ilma hääletajate isikuteta, et igaüks saaks valimised sõltumatus STV-loendustööriistas üle lugeda.

<!-- translation-section: who-can-audit -->

## Kes saab auditeerida

Igaüks, kes saab vaadata suletud hääletuse tulemusi, saab avada vaate **Vaata hääli** ning laadida alla selle **XLSX**- või **CSV**-ekspordi (ja STV-valimiste puhul **BLT**-ekspordi).

- **Osaluse olek (kes hääletas):** Anonüümsetel hääletustel kuvatakse iga inimese hääletamise olekut (`vote_cast`) alles siis, kui osalenud on piisavalt erinevaid inimesi: vähemalt hääletuse kvoorumi jagu (hääletajate arvuna), muidu vähemalt pooled hääleõiguslikest hääletajatest ja mitte kunagi vähem kui kolm hääletajat.
- **Individuaalsed häälte kaalud:** Nimelistel kaalutud hääletustel näeb igaüks, kes saab hääli vaadata, iga hääletaja kaalu. Suletud anonüümsetel kaalutud hääletustel on administraatoritel ja liikmetel tulemustele ja auditiandmetele sama ligipääs: kui osaluse lävend on täidetud, näeb iga grupi liige, hääletaja ja hääletuse administraator iga hääletaja lukustatud kaalu, et igaüks saaks tegutseda häältelugejana ja kontrollida kaalutud summasid. Alla selle lävendi näeb iga hääletaja ainult omaenda kaalu. Külastajad, kes ei ole avalikul hääletusel grupi liikmed ega hääletajad, näevad ainult nimesid.
- **E-posti aadressid:** Kuvatakse ainult grupi administraatoritele, et eristada sama nimega inimesi.

<!-- translation-section: before-voting-opens -->

## Enne hääletamise avamist

Ametlike hääletuste, komisjonide või üldkoosolekute puhul valmista hääletajate nimekiri enne hääletamise algust ette ja salvesta see:

1. Loo hääletus ja vali **Salvesta mustandina (ava hiljem)** või määra tulevane avamisaeg 3. sammus (**Avamine ja sulgemine**).
2. Ava **Halda hääletajaid**, et kontrollida hääleõiguslikke hääletajaid ja muuta vajadusel individuaalseid häälte kaale.
3. Vali **Ekspordi hääletajate nimekiri (XLSX)** või **Ekspordi hääletajate nimekiri (CSV)**, et salvestada enne hääletamise algust koopia hääleõiguslikest hääletajatest ja nende määratud kaaludest.
4. Lase häältelugejal või teisel administraatoril eksporditud nimekiri üle vaadata ja kinnitada väljastatud häälte kaalu kogusumma.
5. Ava hääletamine, kui nimekiri on kinnitatud.

Anonüümsetel hääletustel lukustuvad anonüümsus, kaalutud hääletamine, hääletajate eemaldamine ja olemasolevad häälte kaalud jäädavalt kohe, kui hääletamine avaneb. Administraatorid saavad hääletamise ajal siiski hääletajaid lisada ning eksportida kehtiva hääletajate nimekirja igal ajal enne sulgemist; sulgemiseelne hääletajate nimekiri ei sisalda kunagi teavet selle kohta, kas keegi on hääletanud, ega tulemusi.

<!-- translation-section: named-polls -->

## Nimeliste hääletuste auditeerimine

Nimelised hääletused salvestavad iga hääletaja isiku koos tema valikute, ajatemplite ja hääle kaaluga.

1. Laadi pärast hääletuse sulgemist alla **XLSX**- (või **CSV**-) eksport.
2. Kinnita lehel **Hääled**, et iga rida vastab hääleõiguslikule hääletajale, ja kontrolli tema väärtust `vote_weight` (kaalutud hääletuste puhul).
3. Loe kokku ajatempliga `cast_at` read ja kinnita, et koguarv vastab väärtusele `vote_count_cast` lehel **Hääletus**. Kaalutud hääletuste puhul liida kokku `vote_weight` antud ja andmata häälte ridadel ning kinnita, et need vastavad väärtustele `vote_weight_cast` ja `vote_weight_uncast`.
4. Arvuta iga valiku kogusumma uuesti otse lehe **Hääled** valikupõhistest veergudest (korrutades kaalutud hääletuste puhul iga valiku väärtusega `vote_weight`) ja võrdle seda lehega **Valikud**.

<!-- translation-section: anonymous-unweighted-polls -->

## Anonüümsete kaalumata hääletuste auditeerimine

Anonüümsed kaalumata hääletused salvestavad eraldatud hääletussedelid ilma hääletajate isikute, ajatemplite või esitamisjärjekorrata. Ekspordid sisaldavad osalejate nimekirja ja valikute koondsummasid ilma üksikute sedeliteta.

1. Laadi pärast hääletuse sulgemist alla **XLSX**- (või **CSV**-) eksport.
2. Kinnita lehel **Hääletajad** hääleõiguslik valijaskond ja kontrolli kõiki hääletajaid märgisega `added_after_open`.
3. Kui osaluse lävend on täidetud, loe kokku read `vote_cast = TRUE` ja `vote_cast = FALSE` ning veendu, et need vastavad väärtustele `vote_count_cast`, `vote_count_uncast` ja `vote_count_eligible` lehel **Hääletus**.
4. Võrdle lehel **Valikud** valikute kogusummasid väärtusega `vote_count_cast`:
   - **Ettepanek** ja **ühe valikuga valikvastustega hääletus:** Valikute häälte arvude summa pluss **Ükski neist** (kui see on lubatud) võrdub väärtusega `vote_count_cast`.
   - **Mitme valikuga valikvastustega hääletus:** Iga valiku häälte arv on kõige rohkem `vote_count_cast` ja valikute koguarv jääb hääletuse minimaalse ja maksimaalse valikute arvu piiride vahele korrutatuna väärtusega `vote_count_cast`.
   - **Punktide jagamine:** Kõigi valikute punktide kogusumma on kõige rohkem `points_per_voter × vote_count_cast`.
   - **Hindamishääletus:** Iga valiku koguskoor jääb vahemikku `score_min × vote_count_cast` kuni `score_max × vote_count_cast`.
   - **Järjestamine:** Kui iga hääletaja järjestab sama arvu valikuid `n`, võrdub kõigi valikute punktide kogusumma väärtusega `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Anonüümsete kaalutud hääletuste auditeerimine

Anonüümsetel kaalutud hääletustel ei salvesta Loomio kunagi üksikuid kaalutud sedeleid ega valikupõhiseid hääletajate arve. Sedeli salvestamine koos eristuva kaaluga (näiteks `12.375`) või valikupõhiste hääletajate arvude sidumine kaalutud kogusummadega võiks paljastada, kuidas konkreetsed hääletajad hääletasid. Selle asemel liidetakse iga hääl esitamisel otse valitud valikute kaalutud kogusummadele.

1. Võrdle avamiseelset hääletajate nimekirja (kui see enne hääletamise avamist eksporditi) suletud **XLSX**- või **CSV**-ekspordi lehega **Hääletajad**, et kinnitada olemasolevate kaalude muutumatust ja tuvastada hiljem lisatud hääletajad (`added_after_open = TRUE`).
2. Kontrolli lehel **Hääletajad** nii hääletajate arvu kui ka kaalude summasid:
   - Võrdle ridade `vote_cast = TRUE` ja `vote_cast = FALSE` arvu väärtustega `vote_count_cast` ja `vote_count_uncast` lehel **Hääletus**.
   - Liida kokku `vote_weight` ridadel, kus `vote_cast = TRUE`, ja kinnita, et see võrdub väärtusega `vote_weight_cast`.
   - Liida kokku `vote_weight` ridadel, kus `vote_cast = FALSE`, ja kinnita, et see võrdub väärtusega `vote_weight_uncast`.
   - Kinnita, et `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Võrdle lehel **Valikud** kaalutud veergu `score` väärtusega `vote_weight_cast`:
   - **Ettepanek** ja **ühe valikuga valikvastustega hääletus:** Valikute kaalutud skooride summa pluss `vote_weight_none_of_the_above` (kui see on lubatud) võrdub väärtusega `vote_weight_cast`.
   - **Mitme valikuga valikvastustega hääletus:** Iga valiku kaalutud skoor on kõige rohkem `vote_weight_cast` ja valikute kaalutud skooride summa jääb vahemikku `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Punktide jagamine:** Valikute kaalutud skooride summa on kõige rohkem `points_per_voter × vote_weight_cast`.
   - **Hindamishääletus:** Iga valiku kaalutud keskmine `average` jääb vahemikku `score_min` kuni `score_max` ja selle kaalutud `score` jääb vahemikku `score_min × vote_weight_cast` kuni `score_max × vote_weight_cast`.
   - **Järjestamine:** Kui iga hääletaja järjestab sama arvu valikuid `n`, võrdub valikute kaalutud skooride summa väärtusega `vote_weight_cast × n × (n + 1) ÷ 2`.

Näiteks kui kolm hääletajat kaaludega `2`, `1` ja `1` hääletavad ettepanekul (ja üks hääletaja kaaluga `2` ei hääleta), annab leht **Hääletajad** kokku `4` antud kaalu ja `2` andmata kaalu (`6` hääleõiguslikku) ning lehe **Valikud** kaalutud häälte summa valikute Nõus, Vastu ja Erapooletu lõikes on `4`.

<!-- translation-section: stv-elections -->

## STV-valimiste auditeerimine

[STV-valimised](/en/user_manual/polls/stv) on alati kaalumata ja neid saab auditeerida kahes etapis: kontrolli valijate nimekirja ning loe seejärel hääled sõltumatult uuesti üle.

1. Laadi alla **XLSX**- (või **CSV**-) eksport ja kontrolli lehte **Hääletajad** (või nimeliste valimiste puhul lehte **Hääled**), et kinnitada hääleõigus ja veenduda, et `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Laadi alla **BLT**-eksport vaatest **Vaata hääli** või hääletuse menüüst. BLT-failis on kandidaatide järjestused rühmitatud samasuguse mustri järgi koos sedelite arvuga, ilma hääletajate isikute, sedelite ID-de või esitamisjärjekorrata.
3. Kinnita, et BLT-faili sedelite arvude summa võrdub väärtusega `vote_count_cast` lehel **Hääletus**.
4. Laadi BLT-fail sõltumatusse STV-häälte lugemise tööriista, mis on seadistatud sama kohtade arvu, lugemismeetodi (Šoti STV või Meeki STV) ja kvoodiga (Droop või Hare), et kontrollida valitud kandidaate ja voorude kaupa häälte ülekandmist.

<!-- translation-section: scope-of-audit -->

## Mida Loomio audit tõendab ja mida mitte

Loomio audit võimaldab administraatoritel ja liikmetel sõltumatult kontrollida:

- kellel oli hääleõigus, kes nad kutsus ja kas kedagi lisati pärast avamist;
- iga hääletaja jaoks lukustatud täpseid häälte kaale;
- et väljastatud, antud ja andmata häälte puhul hääletajate arvud ja häälte kaalud klapivad;
- et valikute kogusummad ja kvoorumi arvutused klapivad antud häälte osalusega; ning
- STV-valimiste puhul, et eksporditud BLT-järjestuste sõltumatu ülelugemine annab samad võitjad.

Anonüümsetel hääletustel tagab Loomio rakendustasandil eraldatuse hääletajate isikute ja esitatud valikute vahel. See ei paku krüptograafilisi tõendeid (näiteks otsast lõpuni kontrollitavaid kviitungeid), mis kaitseksid serverihalduri eest, kellel on otsene ligipääs andmebaasile, varukoopiatele või töötavale koodile. Organisatsioonid, kellele kehtivad seadusest tulenevad nõuded krüptograafiliseks kontrollimiseks, vajavad spetsiaalselt selle mudeli jaoks loodud hääletussüsteemi.
