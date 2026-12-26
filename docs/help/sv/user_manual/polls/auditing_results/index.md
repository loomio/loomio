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
  introduction: 04276c0b15b2f357
  before-voting-opens: 011b3199f9690c46
  who-can-audit: 9abeb5aefae977fb
  scope-of-audit: 4b4ba538d5dfe902
  auditing-tools: a7bbe16a55f836b4
  checking-eligibility-and-weights: ea0e13c89c6543d4
  reconciling-totals: 8d9b3ba9cb196e00
  checking-the-vote-count: 3e9413fd7f00ae1f
title: Granska omröstningsresultat
title_source: e2e498696f185576
title_generated: 144741dc80d24e57
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Granska omröstningsresultat

<!-- seo-description: Hur du verifierar röstberättigade väljare, låsta röstvikter, totalt deltagande och resultat för öppna, anonyma, viktade omröstningar och STV-val i Loomio. -->

En granskning hjälper en grupp, styrelse eller rösträknare att verifiera att en omröstning genomfördes rättvist och att det publicerade resultatet stämmer. I Loomio besvarar en granskning fyra praktiska frågor:

- **Röstberättigande:** Fanns rätt personer med på röstlängden, och lades någon till efter att röstningen öppnade?
- **Vikter:** Hade varje väljare rätt röstvikt, och låstes vikterna när röstningen startade?
- **Avstämning:** Stämmer summorna för utfärdade, avgivna och ej avgivna röster (för både väljare och röstvikt)?
- **Kontrollräkning:** Vad kan du verifiera själv i ett kalkylblad eller en STV-räknare, och vad utelämnar Loomio för att skydda väljarnas anonymitet?

Hur långt en granskning kan gå beror på om omröstningen är öppen eller [anonym](/en/user_manual/polls/anonymous_voting), om [viktad röstning](/en/user_manual/polls/weighted_voting) är aktiverad och om omröstningen är ett [STV-val](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Granskningsverktyg

De flesta granskningar använder två platser i Loomio – sidan **Röster** och omröstningens kalkylbladsexporter – tillsammans med två valfria exporter för kontroll före röstning och STV-val:

- **Sidan Röster (`View votes`):** Visar summorna för utfärdade, avgivna och ej avgivna röster (inklusive totala röstvikter i viktade omröstningar), listar varje röstberättigad väljare med vem som bjöd in dem och när de gick med, markerar alla som lagts till efter att röstningen öppnade (**Tillagd efter öppning**) och låter dig söka eller filtrera på **Röstade** och **Röstade inte**.
- **Kalkylbladsexporter (`XLSX` och `CSV`):** Tillgängliga via **Exportera resultat** på **Visa röster** eller i omröstningens **...**-meny efter att röstningen har stängt (eller medan resultaten är synliga i öppna omröstningar). Varje fil innehåller tre avsnitt eller blad: **Omröstning** (inställningar, öppnings- och stängningstider, kvorum samt summor för utfärdade, avgivna och ej avgivna röster), **Alternativ** (de beräknade resultaten) och **Röster** (öppna omröstningar) eller **Väljare** (stängda anonyma omröstningar) så att du kan kontrollera summorna direkt i Excel eller Google Kalkylark.
- **Export av röstlängd före röstning (`XLSX` och `CSV`):** Tillgänglig för omröstningsadmins via **Exportera röstlängd** i omröstningens **...**-meny i anonyma eller viktade omröstningar innan resultaten är öppna, så att en rösträknare eller en andra administratör kan granska de röstberättigade väljarna och de konfigurerade röstvikterna innan röstningen börjar. Den visar aldrig om någon har röstat eller några resultat.
- **BLT-export av röstsedlar (endast STV-val):** Tillgänglig via **Exportera resultat** på **Visa röster** eller i omröstningens **...**-meny efter att ett STV-val har stängt. Listar grupperade kandidatrankningar utan väljaridentiteter så att vem som helst kan räkna om valet i ett oberoende STV-räkningsverktyg.

![Ett stängt viktat omröstningskort med Visa röster och Exportera resultat i omröstningsmenyn markerade](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Vem som kan granska

Alla som kan se resultaten av en stängd omröstning kan öppna **Visa röster** och ladda ner dess **XLSX**- eller **CSV**-export (samt **BLT**-export för STV-val).

- **Deltagandestatus (vem som röstade):** I anonyma omröstningar visas om varje person har röstat (`vote_cast`) först när tillräckligt många unika personer har deltagit: minst omröstningens kvorum (mätt i antal väljare), annars minst hälften av de röstberättigade väljarna, och aldrig färre än tre väljare.
- **Individuella röstvikter:** I öppna viktade omröstningar ser alla som kan visa rösterna varje väljares vikt. I stängda anonyma viktade omröstningar har admins och medlemmar samma tillgång till resultat och granskningsdata: när deltagandegränsen har uppnåtts ser varje gruppmedlem, väljare i omröstningen och omröstningsadmin varje väljares låsta vikt så att vem som helst kan agera rösträknare och verifiera de viktade summorna. Under den gränsen ser varje väljare bara sin egen vikt. Besökare som varken är gruppmedlemmar eller väljare i en offentlig omröstning ser bara namn.
- **E-postadresser:** Visas endast för gruppadmins, för att kunna skilja på personer med samma namn.

<!-- translation-section: before-voting-opens -->

## Innan omröstningen öppnar

För formella omröstningar, kommittéer eller årsmöten, förbered och spara röstlängden innan röstningen börjar:

1. Skapa omröstningen och välj **Spara som utkast (öppna senare)** eller schemalägg en framtida öppningstid i steg 3 (**Öppna och stäng**).
2. Öppna **Hantera väljare** för att kontrollera de röstberättigade väljarna, justera eventuella individuella röstvikter och bekräfta den totala utfärdade röstvikten.
3. Öppna omröstningens **...**-meny, välj **Exportera röstlängd** och ladda ner filen i **XLSX**- eller **CSV**-format för att spara en kopia av de röstberättigade väljarna och deras konfigurerade vikter innan röstningen startar.
4. Låt en rösträknare eller en andra administratör granska den exporterade röstlängden och bekräfta den totala utfärdade röstvikten.
5. Öppna röstningen när röstlängden är godkänd.

![Dialogrutan Exportera röstlängd som visar nedladdningsalternativ för XLSX och CSV för kontroll före röstning](pre-vote-voter-roll.png)

I anonyma omröstningar låses anonymitet, viktad röstning, borttagning av väljare och befintliga röstvikter permanent så snart röstningen öppnar. Admins kan fortfarande lägga till väljare medan röstningen är öppen och kan exportera den aktuella röstlängden när som helst före stängning; röstlängden före stängning visar aldrig om någon har röstat eller några resultat.

<!-- translation-section: checking-eligibility-and-weights -->

## Kontrollera röstberättigande och röstvikter

Att kontrollera röstlängden fungerar på samma sätt i alla omröstningar – öppna eller anonyma, viktade eller oviktade.

Öppna **Visa röster** eller ladda ner den stängda omröstningens **XLSX**- (eller **CSV**-) export och granska bladet **Röster** (öppna omröstningar) eller bladet **Väljare** (anonyma omröstningar):

- Bekräfta att varje rad motsvarar en röstberättigad väljare, och kontrollera vem som bjöd in dem och när de lades till.
- Granska alla som är markerade med **Tillagd efter öppning** (`added_after_open = TRUE` i exporten) för att bekräfta att sena tillägg var förväntade.
- I viktade omröstningar, bekräfta varje väljares `vote_weight`. Om du exporterade en röstlängd före röstningen öppnade, jämför den med exporten efter stängning för att bekräfta att befintliga väljares vikter inte ändrades.

![Sidan Röster för en stängd anonym viktad omröstning som visar summor för utfärdade, avgivna och ej avgivna röster, Exportera resultat, låsta röstvikter och en etikett för Tillagd efter öppning](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Stämma av utfärdade, avgivna och ej avgivna summor

Att stämma av deltagandet fungerar på samma sätt i alla omröstningstyper. I **XLSX**- eller **CSV**-exporten, jämför bladet **Röster** (eller **Väljare**) med sammanfattningsraderna på bladet **Omröstning**:

- **Antal väljare (alla omröstningar):** Räkna raderna som röstade – rader med en `cast_at`-tidsstämpel i öppna omröstningar, eller `vote_cast = TRUE` i stängda anonyma omröstningar när deltagandetröskeln har uppnåtts – samt raderna som inte röstade. Bekräfta att de stämmer överens med `vote_count_cast` och `vote_count_uncast`, och att `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Röstvikter (viktade omröstningar):** Summera `vote_weight` för avgivna rader och ej avgivna rader, bekräfta att de stämmer överens med `vote_weight_cast` och `vote_weight_uncast`, och bekräfta att `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Om till exempel tre väljare med vikterna `2`, `1` och `1` röstar och en väljare med vikten `2` inte röstar, summerar väljarbladet till `4` i avgiven vikt och `2` i ej avgiven vikt (`6` röstberättigade), vilket stämmer överens med `vote_weight_cast = 4`, `vote_weight_uncast = 2` och `vote_weight_eligible = 6` på bladet **Omröstning**.

<!-- translation-section: checking-the-vote-count -->

## Kontrollera rösträkningen

Hur du verifierar alternativsummorna på bladet **Alternativ** beror på om omröstningen är öppen, anonym eller ett STV-val.

### Öppna omröstningar (oviktade och viktade)

Öppna omröstningar registrerar varje väljares identitet tillsammans med deras val, tidsstämplar och röstvikt på bladet **Röster**. Du kan räkna om hela omröstningen direkt i ett kalkylblad: räkna om varje alternativs summa från kolumnerna per alternativ på bladet **Röster** (multiplicera varje val med `vote_weight` i viktade omröstningar) och jämför dina summor med bladet **Alternativ**.

### Anonyma omröstningar (oviktade och viktade)

Anonyma omröstningar inkluderar inte enskilda röstsedlar i exporter. I anonyma oviktade omröstningar lagras röstsedlar utan väljaridentiteter, tidsstämplar eller inlämningsordning. I anonyma viktade omröstningar lagrar Loomio aldrig enskilda viktade röstsedlar eller antal väljare per alternativ alls – att lagra en röstsedel tillsammans med en utmärkande vikt (som `12.375`) eller para ihop antal väljare per alternativ med viktade summor skulle kunna avslöja hur specifika väljare röstade. Istället läggs varje röst direkt till de viktade summorna för de valda alternativen när den lämnas in.

Istället för att räkna om enskilda röstsedlar, stäm av bladet **Alternativ** mot omröstningens **avgivna total** – `vote_count_cast` i oviktade omröstningar, eller `vote_weight_cast` i viktade omröstningar (jämfört med den viktade kolumnen `score`):

- **Förslag och flervalsomröstning med ett val:** Summan av alternativsummorna plus **Inget av ovanstående** (`vote_weight_none_of_the_above` i viktade omröstningar, om det är aktiverat) är lika med den avgivna totalen.
- **Flervalsomröstning med flera val:** Varje alternativs summa är högst den avgivna totalen, och summan över alla alternativ ligger mellan `choice_count_min × cast total` och `choice_count_max × cast total`.
- **Prickomröstning:** Summan över alla alternativ är högst `points_per_voter × cast total`.
- **Betygsomröstning:** Varje alternativs totala poäng ligger mellan `score_min × cast total` och `score_max × cast total` (och i viktade omröstningar ligger dess viktade `average` mellan `score_min` och `score_max`).
- **Rangordning:** När varje väljare rangordnar samma antal alternativ `n` är summan över alla alternativ lika med `cast total × n × (n + 1) ÷ 2`.

Om vi fortsätter med det viktade exemplet ovan och `vote_weight_cast` är `4` i ett förslag, kommer de viktade rösterna för Håller med, Håller inte med och Avstår på bladet **Alternativ** att summera till `4`.

### STV-val

[STV-val](/en/user_manual/polls/stv) är alltid oviktade och kan räknas om oberoende från exporterade röstsedlar:

1. Välj **Exportera resultat** på **Visa röster** eller i omröstningens **...**-meny och ladda ner **BLT**-exporten. BLT-filen listar kandidatrankningar grupperade efter identiskt mönster med antal röstsedlar, utan väljaridentiteter, röstsedel-ID eller inlämningsordning.
2. Bekräfta att summan av antalet röstsedlar i BLT-filen är lika med `vote_count_cast` på bladet **Omröstning**.
3. Ladda in BLT-filen i ett oberoende STV-räkningsverktyg konfigurerat med samma platser, räkningsmetod (Scottish STV eller Meek STV) och kvot (Droop eller Hare) för att verifiera de valda kandidaterna och överföringarna runda för runda.

<!-- translation-section: scope-of-audit -->

## Vad en Loomio-granskning bevisar och inte bevisar

En Loomio-granskning låter admins och medlemmar oberoende verifiera:

- vilka som var röstberättigade, vem som bjöd in dem och om någon lades till efter öppning,
- de exakta röstvikter som låstes för varje väljare,
- att utfärdade, avgivna och ej avgivna väljarantal och röstvikter stämmer överens,
- att alternativens totalsummor och kvorumberäkningar stämmer överens med avgivet deltagande, och
- för STV-val, att en oberoende omräkning av de exporterade BLT-rangordningarna ger samma vinnare.

I anonyma omröstningar tillhandahåller Loomio separation på applikationsnivå mellan väljaridentiteter och inlämnade val. Det ger inte kryptografiska bevis (som end-to-end-verifierbara kvitton) som skyddar mot en serveroperatör med direkt tillgång till databasen, säkerhetskopior eller körande kod. Organisationer med lagstadgade krav på kryptografisk verifiering behöver ett röstningssystem byggt specifikt för den modellen.
