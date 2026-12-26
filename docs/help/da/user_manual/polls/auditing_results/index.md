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
  introduction: 285dba74ac69f4b2
  before-voting-opens: b7d42c8edf30ff72
  who-can-audit: a2597dd0417ef9f0
  scope-of-audit: 56bb9d7d209658f4
  auditing-tools: 4ddb53c64a0e3198
  checking-eligibility-and-weights: 3cfbb9e10d639b98
  reconciling-totals: f3e46fb929944522
  checking-the-vote-count: 89333496142f64ec
title: Revision af afstemningsresultater
title_source: e2e498696f185576
title_generated: 1e6d442482514147
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Revision af afstemningsresultater

<!-- seo-description: Sådan kontrollerer du stemmeberettigede vælgere, låste stemmevægte, deltagelsestal og resultater for navngivne, anonyme, vægtede afstemninger og STV-valg i Loomio. -->

En revision hjælper en gruppe, bestyrelse eller stemmetæller med at kontrollere, at en afstemning blev gennemført retfærdigt, og at det offentliggjorte resultat stemmer. I Loomio besvarer en revision fire praktiske spørgsmål:

- **Stemmeberettigelse:** Var de rigtige personer på vælgerlisten, og blev nogen tilføjet efter afstemningen åbnede?
- **Vægte:** Havde hver vælger den rigtige stemmevægt, og var vægtene låst, da afstemningen begyndte?
- **Afstemning af totaler:** Stemmer udstedte, afgivne og ikke-afgivne totaler (for både vælgere og stemmevægt) overens?
- **Optællingskontrol:** Hvad kan du selv kontrollere i et regneark eller en STV-optæller, og hvad tilbageholder Loomio for at beskytte vælgernes anonymitet?

Hvor langt en revision kan gå, afhænger af, om afstemningen er navngiven eller [anonym](/en/user_manual/polls/anonymous_voting), om [vægtet afstemning](/en/user_manual/polls/weighted_voting) er slået til, og om afstemningen er et [STV-valg](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Revisionsværktøjer

De fleste revisioner bruger to steder i Loomio – siden **Stemmer** og afstemningens regnearkseksport – sammen med to valgfrie eksporter til gennemgang før afstemningen og til STV-valg:

- **Siden Stemmer (`View votes`):** Viser totaler for udstedte, afgivne og ikke-afgivne stemmer (herunder samlet stemmevægt ved vægtede afstemninger), viser hver stemmeberettiget vælger med oplysning om, hvem der inviterede dem, og hvornår de tilsluttede sig, markerer alle der er tilføjet efter afstemningen åbnede (**Tilføjet efter åbning**), og lader dig søge eller filtrere efter **Stemte** og **Ikke stemt**.
- **Regnearkseksport (`XLSX` og `CSV`):** Tilgængelig via **Eksportér resultater** på **Se stemmer** eller i afstemningens **...**-menu, når afstemningen er lukket (eller mens resultaterne er synlige ved navngivne afstemninger). Hver fil indeholder tre sektioner eller ark: **Afstemning** (indstillinger, åbnings- og lukketidspunkter, kvorum samt udstedte, afgivne og ikke-afgivne totaler), **Valgmuligheder** (de beregnede resultater) og **Stemmer** (navngivne afstemninger) eller **Vælgere** (lukkede anonyme afstemninger), så du kan kontrollere summerne direkte i Excel eller Google Sheets.
- **Eksport af vælgerliste før afstemning (`XLSX` og `CSV`):** Tilgængelig for afstemningsadmins via **Eksportér vælgerliste** i afstemningens **...**-menu ved anonyme eller vægtede afstemninger, før resultaterne er åbne, så en stemmetæller eller en anden administrator kan gennemgå de stemmeberettigede vælgere og de indstillede stemmevægte, før afstemningen begynder. Den indeholder aldrig oplysninger om, hvorvidt nogen har stemt, eller resultater.
- **BLT-stemmeseddeleksport (kun STV-valg):** Tilgængelig via **Eksportér resultater** på **Se stemmer** eller i afstemningens **...**-menu, når et STV-valg er lukket. Viser grupperede kandidatrangeringer uden vælgeridentiteter, så enhver kan gentælle valget i et uafhængigt STV-optællingsværktøj.

![Et lukket vægtet afstemningskort med Se stemmer og Eksportér resultater i afstemningsmenuen fremhævet](poll-audit-entry.png)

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
2. Åbn **Administrer vælgere** for at tjekke de stemmeberettigede vælgere, justere eventuelle individuelle stemmevægte og bekræfte den samlede udstedte stemmevægt.
3. Åbn afstemningens **...**-menu, vælg **Eksportér vælgerliste**, og download **XLSX**- eller **CSV**-filen for at gemme en kopi af de stemmeberettigede vælgere og deres indstillede vægte, før afstemningen starter.
4. Lad en stemmetæller eller en anden administrator gennemgå den eksporterede liste og bekræfte den samlede udstedte stemmevægt.
5. Åbn afstemningen, når der er enighed om listen.

![Dialogen Eksportér vælgerliste, som viser downloadmulighederne XLSX og CSV til gennemgang før afstemningen](pre-vote-voter-roll.png)

Ved anonyme afstemninger låses anonymitet, vægtet afstemning, fjernelse af vælgere og eksisterende stemmevægte permanent, når afstemningen åbner. Admins kan stadig tilføje vælgere, mens afstemningen er åben, og kan eksportere den aktuelle vælgerliste når som helst før lukning; vælgerlisten før lukning indeholder aldrig oplysninger om, hvorvidt nogen har stemt, eller resultater.

<!-- translation-section: checking-eligibility-and-weights -->

## Kontrol af stemmeberettigelse og stemmevægte

Kontrol af vælgerlisten fungerer på samme måde ved alle afstemninger – navngivne eller anonyme, vægtede eller uvægtede.

Åbn **Se stemmer**, eller download den lukkede afstemnings **XLSX**- (eller **CSV**-)eksport, og gennemgå arket **Stemmer** (navngivne afstemninger) eller arket **Vælgere** (anonyme afstemninger):

- Bekræft, at hver række svarer til en stemmeberettiget vælger, og tjek, hvem der inviterede dem, og hvornår de blev tilføjet.
- Gennemgå alle, der er markeret med **Tilføjet efter åbning** (`added_after_open = TRUE` i eksporten), for at bekræfte, at sene tilføjelser var forventede.
- Ved vægtede afstemninger skal du bekræfte hver vælgers `vote_weight`. Hvis du eksporterede en vælgerliste før afstemningen åbnede, kan du sammenligne den med den lukkede eksport for at bekræfte, at eksisterende vælgeres vægte ikke ændrede sig.

![Siden Stemmer på en lukket anonym vægtet afstemning, som viser udstedte, afgivne og ikke-afgivne totaler, Eksportér resultater, låste stemmevægte og mærket Tilføjet efter åbning](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Afstemning af udstedte, afgivne og ikke-afgivne totaler

Afstemning af deltagelsen fungerer på samme måde på tværs af alle afstemningstyper. I **XLSX**- eller **CSV**-eksporten sammenligner du arket **Stemmer** (eller **Vælgere**) med oversigtsrækkerne på arket **Afstemning**:

- **Antal vælgere (alle afstemninger):** Tæl rækkerne, der har stemt – rækker med et `cast_at`-tidsstempel ved navngivne afstemninger eller `vote_cast = TRUE` ved lukkede anonyme afstemninger, når deltagelsesgrænsen er nået – samt rækkerne, der ikke har stemt. Bekræft, at de stemmer overens med `vote_count_cast` og `vote_count_uncast`, og at `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Stemmevægte (vægtede afstemninger):** Læg `vote_weight` sammen for afgivne rækker og ikke-afgivne rækker, bekræft, at de stemmer overens med `vote_weight_cast` og `vote_weight_uncast`, og bekræft, at `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Hvis for eksempel tre vælgere med vægtene `2`, `1` og `1` afgiver stemmer, og én vælger med vægten `2` ikke stemmer, summerer vælgerarket til `4` i afgiven vægt og `2` i ikke-afgiven vægt (`6` stemmeberettiget), hvilket stemmer overens med `vote_weight_cast = 4`, `vote_weight_uncast = 2` og `vote_weight_eligible = 6` på arket **Afstemning**.

<!-- translation-section: checking-the-vote-count -->

## Kontrol af stemmeoptællingen

Hvordan du kontrollerer totalerne for valgmulighederne på arket **Valgmuligheder**, afhænger af, om afstemningen er navngiven, anonym eller et STV-valg.

### Navngivne afstemninger (uvægtede og vægtede)

Navngivne afstemninger registrerer hver vælgers identitet sammen med deres valg, tidsstempler og stemmevægt på arket **Stemmer**. Du kan gentælle hele afstemningen direkte i et regneark: genberegn hver valgmuligheds total ud fra kolonnerne for hver mulighed på arket **Stemmer** (ved at gange hvert valg med `vote_weight` ved vægtede afstemninger), og sammenlign dine totaler med arket **Valgmuligheder**.

### Anonyme afstemninger (uvægtede og vægtede)

Anonyme afstemninger inkluderer ikke individuelle stemmesedler i eksporter. Ved anonyme uvægtede afstemninger gemmes stemmesedler uden vælgeridentiteter, tidsstempler eller indsendelsesrækkefølge. Ved anonyme vægtede afstemninger gemmer Loomio slet ikke individuelle vægtede stemmesedler eller antal vælgere pr. mulighed – at gemme en stemmeseddel sammen med en særpræget vægt (såsom `12.375`) eller kombinere antal vælgere pr. mulighed med vægtede totaler kunne afsløre, hvordan bestemte vælgere stemte. I stedet lægges hver stemme direkte til de vægtede totaler for de valgte muligheder ved indsendelse.

I stedet for at gentælle individuelle stemmesedler afstemmer du arket **Valgmuligheder** mod afstemningens **afgivne total** – `vote_count_cast` ved uvægtede afstemninger eller `vote_weight_cast` ved vægtede afstemninger (sammenlignet med den vægtede `score`-kolonne):

- **Forslag og enkeltvalgs-afstemning:** Summen af totalerne for mulighederne plus **Ingen af ovenstående** (`vote_weight_none_of_the_above` ved vægtede afstemninger, hvis slået til) er lig med den afgivne total.
- **Flervalgs-afstemning:** Hver valgmuligheds total er højst lig med den afgivne total, og summen på tværs af alle muligheder ligger mellem `choice_count_min × cast total` og `choice_count_max × cast total`.
- **Prikafstemning:** Summen på tværs af alle muligheder er højst `points_per_voter × cast total`.
- **Bedømmelsesafstemning:** Hver valgmuligheds samlede score ligger mellem `score_min × cast total` og `score_max × cast total` (og ved vægtede afstemninger ligger dens vægtede `average` mellem `score_min` og `score_max`).
- **Rangering:** Når hver vælger rangerer det samme antal muligheder `n`, er summen på tværs af alle muligheder lig med `cast total × n × (n + 1) ÷ 2`.

For at fortsætte det vægtede eksempel ovenfor: Hvis `vote_weight_cast` er `4` på et forslag, vil de vægtede stemmer fordelt på Enig, Uenig og Undlader at stemme på arket **Valgmuligheder** summere til `4`.

### STV-valg

[STV-valg](/en/user_manual/polls/stv) er altid uvægtede og kan gentælles uafhængigt ud fra eksporterede stemmesedler:

1. Vælg **Eksportér resultater** på **Se stemmer** eller i afstemningens **...**-menu, og download **BLT**-eksporten. BLT-filen viser kandidatrangeringer grupperet efter identiske mønstre med antal stemmesedler uden vælgeridentiteter, stemmeseddel-ID'er eller indsendelsesrækkefølge.
2. Bekræft, at summen af antal stemmesedler i BLT-filen er lig med `vote_count_cast` på arket **Afstemning**.
3. Indlæs BLT-filen i et uafhængigt STV-optællingsværktøj konfigureret med de samme pladser, optællingsmetode (Scottish STV eller Meek STV) og kvote (Droop eller Hare) for at kontrollere de valgte kandidater og overførslerne runde for runde.

<!-- translation-section: scope-of-audit -->

## Hvad en Loomio-revision beviser og ikke beviser

En Loomio-revision giver admins og medlemmer mulighed for uafhængigt at kontrollere:

- hvem der var stemmeberettigede, hvem der inviterede dem, og om nogen blev tilføjet efter åbning;
- de præcise stemmevægte, der er låst for hver vælger;
- at udstedte, afgivne og ikke-afgivne vælgerantal og stemmevægte stemmer overens;
- at totaler for muligheder og kvorumberegninger stemmer overens med den afgivne deltagelse; og
- for STV-valg, at en uafhængig gentælling af de eksporterede BLT-rangeringer giver de samme vindere.

Ved anonyme afstemninger giver Loomio adskillelse på applikationsniveau mellem vælgeridentiteter og indsendte valg. Det giver ikke kryptografiske beviser (såsom end-to-end-verificerbare kvitteringer), der beskytter mod en serveroperatør med direkte adgang til databasen, sikkerhedskopier eller kørende kode. Organisationer med lovkrav om kryptografisk verifikation har brug for et afstemningssystem bygget specifikt til den model.
