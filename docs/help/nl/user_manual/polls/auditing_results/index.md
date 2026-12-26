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
  introduction: 8c3e8425d2382107
  before-voting-opens: 59f25dd8e19e726c
  who-can-audit: ddb29869a215717b
  scope-of-audit: ab3394a5643484e4
  auditing-tools: cf019304ca995877
  checking-eligibility-and-weights: a17641cfbd4131cd
  reconciling-totals: bb7f118d1e903670
  checking-the-vote-count: 8432b2d1b5f753e1
title: Peilingsresultaten controleren
title_source: e2e498696f185576
title_generated: aeef690fc8610b9b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Peilingsresultaten controleren

<!-- seo-description: Hoe je stemgerechtigde kiezers, vergrendelde stemgewichten, deelnametotalen en resultaten controleert voor peilingen op naam, anonieme peilingen, gewogen peilingen en STV-peilingen in Loomio. -->

Een controle helpt een groep, bestuur of stemopnemer om te verifiëren dat het stemmen eerlijk is verlopen en dat het gepubliceerde resultaat klopt. In Loomio beantwoordt een controle vier praktische vragen:

- **Stemgerechtigdheid:** Stonden de juiste mensen op de kiezerslijst en is er iemand toegevoegd nadat het stemmen was geopend?
- **Gewichten:** Had elke kiezer het juiste stemgewicht en waren de gewichten vergrendeld zodra het stemmen begon?
- **Aansluiting:** Kloppen de totalen van uitgegeven, uitgebrachte en niet-uitgebrachte stemmen (voor zowel kiezers als stemgewicht)?
- **Controle van de telling:** Wat kun je zelf verifiëren in een spreadsheet of STV-telprogramma, en wat houdt Loomio achter om de anonimiteit van kiezers te beschermen?

Hoe ver een controle kan gaan, hangt af van of de peiling op naam of [anoniem](/en/user_manual/polls/anonymous_voting) is, of [gewogen stemmen](/en/user_manual/polls/weighted_voting) is ingeschakeld en of de peiling een [Verkiezing (STV)](/en/user_manual/polls/stv) is.

<!-- translation-section: auditing-tools -->

## Controlehulpmiddelen

De meeste controles gebruiken twee plekken in Loomio — de pagina **Stemmen** en de spreadsheetexports van de peiling — samen met twee optionele exports voor controle vóór het stemmen en voor STV-verkiezingen:

- **De pagina Stemmen (`View votes`):** Toont het totaal aantal uitgegeven, uitgebrachte en niet-uitgebrachte stemmen (inclusief totalen van het stemgewicht bij gewogen peilingen), vermeldt elke stemgerechtigde kiezer met wie hen heeft uitgenodigd en wanneer ze lid werden, markeert iedereen die na de opening van het stemmen is toegevoegd (**Toegevoegd na opening**), en laat je zoeken of filteren op **Gestemd** en **Niet gestemd**.
- **Spreadsheetexports (`XLSX` en `CSV`):** Beschikbaar via **Resultaten exporteren** op **Bekijk stemmen** of in het **...**-menu van de peiling nadat het stemmen is gesloten (of terwijl resultaten zichtbaar zijn bij peilingen op naam). Elk bestand bevat drie secties of tabbladen: **Peiling** (instellingen, openings- en sluitingstijden, quorum en totalen voor uitgegeven, uitgebrachte en niet-uitgebrachte stemmen), **Opties** (de berekende resultaten) en **Stemmen** (peilingen op naam) of **Kiezers** (gesloten anonieme peilingen), zodat je de totalen rechtstreeks in Excel of Google Sheets kunt controleren.
- **Export van de kiezerslijst vóór het stemmen (`XLSX` en `CSV`):** Beschikbaar voor peilingsadmins via **Kiezerslijst exporteren** in het **...**-menu van de peiling bij anonieme of gewogen peilingen voordat de resultaten open zijn, zodat een stemopnemer of tweede admin de stemgerechtigde kiezers en ingestelde stemgewichten kan controleren voordat het stemmen begint. Deze bevat nooit of iemand heeft gestemd of enig resultaat.
- **BLT-stembiljetexport (alleen Verkiezing / STV):** Beschikbaar via **Resultaten exporteren** op **Bekijk stemmen** of in het **...**-menu van de peiling nadat een STV-verkiezing is gesloten. Vermeldt gegroepeerde rangschikkingen van kandidaten zonder kiezersidentiteiten, zodat iedereen de verkiezing opnieuw kan tellen in een onafhankelijk STV-telprogramma.

![Een gesloten gewogen peilingskaart met Bekijk stemmen en Resultaten exporteren in het peilingsmenu gemarkeerd](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Wie kan controleren

Iedereen die het resultaat van een gesloten peiling mag bekijken, kan **Bekijk stemmen** openen en de **XLSX**- of **CSV**-export downloaden (en de **BLT**-export voor STV-verkiezingen).

- **Deelnamestatus (wie heeft gestemd):** Bij anonieme peilingen wordt pas getoond of elke persoon heeft gestemd (`vote_cast`) zodra voldoende verschillende mensen hebben deelgenomen: minstens het quorum van de peiling (gemeten in kiezers), anders minstens de helft van de stemgerechtigde kiezers, en nooit minder dan drie kiezers.
- **Individuele stemgewichten:** Bij gewogen peilingen op naam ziet iedereen die de stemmen mag bekijken het stemgewicht van elke kiezer. Bij gesloten anonieme gewogen peilingen hebben admins en leden dezelfde toegang tot resultaten en controlegegevens: zodra de deelnamedrempel is bereikt, ziet elk groepslid, elke kiezer van de peiling en elke admin van de peiling het vergrendelde stemgewicht van elke kiezer, zodat iedereen als stemopnemer kan optreden en de gewogen totalen kan controleren. Onder die drempel ziet elke kiezer alleen het eigen stemgewicht. Bezoekers die geen groepslid en geen kiezer zijn bij een openbare peiling zien alleen namen.
- **E-mailadressen:** Alleen zichtbaar voor groepsadmins, om mensen met dezelfde naam van elkaar te onderscheiden.

<!-- translation-section: before-voting-opens -->

## Voordat het stemmen begint

Bereid bij formele stemrondes, commissies of jaarlijkse algemene vergaderingen de kiezerslijst voor en sla deze op voordat het stemmen begint:

1. Maak de peiling aan en kies **Opslaan als concept (later openen)** of plan een toekomstig openingstijdstip in stap 3 (**Openen & sluiten**).
2. Open **Kiezers beheren** om de stemgerechtigde kiezers te controleren, eventuele individuele stemgewichten aan te passen en het totale uitgegeven stemgewicht te bevestigen.
3. Open het **...**-menu van de peiling, selecteer **Kiezerslijst exporteren** en download het **XLSX**- of **CSV**-bestand om een kopie van de stemgerechtigde kiezers en hun ingestelde stemgewichten op te slaan voordat het stemmen begint.
4. Laat een stemopnemer of een tweede admin de geëxporteerde lijst controleren en het totale uitgegeven stemgewicht bevestigen.
5. Open het stemmen zodra de lijst is goedgekeurd.

![Het dialoogvenster Kiezerslijst exporteren met XLSX- en CSV-downloadopties voor controle vóór het stemmen](pre-vote-voter-roll.png)

Bij anonieme peilingen worden anonimiteit, gewogen stemmen, het verwijderen van kiezers en bestaande stemgewichten permanent vergrendeld zodra het stemmen opent. Admins kunnen nog steeds kiezers toevoegen terwijl het stemmen open is, en kunnen op elk moment vóór sluiting de huidige kiezerslijst exporteren; de kiezerslijst vóór sluiting bevat nooit of iemand heeft gestemd of enig resultaat.

<!-- translation-section: checking-eligibility-and-weights -->

## Stemgerechtigdheid en stemgewichten controleren

Het controleren van de kiezerslijst werkt op dezelfde manier bij elke peiling — op naam of anoniem, gewogen of ongewogen.

Open **Bekijk stemmen** of download de **XLSX**- (of **CSV**-)export van de gesloten peiling en bekijk het tabblad **Stemmen** (peilingen op naam) of **Kiezers** (anonieme peilingen):

- Bevestig dat elke rij overeenkomt met een stemgerechtigde kiezer en controleer wie hen heeft uitgenodigd en wanneer ze zijn toegevoegd.
- Controleer iedereen die is gemarkeerd met **Toegevoegd na opening** (`added_after_open = TRUE` in de export) om te bevestigen dat late toevoegingen verwacht waren.
- Bevestig bij gewogen peilingen de `vote_weight` van elke kiezer. Als je vóór het openen van het stemmen een kiezerslijst hebt geëxporteerd, vergelijk deze dan met de gesloten export om te bevestigen dat de gewichten van bestaande kiezers niet zijn gewijzigd.

![De pagina Stemmen van een gesloten anonieme gewogen peiling met uitgegeven, uitgebrachte en niet-uitgebrachte totalen, Resultaten exporteren, vergrendelde stemgewichten en een badge Toegevoegd na opening](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Uitgegeven, uitgebrachte en niet-uitgebrachte totalen controleren

Het controleren van de deelname werkt bij alle soorten peilingen op dezelfde manier. Vergelijk in de **XLSX**- of **CSV**-export het tabblad **Stemmen** (of **Kiezers**) met de samenvattingsrijen op het tabblad **Peiling**:

- **Aantal kiezers (alle peilingen):** Tel de rijen die hebben gestemd — rijen met een `cast_at`-tijdstempel bij peilingen op naam, of `vote_cast = TRUE` bij gesloten anonieme peilingen zodra de deelnamedrempel is bereikt — en de rijen die niet hebben gestemd. Bevestig dat ze overeenkomen met `vote_count_cast` en `vote_count_uncast`, en dat `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Stemgewichten (gewogen peilingen):** Tel `vote_weight` op voor uitgebrachte en niet-uitgebrachte rijen, bevestig dat ze overeenkomen met `vote_weight_cast` en `vote_weight_uncast`, en bevestig dat `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Als bijvoorbeeld drie kiezers met gewichten `2`, `1` en `1` stemmen en één kiezer met gewicht `2` niet stemt, telt het kiezerstabblad op tot `4` uitgebracht gewicht en `2` niet-uitgebracht gewicht (`6` stemgerechtigd), wat overeenkomt met `vote_weight_cast = 4`, `vote_weight_uncast = 2` en `vote_weight_eligible = 6` op het tabblad **Peiling**.

<!-- translation-section: checking-the-vote-count -->

## De stemmentelling controleren

Hoe je de optietotalen op het tabblad **Opties** controleert, hangt af van of de peiling op naam is, anoniem is of een Verkiezing (STV) is.

### Peilingen op naam (ongewogen en gewogen)

Bij peilingen op naam wordt de identiteit van elke kiezer samen met diens keuzes, tijdstempels en stemgewicht vastgelegd op het tabblad **Stemmen**. Je kunt de hele peiling rechtstreeks in een spreadsheet opnieuw tellen: herbereken het totaal van elke optie op basis van de kolommen per optie op het tabblad **Stemmen** (vermenigvuldig elke keuze met `vote_weight` bij gewogen peilingen) en vergelijk je totalen met het tabblad **Opties**.

### Anonieme peilingen (ongewogen en gewogen)

Anonieme peilingen bevatten geen individuele stembiljetten in exports. Bij anonieme ongewogen peilingen worden stembiljetten opgeslagen zonder kiezersidentiteiten, tijdstempels of volgorde van indienen. Bij anonieme gewogen peilingen slaat Loomio helemaal geen individuele gewogen stembiljetten of aantallen kiezers per optie op — het opslaan van een stembiljet naast een onderscheidend stemgewicht (zoals `12.375`) of het combineren van kiezersaantallen per optie met gewogen totalen zou kunnen onthullen hoe specifieke kiezers hebben gestemd. Elke stem wordt bij het indienen rechtstreeks opgeteld bij de gewogen totalen van de gekozen opties.

Tel niet elk afzonderlijk stembiljet opnieuw, maar vergelijk het tabblad **Opties** met het **totaal aantal uitgebrachte stemmen** van de peiling — `vote_count_cast` bij ongewogen peilingen, of `vote_weight_cast` bij gewogen peilingen (vergeleken met de gewogen kolom `score`):

- **Voorstel en meerkeuze met enkele keuze:** De som van de optietotalen plus **Geen van bovenstaande** (`vote_weight_none_of_the_above` bij gewogen peilingen, indien ingeschakeld) is gelijk aan het totaal aantal uitgebrachte stemmen.
- **Meerkeuze met meerdere keuzes:** Het totaal van elke optie is hoogstens gelijk aan het totaal aantal uitgebrachte stemmen, en de som van alle opties ligt tussen `choice_count_min × cast total` en `choice_count_max × cast total`.
- **Puntenverdeling:** De som van alle opties is hoogstens `points_per_voter × cast total`.
- **Beoordelingspeiling:** De totaalscore van elke optie ligt tussen `score_min × cast total` en `score_max × cast total` (en bij gewogen peilingen ligt de gewogen `average` tussen `score_min` en `score_max`).
- **Ranking:** Wanneer elke kiezer hetzelfde aantal opties `n` rangschikt, is de som van alle opties gelijk aan `cast total × n × (n + 1) ÷ 2`.

Om het gewogen voorbeeld hierboven voort te zetten: als `vote_weight_cast` gelijk is aan `4` bij een Voorstel, tellen de gewogen stemmen voor Eens, Oneens en Onthouding op het tabblad **Opties** op tot `4`.

### Verkiezing (STV)-peilingen

[Verkiezing (STV)](/en/user_manual/polls/stv)-peilingen zijn altijd ongewogen en kunnen onafhankelijk opnieuw worden geteld op basis van geëxporteerde stembiljetten:

1. Selecteer **Resultaten exporteren** op **Bekijk stemmen** of in het **...**-menu van de peiling en download de **BLT**-export. Het BLT-bestand bevat rangschikkingen van kandidaten gegroepeerd op identiek patroon met aantallen stembiljetten, zonder kiezersidentiteiten, stembiljet-ID's of volgorde van indienen.
2. Controleer of de som van de aantallen stembiljetten in het BLT-bestand gelijk is aan `vote_count_cast` op het tabblad **Peiling**.
3. Laad het BLT-bestand in een onafhankelijk STV-telprogramma dat is geconfigureerd met dezelfde zetels, telmethode (Scottish STV of Meek STV) en quotum (Droop of Hare) om de gekozen kandidaten en overdrachten per ronde te verifiëren.

<!-- translation-section: scope-of-audit -->

## Wat een Loomio-controle wel en niet bewijst

Met een Loomio-controle kunnen admins en leden onafhankelijk verifiëren:

- wie stemgerechtigd was, wie diegene heeft uitgenodigd en of er iemand na opening is toegevoegd;
- welke exacte stemgewichten voor elke kiezer zijn vergrendeld;
- dat de uitgegeven, uitgebrachte en niet-uitgebrachte aantallen kiezers en stemgewichten met elkaar kloppen;
- dat optietotalen en quorumberekeningen overeenkomen met de uitgebrachte deelname; en
- voor STV-verkiezingen, dat een onafhankelijke hertelling van de geëxporteerde BLT-rangschikkingen dezelfde winnaars oplevert.

Bij anonieme peilingen biedt Loomio scheiding op applicatieniveau tussen kiezersidentiteiten en ingediende keuzes. Het biedt geen cryptografische bewijzen (zoals end-to-end verifieerbare ontvangstbewijzen) die beschermen tegen een serverbeheerder met directe toegang tot de database, back-ups of draaiende code. Organisaties met wettelijke eisen voor cryptografische verificatie hebben een stemsysteem nodig dat specifiek voor dat model is gebouwd.
