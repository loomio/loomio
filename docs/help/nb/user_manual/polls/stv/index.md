---
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  share-an-outcome: fb4f8a3fd4f4322a
  exporting-ballots: e8609ddd8913e9c6
generated:
  introduction: 8a1d1320a2886123
  when-to-use-stv: 2db70ed5a5707b4b
  creating-an-stv-election: e4c80db30ad87757
  number-of-seats: c3fa7de4821732e9
  counting-method: 075da9e1e51591a2
  quota-type: b52db267cd941bb4
  how-voting-works: 3ebcc0e94652b44b
  how-counting-works: '0899b45b9250becf'
  understanding-results: 77cc796ce14b95f9
  method-and-quota: 1a05f093ed58be47
  elected-candidates: 6048ef8cdbb7ca4b
  round-by-round-details: 71d1cafa5ae5889c
  share-an-outcome: '0158a377653ca643'
  exporting-ballots: 3ef2208b286164d0
title: Valg
title_source: 4e5c805d417e4c1e
title_generated: d0e504e5e106b98e
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# Valg

Loomios avstemningstype **Valg** bruker **enkelt overførbar stemme (STV)**, en avstemningsmetode med rangering for å velge én eller flere vinnere blant flere kandidater. I valg med flere vinnere gir metoden forholdsmessig representasjon, slik at de valgte kandidatene gjenspeiler bredden av synspunkter blant velgerne. Med én vinner fungerer den som et preferansevalg med elimineringsrunder.

<!-- translation-section: when-to-use-stv -->

## Når du bør bruke Valg

Bruk Valg når du trenger å:

- Velge en **komité, et styre eller en delegasjon** blant nominerte kandidater
- Sikre **forholdsmessig representasjon**, der mindretallsgrupper kan vinne plasser i forhold til støtten de har
- Velge **én vinner** med et preferansevalg med elimineringsrunder, der stemmer på alternativet med færrest stemmer overføres til velgernes neste valg til ett alternativ får flertall

>[!NOTE]
>STV er **ikke** det samme som Loomios [rangeringsavstemning](/en/user_manual/polls/rank). Rangering summerer poeng for alle alternativene for å gi en samlet preferanserekkefølge. STV bruker elimineringsrunder og stemmeoverføringer og fungerer for valg med både én og flere vinnere.

<!-- translation-section: creating-an-stv-election -->

## Opprett et valg

Når du starter en avstemning, velger du **Valg** som avstemningstype og legger til kandidatene som alternativer i avstemningen. Du kan tilpasse valget ved å angi **antall plasser**, **opptellingsmetode** og **kvotetype**.

I dette eksemplet velger All Hands Sailing Club tre komitémedlemmer for toårsperioder. Skjemaet forklarer rollen, viser fem kandidater og bruker skotsk STV med Droop-kvoten.

![Skjemaet for Valg som viser tre plasser, skotsk STV, Droop-kvoten og fem kandidater](form.png)

<!-- translation-section: number-of-seats -->

### Antall plasser

Hvor mange vinnere som skal velges. Antallet må være minst 1 og lavere enn antallet kandidater. Sett dette til 1 for et preferansevalg med elimineringsrunder og én vinner.

<!-- translation-section: counting-method -->

### Opptellingsmetode

Det finnes to metoder for å telle stemmene:

Skotsk STV
  : Anbefalt. Weighted Inclusive Gregory Method (WIGM), som har vært brukt i skotske lokalvalg siden 2007. Klare og enkle regler. Passer best for de fleste organisasjoner.
  
Meek STV
  : En mer presis metode der opptellingen bare kan gjøres av en datamaskin. Når en kandidat blir valgt, fortsetter Meek å overføre den delen av hver stemme kandidaten ikke trenger, til velgerens senere preferanser. Dette gjelder også stemmer kandidaten mottar senere i opptellingen. Når en kandidat blir eliminert, telles stemmene på nytt som om kandidaten aldri hadde stilt til valg. Færre stemmer går til spille enn med skotsk STV, men opptellingen kan ikke kontrolleres for hånd.

<!-- translation-section: quota-type -->

### Kvotetype

Kvoten er det minste antallet stemmer en kandidat trenger for å vinne en plass. Den kan være enten:

Droop
  : Anbefalt. Standardkvoten for STV-valg, brukt i Irland, Australia og Skottland. Det er den minste kvoten som gjør at ikke flere kandidater enn antallet plasser kan nå den. En gruppe velgere som rangerer sine egne kandidater først, vinner minst like mange plasser som antallet kvoter stemmene deres utgjør. Den beregnes slik:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : En større kvote. Grupper med mange stemmer bruker flere av dem på hver plass de vinner, slik at mindre grupper har større sannsynlighet for å vinne de siste plassene. Den beregnes slik:
    \\[ \frac{votes}{seats}\\]

I begge formlene er *votes* antallet stemmesedler som rangerer minst én kandidat.

Meek STV beregner kvoten uten avrunding, som votes ÷ (seats + 1) for Droop. Kvoten beregnes på nytt i hver runde ut fra stemmene kandidatene fortsatt har, og en kandidat må overstige kvoten for å bli valgt.
  
  >[!TIP]
  > Droop gir alltid et lavere antall stemmer enn Hare. Med 100 stemmer og fire plasser er Droop-kvoten 21 og Hare-kvoten 25. Med 100 stemmer og én plass er Droop-kvoten 51 (et flertall, mer enn 50 %) og Hare-kvoten 100, så Droop er riktig valg for valg med én vinner.

<!-- translation-section: how-voting-works -->

## Slik fungerer stemmegivningen

I dette eksemplet velger All Hands Sailing Club tre medlemmer til sin frivillighetskomité. Velgerne drar kandidatene over linjen og rangerer dem i ønsket rekkefølge:

![En STV-stemmeseddel med kandidater dratt over linjen i ønsket rekkefølge](stv-vote-in-progress.png)

- **Rangering 1** = kandidaten du foretrekker mest
- **Rangering 2** = andrevalget ditt
- Fortsett å rangere så mange kandidater du ønsker

Velgerne må rangere minst én kandidat, men trenger ikke å rangere alle kandidatene. Antallet kandidater en velger kan rangere, er ikke begrenset av antallet plasser: Selv i et valg med én vinner kan velgerne rangere reservevalg helt opp til alle kandidatene. Kandidater som ikke er rangert, får ingen støtte fra denne velgeren.

STV-avstemninger har ikke et innebygd alternativ for å avstå. Medlemmer som ønsker å avstå, kan ganske enkelt la være å stemme. Unngå å legge til «Avstår» som et kandidatalternativ med mindre du trenger å registrere dette på stemmeseddelen, fordi Loomio teller det som enhver annen kandidat: Stemmesedler som rangerer alternativet, tas med i beregningen av kvoten, og hvis nok velgere rangerer det først, kan det bli stående lenger enn eller slå andre alternativer.

<!-- translation-section: how-counting-works -->

## Slik fungerer opptellingen
Opptellingen foregår slik:

1. En **kvote** beregnes (det minste antallet stemmer som trengs for å vinne en plass).
2. **Førstevalg** telles for hver kandidat.
3. Hver kandidat som når kvoten, blir **valgt**. Overskuddsstemmene deres (utover kvoten) blir **overført** til velgernes neste preferanser med en brøkdel av stemmeverdien, med det største overskuddet først. Stemmer overføres bare til kandidater som fortsatt er med i opptellingen.
4. Hvis det ikke er noe overskudd igjen å overføre, blir kandidaten med **færrest stemmer eliminert**. Stemmene deres overføres til velgernes neste preferanser med full verdi.
5. Når antallet gjenværende kandidater er lik antallet gjenværende plasser, blir alle valgt, selv om de ikke har nådd kvoten.
6. Ellers gjentas opptellingen fra trinn 3 til alle plassene er fylt.

Brøkverdien fordeler bare stemmene en vinner ikke trenger. Hvis kvoten for eksempel er 26 og en kandidat har 40 stemmer, er overskuddet 14. Hver av de 40 stemmesedlene overføres til neste preferanse med en verdi på 14 ÷ 40 = 0,35 stemmer.

I skotsk STV avrundes verdien av hver overførte stemme ned til fem desimaler, som i skotske kommunestyrevalg.

Hvis to eller flere kandidater deler det laveste stemmetallet, elimineres den som hadde færrest stemmer i den siste tidligere runden der stemmetallene deres var ulike.

>[!TIP]
>En stemmeseddel teller bare så lenge den rangerer en kandidat som fortsatt er med i opptellingen. Når ingen slike kandidater er igjen, er stemmeseddelen «uttømt» og teller ikke lenger.

<!-- translation-section: understanding-results -->

## Forstå resultatene

Etter at avstemningen er lukket, vises resultatene i flere deler. I dette valget fyller Mei-Ling Zhou, Priya Nair og Mateo Silva de tre komitéplassene:

![Sammendrag av STV-resultatene som viser skotsk STV, Droop-kvoten og de tre valgte kandidatene](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metode og kvote

Øverst ser du opptellingsmetoden (skotsk STV eller Meek STV) og kvotetypen (Droop eller Hare) sammen med kvoten – antallet stemmer en kandidat trengte for å vinne en plass.

<!-- translation-section: elected-candidates -->

### Valgte kandidater

En oversiktstabell over vinnerne med fem kolonner:

| Kolonne | Betydning |
|--------|---------|
| **Kandidat** | Navnet på den valgte kandidaten |
| **Valgt i runde** | Hvilken opptellingsrunde kandidaten nådde kvoten og vant en plass i. Runde 1 betyr at kandidaten vant bare med førstevalg; senere runder betyr at kandidaten trengte overførte stemmer fra eliminerte kandidater eller kandidater med overskudd. |
| **Førstevalg** | Hvor mange velgere som rangerte kandidaten som sitt førstevalg. Dette viser kandidatens direkte støtte før noen stemmer ble overført. |
| **Endelig stemmetall** | Kandidatens stemmetall i det øyeblikket kandidaten ble valgt. På grunn av stemmeoverføringer er dette ofte høyere enn antallet førstevalg. |
| **Overskudd** | Hvor mye kandidatens endelige stemmetall oversteg kvoten (endelig stemmetall minus kvoten). Et større overskudd betyr sterkere støtte utover det som var nødvendig for å vinne. I skotsk STV fordeles dette overskuddet videre til velgernes neste preferanser. |

Noen ganger kan tidligere runder ikke avgjøre et likt stemmetall. Hvis det like stemmetallet ikke påvirker hvem som blir valgt, fortsetter opptellingen. Hvis det påvirker dette, stopper opptellingen i den runden. Kandidater som vinner uansett hvordan det like stemmetallet avgjøres, vises som valgt. Kandidater som kan vinne eller tape avhengig av hvordan det avgjøres, vises i en egen tabell. Loomio viser at de står likt, i stedet for å velge én tilfeldig.

<!-- translation-section: round-by-round-details -->

### Detaljer per runde

Utvid **Detaljer per runde** for å se stemmeoverføringer og elimineringer. Hver rad viser en kandidat, og hver kolonne viser en opptellingsrunde. Hvert tall viser stemmene kandidaten hadde ved starten av den runden:

![Utvidet tabell med detaljer per runde for STV-valg som viser overføring av overskudd og elimineringsrunder](stv-results.png)

Grønn markering viser når en kandidat ble valgt, rød viser når kandidaten ble eliminert, og oransje viser når kandidaten sto likt med andre.

<!-- translation-section: share-an-outcome -->

## Del en konklusjon

Del en konklusjon når valget lukkes. Oppgi navnene på dem som er valgt, og når de tiltrer. Se [Del en konklusjon](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) for å lese om hvordan konklusjoner fungerer.

<!-- translation-section: exporting-ballots -->

## Eksporter stemmesedler

Etter at valget er lukket, kan personer som har tilgang til resultatene, eksportere stemmesedlene i BLT-format for en uavhengig omtelling eller kontroll. Eksporten inneholder rangeringer av kandidater og samler identiske rangeringer i én rad med antall stemmesedler. Ved anonyme valg inneholder den verken velgernes identitet, identifikatorer for stemmesedlene, innsendingstidspunkter eller innsendingsrekkefølge. Se [Kontrollere avstemningsresultater](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) for hvordan du kombinerer velgerlisten og BLT-eksporten i en kontroll.
