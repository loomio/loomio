---
sections:
  introduction: 27a5a12bab3babf8
  what-s-in-the-report: a857f9d955851358
  actions-per-month: 4b2aebb7a8d1ecae
  tag-usage: c05217a052bc0da0
  actions-per-user: '09a02dafc160037a'
  voting-record-per-user: e878e48f58f98b54
  users-per-country: 03111e1b5f9a6697
  actions-per-country: d47acd62f17f41e7
generated:
  introduction: f8e425d4c4d94392
  what-s-in-the-report: 6d73ff131a124e97
  actions-per-month: cb00c72e010c990c
  tag-usage: 481fd59c6bbd56f0
  actions-per-user: ef59bba35b750a0f
  voting-record-per-user: 2e217f64ca443633
  users-per-country: 2ef9dffc5c708d2a
  actions-per-country: f928d7fff2dec95e
title: Deltagelsesrapport
title_source: ee140bf2af2bcf29
title_generated: 61f7ad927eeb1c70
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/groups/participation_report/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Deltagelsesrapport

Deltagelsesrapporten viser aktiviteten i din Loomio-gruppe og dens undergrupper.

Du kan vælge, hvilke grupper der skal medtages, angive en start- og slutdato og gruppere resultater efter år, måned, uge eller dag.

Alle gruppemedlemmer kan se rapporten, men hver person ser kun resultater for de grupper, de er medlem af. Forskellige medlemmer kan derfor se forskellige samlede tal.

Åbn **Indstillinger** på gruppesiden, og vælg **Deltagelsesrapport** for at åbne rapporten. Vælg en kolonneoverskrift i en af rapportens tabeller for at sortere efter den kolonne.

![Deltagelsesrapport på siden med indstillinger for Oatmilk Cooperative](group_participation_report.png)

<!-- translation-section: what-s-in-the-report -->

## Rapportens indhold

<!-- translation-section: actions-per-month -->

### Handlinger over tid

Denne graf viser antallet af tråde, kommentarer, afstemninger, stemmer og reaktioner i hvert valgt tidsinterval, så du kan se ændringer i aktiviteten. Vælg en etiket på grafen for at skjule eller vise den pågældende måling.

![Deltagelsesrapportens indstillinger, samlede tal og aktivitetsgraf for Oatmilk Cooperative](group_participation_report_graph.png)

<!-- translation-section: tag-usage -->

### Brug af tags

Dette diagram viser, hvor ofte tags blev anvendt i den valgte periode, for eksempel hvor mange diskussioner der brugte en bestemt beslutningsproces eller skabelon.

![Tagaktivitet over tid for Produktion, Cafésamarbejder og Drift](group_participation_report_tags.png)

<!-- translation-section: actions-per-user -->

### Handlinger pr. bruger

Denne tabel viser, hvor mange tråde, kommentarer, afstemninger, stemmer og reaktioner hvert medlem bidrog med i den valgte periode.

Slå **Kun delegerede** til for at begrænse tabellen til nuværende delegerede i de valgte grupper. Deres aktivitet lægges sammen på tværs af de valgte grupper, og delegerede uden aktivitet vises også. CSV-downloaden bruger det samme filter.

![Handlinger pr. delegeret med tre niveauer af deltagelse](group_participation_report_actions_per_user.png)

<!-- translation-section: voting-record-per-user -->

### Stemmehistorik pr. bruger

Denne tabel sammenligner antallet af stemmer, som hver person fik mulighed for at afgive, med antallet af stemmer, de afgav. Den viser manglende stemmer og fremhæver personer, der afgav alle de stemmer, de fik mulighed for at afgive. En person, der ikke fik mulighed for at afgive nogen stemmer, markeres ikke som en, der har afgivet alle stemmer. Anonyme afstemninger er udeladt, fordi anonyme stemmer ikke er knyttet til de enkelte vælgere.

Slå **Kun delegerede** til for at se nuværende delegeredes stemmehistorik. CSV-downloaden bruger de samme filtre for navn og delegerede.

![Delegeredes stemmehistorik med mulige, afgivne og manglende stemmer](group_participation_report_voting_record.png)

<!-- translation-section: users-per-country -->

### Brugere pr. land

Denne tabel viser, hvor mange medlemmer af de valgte grupper der befinder sig i hvert land, baseret på deres aktuelle IP-adresse.

![Brugere pr. land i de valgte grupper](group_participation_report_users_per_country.png)

<!-- translation-section: actions-per-country -->

### Handlinger pr. land

Denne tabel grupperer tråde, kommentarer, afstemninger, stemmer og reaktioner efter det land, der er registreret for hvert medlem.

![Handlinger grupperet efter land](group_participation_report_actions_per_country.png)
