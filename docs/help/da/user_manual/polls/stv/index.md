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
  introduction: 427f31fed7552b24
  when-to-use-stv: 3c77df376dd17d9d
  creating-an-stv-election: 8ad00c63b3e1bc49
  number-of-seats: 227723c2e3141af6
  counting-method: 5f65acb64509e34a
  quota-type: 451cac36af357823
  how-voting-works: 0d8d561b6d606f68
  how-counting-works: 6bde98c3126dd41d
  understanding-results: 8354b8112673cc1c
  method-and-quota: 6077fef39595b90d
  elected-candidates: e4b09fb6065131c8
  round-by-round-details: e8a38026a66718b5
  share-an-outcome: b0fe32dc7ddb52b4
  exporting-ballots: 9397004c4b4bfbfd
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

Loomios afstemningstype **Valg** bruger **Single Transferable Vote (STV)**, en afstemningsmetode med rangering til at vælge en eller flere vindere blandt flere kandidater. Ved valg med flere vindere giver metoden forholdsmæssig repræsentation, så de valgte kandidater afspejler de forskellige holdninger blandt vælgerne. Med én vinder fungerer den som et valg med øjeblikkelig omvalg.

<!-- translation-section: when-to-use-stv -->

## Hvornår skal du bruge Valg

Brug Valg, når du har brug for at:

- Vælge et **udvalg, en bestyrelse eller en gruppe delegerede** blandt opstillede kandidater
- Sikre **forholdsmæssig repræsentation**, hvor mindretal kan vinde pladser i forhold til deres opbakning
- Vælge **én vinder** med øjeblikkelig omvalg, hvor stemmer på muligheden med færrest stemmer overføres til vælgernes efterfølgende valg, indtil én mulighed opnår flertal

>[!NOTE]
>STV er **ikke** det samme som Loomios [afstemning med rangering](/en/user_manual/polls/rank). Rangering lægger pointene for alle muligheder sammen for at danne en samlet præferencerækkefølge. STV bruger elimineringsrunder og overførsel af stemmer og fungerer ved valg med både én og flere vindere.

<!-- translation-section: creating-an-stv-election -->

## Opret et valg

Når du starter en afstemning, skal du vælge **Valg** som afstemningstype og derefter tilføje kandidaterne som afstemningens muligheder. Du kan tilpasse valget ved at indstille **antal pladser**, **optællingsmetode** og **kvotetype**.

I dette eksempel vælger All Hands Sailing Club tre udvalgsmedlemmer for en toårig periode. Formularen forklarer rollen, angiver fem kandidater og bruger skotsk STV med Droop-kvoten.

![Formularen til Valg med tre pladser, skotsk STV, Droop-kvoten og fem kandidater](form.png)

<!-- translation-section: number-of-seats -->

### Antal pladser

Hvor mange vindere der skal vælges. Antallet skal være mindst 1 og mindre end antallet af kandidater. Sæt det til 1 for et valg med én vinder og øjeblikkelig omvalg.

<!-- translation-section: counting-method -->

### Optællingsmetode

Der er to tilgængelige metoder til at tælle stemmerne:

Skotsk STV
  : Anbefalet. Weighted Inclusive Gregory Method (WIGM), som er blevet brugt ved skotske lokalvalg siden 2007. Veldefinerede, enkle regler. Bedst til de fleste organisationer.
  
Meek STV
  : En mere præcis metode, hvor kun en computer kan udføre optællingen. Når en kandidat bliver valgt, fortsætter Meek med at overføre den del af hver stemme, kandidaten ikke har brug for, til vælgerens efterfølgende præferencer. Det gælder også stemmer, som kandidaten modtager senere i optællingen. Når en kandidat bliver elimineret, tælles stemmerne igen, som om kandidaten aldrig havde stillet op. Færre stemmer går til spilde end ved skotsk STV, men optællingen kan ikke kontrolleres i hånden.

<!-- translation-section: quota-type -->

### Kvotetype

Kvoten er det mindste antal stemmer, en kandidat skal have for at vinde en plads. Den kan være enten:

Droop
  : Anbefalet. Standardkvoten til STV-valg, som bruges i Irland, Australien og Skotland. Det er den mindste kvote, som højst lige så mange kandidater, som der er pladser, kan nå. En gruppe vælgere, der rangerer deres egne kandidater først, vinder mindst lige så mange pladser som det antal kvoter, deres stemmer udgør. Den beregnes som:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : En større kvote. Grupper med mange stemmer bruger flere af dem på hver plads, de vinder, så mindre grupper har større sandsynlighed for at vinde de sidste pladser. Den beregnes som:
    \\[ \frac{votes}{seats}\\]

I begge formler er *votes* antallet af stemmesedler, der rangerer mindst én kandidat.

Meek STV beregner kvoten uden afrunding, som votes ÷ (seats + 1) for Droop. Metoden genberegner kvoten i hver runde ud fra de stemmer, kandidaterne stadig har, og en kandidat skal overstige kvoten for at blive valgt.
  
  >[!TIP]
  > Droop giver altid et mindre antal stemmer end Hare. Med 100 stemmer og fire pladser er Droop-kvoten 21 og Hare-kvoten 25. Med 100 stemmer og én plads er Droop-kvoten 51 (et flertal, mere end 50 %), og Hare-kvoten er 100, så Droop er det rette valg ved valg med én vinder.

<!-- translation-section: how-voting-works -->

## Sådan fungerer afstemningen

I dette eksempel vælger All Hands Sailing Club tre medlemmer til sit frivillige udvalg. Vælgerne trækker kandidater op over linjen og rangerer dem i deres foretrukne rækkefølge:

![En STV-stemmeseddel med kandidater trukket op over linjen i foretrukken rækkefølge](stv-vote-in-progress.png)

- **Placering 1** = den mest foretrukne kandidat
- **Placering 2** = andet valg
- Fortsæt med at rangere så mange kandidater, du ønsker

Vælgerne skal rangere mindst én kandidat, men behøver ikke at rangere alle kandidater. Antallet af kandidater, en vælger kan rangere, er ikke begrænset af antallet af pladser: Selv ved et valg med én vinder kan vælgerne rangere efterfølgende valg helt op til samtlige kandidater. Kandidater, der ikke er rangeret, får ingen del af vælgerens opbakning.

STV-afstemninger har ikke en indbygget mulighed for at undlade at stemme. Medlemmer, der ønsker at undlade at stemme, kan blot lade være med at afgive en stemme. Undgå at tilføje "Undlader at stemme" som en kandidatmulighed, medmindre du har brug for at registrere dette på stemmesedlen, da Loomio tæller den som enhver anden kandidat: Stemmesedler, der rangerer den, tæller med i kvoten, og hvis tilstrækkeligt mange vælgere rangerer den først, kan den blive længere i optællingen end andre muligheder eller slå dem.

<!-- translation-section: how-counting-works -->

## Sådan fungerer optællingen
Optællingen foregår sådan:

1. Der beregnes en **kvote** (det mindste antal stemmer, der kræves for at vinde en plads).
2. **Første præferencer** tælles for hver kandidat.
3. Alle kandidater, der når kvoten, bliver **valgt**. Deres overskydende stemmer (over kvoten) **overføres** til vælgernes næste præferencer med en brøkdel af deres værdi, med det største overskud først. Stemmer overføres kun til kandidater, der stadig er med i optællingen.
4. Hvis der ikke er noget overskud tilbage at overføre, bliver kandidaten med **færrest stemmer elimineret**. Kandidatens stemmer overføres til vælgernes næste præferencer med fuld værdi.
5. Når antallet af resterende kandidater er lig med antallet af resterende pladser, bliver de alle valgt, selv om de ikke har nået kvoten.
6. Ellers gentages optællingen fra trin 3, indtil alle pladser er besat.

Brøkværdien fordeler kun de stemmer, en vinder ikke har brug for. Hvis kvoten for eksempel er 26, og en kandidat har 40 stemmer, er overskuddet 14. Hver af kandidatens 40 stemmesedler overføres til sin næste præference med en værdi på 14 ÷ 40 = 0,35 stemme.

Ved skotsk STV afrundes værdien af hver overført stemme ned til fem decimaler, ligesom ved skotske kommunalvalg.

Hvis to eller flere kandidater har færrest stemmer, elimineres den, der havde færrest stemmer i den seneste tidligere runde.

>[!TIP]
>En stemmeseddel tæller kun, så længe den rangerer en kandidat, der stadig er med i optællingen. Når ingen af dem er tilbage, er stemmesedlen "udtømt" og tæller ikke længere.

<!-- translation-section: understanding-results -->

## Forstå resultatet

Når afstemningen er lukket, vises resultatet i flere afsnit. I dette valg besætter Mei-Ling Zhou, Priya Nair og Mateo Silva de tre pladser i udvalget:

![Oversigt over STV-resultatet med skotsk STV, Droop-kvoten og de tre valgte kandidater](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metode og kvote

Øverst ser du optællingsmetoden (skotsk STV eller Meek STV) og kvotetypen (Droop eller Hare) sammen med kvoten — det antal stemmer, en kandidat skulle have for at vinde en plads.

<!-- translation-section: elected-candidates -->

### Valgte kandidater

En oversigtstabel over vinderne med fem kolonner:

| Kolonne | Betydning |
|--------|---------|
| **Kandidat** | Navnet på den valgte kandidat |
| **Valgt runde** | Den optællingsrunde, hvor kandidaten nåede kvoten og vandt en plads. Runde 1 betyder, at kandidaten vandt alene på første præferencer; senere runder betyder, at kandidaten havde brug for overførte stemmer fra eliminerede kandidater eller kandidater med overskud. |
| **Første præferencer** | Hvor mange vælgere der rangerede kandidaten som deres første valg. Det viser kandidatens direkte opbakning før overførsel af stemmer. |
| **Endelig optælling** | Kandidatens stemmetal på det tidspunkt, hvor kandidaten blev valgt. På grund af overførte stemmer er det ofte højere end antallet af første præferencer. |
| **Overskud** | Hvor meget kandidatens endelige stemmetal oversteg kvoten (endeligt stemmetal minus kvoten). Et større overskud betyder større opbakning ud over det, der var nødvendigt for at vinde. Ved skotsk STV fordeles dette overskud til vælgernes næste præferencer. |

Nogle gange kan tidligere runder ikke afgøre en stemmelighed. Hvis stemmeligheden ikke ændrer, hvem der bliver valgt, fortsætter optællingen. Hvis den gør, stopper optællingen ved den runde. Kandidater, der vinder, uanset hvordan stemmeligheden afgøres, vises som valgte. Kandidater, der kan vinde eller tabe afhængigt af afgørelsen, vises i en særskilt tabel. Loomio viser dem som lige i stedet for at vælge én tilfældigt.

<!-- translation-section: round-by-round-details -->

### Detaljer runde for runde

Fold **Detaljer runde for runde** ud for at se overførsler af stemmer og elimineringer. Hver række er en kandidat, og hver kolonne er en optællingsrunde. Hvert tal viser de stemmer, kandidaten havde ved starten af runden:

![Udvidet tabel med detaljer runde for runde for STV-valg, som viser overførsler af overskud og elimineringsrunder](stv-results.png)

Den grønne markering viser, hvornår en kandidat blev valgt, den røde viser, hvornår kandidaten blev elimineret, og den orange viser, hvornår kandidaten stod lige med andre.

<!-- translation-section: share-an-outcome -->

## Del en konklusion

Del en konklusion, når valget lukker. Angiv navnene på de valgte personer, og fortæl, hvornår de tiltræder. Se [Del en konklusion](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) for at læse om, hvordan konklusioner fungerer.

<!-- translation-section: exporting-ballots -->

## Eksport af stemmesedler

Når valget er lukket, kan personer, der kan se resultaterne, eksportere stemmesedlerne i BLT-format til en uafhængig genoptælling eller kontrol. Eksporten indeholder rangeringer af kandidater og samler identiske rangeringer i én række med antallet af stemmesedler. Ved anonyme valg indeholder den hverken vælgernes identitet, identifikatorer for stemmesedler, indsendelsestidspunkter eller indsendelsesrækkefølge. Se [Kontrol af afstemningsresultater](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) for at se, hvordan du kombinerer vælgerlisten og BLT-eksporten i en kontrol.
