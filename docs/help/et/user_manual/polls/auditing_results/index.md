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
  introduction: fbfc7cba90cdd8b3
  before-voting-opens: 53a910407aab3860
  who-can-audit: 14d3793f7594bf3f
  scope-of-audit: 8815d7893d78b432
  auditing-tools: ffe645292f7820cd
  checking-eligibility-and-weights: bab310c23fe0f2b7
  reconciling-totals: fff91f46d43e1688
  checking-the-vote-count: aa0f3fe5b7f9bdab
title: Hääletuse tulemuste auditeerimine
title_source: e2e498696f185576
title_generated: a694905eea8a249e
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Hääletuse tulemuste auditeerimine

<!-- seo-description: Kuidas kontrollida hääleõiguslikke hääletajaid, lukustatud häälte kaale, osaluse kogusummasid ja tulemusi nimelistel, anonüümsetel, kaalutud ja STV-hääletustel Loomios. -->

Audit aitab grupil, juhatusel või häältelugejal kontrollida, et hääletus viidi läbi ausalt ja avaldatud tulemus klapib. Loomios vastab audit neljale praktilisele küsimusele:

- **Hääleõigus:** Kas hääletajate nimekirjas olid õiged inimesed ja kas kedagi lisati pärast hääletamise avamist?
- **Kaalud:** Kas igal hääletajal oli õige hääle kaal ja kas kaalud lukustati pärast hääletamise algust?
- **Kogusummade võrdlus:** Kas väljastatud, antud ja andmata kogusummad (nii hääletajate kui ka hääle kaalu osas) klapivad?
- **Loenduse kontroll:** Mida saad ise tabelarvutuses või STV-loenduris kontrollida ja mida jätab Loomio hääletajate anonüümsuse kaitseks avaldamata?

Auditi ulatus sõltub sellest, kas hääletus on nimeline või [anonüümne](/en/user_manual/polls/anonymous_voting), kas [kaalutud hääletamine](/en/user_manual/polls/weighted_voting) on lubatud ja kas tegemist on [STV-valimistega](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Auditeerimistööriistad

Enamikus auditites kasutatakse Loomios kahte kohta – lehte **Hääled** ja hääletuse tabelieksporte – ning kahte valikulist eksporti hääletuseelseks ülevaatuseks ja STV-valimiste jaoks:

- **Leht Hääled (`View votes`):** Kuvab väljastatud, antud ja hääletamata kogusummad (sh häälte kaalu kogusummad kaalutud hääletustel), loetleb kõik hääleõiguslikud hääletajad koos sellega, kes nad kutsus ja millal nad liitusid, märgib ära kõik pärast hääletamise avamist lisatud inimesed (**Lisatud pärast avamist**) ning võimaldab otsida või filtreerida oleku **Hääletanud** ja **Ei ole hääletanud** järgi.
- **Tabeliekspordid (`XLSX` ja `CSV`):** Saadaval valiku **Ekspordi tulemused** kaudu vaates **Vaata hääli** või hääletuse menüüs **...** pärast hääletuse sulgemist (või nimelistel hääletustel seni, kuni tulemused on nähtavad). Iga fail sisaldab kolme jaotist või lehte: **Hääletus** (seaded, avamis- ja sulgemisaeg, kvoorum ning väljastatud, antud ja andmata kogusummad), **Valikud** (arvutatud tulemused) ja **Hääled** (nimelised hääletused) või **Hääletajad** (suletud anonüümsed hääletused), et saaksid summasid otse Excelis või Google Sheetsis kontrollida.
- **Hääletuseelne hääletajate nimekirja eksport (`XLSX` ja `CSV`):** Saadaval hääletuse administraatoritele valiku **Ekspordi hääletajate nimekiri** kaudu hääletuse menüüs **...** anonüümsetel või kaalutud hääletustel enne tulemuste avamist, et häältelugeja või teine administraator saaks enne hääletamise algust üle vaadata hääleõiguslikud hääletajad ja määratud häälte kaalud. See ei sisalda kunagi teavet selle kohta, kas keegi on hääletanud, ega tulemusi.
- **BLT-sedelite eksport (ainult STV-valimised):** Saadaval valiku **Ekspordi tulemused** kaudu vaates **Vaata hääli** või hääletuse menüüs **...** pärast STV-valimiste sulgemist. Loetleb grupeeritud kandidaatide paremusjärjestused ilma hääletajate isikuteta, et igaüks saaks valimised sõltumatus STV-loendustööriistas üle lugeda.

![Suletud kaalutud hääletuse kaart, millel on esile tõstetud Vaata hääli ja Ekspordi tulemused hääletuse menüüs](poll-audit-entry.png)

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
2. Ava **Halda hääletajaid**, et kontrollida hääleõiguslikke hääletajaid, muuta vajadusel individuaalseid häälte kaale ja kinnitada väljastatud häälte kaalu kogusumma.
3. Ava hääletuse menüü **...**, vali **Ekspordi hääletajate nimekiri** ja laadi alla **XLSX**- või **CSV**-fail, et salvestada enne hääletamise algust koopia hääleõiguslikest hääletajatest ja nende määratud kaaludest.
4. Lase häältelugejal või teisel administraatoril eksporditud nimekiri üle vaadata ja kinnitada väljastatud häälte kaalu kogusumma.
5. Ava hääletamine, kui nimekiri on kinnitatud.

![Dialoog Ekspordi hääletajate nimekiri, kus on näha XLSX- ja CSV-faili allalaadimisvalikud hääletuseelseks ülevaatuseks](pre-vote-voter-roll.png)

Anonüümsetel hääletustel lukustuvad anonüümsus, kaalutud hääletamine, hääletajate eemaldamine ja olemasolevad häälte kaalud jäädavalt kohe, kui hääletamine avaneb. Administraatorid saavad hääletamise ajal siiski hääletajaid lisada ning eksportida kehtiva hääletajate nimekirja igal ajal enne sulgemist; sulgemiseelne hääletajate nimekiri ei sisalda kunagi teavet selle kohta, kas keegi on hääletanud, ega tulemusi.

<!-- translation-section: checking-eligibility-and-weights -->

## Hääleõiguse ja häälte kaalude kontrollimine

Hääletajate nimekirja kontrollimine käib igal hääletusel samamoodi – olenemata sellest, kas hääletus on nimeline või anonüümne, kaalutud või kaalumata.

Ava **Vaata hääli** või laadi alla suletud hääletuse **XLSX**- (või **CSV**-) eksport ja vaata üle leht **Hääled** (nimelised hääletused) või **Hääletajad** (anonüümsed hääletused):

- Kontrolli, et iga rida vastaks hääleõiguslikule hääletajale, ning vaata, kes nad kutsus ja millal nad lisati.
- Vaata üle kõik, kellel on märge **Lisatud pärast avamist** (ekspordis `added_after_open = TRUE`), et veenduda hilisemate lisamiste ootuspärasuses.
- Kaalutud hääletustel kontrolli iga hääletaja väärtust `vote_weight`. Kui eksportisid enne hääletamise avamist hääletuseelse hääletajate nimekirja, võrdle seda suletud hääletuse ekspordiga, et kinnitada olemasolevate hääletajate kaalude muutumatust.

![Suletud anonüümse kaalutud hääletuse leht Hääled, kus on näha väljastatud, antud ja andmata kogusummad, Ekspordi tulemused, lukustatud häälte kaalud ja märge Lisatud pärast avamist](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Väljastatud, antud ja andmata kogusummade võrdlemine

Osaluse kontrollimine käib kõigi hääletustüüpide puhul samamoodi. Võrdle **XLSX**- või **CSV**-ekspordis lehte **Hääled** (või **Hääletajad**) lehe **Hääletus** kokkuvõtteridadega:

- **Hääletajate arvud (kõik hääletused):** Loenda read, kes hääletasid – nimelistel hääletustel ajatempliga `cast_at` read või suletud anonüümsetel hääletustel pärast osaluslävendi täitumist read väärtusega `vote_cast = TRUE` – ja read, kes ei hääletanud. Kontrolli, et need vastaksid väärtustele `vote_count_cast` ja `vote_count_uncast` ning et `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Häälte kaalud (kaalutud hääletused):** Liida kokku `vote_weight` antud ja andmata ridade kaupa, kontrolli, et need vastaksid väärtustele `vote_weight_cast` ja `vote_weight_uncast`, ning kinnita, et `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Näiteks kui kolm hääletajat kaaludega `2`, `1` ja `1` annavad hääle ning üks hääletaja kaaluga `2` ei hääleta, on hääletajate lehel antud kaalu summa `4` ja andmata kaalu summa `2` (`6` hääleõiguslikku), mis vastab lehel **Hääletus** väärtustele `vote_weight_cast = 4`, `vote_weight_uncast = 2` ja `vote_weight_eligible = 6`.

<!-- translation-section: checking-the-vote-count -->

## Häälte loenduse kontrollimine

See, kuidas saad lehel **Valikud** olevaid valikute kogusummasid kontrollida, sõltub sellest, kas hääletus on nimeline, anonüümne või STV-valimised.

### Nimelised hääletused (kaalumata ja kaalutud)

Nimelistel hääletustel salvestatakse lehele **Hääled** iga hääletaja isik koos tema valikute, ajatemplite ja hääle kaaluga. Saad kogu hääletuse otse tabelarvutuses üle lugeda: arvuta iga valiku kogusumma lehe **Hääled** valikupõhistest veergudest uuesti (korrutades kaalutud hääletustel iga valiku väärtusega `vote_weight`) ja võrdle saadud summasid lehega **Valikud**.

### Anonüümsed hääletused (kaalumata ja kaalutud)

Anonüümsete hääletuste ekspordid ei sisalda üksikuid hääletussedeleid. Anonüümsetel kaalumata hääletustel salvestatakse sedelid ilma hääletajate isikute, ajatemplite ja esitamise järjekorrata. Anonüümsetel kaalutud hääletustel ei salvesta Loomio üldse üksikuid kaalutud sedeleid ega valikupõhiseid hääletajate arve – sedeli salvestamine koos eristuva kaaluga (näiteks `12.375`) või valikupõhiste hääletajate arvude sidumine kaalutud kogusummadega võiks paljastada, kuidas konkreetsed hääletajad hääletasid. Selle asemel liidetakse iga hääl esitamisel otse valitud valikute kaalutud kogusummadele.

Üksikute sedelite ülelugemise asemel võrdle lehte **Valikud** hääletuse **antud kogusummaga** – kaalumata hääletustel `vote_count_cast` või kaalutud hääletustel `vote_weight_cast` (võrreldes kaalutud veeruga `score`):

- **Ettepanek ja ühe valikuga valikvastustega hääletus:** Valikute kogusummade ja valiku **Ükski neist** (kaalutud hääletustel `vote_weight_none_of_the_above`, kui see on lubatud) summa võrdub antud kogusummaga.
- **Mitme valikuga valikvastustega hääletus:** Iga valiku kogusumma on kõige rohkem võrdne antud kogusummaga ning kõigi valikute summa jääb vahemikku `choice_count_min × cast total` kuni `choice_count_max × cast total`.
- **Punktide jagamine:** Kõigi valikute summa on kõige rohkem `points_per_voter × cast total`.
- **Hindamishääletus:** Iga valiku koguskoor jääb vahemikku `score_min × cast total` kuni `score_max × cast total` (ja kaalutud hääletustel jääb selle kaalutud `average` vahemikku `score_min` kuni `score_max`).
- **Järjestamine:** Kui iga hääletaja järjestab sama arvu valikuid `n`, võrdub kõigi valikute summa avaldisega `cast total × n × (n + 1) ÷ 2`.

Jätkates ülaltoodud kaalutud näidet: kui ettepaneku puhul on `vote_weight_cast` väärtus `4`, on lehel **Valikud** valikute Nõus, Vastu ja Erapooletu kaalutud häälte summa `4`.

### STV-valimised

[STV-valimised](/en/user_manual/polls/stv) on alati kaalumata ja neid saab eksporditud sedelite põhjal sõltumatult üle lugeda:

1. Vali vaates **Vaata hääli** või hääletuse menüüs **...** valik **Ekspordi tulemused** ja laadi alla **BLT**-eksport. BLT-fail loetleb ühesuguse mustri järgi grupeeritud kandidaatide paremusjärjestused koos sedelite arvuga, ilma hääletajate isikute, sedeli ID-de või esitamise järjekorrata.
2. Kontrolli, et BLT-failis olevate sedelite arvude summa võrduks lehel **Hääletus** oleva väärtusega `vote_count_cast`.
3. Laadi BLT-fail sõltumatusse STV-loendustööriista, mis on seadistatud samade kohtade arvu, loendusmeetodi (Šoti STV või Meeki STV) ja kvoodiga (Droop või Hare), et kontrollida valitud kandidaate ja voorude kaupa toimuvaid ülekandeid.

<!-- translation-section: scope-of-audit -->

## Mida Loomio audit tõendab ja mida mitte

Loomio audit võimaldab administraatoritel ja liikmetel sõltumatult kontrollida:

- kellel oli hääleõigus, kes nad kutsus ja kas kedagi lisati pärast avamist;
- iga hääletaja jaoks lukustatud täpseid häälte kaale;
- et väljastatud, antud ja andmata häälte puhul hääletajate arvud ja häälte kaalud klapivad;
- et valikute kogusummad ja kvoorumi arvutused klapivad antud häälte osalusega; ning
- STV-valimiste puhul, et eksporditud BLT-järjestuste sõltumatu ülelugemine annab samad võitjad.

Anonüümsetel hääletustel tagab Loomio rakendustasandil eraldatuse hääletajate isikute ja esitatud valikute vahel. See ei paku krüptograafilisi tõendeid (näiteks otsast lõpuni kontrollitavaid kviitungeid), mis kaitseksid serverihalduri eest, kellel on otsene ligipääs andmebaasile, varukoopiatele või töötavale koodile. Organisatsioonid, kellele kehtivad seadusest tulenevad nõuded krüptograafiliseks kontrollimiseks, vajavad spetsiaalselt selle mudeli jaoks loodud hääletussüsteemi.
