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
  introduction: f14702d6f6db8c59
  how-anonymous-voting-protects-voters: 8a0a766aa3fd1326
  while-voting-is-open: d65bad442e5d6e85
  votes-cannot-be-changed: fa8dd85251a104bd
  why-anonymous-votes-do-not-have-reasons: 3df27031552db367
  results-and-exports: 20a03a290ec9a4a3
  participation-verification: eebbc57419b4075c
  reminders: efc41cbf3628e3bf
  what-coordinators-and-administrators-can-see: 7d36ff21baab0c0a
  limits-of-anonymous-voting: 793c88a75914f180
  questions: 261aaed635a8d0f1
  can-a-coordinator-see-how-i-voted: '09e5f3e6d3adbc62'
  can-i-see-my-vote-after-submitting-it: 1324df3abf5e0cb9
  can-i-change-or-withdraw-my-vote: 7a5fba60d4f52557
  will-i-receive-an-email-confirming-my-vote: 720e07d99f35c5da
  does-a-public-poll-reveal-more-information: 0a299179dfa66106
  is-anonymous-voting-suitable-for-every-election: 57b367eef5cc56e2
title: Anonym röstning
title_source: 1bc4567506ad4d51
title_generated: d8c896284595acd4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonym röstning

Anonym röstning, även kallad blind röstning, håller uppgifterna om vilka som har röstat åtskilda från själva rösterna. När omröstningen har stängts kan alla som kan se resultatet se vilka som deltog, men ingen som använder Loomio kan koppla en röst till personen som avgav den.

Den här sidan förklarar hur anonym röstning fungerar, vilka uppgifter som sparas och vilka begränsningar skyddet har.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Så skyddar anonym röstning väljare

En anonym omröstning sparar två separata uppsättningar uppgifter:

| Deltagaruppgifter | Inlämnade röster |
| --- | --- |
| Vem som är röstberättigad | De valda alternativen eller poängen |
| Vem som bjöds in och av vem | Omröstningen som rösten tillhör |
| Om varje röstberättigad person har röstat | Inget namn eller användarkonto |
| Inga valda alternativ eller poäng | Ingen koppling till deltagaruppgifterna |

Inget gemensamt ID kopplar ihop dessa uppgifter. Inlämnade röster saknar också tidpunkt för inlämning, uppgifter om inbjudningar, anledningar till röster, bilagor och andra metadata som skulle kunna identifiera en väljare.

Uppgifterna skiljs åt när rösten sparas – skyddet bygger inte bara på att namn döljs i gränssnittet.

![Inställningen Anonym röstning när du skapar en omröstning](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Medan röstningen är öppen

Resultatet är dolt för alla tills omröstningen stängs, även för trådadmin, gruppadmin och instansadmin.

När någon röstar:

- sparas rösten utan personens namn eller deltagaruppgifter;
- markeras det i deltagaruppgifterna att personen har röstat;
- skapas ingen rösthändelse, notis, e-post, kommentar eller aktivitetspost;
- visas ingen kopia av personens val efter inlämningen; och
- bekräftar skärmen bara att rösten har registrerats.

![En öppen anonym omröstning som bekräftar att din röst har registrerats, med dolda resultat tills den stängs](anonymous_vote_recorded.png)

Deltagaruppgifterna innehåller inte den exakta tidpunkten då en person röstade, och inlämnade röster sorteras inte efter tidpunkten för inlämning.

<!-- translation-section: votes-cannot-be-changed -->

## Röster kan inte ändras

Varje röstberättigad person kan rösta en gång. En inlämnad anonym röst kan inte granskas, ändras, dras tillbaka eller ersättas – inte ens av en admin.

För att någon skulle kunna hämta eller ersätta sin röst skulle det behövas en koppling mellan personen och rösten, vilket anonym röstning avsiktligt undviker.

Kontrollera dina val noga innan du lämnar in rösten.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Därför saknar anonyma röster anledningar

Anonyma röster kan inte innehålla en anledning till rösten eller en bilaga. Anledningar kan innehålla namn, personliga uppgifter, språkliga mönster eller omnämnanden som identifierar väljaren och kan göra det lättare att urskilja enskilda röster i resultatet.

Deltagare kan fortfarande diskutera omröstningen i dess tråd. Dessa kommentarer är vanliga inlägg med namn och är inte kopplade till någon anonym röst.

<!-- translation-section: results-and-exports -->

## Resultat och exporter

När omröstningen har stängts beräknar Loomio resultatet från de fristående rösterna och visar totalsiffrorna för den typen av omröstning.

Loomio publicerar inte rösternas ID, inlämningsordning eller tidpunkter för inlämning. CSV- och XLSX-exporter av omröstningar innehåller sammanställda resultat och deltagarlistan över röstberättigade väljare i stället för en rad per röst. Det enda undantaget är ett stängt STV-val, som också kan exporteras i BLT-format för omräkning. En BLT-export visar kandidaternas rangordning (grupperad när flera valsedlar är likadana) utan väljarnas identiteter eller metadata om valsedlarna. Se [Granska resultat av omröstningar](/en/user_manual/polls/auditing_results) för steg-för-steg-instruktioner om hur du verifierar resultatet.

När [viktad röstning](/en/user_manual/polls/weighted_voting) också är aktiverad för en anonym omröstning kan du justera enskilda röstvikter eller ta bort väljare under **Hantera väljare** innan röstningen öppnar. När röstningen väl har öppnat låses röstvikterna permanent och varje inlämnad röst läggs direkt till den viktade totalsumman för respektive alternativ i stället för att lagras som en enskild valsedel; väljare som läggs till medan röstningen är öppen får sin aktuella röstvikt i gruppen (eller `1` om de inte är medlemmar i gruppen). När omröstningen har stängts visar resultatet bara viktade totalsummor, utan antal väljare per alternativ.

En anonym omröstning kan inte återöppnas efter att den har stängts.

<!-- translation-section: participation-verification -->

## Vilka som deltog

När en anonym omröstning har stängts kan alla som kan se resultatet se vilka som deltog. Ingen kan se detta medan röstningen är öppen.

Välj **Visa röster** för att se listan. Den visar alltid vilka som var röstberättigade och visar aldrig hur eller när någon röstade. Om varje person har röstat visas bara om tillräckligt många deltog: minst omröstningens kvorum (om det har angetts), annars minst hälften av de röstberättigade väljarna, och aldrig färre än tre röster.

![Deltagarlistan Visa röster i en stängd anonym omröstning som visar röstberättigade väljare utan att avslöja deras val](anonymous_view_votes.png)

Gruppens medlemmar och omröstningens väljare ser också när varje person gick med i gruppen och vem som bjöd in dem. Gruppadmin ser även e-postadresser för att kunna skilja personer med samma namn åt. I stängda viktade anonyma omröstningar, när tröskeln för deltagande har uppnåtts, ser gruppens medlemmar, omröstningens väljare och omröstningens admin varje väljares låsta röstvikt så att alla i gruppen kan verifiera de viktade summorna; under den tröskeln ser varje väljare bara sin egen röstvikt.

Eftersom alla som kan se resultatet kan se vilka som röstade kan ett ensidigt resultat avslöja hur personer röstade. Om till exempel alla röster är Håller med, höll alla som röstade med.

Admin kan lägga till röstberättigade väljare innan eller medan röstningen är öppen, även efter att andra har röstat. Väljare kan bara tas bort från en anonym omröstning innan röstningen öppnar.

<!-- translation-section: reminders -->

## Påminnelser

I en anonym omröstning som pågår i minst 24 timmar får röstberättigade personer som inte har röstat en automatisk påminnelse under de sista 24 timmarna.

Loomio väljer mottagare enbart utifrån deltagaruppgifterna, utan att kontrollera inlämnade röster.

Omröstningar med en röstningsperiod som är kortare än 24 timmar skickar inte den här automatiska påminnelsen.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Vad admin kan se

I appen kan en trådadmin, gruppadmin eller instansadmin ha möjlighet att se:

- omröstningen och dess röstberättigade väljare;
- om varje röstberättigad person har röstat (när rollen ger åtkomst och tillräckligt många har röstat); och
- sammanställda resultat efter att omröstningen har stängts.

De kan inte använda appen för att se:

- vilka val som tillhör en person;
- enskilda röster eller röstmönster;
- när en röst lämnades in; eller
- en anledning till en röst, bilaga, händelse eller notis som är kopplad till en röst.

<!-- translation-section: limits-of-anonymous-voting -->

## Begränsningar med anonym röstning

Anonym röstning hindrar Loomio-användare från att koppla en röst till en väljare. Det är inget kryptografiskt skydd mot en serveroperatör som kan granska databasen, säkerhetskopior, serverloggar, processminne, nätverkstrafik eller ändrad kod.

Resultatet i sig kan också ge ledtrådar. En liten grupp, ett enhälligt resultat, en unik kombination av val, utmärkande eller stora röstvikter eller kommentarer som delas utanför omröstningen kan göra det lättare att dra slutsatser om en persons röst.

Tänk på gruppens storlek och hur känsligt beslutet är innan du förlitar dig på anonym röstning på applikationsnivå.

<!-- translation-section: questions -->

## Frågor

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Kan någon se hur jag röstade?

Nej. Ingen som använder Loomio kan koppla dig till din röst. När tillräckligt många har röstat kan alla som kan se resultatet se om du deltog. Innan den gränsen har nåtts är även uppgiften om huruvida du har röstat dold.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Kan jag se min röst efter att jag har skickat in den?

Nej. Loomio bekräftar att din röst har registrerats och rensar dina val från skärmen. Din röst kan inte hämtas utan att skapa den koppling som anonym röstning undviker.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Kan jag ändra eller dra tillbaka min röst?

Nej. Eftersom det inte finns någon koppling mellan dig och din röst kan Loomio inte identifiera vilken röst som ska ändras eller tas bort.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Får jag ett mejl som bekräftar min röst?

Nej. När du röstar visas bara en bekräftelse på skärmen och uppgiften om ditt deltagande uppdateras. Inget mejl skickas och ingen notis eller aktivitetspost skapas.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Visar en offentlig omröstning mer information?

När en offentlig omröstning har stängts kan vem som helst se resultatet och vilka som deltog. De kan inte se enskilda röster eller uppgifter om medlemskap och inbjudningar.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Passar anonym röstning för alla val?

Nej. Den håller väljare och röster åtskilda på applikationsnivå. Val som kräver skydd mot serveroperatörer eller oberoende kryptografisk verifiering behöver ett system som är byggt för dessa krav.
