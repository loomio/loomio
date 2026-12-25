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
  introduction: a30635298ef79297
  when-to-use-stv: d01b21732cfe66c4
  creating-an-stv-election: 8001df6f39d4df30
  number-of-seats: ab503d29c1d4b0a3
  counting-method: cdaeca1fe8909926
  quota-type: 7e1a73e038f7970d
  how-voting-works: 4d6a23fca634d82f
  how-counting-works: e97b4fd02b6bbf32
  understanding-results: d83fd1a2410af04a
  method-and-quota: 724e0e06e7b40bf4
  elected-candidates: 76e70f927d35c6f1
  round-by-round-details: fff210e6f1c179cc
  share-an-outcome: ebdd0ab624120c4d
  exporting-ballots: 981b8f0edc364426
title: Val
title_source: 4e5c805d417e4c1e
title_generated: 9845196bfdd634f5
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# Val

Loomios omröstningstyp **Val** använder **Single Transferable Vote (STV)**, en röstningsmetod med rangordning för att välja en eller flera vinnare bland ett antal kandidater. I val med flera vinnare ger metoden proportionell representation, så att de valda kandidaterna speglar de olika åsikterna bland väljarna. Med en vinnare fungerar den som ett val med direkt överföring av röster mellan utslagningsrundor.

<!-- translation-section: when-to-use-stv -->

## När ska du använda Val?

Använd Val när du behöver:

- Välja en **kommitté, styrelse eller grupp av delegater** bland nominerade kandidater
- Säkerställa **proportionell representation**, där minoritetsgrupper kan vinna platser i proportion till sitt stöd
- Välja en **enda vinnare** genom utslagningsrundor, där röster på alternativet med minst stöd överförs till väljarnas reservval tills ett alternativ får majoritet

>[!NOTE]
>STV är **inte** samma sak som Loomios [omröstning med rangordning](/en/user_manual/polls/rank). Rangordning summerar poäng för alla val för att skapa en samlad preferensordning. STV använder elimineringsrundor och röstöverföringar och fungerar för val med både en och flera vinnare.

<!-- translation-section: creating-an-stv-election -->

## Skapa ett val

När du startar en omröstning väljer du **Val** som omröstningstyp och lägger sedan till kandidaterna som alternativ i omröstningen. Du kan anpassa valet genom att ange **antal platser**, **räkningsmetod** och **kvottyp**.

I det här exemplet väljer All Hands Sailing Club tre kommittémedlemmar för tvååriga mandatperioder. Formuläret beskriver uppdraget, listar fem kandidater och använder skotsk STV med Droop-kvoten.

![Formuläret för Val som visar tre platser, skotsk STV, Droop-kvoten och fem kandidater](form.png)

<!-- translation-section: number-of-seats -->

### Antal platser

Hur många vinnare som ska väljas. Antalet måste vara minst 1 och mindre än antalet kandidater. Ange 1 för ett val med en enda vinnare och direkt överföring av röster mellan utslagningsrundor.

<!-- translation-section: counting-method -->

### Räkningsmetod

Det finns två metoder för att räkna rösterna:

Skotsk STV
  : Rekommenderas. Weighted Inclusive Gregory Method (WIGM), som används i skotska lokalval sedan 2007. Väldefinierade och enkla regler. Passar bäst för de flesta organisationer.
  
Meek STV
  : En mer exakt metod där rösträkningen kräver en dator. När en kandidat blir vald fortsätter Meek att överföra den del av varje röst som kandidaten inte behöver till väljarens senare preferenser. Det gäller även röster som når kandidaten senare under räkningen. När en kandidat elimineras räknas rösterna om som om kandidaten aldrig hade ställt upp. Färre röster går förlorade än med skotsk STV, men räkningen kan inte kontrolleras för hand.

<!-- translation-section: quota-type -->

### Kvottyp

Kvoten är det minsta antal röster som en kandidat behöver för att vinna en plats. Den kan vara något av följande:

Droop
  : Rekommenderas. Standardkvoten för STV-val, som används i Irland, Australien och Skottland. Det är den minsta kvot som inte kan uppnås av fler kandidater än det finns platser. En grupp väljare som rangordnar sina egna kandidater först vinner minst lika många platser som antalet kvoter deras röster motsvarar. Den beräknas så här:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : En större kvot. Grupper med många röster använder fler av dem för varje plats de vinner, så mindre grupper har större chans att vinna de sista platserna. Den beräknas så här:
    \\[ \frac{votes}{seats}\\]

I båda formlerna är *votes* antalet röstsedlar som rangordnar minst en kandidat.

Meek STV beräknar kvoten utan avrundning, som votes ÷ (seats + 1) för Droop. Kvoten räknas om i varje runda utifrån de röster som kandidaterna fortfarande har, och en kandidat måste överstiga kvoten för att bli vald.
  
  >[!TIP]
  > Droop ger alltid ett lägre antal röster än Hare. Med 100 röster och fyra platser är Droop-kvoten 21 och Hare-kvoten 25. Med 100 röster och en plats är Droop-kvoten 51 (en majoritet, mer än 50 %) och Hare-kvoten 100, så Droop är rätt val för val med en enda vinnare.

<!-- translation-section: how-voting-works -->

## Så fungerar röstningen

I det här exemplet väljer All Hands Sailing Club tre medlemmar till sin volontärkommitté. Väljarna drar kandidater ovanför linjen och rangordnar dem efter preferens:

![En STV-röstsedel med kandidater dragna ovanför linjen i preferensordning](stv-vote-in-progress.png)

- **Placering 1** = den kandidat du helst vill ha
- **Placering 2** = ditt andrahandsval
- Fortsätt att rangordna så många kandidater du vill

Väljarna måste rangordna minst en kandidat, men behöver inte rangordna alla. Antalet kandidater som en väljare kan rangordna begränsas inte av antalet platser: även i ett val med en enda vinnare kan väljarna rangordna reservval, ända upp till samtliga kandidater. Kandidater som inte rangordnas får inget stöd från den väljaren.

STV-omröstningar har inget inbyggt alternativ för att avstå. Medlemmar som vill avstå kan helt enkelt låta bli att rösta. Undvik att lägga till ”Avstår” som kandidatalternativ om du inte behöver registrera avståenden på röstsedeln, eftersom Loomio räknar det som vilken annan kandidat som helst: röstsedlar som rangordnar det räknas med i underlaget för kvoten, och om tillräckligt många väljare rangordnar det först kan det bli kvar längre än eller besegra andra alternativ.

<!-- translation-section: how-counting-works -->

## Så fungerar rösträkningen
Rösterna räknas så här:

1. En **kvot** beräknas (det minsta antal röster som krävs för att vinna en plats).
2. **Första preferenser** räknas för varje kandidat.
3. Varje kandidat som uppnår kvoten blir **vald**. Kandidatens överskottsröster (över kvoten) **överförs** till väljarnas nästa preferenser med ett reducerat värde, med det största överskottet först. Röster överförs bara till kandidater som fortfarande är med i räkningen.
4. Om inget överskott återstår att överföra **elimineras kandidaten med minst antal röster**. Kandidatens röster överförs till väljarnas nästa preferenser med fullt värde.
5. När antalet återstående kandidater är lika med antalet återstående platser blir alla dessa kandidater valda, även om de inte har uppnått kvoten.
6. Annars upprepas räkningen från steg 3 tills alla platser är tillsatta.

Det reducerade värdet fördelar bara de röster som en vinnare inte behöver. Om kvoten till exempel är 26 och en kandidat har 40 röster är överskottet 14. Var och en av kandidatens 40 röstsedlar överförs till nästa preferens med värdet 14 ÷ 40 = 0,35 röster.

I skotsk STV avrundas värdet för varje överförd röst nedåt till fem decimaler, precis som i skotska kommunalval.

Om två eller fler kandidater har minst antal röster elimineras den som hade färre röster i den senaste tidigare rundan där deras röstetal skilde sig åt.

>[!TIP]
>En röstsedel räknas bara så länge den rangordnar en kandidat som fortfarande är med i räkningen. När ingen sådan kandidat återstår är röstsedeln ”uttömd” och räknas inte längre.

<!-- translation-section: understanding-results -->

## Förstå resultaten

När omröstningen har stängts visas resultaten i flera avsnitt. I det här valet får Mei-Ling Zhou, Priya Nair och Mateo Silva de tre platserna i kommittén:

![Sammanfattning av STV-resultat som visar skotsk STV, Droop-kvoten och de tre valda kandidaterna](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metod och kvot

Högst upp ser du räkningsmetoden (skotsk STV eller Meek STV) och kvottypen (Droop eller Hare) tillsammans med kvoten – det antal röster som en kandidat behövde för att vinna en plats.

<!-- translation-section: elected-candidates -->

### Valda kandidater

En sammanfattande tabell över vinnarna med fem kolumner:

| Kolumn | Betydelse |
|--------|---------|
| **Kandidat** | Den valda kandidatens namn |
| **valde i omgången** | Den räknerunda då kandidaten uppnådde kvoten och vann en plats. Runda 1 betyder att kandidaten vann enbart med första preferenser; senare rundor betyder att kandidaten behövde överförda röster från eliminerade kandidater eller kandidater med överskott. |
| **Första preferenser** | Hur många väljare som rangordnade kandidaten som sitt förstahandsval. Det visar kandidatens direkta stöd före eventuella röstöverföringar. |
| **Slutlig sammanräkning** | Kandidatens röstetal vid tidpunkten då kandidaten blev vald. På grund av röstöverföringar är detta ofta högre än antalet första preferenser. |
| **Överskott** | Hur mycket kandidatens slutliga röstetal översteg kvoten (slutligt röstetal minus kvoten). Ett större överskott innebär starkare stöd utöver det som behövdes för att vinna. I skotsk STV omfördelas detta överskott till väljarnas nästa preferenser. |

Ibland går det inte att skilja kandidater med lika röstetal åt med hjälp av tidigare rundor. Om det lika röstetalet inte påverkar vilka som blir valda fortsätter räkningen. Om det gör det stannar räkningen vid den rundan. Kandidater som vinner oavsett hur det lika röstetalet avgörs visas som valda. Kandidater som kan vinna eller förlora beroende på hur det avgörs visas i en separat tabell. Loomio visar dem med lika röstetal i stället för att välja en av dem slumpmässigt.

<!-- translation-section: round-by-round-details -->

### Detaljer runda för runda

Expandera **Detaljer runda för runda** för att se röstöverföringar och elimineringar. Varje rad är en kandidat och varje kolumn är en räknerunda. Varje tal visar hur många röster kandidaten hade i början av den rundan:

![Expanderad tabell med detaljer runda för runda för STV som visar överskottsöverföringar och elimineringsrundor](stv-results.png)

Den gröna markeringen visar när en kandidat blev vald, den röda visar när en kandidat eliminerades och den orange visar när kandidater hade lika röstetal.

<!-- translation-section: share-an-outcome -->

## Dela en slutsats

Dela en slutsats när valet stängs. Ange vilka som har valts och när deras uppdrag börjar. Läs [Dela en slutsats](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) för att se hur slutsatser fungerar.

<!-- translation-section: exporting-ballots -->

## Exportera valsedlar

När valet har stängts kan personer som har tillgång till resultaten exportera valsedlarna i BLT-format för en oberoende omräkning eller granskning. Exporten innehåller kandidatrangordningar och slår ihop identiska rangordningar till en enda rad med antalet valsedlar. För anonyma val innehåller den inga väljaridentiteter, valsedelsidentifierare, inlämningstidpunkter eller uppgifter om i vilken ordning valsedlarna lämnades in. Se [Granska omröstningsresultat](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) för hur du kombinerar röstlängden och BLT-exporten vid en granskning.
