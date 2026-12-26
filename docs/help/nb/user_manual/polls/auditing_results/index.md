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
  introduction: 7b90f0022c4bd57d
  before-voting-opens: 71104c2552892c89
  who-can-audit: 3a94450b68b02b99
  scope-of-audit: d9d860a06e6965d2
  auditing-tools: 1267c5035d05c0a3
  checking-eligibility-and-weights: 550219b5722b143f
  reconciling-totals: f86a687a4c8b62c5
  checking-the-vote-count: 426b760ad3c7a9fa
title: Kontrollere avstemningsresultater
title_source: e2e498696f185576
title_generated: afe35f00feb779db
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Kontrollere avstemningsresultater

<!-- seo-description: Slik kontrollerer du stemmeberettigede velgere, låste stemmevekter, deltakelsestall og resultater for navngitte, anonyme, vektede avstemninger og STV-valg i Loomio. -->

En kontroll hjelper en gruppe, et styre eller en kontrollør med å bekrefte at en avstemning ble gjennomført rettferdig og at det publiserte resultatet stemmer. I Loomio gir en kontroll svar på fire praktiske spørsmål:

- **Stemmeberettigelse:** Sto de riktige personene i manntallet, og ble noen lagt til etter at avstemningen åpnet?
- **Vekter:** Hadde hver velger riktig stemmevekt, og ble vektene låst da avstemningen startet?
- **Avstemming:** Stemmer totaltallene for utstedte, avgitte og ikke avgitte stemmer (for både velgere og stemmevekt)?
- **Opptellingskontroll:** Hva kan du kontrollere selv i et regneark eller et STV-opptellingsverktøy, og hva holder Loomio tilbake for å beskytte velgernes anonymitet?

Hvor langt en kontroll kan gå, avhenger av om avstemningen er navngitt eller [anonym](/en/user_manual/polls/anonymous_voting), om [vektet avstemning](/en/user_manual/polls/weighted_voting) er aktivert, og om avstemningen er et [STV-valg](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Kontrollverktøy

De fleste kontroller bruker to steder i Loomio – **Stemmer**-siden og avstemningens regnearkeksporter – i tillegg til to valgfrie eksporter for gjennomgang før avstemning og STV-valg:

- **Stemmer-siden (`View votes`):** Viser totaltallene for utstedte, avgitte og ikke stemte (inkludert totale stemmevekter på vektede avstemninger), lister opp hver stemmeberettiget velger med hvem som inviterte dem og når de ble med, markerer alle som er lagt til etter at avstemningen åpnet (**Lagt til etter åpning**), og lar deg søke eller filtrere etter **Stemt** og **Ikke stemt**.
- **Regnearkeksporter (`XLSX` og `CSV`):** Tilgjengelig via **Eksporter resultater** på **Se stemmer** eller i avstemningens **...**-meny etter at avstemningen lukkes (eller mens resultater er synlige på navngitte avstemninger). Hver fil inneholder tre seksjoner eller ark: **Avstemning** (innstillinger, åpnings- og lukketidspunkt, kvorum og totaltall for utstedte, avgitte og ikke avgitte stemmer), **Alternativer** (det beregnede resultatet) og **Stemmer** (navngitte avstemninger) eller **Velgere** (lukkede anonyme avstemninger), slik at du kan kontrollere summene direkte i Excel eller Google Regneark.
- **Manntallseksport før avstemning (`XLSX` og `CSV`):** Tilgjengelig for avstemningsadministratorer via **Eksporter manntall** i avstemningens **...**-meny på anonyme eller vektede avstemninger før resultatene er åpne, slik at en kontrollør eller en annen administrator kan gå gjennom de stemmeberettigede velgerne og konfigurerte stemmevekter før avstemningen starter. Den inneholder aldri informasjon om hvorvidt noen har stemt eller noe resultat.
- **BLT-stemmeseddeleksport (kun STV-valg):** Tilgjengelig via **Eksporter resultater** på **Se stemmer** eller i avstemningens **...**-meny etter at et STV-valg lukkes. Lister opp grupperte kandidatrangeringer uten velgeridentiteter, slik at hvem som helst kan telle opp valget på nytt i et uavhengig opptellingsverktøy for STV.

![Et lukket vektet avstemningskort med Se stemmer og Eksporter resultater i avstemningsmenyen uthevet](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Hvem som kan kontrollere

Alle som kan se resultatet av en lukket avstemning, kan åpne **Se stemmer** og laste ned dens **XLSX**- eller **CSV**-eksport (og **BLT**-eksport for STV-valg).

- **Deltakelsesstatus (hvem som har stemt):** På anonyme avstemninger vises det om hver person har stemt (`vote_cast`) først når nok ulike personer har deltatt: minst avstemningens kvorum (målt i antall velgere), ellers minst halvparten av de stemmeberettigede velgerne, og aldri færre enn tre velgere.
- **Individuelle stemmevekter:** På navngitte vektede avstemninger ser alle som kan se stemmene, hver velgers stemmevekt. På lukkede anonyme vektede avstemninger har administratorer og medlemmer samme tilgang til resultater og kontrolldata: så snart deltakelsesterskelen er nådd, ser hvert gruppemedlem, hver velger i avstemningen og hver avstemningsadmin hver velgers låste stemmevekt, slik at hvem som helst kan fungere som kontrollør og verifisere de vektede summene. Under denne terskelen ser hver velger bare sin egen stemmevekt. Besøkende som verken er gruppemedlemmer eller velgere på en offentlig avstemning, ser bare navn.
- **E-postadresser:** Vises kun til gruppeadministratorer, for å skille personer med samme navn.

<!-- translation-section: before-voting-opens -->

## Før avstemningen åpner

For formelle avstemninger, komiteer eller årsmøter bør du forberede og lagre manntallet før avstemningen starter:

1. Opprett avstemningen og velg **Lagre som utkast (åpne senere)** eller planlegg et fremtidig åpningstidspunkt i steg 3 (**Åpne og lukke**).
2. Åpne **Administrer velgere** for å kontrollere de stemmeberettigede velgerne, justere eventuelle individuelle stemmevekter og bekrefte den totale utstedte stemmevekten.
3. Åpne avstemningens **...**-meny, velg **Eksporter manntall**, og last ned **XLSX**- eller **CSV**-filen for å lagre en kopi av de stemmeberettigede velgerne og de konfigurerte stemmevektene før avstemningen starter.
4. La en kontrollør eller en annen administrator gå gjennom det eksporterte manntallet og bekrefte den totale utstedte stemmevekten.
5. Åpne avstemningen når manntallet er godkjent.

![Dialogboksen Eksporter manntall som viser nedlastingsalternativer for XLSX og CSV til gjennomgang før avstemningen](pre-vote-voter-roll.png)

På anonyme avstemninger låses anonymitet, vektet avstemning, fjerning av velgere og eksisterende stemmevekter permanent så snart avstemningen åpner. Administratorer kan fortsatt legge til velgere mens avstemningen er åpen, og kan eksportere det gjeldende manntallet når som helst før lukking; manntallet før lukking inneholder aldri informasjon om hvorvidt noen har stemt eller noe resultat.

<!-- translation-section: checking-eligibility-and-weights -->

## Kontrollere stemmeberettigelse og stemmevekter

Å kontrollere manntallet fungerer på samme måte på alle avstemninger – navngitte eller anonyme, vektede eller uvektede.

Åpne **Se stemmer** eller last ned den lukkede avstemningens **XLSX**- (eller **CSV**-) eksport, og gå gjennom **Stemmer**-arket (navngitte avstemninger) eller **Velgere**-arket (anonyme avstemninger):

- Bekreft at hver rad tilsvarer en stemmeberettiget velger, og sjekk hvem som inviterte dem og når de ble lagt til.
- Gå gjennom alle som er merket **Lagt til etter åpning** (`added_after_open = TRUE` i eksporten) for å bekrefte at sene tillegg var forventet.
- På vektede avstemninger bekrefter du hver velgers `vote_weight`. Hvis du eksporterte et manntall før avstemningen åpnet, kan du sammenligne det med eksporten etter lukking for å bekrefte at eksisterende velgeres vekter ikke ble endret.

![Stemmer-siden på en lukket anonym vektet avstemning som viser totaltall for utstedte, avgitte og ikke avgitte stemmer, Eksporter resultater, låste stemmevekter og merket Lagt til etter åpning](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Avstemme utstedte, avgitte og ikke avgitte totaltall

Avstemming av deltakelse fungerer på samme måte på tvers av alle avstemningstyper. I **XLSX**- eller **CSV**-eksporten sammenligner du **Stemmer**-arket (eller **Velgere**-arket) med oppsummeringsradene på **Avstemning**-arket:

- **Antall velgere (alle avstemninger):** Tell radene som har stemt – rader med et `cast_at`-tidsstempel på navngitte avstemninger, eller `vote_cast = TRUE` på lukkede anonyme avstemninger når deltakelsesterskelen er nådd – og radene som ikke har stemt. Bekreft at de samsvarer med `vote_count_cast` og `vote_count_uncast`, og at `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Stemmevekter (vektede avstemninger):** Summer `vote_weight` for avgitte rader og ikke avgitte rader, bekreft at de samsvarer med `vote_weight_cast` og `vote_weight_uncast`, og bekreft at `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Hvis for eksempel tre velgere med vektene `2`, `1` og `1` avgir stemme, og én velger med vekten `2` ikke stemmer, summerer velgerarket seg til `4` i avgitt vekt og `2` i ikke avgitt vekt (`6` stemmeberettigede), noe som samsvarer med `vote_weight_cast = 4`, `vote_weight_uncast = 2` og `vote_weight_eligible = 6` på **Avstemning**-arket.

<!-- translation-section: checking-the-vote-count -->

## Kontrollere stemmeopptellingen

Hvordan du kontrollerer totaltallene for alternativene på **Alternativer**-arket, avhenger av om avstemningen er navngitt, anonym eller et STV-valg.

### Navngitte avstemninger (uvektede og vektede)

Navngitte avstemninger registrerer hver velgers identitet sammen med deres valg, tidsstempler og stemmevekt på **Stemmer**-arket. Du kan telle opp hele avstemningen på nytt direkte i et regneark: beregn hvert alternativs total på nytt fra kolonnene per alternativ på **Stemmer**-arket (ved å multiplisere hvert valg med `vote_weight` på vektede avstemninger) og sammenlign totalene dine med **Alternativer**-arket.

### Anonyme avstemninger (uvektede og vektede)

Anonyme avstemninger inkluderer ikke individuelle stemmesedler i eksporter. På anonyme uvektede avstemninger lagres stemmesedler uten velgeridentiteter, tidsstempler eller innsendingsrekkefølge. På anonyme vektede avstemninger lagrer Loomio aldri individuelle vektede stemmesedler eller antall velgere per alternativ i det hele tatt – å lagre en stemmeseddel sammen med en særegen vekt (som `12.375`) eller å koble antall velgere per alternativ med vektede totaler kan avsløre hvordan bestemte velgere stemte. I stedet legges hver stemme direkte til de vektede totalene for de valgte alternativene når den sendes inn.

I stedet for å telle opp individuelle stemmesedler avstemmer du **Alternativer**-arket mot avstemningens **avgitte total** – `vote_count_cast` på uvektede avstemninger, eller `vote_weight_cast` på vektede avstemninger (sammenlignet med den vektede `score`-kolonnen):

- **Forslag og flervalg med enkeltvalg:** Summen av alternativtotalene pluss **Ingen av alternativene** (`vote_weight_none_of_the_above` på vektede avstemninger, hvis aktivert) er lik den avgitte totalen.
- **Flervalg med flere valg:** Hvert alternativs total er maksimalt lik den avgitte totalen, og summen på tvers av alle alternativer ligger mellom `choice_count_min × cast total` og `choice_count_max × cast total`.
- **Prikkavstemning:** Summen på tvers av alle alternativer er maksimalt `points_per_voter × cast total`.
- **Vurderingsavstemning:** Hvert alternativs totale poengsum ligger mellom `score_min × cast total` og `score_max × cast total` (og på vektede avstemninger ligger det vektede gjennomsnittet `average` mellom `score_min` og `score_max`).
- **Rangering:** Når hver velger rangerer samme antall alternativer `n`, er summen på tvers av alle alternativer lik `cast total × n × (n + 1) ÷ 2`.

For å fortsette det vektede eksempelet over: Hvis `vote_weight_cast` er `4` på et forslag, vil de vektede stemmene fordelt på Enig, Uenig og Avstår på **Alternativer**-arket summere seg til `4`.

### STV-valg

[STV-valg](/en/user_manual/polls/stv) er alltid uvektede og kan telles opp uavhengig fra eksporterte stemmesedler:

1. Velg **Eksporter resultater** på **Se stemmer** eller i avstemningens **...**-meny og last ned **BLT**-eksporten. BLT-filen lister opp kandidatrangeringer gruppert etter identisk mønster med antall stemmesedler, uten velgeridentiteter, stemmeseddel-ID-er eller innsendingsrekkefølge.
2. Bekreft at summen av antall stemmesedler i BLT-filen er lik `vote_count_cast` på **Avstemning**-arket.
3. Last inn BLT-filen i et uavhengig opptellingsverktøy for STV konfigurert med samme antall plasser, opptellingsmetode (Scottish STV eller Meek STV) og kvote (Droop eller Hare) for å kontrollere de valgte kandidatene og overføringene runde for runde.

<!-- translation-section: scope-of-audit -->

## Hva en Loomio-kontroll beviser og ikke beviser

En Loomio-kontroll lar administratorer og medlemmer uavhengig verifisere:

- hvem som var stemmeberettiget, hvem som inviterte dem, og om noen ble lagt til etter åpning;
- de eksakte stemmevektene som ble låst for hver velger;
- at antall utstedte, avgitte og ikke avgitte velgere og stemmevekter stemmer overens;
- at totalene per alternativ og kvorumberegningene stemmer overens med avgitt deltakelse; og
- for STV-valg, at en uavhengig ny opptelling av de eksporterte BLT-rangeringene gir de samme vinnerne.

På anonyme avstemninger gir Loomio skille på applikasjonsnivå mellom velgeridentiteter og innsendte valg. Det gir ikke kryptografiske bevis (slik som ende-til-ende-verifiserbare kvitteringer) som beskytter mot en serveroperatør med direkte tilgang til databasen, sikkerhetskopier eller kjørende kode. Organisasjoner med lovpålagte krav om kryptografisk verifisering trenger et stemmesystem bygget spesielt for den modellen.
