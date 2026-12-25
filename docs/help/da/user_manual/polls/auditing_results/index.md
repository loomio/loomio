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
  introduction: ae40c27563d9f500
  before-voting-opens: 045ba6279433231c
  who-can-audit: a2597dd0417ef9f0
  named-polls: 93de1192f0500a31
  anonymous-unweighted-polls: d698f45a88881b7c
  anonymous-weighted-polls: 9ffb95c84950ce32
  stv-elections: 48e9929f9f3008ae
  scope-of-audit: 56bb9d7d209658f4
  auditing-tools: d6fc782434e262e8
title: Revision af afstemningsresultater
title_source: e2e498696f185576
title_generated: 1e6d442482514147
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Revision af afstemningsresultater

<!-- seo-description: Sådan kontrollerer du stemmeberettigede vælgere, låste stemmevægte, deltagelsestal og resultater for navngivne, anonyme, vægtede afstemninger og STV-valg i Loomio. -->

Loomio giver medlemmer og administratorer indbyggede værktøjer til at tjekke, hvem der var stemmeberettigede, bekræfte at udstedte, afgivne og ikke-afgivne totaler stemmer overens, og kontrollere offentliggjorte resultater.

Hvor langt en revision kan gå, afhænger af, om afstemningen er navngiven eller [anonym](/en/user_manual/polls/anonymous_voting), om [vægtet afstemning](/en/user_manual/polls/weighted_voting) er slået til, og om afstemningen er et [STV-valg](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Revisionsværktøjer

De fleste revisioner bruger to steder i Loomio – siden **Stemmer** og afstemningens regnearkseksport – sammen med to valgfrie eksporter til gennemgang før afstemningen og til STV-valg:

- **Siden Stemmer (`View votes`):** Viser totaler for udstedte, afgivne og ikke-afgivne stemmer (herunder samlet stemmevægt ved vægtede afstemninger), viser hver stemmeberettiget vælger med oplysning om, hvem der inviterede dem, og hvornår de tilsluttede sig, markerer alle der er tilføjet efter afstemningen åbnede (**Tilføjet efter åbning**), og lader dig søge eller filtrere efter **Stemte** og **Ikke stemt**.
- **Regnearkseksport (`XLSX` og `CSV`):** Tilgængelig fra **Se stemmer** eller afstemningsmenuen, når afstemningen er lukket (eller mens resultaterne er synlige ved navngivne afstemninger). Hver fil indeholder tre sektioner eller ark: **Afstemning** (indstillinger, åbnings- og lukketidspunkter, kvorum samt udstedte, afgivne og ikke-afgivne totaler), **Valgmuligheder** (de beregnede resultater) og **Stemmer** (navngivne afstemninger) eller **Vælgere** (lukkede anonyme afstemninger), så du kan kontrollere summerne direkte i Excel eller Google Sheets.
- **Eksport af vælgerliste før afstemning (`XLSX` og `CSV`):** Tilgængelig for afstemningsadmins i **Administrer vælgere**, før en afstemning lukker, så en stemmetæller eller en anden administrator kan gennemgå de stemmeberettigede vælgere og de indstillede stemmevægte, før afstemningen begynder. Den indeholder aldrig oplysninger om, hvorvidt nogen har stemt, eller resultater.
- **BLT-stemmeseddeleksport (kun STV-valg):** Tilgængelig fra **Se stemmer** eller afstemningsmenuen, når et STV-valg er lukket. Viser grupperede kandidatrangeringer uden vælgeridentiteter, så enhver kan gentælle valget i et uafhængigt STV-optællingsværktøj.

<!-- translation-section: who-can-audit -->

## Hvem der kan revidere

Alle, der kan se resultatet af en lukket afstemning, kan åbne **Se stemmer** og downloade dens **XLSX**- eller **CSV**-eksport (samt **BLT**-eksport ved STV-valg).

- **Deltagelsesstatus (hvem der har stemt):** Ved anonyme afstemninger vises det kun, om den enkelte person har stemt (`vote_cast`), når nok forskellige personer har deltaget: mindst afstemningens kvorum (målt i vælgere), ellers mindst halvdelen af de stemmeberettigede vælgere, og aldrig færre end tre vælgere.
- **Individuelle stemmevægte:** Ved navngivne vægtede afstemninger kan alle, der kan se stemmerne, se hver vælgers vægt. Ved lukkede anonyme vægtede afstemninger har admins og medlemmer samme adgang til resultater og revisionsdata: når deltagelsesgrænsen er nået, ser hvert gruppemedlem, hver vælger og hver afstemningsadmin hver vælgers låste vægt, så alle kan fungere som stemmetæller og kontrollere de vægtede summer. Under denne grænse ser hver vælger kun sin egen vægt. Besøgende, der hverken er gruppemedlemmer eller vælgere i en offentlig afstemning, ser kun navne.
- **E-mailadresser:** Vises kun til gruppeadmins for at skelne mellem personer med samme navn.

<!-- translation-section: before-voting-opens -->

## Før afstemningen åbner

Til formelle afstemninger, udvalg eller generalforsamlinger bør du forberede og gemme vælgerlisten, før afstemningen begynder:

1. Opret afstemningen, og vælg **Gem som kladde (åbn senere)**, eller planlæg et fremtidigt åbningstidspunkt i trin 3 (**Åbn og luk**).
2. Åbn **Administrer vælgere** for at tjekke de stemmeberettigede vælgere og justere eventuelle individuelle stemmevægte.
3. Vælg **Eksportér vælgerliste (XLSX)** eller **Eksportér vælgerliste (CSV)** for at gemme en kopi af de stemmeberettigede vælgere og deres indstillede vægte, før afstemningen starter.
4. Lad en stemmetæller eller en anden administrator gennemgå den eksporterede liste og bekræfte den samlede udstedte stemmevægt.
5. Åbn afstemningen, når der er enighed om listen.

Ved anonyme afstemninger låses anonymitet, vægtet afstemning, fjernelse af vælgere og eksisterende stemmevægte permanent, når afstemningen åbner. Admins kan stadig tilføje vælgere, mens afstemningen er åben, og kan eksportere den aktuelle vælgerliste når som helst før lukning; vælgerlisten før lukning indeholder aldrig oplysninger om, hvorvidt nogen har stemt, eller resultater.

<!-- translation-section: named-polls -->

## Revision af navngivne afstemninger

Navngivne afstemninger registrerer hver vælgers identitet sammen med deres valg, tidsstempler og stemmevægt.

1. Download **XLSX**- (eller **CSV**-) eksporten, når afstemningen lukker.
2. På arket **Stemmer** skal du bekræfte, at hver række svarer til en stemmeberettiget vælger, og tjekke deres `vote_weight` (ved vægtede afstemninger).
3. Tæl rækker med et `cast_at`-tidsstempel, og bekræft, at totalen matcher `vote_count_cast` på arket **Afstemning**. Ved vægtede afstemninger skal du summere `vote_weight` for rækker med og uden afgivne stemmer og bekræfte, at de matcher `vote_weight_cast` og `vote_weight_uncast`.
4. Genberegn hver muligheids total direkte ud fra kolonnerne for hver mulighed på arket **Stemmer** (gang hvert valg med `vote_weight` ved vægtede afstemninger), og sammenlign med arket **Valgmuligheder**.

<!-- translation-section: anonymous-unweighted-polls -->

## Revision af anonyme uvægtede afstemninger

Anonyme uvægtede afstemninger gemmer løsrevne stemmesedler uden vælgeridentiteter, tidsstempler eller rækkefølge for indsendelse. Eksporten indeholder deltagelseslisten og samlede totaler for hver mulighed uden individuelle stemmesedler.

1. Download **XLSX**- (eller **CSV**-) eksporten, når afstemningen lukker.
2. På arket **Vælgere** skal du bekræfte de stemmeberettigede vælgere og tjekke eventuelle vælgere markeret med `added_after_open`.
3. Når deltagelsesgrænsen er nået, skal du tælle rækker med `vote_cast = TRUE` og `vote_cast = FALSE` og kontrollere, at de matcher `vote_count_cast`, `vote_count_uncast` og `vote_count_eligible` på arket **Afstemning**.
4. På arket **Valgmuligheder** skal du afstemme totalerne for hver mulighed mod `vote_count_cast`:
   - **Forslag** og **enkeltvalgs-flervalgsafstemning:** Summen af stemmetal for mulighederne plus **Ingen af ovenstående** (hvis slået til) er lig med `vote_count_cast`.
   - **Flervalgsafstemning med flere valg:** Hver muligheids antal er højst `vote_count_cast`, og det samlede antal valg ligger inden for afstemningens minimums- og maksimumsgrænser ganget med `vote_count_cast`.
   - **Prikafstemning:** Det samlede antal point på tværs af alle muligheder er højst `points_per_voter × vote_count_cast`.
   - **Bedømmelsesafstemning:** Hver muligheids samlede score ligger mellem `score_min × vote_count_cast` og `score_max × vote_count_cast`.
   - **Rangering:** Når hver vælger rangerer det samme antal muligheder `n`, er det samlede antal point på tværs af alle muligheder lig med `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Revision af anonyme vægtede afstemninger

Ved anonyme vægtede afstemninger gemmer Loomio aldrig individuelle vægtede stemmesedler eller antal vælgere pr. mulighed. At gemme en stemmeseddel sammen med en særegen vægt (såsom `12.375`) eller parre antal vælgere pr. mulighed med vægtede totaler kunne afsløre, hvordan bestemte vælgere har stemt. I stedet lægges hver stemme direkte til de vægtede totaler for de valgte muligheder, når den indsendes.

1. Sammenlign vælgerlisten fra før åbning (hvis den blev eksporteret før afstemningen åbnede) med arket **Vælgere** i den lukkede **XLSX**- eller **CSV**-eksport for at bekræfte, at eksisterende vægte ikke har ændret sig, og identificere eventuelle sent tilføjede vælgere (`added_after_open = TRUE`).
2. På arket **Vælgere** skal du kontrollere både antal vælgere og vægtsummer:
   - Tæl rækker med `vote_cast = TRUE` og `vote_cast = FALSE` mod `vote_count_cast` og `vote_count_uncast` på arket **Afstemning**.
   - Summér `vote_weight`, hvor `vote_cast = TRUE`, og bekræft, at det er lig med `vote_weight_cast`.
   - Summér `vote_weight`, hvor `vote_cast = FALSE`, og bekræft, at det er lig med `vote_weight_uncast`.
   - Bekræft, at `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. På arket **Valgmuligheder** skal du afstemme den vægtede kolonne `score` mod `vote_weight_cast`:
   - **Forslag** og **enkeltvalgs-flervalgsafstemning:** Summen af vægtede scores for mulighederne plus `vote_weight_none_of_the_above` (hvis slået til) er lig med `vote_weight_cast`.
   - **Flervalgsafstemning med flere valg:** Hver muligheids vægtede score er højst `vote_weight_cast`, og summen af vægtede scores ligger inden for `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Prikafstemning:** Summen af vægtede scores for mulighederne er højst `points_per_voter × vote_weight_cast`.
   - **Bedømmelsesafstemning:** Hver muligheids vægtede `average` ligger mellem `score_min` og `score_max`, og dens vægtede `score` ligger mellem `score_min × vote_weight_cast` og `score_max × vote_weight_cast`.
   - **Rangering:** Når hver vælger rangerer det samme antal muligheder `n`, er summen af vægtede scores for mulighederne lig med `vote_weight_cast × n × (n + 1) ÷ 2`.

Hvis for eksempel tre vælgere med vægtene `2`, `1` og `1` stemmer på et forslag (og én vælger med vægten `2` ikke stemmer), summerer arket **Vælgere** til `4` i afgiven vægt og `2` i ikke-afgiven vægt (`6` stemmeberettiget), og de vægtede stemmer på arket **Valgmuligheder** fordelt på Enig, Uenig og Undlader at stemme summerer til `4`.

<!-- translation-section: stv-elections -->

## Revision af STV-valg

[STV-valg](/en/user_manual/polls/stv) er altid uvægtede og kan revideres i to trin: kontrollér vælgerlisten, og foretag derefter en uafhængig gentælling af stemmesedlerne.

1. Download **XLSX**- (eller **CSV**-) eksporten, og tjek arket **Vælgere** (eller arket **Stemmer** ved navngivne valg) for at bekræfte stemmeberettigelse og kontrollere `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Download **BLT**-eksporten fra **Se stemmer** eller afstemningsmenuen. BLT-filen viser kandidatrangeringer grupperet efter identisk mønster med antal stemmesedler, uden vælgeridentiteter, stemmeseddel-id'er eller rækkefølge for indsendelse.
3. Bekræft, at summen af antal stemmesedler i BLT-filen er lig med `vote_count_cast` på arket **Afstemning**.
4. Indlæs BLT-filen i et uafhængigt STV-optællingsværktøj konfigureret med samme antal pladser, optællingsmetode (Scottish STV eller Meek STV) og kvote (Droop eller Hare) for at kontrollere de valgte kandidater og overførslerne runde for runde.

<!-- translation-section: scope-of-audit -->

## Hvad en Loomio-revision beviser og ikke beviser

En Loomio-revision giver admins og medlemmer mulighed for uafhængigt at kontrollere:

- hvem der var stemmeberettigede, hvem der inviterede dem, og om nogen blev tilføjet efter åbning;
- de præcise stemmevægte, der er låst for hver vælger;
- at udstedte, afgivne og ikke-afgivne vælgerantal og stemmevægte stemmer overens;
- at totaler for muligheder og kvorumberegninger stemmer overens med den afgivne deltagelse; og
- for STV-valg, at en uafhængig gentælling af de eksporterede BLT-rangeringer giver de samme vindere.

Ved anonyme afstemninger giver Loomio adskillelse på applikationsniveau mellem vælgeridentiteter og indsendte valg. Det giver ikke kryptografiske beviser (såsom end-to-end-verificerbare kvitteringer), der beskytter mod en serveroperatør med direkte adgang til databasen, sikkerhedskopier eller kørende kode. Organisationer med lovkrav om kryptografisk verifikation har brug for et afstemningssystem bygget specifikt til den model.
