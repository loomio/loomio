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
  introduction: 6ca5435f946b64ca
  before-voting-opens: af1bfda039b36fd0
  who-can-audit: 3a94450b68b02b99
  named-polls: 5642a58d0c19dee9
  anonymous-unweighted-polls: f95c040fbd32da9e
  anonymous-weighted-polls: 56c9620a95e8cdd6
  stv-elections: 6a2635aee175cc69
  scope-of-audit: d9d860a06e6965d2
  auditing-tools: be1a2cd88fe9c04b
title: Kontrollere avstemningsresultater
title_source: e2e498696f185576
title_generated: afe35f00feb779db
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Kontrollere avstemningsresultater

<!-- seo-description: Slik kontrollerer du stemmeberettigede velgere, låste stemmevekter, deltakelsestall og resultater for navngitte, anonyme, vektede avstemninger og STV-valg i Loomio. -->

Loomio gir medlemmer og administratorer innebygde verktøy for å sjekke hvem som var stemmeberettiget, bekrefte at totaltallene for utstedte, avgitte og ikke avgitte stemmer stemmer overens, og verifisere publiserte resultater.

Hvor langt en kontroll kan gå, avhenger av om avstemningen er navngitt eller [anonym](/en/user_manual/polls/anonymous_voting), om [vektet avstemning](/en/user_manual/polls/weighted_voting) er aktivert, og om avstemningen er et [STV-valg](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Kontrollverktøy

De fleste kontroller bruker to steder i Loomio – **Stemmer**-siden og avstemningens regnearkeksporter – i tillegg til to valgfrie eksporter for gjennomgang før avstemning og STV-valg:

- **Stemmer-siden (`View votes`):** Viser totaltallene for utstedte, avgitte og ikke stemte (inkludert totale stemmevekter på vektede avstemninger), lister opp hver stemmeberettiget velger med hvem som inviterte dem og når de ble med, markerer alle som er lagt til etter at avstemningen åpnet (**Lagt til etter åpning**), og lar deg søke eller filtrere etter **Stemt** og **Ikke stemt**.
- **Regnearkeksporter (`XLSX` og `CSV`):** Tilgjengelig fra **Se stemmer** eller avstemningsmenyen etter at avstemningen lukkes (eller mens resultater er synlige på navngitte avstemninger). Hver fil inneholder tre seksjoner eller ark: **Avstemning** (innstillinger, åpnings- og lukketidspunkt, kvorum og totaltall for utstedte, avgitte og ikke avgitte stemmer), **Alternativer** (det beregnede resultatet) og **Stemmer** (navngitte avstemninger) eller **Velgere** (lukkede anonyme avstemninger), slik at du kan kontrollere summene direkte i Excel eller Google Regneark.
- **Manntallseksport før avstemning (`XLSX` og `CSV`):** Tilgjengelig for avstemningsadministratorer i **Administrer velgere** før en avstemning lukkes, slik at en kontrollør eller en annen administrator kan gå gjennom de stemmeberettigede velgerne og konfigurerte stemmevekter før avstemningen starter. Den inneholder aldri informasjon om hvorvidt noen har stemt eller noe resultat.
- **BLT-stemmeseddeleksport (kun STV-valg):** Tilgjengelig fra **Se stemmer** eller avstemningsmenyen etter at et STV-valg lukkes. Lister opp grupperte kandidatrangeringer uten velgeridentiteter, slik at hvem som helst kan telle opp valget på nytt i et uavhengig opptellingsverktøy for STV.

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
2. Åpne **Administrer velgere** for å kontrollere de stemmeberettigede velgerne og justere eventuelle individuelle stemmevekter.
3. Velg **Eksporter manntall (XLSX)** eller **Eksporter manntall (CSV)** for å lagre en kopi av de stemmeberettigede velgerne og de konfigurerte stemmevektene før avstemningen starter.
4. La en kontrollør eller en annen administrator gå gjennom det eksporterte manntallet og bekrefte den totale utstedte stemmevekten.
5. Åpne avstemningen når manntallet er godkjent.

På anonyme avstemninger låses anonymitet, vektet avstemning, fjerning av velgere og eksisterende stemmevekter permanent så snart avstemningen åpner. Administratorer kan fortsatt legge til velgere mens avstemningen er åpen, og kan eksportere det gjeldende manntallet når som helst før lukking; manntallet før lukking inneholder aldri informasjon om hvorvidt noen har stemt eller noe resultat.

<!-- translation-section: named-polls -->

## Kontrollere navngitte avstemninger

Navngitte avstemninger registrerer hver velgers identitet sammen med deres valg, tidsstempler og stemmevekt.

1. Last ned **XLSX**- (eller **CSV**-) eksporten etter at avstemningen lukkes.
2. På **Stemmer**-arket bekrefter du at hver rad tilsvarer en stemmeberettiget velger, og kontrollerer deres `vote_weight` (for vektede avstemninger).
3. Tell rader med et `cast_at`-tidsstempel og bekreft at totalen samsvarer med `vote_count_cast` på **Avstemning**-arket. For vektede avstemninger summerer du `vote_weight` for rader som har stemt og ikke stemt, og bekrefter at de samsvarer med `vote_weight_cast` og `vote_weight_uncast`.
4. Beregn totalen for hvert alternativ på nytt direkte fra kolonnene per alternativ på **Stemmer**-arket (ved å multiplisere hvert valg med `vote_weight` for vektede avstemninger) og sammenlign med **Alternativer**-arket.

<!-- translation-section: anonymous-unweighted-polls -->

## Kontrollere anonyme uvektede avstemninger

Anonyme uvektede avstemninger lagrer frakoblede stemmesedler uten velgeridentiteter, tidsstempler eller innsendingsrekkefølge. Eksporter inkluderer deltakelseslisten og samlede totaler per alternativ, uten individuelle stemmesedler.

1. Last ned **XLSX**- (eller **CSV**-) eksporten etter at avstemningen lukkes.
2. På **Velgere**-arket bekrefter du det stemmeberettigede manntallet og sjekker eventuelle velgere merket `added_after_open`.
3. Når deltakelsesterskelen er nådd, teller du rader med `vote_cast = TRUE` og `vote_cast = FALSE` og verifiserer at de samsvarer med `vote_count_cast`, `vote_count_uncast` og `vote_count_eligible` på **Avstemning**-arket.
4. På **Alternativer**-arket avstemmer du totalene per alternativ mot `vote_count_cast`:
   - **Forslag** og **flervalg med enkeltvalg:** Summen av antall stemmer per alternativ pluss **Ingen av alternativene** (hvis aktivert) er lik `vote_count_cast`.
   - **Flervalg med flere valg:** Antallet for hvert alternativ er høyst `vote_count_cast`, og det totale antallet valg ligger innenfor avstemningens minimums- og maksimumsgrenser for valg multiplisert med `vote_count_cast`.
   - **Prikkavstemning:** Totalt antall poeng på tvers av alle alternativer er høyst `points_per_voter × vote_count_cast`.
   - **Vurderingsavstemning:** Totalpoengsummen for hvert alternativ ligger mellom `score_min × vote_count_cast` og `score_max × vote_count_cast`.
   - **Rangering:** Når hver velger rangerer samme antall alternativer `n`, er totalt antall poeng på tvers av alle alternativer lik `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Kontrollere anonyme vektede avstemninger

På anonyme vektede avstemninger lagrer Loomio aldri individuelle vektede stemmesedler eller antall velgere per alternativ. Å lagre en stemmeseddel sammen med en særpreget stemmevekt (som `12.375`) eller å kombinere antall velgere per alternativ med vektede totaler kan avsløre hvordan bestemte velgere stemte. I stedet legges hver stemme direkte til de vektede totalene for de valgte alternativene når den sendes inn.

1. Sammenlign manntallet fra før åpning (hvis det ble eksportert før avstemningen åpnet) mot **Velgere**-arket i den lukkede **XLSX**- eller **CSV**-eksporten for å bekrefte at eksisterende stemmevekter ikke ble endret, og identifisere eventuelle velgere lagt til etter åpning (`added_after_open = TRUE`).
2. På **Velgere**-arket verifiserer du både antall velgere og vektsummer:
   - Tell rader med `vote_cast = TRUE` og `vote_cast = FALSE` mot `vote_count_cast` og `vote_count_uncast` på **Avstemning**-arket.
   - Summer `vote_weight` der `vote_cast = TRUE` og bekreft at det er lik `vote_weight_cast`.
   - Summer `vote_weight` der `vote_cast = FALSE` og bekreft at det er lik `vote_weight_uncast`.
   - Bekreft at `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. På **Alternativer**-arket avstemmer du den vektede `score`-kolonnen mot `vote_weight_cast`:
   - **Forslag** og **flervalg med enkeltvalg:** Summen av vektede poengsummer per alternativ pluss `vote_weight_none_of_the_above` (hvis aktivert) er lik `vote_weight_cast`.
   - **Flervalg med flere valg:** Den vektede poengsummen for hvert alternativ er høyst `vote_weight_cast`, og summen av vektede poengsummer per alternativ ligger innenfor `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Prikkavstemning:** Summen av vektede poengsummer per alternativ er høyst `points_per_voter × vote_weight_cast`.
   - **Vurderingsavstemning:** Det vektede `average` for hvert alternativ ligger mellom `score_min` og `score_max`, og dets vektede `score` ligger mellom `score_min × vote_weight_cast` og `score_max × vote_weight_cast`.
   - **Rangering:** Når hver velger rangerer samme antall alternativer `n`, er summen av vektede poengsummer per alternativ lik `vote_weight_cast × n × (n + 1) ÷ 2`.

Hvis for eksempel tre velgere med stemmevektene `2`, `1` og `1` stemmer på et forslag (og én velger med stemmevekt `2` ikke stemmer), summerer **Velgere**-arket seg til `4` i avgitt stemmevekt og `2` i ikke avgitt stemmevekt (`6` stemmeberettiget), og de vektede stemmene på **Alternativer**-arket fordelt på Enig, Uenig og Avstår summerer seg til `4`.

<!-- translation-section: stv-elections -->

## Kontrollere STV-valg

[STV-valg](/en/user_manual/polls/stv) er alltid uvektede og kan kontrolleres i to steg: verifiser manntallet, og tell deretter opp stemmesedlene på nytt uavhengig.

1. Last ned **XLSX**- (eller **CSV**-) eksporten og sjekk **Velgere**-arket (eller **Stemmer**-arket for navngitte valg) for å bekrefte stemmeberettigelse og verifisere at `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Last ned **BLT**-eksporten fra **Se stemmer** eller avstemningsmenyen. BLT-filen lister opp kandidatrangeringer gruppert etter identisk mønster med antall stemmesedler, uten velgeridentiteter, stemmeseddel-ID-er eller innsendingsrekkefølge.
3. Bekreft at summen av antall stemmesedler i BLT-filen er lik `vote_count_cast` på **Avstemning**-arket.
4. Last inn BLT-filen i et uavhengig STV-opptellingsverktøy konfigurert med samme antall plasser, opptellingsmetode (Scottish STV eller Meek STV) og kvote (Droop eller Hare) for å verifisere de valgte kandidatene og overføringene runde for runde.

<!-- translation-section: scope-of-audit -->

## Hva en Loomio-kontroll beviser og ikke beviser

En Loomio-kontroll lar administratorer og medlemmer uavhengig verifisere:

- hvem som var stemmeberettiget, hvem som inviterte dem, og om noen ble lagt til etter åpning;
- de eksakte stemmevektene som ble låst for hver velger;
- at antall utstedte, avgitte og ikke avgitte velgere og stemmevekter stemmer overens;
- at totalene per alternativ og kvorumberegningene stemmer overens med avgitt deltakelse; og
- for STV-valg, at en uavhengig ny opptelling av de eksporterte BLT-rangeringene gir de samme vinnerne.

På anonyme avstemninger gir Loomio skille på applikasjonsnivå mellom velgeridentiteter og innsendte valg. Det gir ikke kryptografiske bevis (slik som ende-til-ende-verifiserbare kvitteringer) som beskytter mot en serveroperatør med direkte tilgang til databasen, sikkerhetskopier eller kjørende kode. Organisasjoner med lovpålagte krav om kryptografisk verifisering trenger et stemmesystem bygget spesielt for den modellen.
