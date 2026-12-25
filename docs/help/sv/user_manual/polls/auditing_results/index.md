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
  introduction: 71c723e04b3ed989
  before-voting-opens: 11ce3372ad679468
  who-can-audit: 9abeb5aefae977fb
  named-polls: c32957d25d34f0b2
  anonymous-unweighted-polls: 9fe28b4dc74637d4
  anonymous-weighted-polls: 7c501876232195e7
  stv-elections: 0fefbda6024444ce
  scope-of-audit: 4b4ba538d5dfe902
  auditing-tools: 6dd35240b3008c84
title: Granska omröstningsresultat
title_source: e2e498696f185576
title_generated: 144741dc80d24e57
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Granska omröstningsresultat

<!-- seo-description: Hur du verifierar röstberättigade väljare, låsta röstvikter, totalt deltagande och resultat för öppna, anonyma, viktade omröstningar och STV-val i Loomio. -->

Loomio ger medlemmar och administratörer inbyggda verktyg för att kontrollera vilka som var röstberättigade, bekräfta att summorna för utfärdade, avgivna och ej avgivna röster stämmer överens och verifiera publicerade resultat.

Hur långt en granskning kan gå beror på om omröstningen är öppen eller [anonym](/en/user_manual/polls/anonymous_voting), om [viktad röstning](/en/user_manual/polls/weighted_voting) är aktiverad och om omröstningen är ett [STV-val](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Granskningsverktyg

De flesta granskningar använder två platser i Loomio – sidan **Röster** och omröstningens kalkylbladsexporter – tillsammans med två valfria exporter för kontroll före röstning och STV-val:

- **Sidan Röster (`View votes`):** Visar summorna för utfärdade, avgivna och ej avgivna röster (inklusive totala röstvikter i viktade omröstningar), listar varje röstberättigad väljare med vem som bjöd in dem och när de gick med, markerar alla som lagts till efter att röstningen öppnade (**Tillagd efter öppning**) och låter dig söka eller filtrera på **Röstade** och **Röstade inte**.
- **Kalkylbladsexporter (`XLSX` och `CSV`):** Tillgängliga från **Visa röster** eller omröstningsmenyn efter att röstningen har stängt (eller medan resultaten är synliga i öppna omröstningar). Varje fil innehåller tre avsnitt eller blad: **Omröstning** (inställningar, öppnings- och stängningstider, kvorum samt summor för utfärdade, avgivna och ej avgivna röster), **Alternativ** (de beräknade resultaten) och **Röster** (öppna omröstningar) eller **Väljare** (stängda anonyma omröstningar) så att du kan kontrollera summorna direkt i Excel eller Google Kalkylark.
- **Export av röstlängd före röstning (`XLSX` och `CSV`):** Tillgänglig för omröstningsadmins i **Hantera väljare** innan en omröstning stänger, så att en rösträknare eller en andra administratör kan granska de röstberättigade väljarna och de konfigurerade röstvikterna innan röstningen börjar. Den visar aldrig om någon har röstat eller några resultat.
- **BLT-export av röstsedlar (endast STV-val):** Tillgänglig från **Visa röster** eller omröstningsmenyn efter att ett STV-val har stängt. Listar grupperade kandidatrankningar utan väljaridentiteter så att vem som helst kan räkna om valet i ett oberoende STV-räkningsverktyg.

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
2. Öppna **Hantera väljare** för att kontrollera de röstberättigade väljarna och justera eventuella individuella röstvikter.
3. Välj **Exportera röstlängd (XLSX)** eller **Exportera röstlängd (CSV)** för att spara en kopia av de röstberättigade väljarna och deras konfigurerade vikter innan röstningen startar.
4. Låt en rösträknare eller en andra administratör granska den exporterade röstlängden och bekräfta den totala utfärdade röstvikten.
5. Öppna röstningen när röstlängden är godkänd.

I anonyma omröstningar låses anonymitet, viktad röstning, borttagning av väljare och befintliga röstvikter permanent så snart röstningen öppnar. Admins kan fortfarande lägga till väljare medan röstningen är öppen och kan exportera den aktuella röstlängden när som helst före stängning; röstlängden före stängning visar aldrig om någon har röstat eller några resultat.

<!-- translation-section: named-polls -->

## Granska öppna omröstningar

Öppna omröstningar sparar varje väljares identitet tillsammans med deras val, tidsstämplar och röstvikt.

1. Ladda ner **XLSX**-exporten (eller **CSV**-exporten) efter att omröstningen har stängt.
2. På bladet **Röster** bekräftar du att varje rad motsvarar en röstberättigad väljare och kontrollerar deras `vote_weight` (för viktade omröstningar).
3. Räkna rader med en `cast_at`-tidsstämpel och bekräfta att summan stämmer överens med `vote_count_cast` på bladet **Omröstning**. För viktade omröstningar summerar du `vote_weight` för avgivna och ej avgivna rader och bekräftar att de stämmer överens med `vote_weight_cast` och `vote_weight_uncast`.
4. Räkna om varje alternativs totalsumma direkt från kolumnerna per alternativ på bladet **Röster** (multiplicera varje val med `vote_weight` för viktade omröstningar) och jämför med bladet **Alternativ**.

<!-- translation-section: anonymous-unweighted-polls -->

## Granska anonyma oviktade omröstningar

Anonyma oviktade omröstningar lagrar fristående röstsedlar utan väljaridentiteter, tidsstämplar eller inlämningsordning. Exporter innehåller deltagandelängden och sammanlagda totalsummor per alternativ, utan enskilda röstsedlar.

1. Ladda ner **XLSX**-exporten (eller **CSV**-exporten) efter att omröstningen har stängt.
2. På bladet **Väljare** bekräftar du vilka som var röstberättigade och kontrollerar eventuella väljare markerade med `added_after_open`.
3. När deltagandegränsen är uppnådd räknar du rader med `vote_cast = TRUE` och `vote_cast = FALSE` och verifierar att de stämmer överens med `vote_count_cast`, `vote_count_uncast` och `vote_count_eligible` på bladet **Omröstning**.
4. På bladet **Alternativ** stämmer du av alternativens totalsummor mot `vote_count_cast`:
   - **Förslag** och **flerval med ett val:** Summan av alternativens röstantal plus **Inget av ovanstående** (om aktiverat) är lika med `vote_count_cast`.
   - **Flerval med flera val:** Varje alternativs antal är högst `vote_count_cast`, och det totala antalet val ligger inom omröstningens minimi- och maximigränser multiplicerat med `vote_count_cast`.
   - **Prickomröstning:** Totala poäng över alla alternativ är högst `points_per_voter × vote_count_cast`.
   - **Betygsomröstning:** Varje alternativs totalpoäng ligger mellan `score_min × vote_count_cast` och `score_max × vote_count_cast`.
   - **Rangordning:** När varje väljare rangordnar samma antal alternativ `n` är totala poäng över alla alternativ lika med `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Granska anonyma viktade omröstningar

I anonyma viktade omröstningar lagrar Loomio aldrig enskilda viktade röstsedlar eller antal väljare per alternativ. Att lagra en röstsedel tillsammans med en utmärkande vikt (till exempel `12.375`) eller para ihop antal väljare per alternativ med viktade totalsummor skulle kunna avslöja hur specifika väljare har röstat. Istället läggs varje röst direkt till de viktade totalsummorna för de valda alternativen när den skickas in.

1. Jämför röstlängden före öppning (om den exporterades innan röstningen öppnade) mot bladet **Väljare** i den stängda **XLSX**- eller **CSV**-exporten för att bekräfta att befintliga vikter inte har ändrats och identifiera eventuella sent tillagda väljare (`added_after_open = TRUE`).
2. På bladet **Väljare** verifierar du både antal väljare och viktsummor:
   - Räkna rader med `vote_cast = TRUE` och `vote_cast = FALSE` mot `vote_count_cast` och `vote_count_uncast` på bladet **Omröstning**.
   - Summera `vote_weight` där `vote_cast = TRUE` och bekräfta att det är lika med `vote_weight_cast`.
   - Summera `vote_weight` där `vote_cast = FALSE` och bekräfta att det är lika med `vote_weight_uncast`.
   - Bekräfta att `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. På bladet **Alternativ** stämmer du av den viktade kolumnen `score` mot `vote_weight_cast`:
   - **Förslag** och **flerval med ett val:** Summan av viktade poäng per alternativ plus `vote_weight_none_of_the_above` (om aktiverat) är lika med `vote_weight_cast`.
   - **Flerval med flera val:** Varje alternativs viktade poäng är högst `vote_weight_cast`, och summan av viktade poäng per alternativ ligger inom `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Prickomröstning:** Summan av viktade poäng per alternativ är högst `points_per_voter × vote_weight_cast`.
   - **Betygsomröstning:** Varje alternativs viktade `average` ligger mellan `score_min` och `score_max`, och dess viktade `score` ligger mellan `score_min × vote_weight_cast` och `score_max × vote_weight_cast`.
   - **Rangordning:** När varje väljare rangordnar samma antal alternativ `n` är summan av viktade poäng per alternativ lika med `vote_weight_cast × n × (n + 1) ÷ 2`.

Om till exempel tre väljare med vikterna `2`, `1` och `1` röstar på ett förslag (och en väljare med vikten `2` inte röstar) blir summan på bladet **Väljare** `4` i avgiven vikt och `2` i ej avgiven vikt (`6` röstberättigad), och de viktade rösterna på bladet **Alternativ** för Håller med, Håller inte med och Avstår summerar till `4`.

<!-- translation-section: stv-elections -->

## Granska STV-val

[STV-val](/en/user_manual/polls/stv) är alltid oviktade och kan granskas i två steg: verifiera röstlängden och räkna sedan om röstsedlarna oberoende.

1. Ladda ner **XLSX**-exporten (eller **CSV**-exporten) och kontrollera bladet **Väljare** (eller bladet **Röster** för öppna val) för att bekräfta röstberättigande och verifiera `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Ladda ner **BLT**-exporten från **Visa röster** eller omröstningsmenyn. BLT-filen listar kandidatrangordningar grupperade efter identiskt mönster med antal röstsedlar, utan väljaridentiteter, röstsedel-ID:n eller inlämningsordning.
3. Bekräfta att summan av antalet röstsedlar i BLT-filen är lika med `vote_count_cast` på bladet **Omröstning**.
4. Läs in BLT-filen i ett oberoende STV-räkningsverktyg konfigurerat med samma antal platser, räkningsmetod (Scottish STV eller Meek STV) och kvot (Droop eller Hare) för att verifiera de valda kandidaterna och överföringarna runda för runda.

<!-- translation-section: scope-of-audit -->

## Vad en Loomio-granskning bevisar och inte bevisar

En Loomio-granskning låter admins och medlemmar oberoende verifiera:

- vilka som var röstberättigade, vem som bjöd in dem och om någon lades till efter öppning,
- de exakta röstvikter som låstes för varje väljare,
- att utfärdade, avgivna och ej avgivna väljarantal och röstvikter stämmer överens,
- att alternativens totalsummor och kvorumberäkningar stämmer överens med avgivet deltagande, och
- för STV-val, att en oberoende omräkning av de exporterade BLT-rangordningarna ger samma vinnare.

I anonyma omröstningar tillhandahåller Loomio separation på applikationsnivå mellan väljaridentiteter och inlämnade val. Det ger inte kryptografiska bevis (som end-to-end-verifierbara kvitton) som skyddar mot en serveroperatör med direkt tillgång till databasen, säkerhetskopior eller körande kod. Organisationer med lagstadgade krav på kryptografisk verifiering behöver ett röstningssystem byggt specifikt för den modellen.
