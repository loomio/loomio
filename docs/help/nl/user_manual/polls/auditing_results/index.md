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
  introduction: 6f45c056f9f2fd41
  before-voting-opens: 61f514e79d8577b6
  who-can-audit: ddb29869a215717b
  named-polls: 88bcc864f0d6c0fd
  anonymous-unweighted-polls: 2b94b5a4da68fcce
  anonymous-weighted-polls: cc118fa0e3e763f0
  stv-elections: 304ed6c1aa7d4c60
  scope-of-audit: ab3394a5643484e4
  auditing-tools: 5b65a8bfa0e01e31
title: Peilingsresultaten controleren
title_source: e2e498696f185576
title_generated: aeef690fc8610b9b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Peilingsresultaten controleren

<!-- seo-description: Hoe je stemgerechtigde kiezers, vergrendelde stemgewichten, deelnametotalen en resultaten controleert voor peilingen op naam, anonieme peilingen, gewogen peilingen en STV-peilingen in Loomio. -->

Loomio biedt leden en admins ingebouwde hulpmiddelen om te controleren wie stemgerechtigd was, te bevestigen dat de totalen van uitgegeven, uitgebrachte en niet-uitgebrachte stemmen kloppen, en gepubliceerde resultaten te verifiëren.

Hoe ver een controle kan gaan, hangt af van of de peiling op naam of [anoniem](/en/user_manual/polls/anonymous_voting) is, of [gewogen stemmen](/en/user_manual/polls/weighted_voting) is ingeschakeld en of de peiling een [Verkiezing (STV)](/en/user_manual/polls/stv) is.

<!-- translation-section: auditing-tools -->

## Controlehulpmiddelen

De meeste controles gebruiken twee plekken in Loomio — de pagina **Stemmen** en de spreadsheetexports van de peiling — samen met twee optionele exports voor controle vóór het stemmen en voor STV-verkiezingen:

- **De pagina Stemmen (`View votes`):** Toont het totaal aantal uitgegeven, uitgebrachte en niet-uitgebrachte stemmen (inclusief totalen van het stemgewicht bij gewogen peilingen), vermeldt elke stemgerechtigde kiezer met wie hen heeft uitgenodigd en wanneer ze lid werden, markeert iedereen die na de opening van het stemmen is toegevoegd (**Toegevoegd na opening**), en laat je zoeken of filteren op **Gestemd** en **Niet gestemd**.
- **Spreadsheetexports (`XLSX` en `CSV`):** Beschikbaar via **Bekijk stemmen** of het peilingsmenu nadat het stemmen is gesloten (of terwijl resultaten zichtbaar zijn bij peilingen op naam). Elk bestand bevat drie secties of tabbladen: **Peiling** (instellingen, openings- en sluitingstijden, quorum en totalen voor uitgegeven, uitgebrachte en niet-uitgebrachte stemmen), **Opties** (de berekende resultaten) en **Stemmen** (peilingen op naam) of **Kiezers** (gesloten anonieme peilingen), zodat je de totalen rechtstreeks in Excel of Google Sheets kunt controleren.
- **Export van de kiezerslijst vóór het stemmen (`XLSX` en `CSV`):** Beschikbaar voor peilingsadmins in **Kiezers beheren** voordat een peiling sluit, zodat een stemopnemer of tweede admin de stemgerechtigde kiezers en ingestelde stemgewichten kan controleren voordat het stemmen begint. Deze bevat nooit of iemand heeft gestemd of enig resultaat.
- **BLT-stembiljetexport (alleen Verkiezing / STV):** Beschikbaar via **Bekijk stemmen** of het peilingsmenu nadat een STV-verkiezing is gesloten. Vermeldt gegroepeerde rangschikkingen van kandidaten zonder kiezersidentiteiten, zodat iedereen de verkiezing opnieuw kan tellen in een onafhankelijk STV-telprogramma.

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
2. Open **Kiezers beheren** om de stemgerechtigde kiezers te controleren en eventuele individuele stemgewichten aan te passen.
3. Selecteer **Exporteer kiezerslijst (XLSX)** of **Exporteer kiezerslijst (CSV)** om een kopie van de stemgerechtigde kiezers en hun ingestelde stemgewichten op te slaan voordat het stemmen begint.
4. Laat een stemopnemer of een tweede admin de geëxporteerde lijst controleren en het totale uitgegeven stemgewicht bevestigen.
5. Open het stemmen zodra de lijst is goedgekeurd.

Bij anonieme peilingen worden anonimiteit, gewogen stemmen, het verwijderen van kiezers en bestaande stemgewichten permanent vergrendeld zodra het stemmen opent. Admins kunnen nog steeds kiezers toevoegen terwijl het stemmen open is, en kunnen op elk moment vóór sluiting de huidige kiezerslijst exporteren; de kiezerslijst vóór sluiting bevat nooit of iemand heeft gestemd of enig resultaat.

<!-- translation-section: named-polls -->

## Peilingen op naam controleren

Peilingen op naam leggen de identiteit van elke kiezer vast samen met diens keuzes, tijdstempels en stemgewicht.

1. Download de **XLSX**- (of **CSV**-)export nadat de peiling is gesloten.
2. Controleer op het tabblad **Stemmen** dat elke rij overeenkomt met een stemgerechtigde kiezer en controleer diens `vote_weight` (bij gewogen peilingen).
3. Tel de rijen met een `cast_at`-tijdstempel en bevestig dat het totaal overeenkomt met `vote_count_cast` op het tabblad **Peiling**. Tel bij gewogen peilingen `vote_weight` op voor uitgebrachte en niet-uitgebrachte rijen en bevestig dat ze overeenkomen met `vote_weight_cast` en `vote_weight_uncast`.
4. Herbereken het totaal van elke optie rechtstreeks vanuit de kolommen per optie op het tabblad **Stemmen** (vermenigvuldig elke keuze met `vote_weight` bij gewogen peilingen) en vergelijk dit met het tabblad **Opties**.

<!-- translation-section: anonymous-unweighted-polls -->

## Anonieme ongewogen peilingen controleren

Anonieme ongewogen peilingen slaan losgekoppelde stembiljetten op zonder kiezersidentiteiten, tijdstempels of volgorde van indienen. Exports bevatten de deelnemerslijst en samengevoegde optietotalen, zonder individuele stembiljetten.

1. Download de **XLSX**- (of **CSV**-)export nadat de peiling is gesloten.
2. Controleer op het tabblad **Kiezers** de stemgerechtigde kiezers en bekijk eventuele kiezers met `added_after_open`.
3. Tel, wanneer de deelnamedrempel is bereikt, de rijen met `vote_cast = TRUE` en `vote_cast = FALSE` en controleer of ze overeenkomen met `vote_count_cast`, `vote_count_uncast` en `vote_count_eligible` op het tabblad **Peiling**.
4. Stem op het tabblad **Opties** de optietotalen af op `vote_count_cast`:
   - **Voorstel** en **meerkeuze met één keuze:** De som van de stemmentotalen per optie plus **Geen van bovenstaande** (indien ingeschakeld) is gelijk aan `vote_count_cast`.
   - **Meerkeuze met meerdere keuzes:** Het aantal stemmen voor elke optie is ten hoogste `vote_count_cast`, en het totale aantal keuzes ligt tussen de minimale en maximale keuzelimiet van de peiling vermenigvuldigd met `vote_count_cast`.
   - **Puntenverdeling:** Het totale aantal punten over alle opties is ten hoogste `points_per_voter × vote_count_cast`.
   - **Beoordelingspeiling:** De totaalscore van elke optie ligt tussen `score_min × vote_count_cast` en `score_max × vote_count_cast`.
   - **Ranking:** Wanneer elke kiezer hetzelfde aantal opties `n` rangschikt, is het totale aantal punten over alle opties gelijk aan `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Anonieme gewogen peilingen controleren

Bij anonieme gewogen peilingen slaat Loomio nooit individuele gewogen stembiljetten of kiezersaantallen per optie op. Het opslaan van een stembiljet naast een onderscheidend stemgewicht (zoals `12.375`) of het combineren van kiezersaantallen per optie met gewogen totalen zou kunnen onthullen hoe specifieke kiezers hebben gestemd. In plaats daarvan wordt elke stem bij het indienen direct opgeteld bij de gewogen totalen van de gekozen opties.

1. Vergelijk de kiezerslijst van vóór opening (indien geëxporteerd voordat het stemmen begon) met het tabblad **Kiezers** in de gesloten **XLSX**- of **CSV**-export om te bevestigen dat bestaande stemgewichten niet zijn gewijzigd en om later toegevoegde kiezers te identificeren (`added_after_open = TRUE`).
2. Controleer op het tabblad **Kiezers** zowel de kiezersaantallen als de sommen van de stemgewichten:
   - Tel de rijen met `vote_cast = TRUE` en `vote_cast = FALSE` en vergelijk ze met `vote_count_cast` en `vote_count_uncast` op het tabblad **Peiling**.
   - Tel `vote_weight` op waar `vote_cast = TRUE` en bevestig dat dit gelijk is aan `vote_weight_cast`.
   - Tel `vote_weight` op waar `vote_cast = FALSE` en bevestig dat dit gelijk is aan `vote_weight_uncast`.
   - Bevestig dat `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Stem op het tabblad **Opties** de gewogen kolom `score` af op `vote_weight_cast`:
   - **Voorstel** en **meerkeuze met één keuze:** De som van de gewogen optiescores plus `vote_weight_none_of_the_above` (indien ingeschakeld) is gelijk aan `vote_weight_cast`.
   - **Meerkeuze met meerdere keuzes:** De gewogen score van elke optie is ten hoogste `vote_weight_cast`, en de som van de gewogen optiescores valt binnen `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Puntenverdeling:** De som van de gewogen optiescores is ten hoogste `points_per_voter × vote_weight_cast`.
   - **Beoordelingspeiling:** Het gewogen `average` van elke optie ligt tussen `score_min` en `score_max`, en de gewogen `score` ligt tussen `score_min × vote_weight_cast` en `score_max × vote_weight_cast`.
   - **Ranking:** Wanneer elke kiezer hetzelfde aantal opties `n` rangschikt, is de som van de gewogen optiescores gelijk aan `vote_weight_cast × n × (n + 1) ÷ 2`.

Bijvoorbeeld: als drie kiezers met stemgewichten `2`, `1` en `1` stemmen op een Voorstel (en één kiezer met stemgewicht `2` niet stemt), telt het tabblad **Kiezers** op tot `4` uitgebracht stemgewicht en `2` niet-uitgebracht stemgewicht (`6` stemgerechtigd), en tellen de gewogen stemmen op het tabblad **Opties** voor Eens, Oneens en Onthouding op tot `4`.

<!-- translation-section: stv-elections -->

## Verkiezing (STV)-peilingen controleren

[Verkiezing (STV)](/en/user_manual/polls/stv)-peilingen zijn altijd ongewogen en kunnen in twee stappen worden gecontroleerd: verifieer de kiezerslijst en hertel daarna onafhankelijk de stembiljetten.

1. Download de **XLSX**- (of **CSV**-)export en controleer het tabblad **Kiezers** (of het tabblad **Stemmen** bij verkiezingen op naam) om de stemgerechtigdheid te bevestigen en te controleren of `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Download de **BLT**-export via **Bekijk stemmen** of het peilingsmenu. Het BLT-bestand vermeldt kandidaatrangschikkingen gegroepeerd op identiek patroon met aantallen stembiljetten, zonder kiezersidentiteiten, stembiljet-ID's of volgorde van indienen.
3. Bevestig dat de som van de aantallen stembiljetten in het BLT-bestand gelijk is aan `vote_count_cast` op het tabblad **Peiling**.
4. Laad het BLT-bestand in een onafhankelijke STV-teltool met dezelfde zetels, telmethode (Scottish STV of Meek STV) en hetzelfde quotum (Droop of Hare) om de gekozen kandidaten en de overdrachten per ronde te verifiëren.

<!-- translation-section: scope-of-audit -->

## Wat een Loomio-controle wel en niet bewijst

Met een Loomio-controle kunnen admins en leden onafhankelijk verifiëren:

- wie stemgerechtigd was, wie diegene heeft uitgenodigd en of er iemand na opening is toegevoegd;
- welke exacte stemgewichten voor elke kiezer zijn vergrendeld;
- dat de uitgegeven, uitgebrachte en niet-uitgebrachte aantallen kiezers en stemgewichten met elkaar kloppen;
- dat optietotalen en quorumberekeningen overeenkomen met de uitgebrachte deelname; en
- voor STV-verkiezingen, dat een onafhankelijke hertelling van de geëxporteerde BLT-rangschikkingen dezelfde winnaars oplevert.

Bij anonieme peilingen biedt Loomio scheiding op applicatieniveau tussen kiezersidentiteiten en ingediende keuzes. Het biedt geen cryptografische bewijzen (zoals end-to-end verifieerbare ontvangstbewijzen) die beschermen tegen een serverbeheerder met directe toegang tot de database, back-ups of draaiende code. Organisaties met wettelijke eisen voor cryptografische verificatie hebben een stemsysteem nodig dat specifiek voor dat model is gebouwd.
