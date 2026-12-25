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
  introduction: 2898db89183dbdb2
  how-anonymous-voting-protects-voters: 22703912fc318064
  while-voting-is-open: a8a988ca32c45855
  votes-cannot-be-changed: 15e9cde930838df7
  why-anonymous-votes-do-not-have-reasons: 94777a15eda9760a
  results-and-exports: d5113c2e951a7a48
  participation-verification: b7660728e1f4c3f7
  reminders: 3e87d6a3ca2d871f
  what-coordinators-and-administrators-can-see: a6777712b51b69f4
  limits-of-anonymous-voting: ceef72cc67c32870
  questions: 4bca2844ca6809d2
  can-a-coordinator-see-how-i-voted: 90a16be0fa2c6d7a
  can-i-see-my-vote-after-submitting-it: 8d7318bc2f0c060d
  can-i-change-or-withdraw-my-vote: 249333446f396a7d
  will-i-receive-an-email-confirming-my-vote: e4a783d59d7585e4
  does-a-public-poll-reveal-more-information: 2499f371b66fbc0d
  is-anonymous-voting-suitable-for-every-election: 9226104e8d691aea
title: Anonym stemmeafgivning
title_source: 1bc4567506ad4d51
title_generated: 45d344b741697a5e
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonym stemmeafgivning

Anonym stemmeafgivning, også kendt som blind stemmeafgivning, holder registreringen af, hvem der har stemt, adskilt fra selve stemmerne. Når afstemningen er lukket, kan alle, der kan se resultatet, se, hvem der deltog, men ingen, der bruger Loomio, kan knytte en stemme til den person, der afgav den.

Denne side forklarer, hvordan anonym stemmeafgivning fungerer, hvilke oplysninger der gemmes, og hvilke begrænsninger beskyttelsen har.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Sådan beskytter anonym stemmeafgivning vælgerne

En anonym afstemning gemmer to adskilte sæt registreringer:

| Deltagelsesregistreringer | Afgivne stemmer |
| --- | --- |
| Hvem der har stemmeret | De valgte muligheder eller point |
| Hvem der blev inviteret, og af hvem | Den afstemning, stemmen tilhører |
| Om hver stemmeberettiget person har stemt | Intet navn eller nogen brugerkonto |
| Ingen valgte muligheder eller point | Ingen forbindelse til en deltagelsesregistrering |

Intet fælles ID forbinder disse registreringer. Afgivne stemmer indeholder heller ikke tidspunkter for stemmeafgivelse, invitationsoplysninger, begrundelser, vedhæftninger eller andre metadata, der kan identificere en vælger.

Denne adskillelse sker, når stemmen gemmes – den bygger ikke blot på at skjule navne i brugerfladen.

![Indstillingen Anonym stemmeafgivning ved oprettelse af en afstemning](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Mens afstemningen er åben

Resultatet er skjult for alle, indtil afstemningen lukkes, også trådadmins, gruppeadmins og instansadmins.

Når nogen stemmer:

- gemmes stemmen uden personens navn eller deltagelsesregistrering;
- markeres personens deltagelsesregistrering som havende stemt;
- oprettes der ingen stemmehændelse, notifikation, e-mail, kommentar eller aktivitetspost;
- returneres der ingen kopi af personens valg efter stemmeafgivelsen; og
- bekræfter skærmen kun, at stemmen blev registreret.

![En åben anonym afstemning, der bekræfter, at din stemme blev registreret med skjulte resultater, indtil afstemningen lukker](anonymous_vote_recorded.png)

Deltagelsesregistreringen gemmer ikke det præcise tidspunkt, hvor en person stemte, og afgivne stemmer sorteres ikke efter tidspunktet for stemmeafgivelsen.

<!-- translation-section: votes-cannot-be-changed -->

## Stemmer kan ikke ændres

Hver stemmeberettiget person kan stemme én gang. En afgivet anonym stemme kan ikke ses igen, ændres, trækkes tilbage eller erstattes – heller ikke af en admin.

Hvis en person kunne hente eller erstatte sin stemme, ville det kræve en forbindelse mellem personen og stemmen, som anonym stemmeafgivning bevidst undgår.

Gennemgå dine valg grundigt, før du afgiver din stemme.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Hvorfor anonyme stemmer ikke har begrundelser

Anonyme stemmer kan ikke indeholde en begrundelse eller en vedhæftning. Begrundelser kan indeholde navne, personlige oplysninger, skrivemønstre eller omtaler, der identificerer vælgeren, og kan gøre det lettere at genkende enkelte stemmer i resultatet.

Deltagere kan stadig diskutere afstemningen i dens tråd. Disse kommentarer er almindelige bidrag med navn og er ikke knyttet til en anonym stemme.

<!-- translation-section: results-and-exports -->

## Resultat og eksport

Når afstemningen er lukket, beregner Loomio resultatet ud fra de adskilte stemmer og viser de samlede tal for den pågældende afstemningstype.

Loomio offentliggør ikke stemme-ID'er, rækkefølgen af stemmeafgivelsen eller tidspunkter for stemmeafgivelsen. CSV- og XLSX-eksporter af afstemninger indeholder samlede resultater og listen over stemmeberettigede vælgeres deltagelse frem for en række for hver stemme. Den eneste undtagelse er et lukket STV-valg, som også kan eksporteres i BLT-format til genoptælling. En BLT-eksport viser rangordningerne af kandidaterne (grupperet, når flere stemmesedler er ens) uden vælgernes identitet eller metadata om stemmesedlerne. Se [Kontrol af afstemningsresultater](/en/user_manual/polls/auditing_results) for trin-for-trin-instruktioner til verificering.

Når [vægtet afstemning](/en/user_manual/polls/weighted_voting) også er aktiveret for en anonym afstemning, kan du justere individuelle stemmevægte eller fjerne vælgere under **Administrer vælgere**, før afstemningen åbner. Når afstemningen åbner, låses stemmevægtene permanent, og hver afgivet stemme lægges direkte til de vægtede totaler for hver mulighed i stedet for at blive gemt som en enkelt stemmeseddel; vælgere, der tilføjes, mens afstemningen er åben, får deres aktuelle stemmevægt i gruppen (eller `1`, hvis de ikke er medlem af gruppen). Når afstemningen er lukket, viser resultatet kun de vægtede totaler uden antal vælgere pr. mulighed.

En anonym afstemning kan ikke genåbnes, når den er lukket.

<!-- translation-section: participation-verification -->

## Hvem deltog

Når en anonym afstemning er lukket, kan alle, der kan se resultatet, se, hvem der deltog. Ingen kan se dette, mens afstemningen er åben.

Vælg **Se stemmer** for at se listen. Den viser altid, hvem der havde stemmeret, og viser aldrig, hvordan eller hvornår nogen stemte. Om hver person har stemt, vises kun, hvis tilstrækkeligt mange deltog: mindst afstemningens kvorum (hvis det er angivet), ellers mindst halvdelen af de stemmeberettigede vælgere, og aldrig færre end tre stemmer.

![Deltagelseslisten Se stemmer i en lukket anonym afstemning, der viser stemmeberettigede vælgere uden at afsløre deres valg](anonymous_view_votes.png)

Gruppens medlemmer og afstemningens vælgere kan også se, hvornår hver person blev medlem af gruppen, og hvem der inviterede dem. Gruppeadmins kan desuden se e-mailadresser for at kunne skelne mellem personer med samme navn. I lukkede vægtede anonyme afstemninger, når deltagelsestærsklen er nået, ser gruppens medlemmer, afstemningens vælgere og afstemningens admins alle hver vælgers låste stemmevægt, så alle i gruppen kan verificere de vægtede summer; under denne tærskel ser hver vælger kun sin egen stemmevægt.

Da alle, der kan se resultatet, kan se, hvem der stemte, kan et ensidigt resultat afsløre, hvordan folk stemte. Hvis alle stemmer for eksempel er Enig, var alle, der stemte, enige.

Admins kan tilføje stemmeberettigede vælgere før eller mens afstemningen er åben, også efter at andre har stemt. Vælgere kan kun fjernes fra en anonym afstemning, før afstemningen åbner.

<!-- translation-section: reminders -->

## Påmindelser

Ved en anonym afstemning, der varer mindst 24 timer, modtager stemmeberettigede personer, der ikke har stemt, én automatisk påmindelse i løbet af de sidste 24 timer.

Loomio vælger udelukkende modtagerne ud fra deltagelsesregistreringerne uden at kontrollere de afgivne stemmer.

Afstemninger med en stemmeperiode på under 24 timer sender ikke denne automatiske påmindelse.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Hvad admins kan se

Via appen kan en trådadmin, gruppeadmin eller instansadmin muligvis se:

- afstemningen og dens stemmeberettigede vælgere;
- om hver stemmeberettiget person har stemt (når rollen giver adgang, og tilstrækkeligt mange har stemt); og
- det samlede resultat, når afstemningen er lukket.

De kan ikke bruge appen til at se:

- hvilke valg der tilhører en person;
- enkelte stemmer eller stemmemønstre;
- hvornår en stemme blev afgivet; eller
- en begrundelse, vedhæftning, hændelse eller notifikation knyttet til en stemme.

<!-- translation-section: limits-of-anonymous-voting -->

## Begrænsninger ved anonym stemmeafgivning

Anonym stemmeafgivning forhindrer Loomio-brugere i at knytte en stemme til en vælger. Det er ikke en kryptografisk beskyttelse mod en serveroperatør, der kan undersøge databasen, sikkerhedskopier, serverlogfiler, proceshukommelse, netværkstrafik eller ændret kode.

Selve resultatet kan også give fingerpeg. En lille gruppe, en enstemmig afstemning, en unik kombination af valg, særlige eller store stemmevægte eller kommentarer delt uden for afstemningen kan gøre det lettere at udlede, hvad en person har stemt.

Overvej gruppens størrelse, og hvor følsom beslutningen er, før du baserer dig på anonym stemmeafgivning på applikationsniveau.

<!-- translation-section: questions -->

## Spørgsmål

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Kan nogen se, hvad jeg stemte?

Nej. Ingen, der bruger Loomio, kan knytte dig til din stemme. Når tilstrækkeligt mange har stemt, kan alle, der kan se resultatet, se, om du deltog. Indtil denne grænse er nået, er det også skjult, om du har stemt.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Kan jeg se min stemme, efter jeg har afgivet den?

Nej. Loomio bekræfter, at din stemme er registreret, og fjerner dine valg fra skærmen. Din stemme kan ikke hentes frem uden at oprette den forbindelse, som anonym afstemning undgår.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Kan jeg ændre eller trække min stemme tilbage?

Nej. Da der ikke er nogen forbindelse mellem dig og din stemme, kan Loomio ikke identificere, hvilken stemme der skal ændres eller fjernes.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Modtager jeg en e-mail, der bekræfter min stemme?

Nej. Når du stemmer, vises der kun en bekræftelse på skærmen, og registreringen af din deltagelse opdateres. Der sendes ingen e-mail og oprettes ingen notifikation eller aktivitetspost.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Afslører en offentlig afstemning flere oplysninger?

Når en offentlig afstemning er lukket, kan alle se resultatet, og hvem der deltog. De kan ikke se individuelle stemmer eller oplysninger om medlemskab og invitationer.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Er anonym afstemning egnet til alle valg?

Nej. Den holder vælgere og stemmer adskilt på applikationsniveau. Valg, der kræver beskyttelse mod serveroperatører eller uafhængig kryptografisk verifikation, har brug for et system, der er bygget til disse krav.
