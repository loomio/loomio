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
  introduction: 777180e9182a1800
  how-anonymous-voting-protects-voters: d3e6b67d97675b31
  while-voting-is-open: 51b81ca0eb9261f0
  votes-cannot-be-changed: b9f263f8ab80980b
  why-anonymous-votes-do-not-have-reasons: debca661221b57d3
  results-and-exports: 4567ab193d7cdde6
  participation-verification: a6f109caa69985be
  reminders: e17e0f0c3511d637
  what-coordinators-and-administrators-can-see: 3c1a25ce8cc4aee2
  limits-of-anonymous-voting: 63c883af93685405
  questions: 66c12a0491f24a40
  can-a-coordinator-see-how-i-voted: caaf9d255e09ece8
  can-i-see-my-vote-after-submitting-it: a23c887143b45b0c
  can-i-change-or-withdraw-my-vote: 8754afbb7ac71df6
  will-i-receive-an-email-confirming-my-vote: c7134cd5a24a9819
  does-a-public-poll-reveal-more-information: 23b9cf0172fa6825
  is-anonymous-voting-suitable-for-every-election: 320675bd536c1f68
title: Anonym stemmegivning
title_source: 1bc4567506ad4d51
title_generated: 73b217a487dfed7d
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonym stemmegivning

Anonym stemmegivning, også kjent som blind stemmegivning, holder oversikten over hvem som har stemt, atskilt fra selve stemmene. Etter at avstemningen er lukket, kan alle som kan se resultatet, se hvem som deltok, men ingen som bruker Loomio, kan knytte en stemme til personen som avga den.

Denne siden forklarer hvordan anonym stemmegivning fungerer, hvilken informasjon som lagres, og hvilke begrensninger denne beskyttelsen har.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Hvordan anonym stemmegivning beskytter velgere

En anonym avstemning lagrer to atskilte sett med opplysninger:

| Opplysninger om deltakelse | Avgitte stemmer |
| --- | --- |
| Hvem som har stemmerett | De valgte alternativene eller poengsummene |
| Hvem som ble invitert, og av hvem | Avstemningen stemmen tilhører |
| Om hver person med stemmerett har stemt | Ingen navn eller brukerkonto |
| Ingen valgte alternativer eller poengsummer | Ingen kobling til opplysninger om deltakelse |

Ingen felles ID knytter disse opplysningene sammen. Avgitte stemmer inneholder heller ikke tidspunkt for innsending, invitasjonsdetaljer, stemmebegrunnelser, vedlegg eller andre metadata som kan identifisere en velger.

Dette skillet opprettes når stemmen lagres – det bygger ikke bare på å skjule navn i grensesnittet.

![Innstillingen Anonym stemmegivning når du oppretter en avstemning](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Mens avstemningen er åpen

Resultatet er skjult for alle til avstemningen lukkes, også for trådadministratorer, gruppeadministratorer og instansadministratorer.

Når noen stemmer:

- lagres stemmen uten navn eller opplysninger om deltakelse;
- markeres det i opplysningene om deltakelse at personen har stemt;
- opprettes det ingen stemmehendelse, varsel, e-post, kommentar eller aktivitetsoppføring;
- returneres det ingen kopi av valgene etter innsending; og
- bekrefter skjermen bare at stemmen ble registrert.

![En åpen anonym avstemning som bekrefter at stemmen din ble registrert, med skjulte resultater til avstemningen lukkes](anonymous_vote_recorded.png)

Opplysningene om deltakelse inneholder ikke det nøyaktige tidspunktet da en person stemte, og avgitte stemmer sorteres ikke etter innsendingsdato og -klokkeslett.

<!-- translation-section: votes-cannot-be-changed -->

## Stemmer kan ikke endres

Hver person med stemmerett kan stemme én gang. En avgitt anonym stemme kan ikke vises, endres, trekkes tilbake eller erstattes – heller ikke av en administrator.

Hvis noen skulle kunne hente frem eller erstatte stemmen sin, ville det kreve en kobling mellom personen og stemmen. Anonym stemmegivning er laget for å unngå denne koblingen.

Se nøye gjennom valgene dine før du sender inn stemmen.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Hvorfor anonyme stemmer ikke har begrunnelser

Anonyme stemmer kan ikke inneholde en stemmebegrunnelse eller et vedlegg. Begrunnelser kan inneholde navn, personopplysninger, skrivemønstre eller omtaler som identifiserer velgeren, og kan gjøre det lettere å skille ut enkeltstemmer fra resultatet.

Deltakere kan fortsatt diskutere avstemningen i tråden den tilhører. Disse kommentarene er vanlige bidrag med navn og er ikke knyttet til en anonym stemme.

<!-- translation-section: results-and-exports -->

## Resultat og eksport

Etter at avstemningen er lukket, beregner Loomio resultatet fra stemmene som er atskilt fra velgerne, og viser de samlede tallene for den aktuelle avstemningstypen.

Loomio publiserer ikke stemme-ID-er, innsendingsrekkefølge eller innsendingsdato og -klokkeslett. CSV- og XLSX-eksporter av avstemninger inneholder samlede resultat og deltakerlisten over velgere med stemmerett i stedet for en rad for hver stemme. Det eneste unntaket er et lukket STV-valg, som også kan eksporteres i BLT-format for ny opptelling. En BLT-eksport viser rangeringene av kandidatene (gruppert når flere stemmesedler er like) uten velgernes identitet eller metadata om stemmesedlene. Se [Kontrollere avstemningsresultat](/en/user_manual/polls/auditing_results) for trinnvise instruksjoner for verifisering.

Når [vektet avstemning](/en/user_manual/polls/weighted_voting) også er aktivert for en anonym avstemning, kan du justere individuelle vekter eller fjerne velgere i **Administrer velgere** før avstemningen åpner. Så snart avstemningen åpner, låses stemmevektene permanent, og hver innsending legges direkte til de vektede totalene for hvert alternativ i stedet for å lagres som en individuell stemmeseddel; eventuelle velgere som legges til mens avstemningen er åpen, får sin gjeldende stemmevekt i gruppen (eller `1` hvis de ikke er medlem av gruppen). Etter at avstemningen er lukket, viser resultatet bare vektede totaler, uten antall velgere per alternativ.

En anonym avstemning kan ikke gjenåpnes etter at den er lukket.

<!-- translation-section: participation-verification -->

## Hvem som deltok

Etter at en anonym avstemning er lukket, kan alle som kan se resultatet, se hvem som deltok. Ingen kan se dette mens avstemningen er åpen.

Velg **Se stemmer** for å se listen. Den viser alltid hvem som hadde stemmerett, og viser aldri hvordan eller når noen stemte. Om hver person har stemt, vises bare hvis nok personer har deltatt: minst avstemningens kvorum (hvis angitt), ellers minst halvparten av velgerne med stemmerett, og aldri færre enn tre stemmer.

![Deltakerlisten Se stemmer i en lukket anonym avstemning som viser velgere med stemmerett uten å avsløre valgene deres](anonymous_view_votes.png)

Gruppemedlemmer og avstemningens velgere ser også når hver person ble med i gruppen, og hvem som inviterte dem. Gruppeadministratorer ser også e-postadresser, slik at de kan skille mellom personer med samme navn. I lukkede vektede anonyme avstemninger, når deltakelsesgrensen er nådd, ser gruppemedlemmer, avstemningens velgere og avstemningens administratorer den låste vekten til hver velger, slik at alle i gruppen kan verifisere de vektede summene; under denne grensen ser hver velger bare sin egen vekt.

Fordi alle som kan se resultatet, kan se hvem som stemte, kan et ensidig resultat avsløre hvordan folk stemte. Hvis for eksempel alle stemmene er Enig, var alle som stemte, enige.

Administratorer kan legge til velgere med stemmerett før eller mens avstemningen er åpen, selv etter at andre har stemt. Velgere kan bare fjernes fra en anonym avstemning før avstemningen åpner.

<!-- translation-section: reminders -->

## Påminnelser

For en anonym avstemning som varer i minst 24 timer, får personer med stemmerett som ikke har stemt, én automatisk påminnelse i løpet av de siste 24 timene.

Loomio velger mottakere bare ut fra opplysningene om deltakelse, uten å kontrollere avgitte stemmer.

Avstemninger med en stemmeperiode på under 24 timer sender ikke denne automatiske påminnelsen.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Hva administratorer kan se

I applikasjonen kan en trådadministrator, gruppeadministrator eller instansadministrator ha tilgang til å se:

- avstemningen og velgerne som har stemmerett;
- om hver person med stemmerett har stemt (når rollen deres gir tilgang og nok personer har stemt); og
- samlede resultat etter at avstemningen er lukket.

De kan ikke bruke applikasjonen til å se:

- hvilke valg som tilhører en person;
- enkeltstemmer eller stemmemønstre;
- når en stemme ble sendt inn; eller
- en stemmebegrunnelse, et vedlegg, en hendelse eller et varsel knyttet til en stemme.

<!-- translation-section: limits-of-anonymous-voting -->

## Begrensninger ved anonym stemmegivning

Anonym stemmegivning hindrer Loomio-brukere i å knytte en stemme til en velger. Det gir ikke kryptografisk beskyttelse mot en serveroperatør som kan undersøke databasen, sikkerhetskopier, serverlogger, prosessminne, nettverkstrafikk eller endret kode.

Selve resultatet kan også gi ledetråder. En liten gruppe, en enstemmig avstemning, en unik kombinasjon av valg, særegne eller store stemmevekter eller kommentarer delt utenfor avstemningen kan gjøre det lettere å utlede hva en person stemte.

Vurder størrelsen på gruppen og hvor sensitiv beslutningen er, før du baserer deg på anonym stemmegivning på applikasjonsnivå.

<!-- translation-section: questions -->

## Spørsmål

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Kan noen se hva jeg stemte?

Nei. Ingen som bruker Loomio, kan knytte deg til stemmen din. Når nok personer har stemt, kan alle som kan se resultatet, se om du deltok. Før denne terskelen er nådd, er også opplysningen om hvorvidt du har stemt, skjult.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Kan jeg se stemmen min etter at jeg har sendt den inn?

Nei. Loomio bekrefter at stemmen din er registrert og fjerner valgene dine fra skjermen. Stemmen din kan ikke hentes frem uten å opprette koblingen som anonym stemmegivning unngår.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Kan jeg endre eller trekke tilbake stemmen min?

Nei. Fordi det ikke finnes noen kobling mellom deg og stemmen din, kan ikke Loomio identifisere hvilken stemme som skal endres eller fjernes.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Får jeg en e-post som bekrefter stemmen min?

Nei. Når du stemmer, vises bare en bekreftelse på skjermen, og oppføringen om deltakelsen din oppdateres. Det sendes ingen e-post, og det opprettes ikke noe varsel eller noen aktivitetsoppføring.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Avslører en offentlig avstemning mer informasjon?

Etter at en offentlig avstemning er lukket, kan alle se resultatet og hvem som deltok. De kan ikke se enkeltstemmer eller detaljer om medlemskap og invitasjoner.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Passer anonym stemmegivning til alle valg?

Nei. Den holder velgere og stemmer atskilt på applikasjonsnivå. Valg som krever beskyttelse mot serveroperatører eller uavhengig kryptografisk verifisering, trenger et system som er bygget for disse kravene.
