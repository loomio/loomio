---
sections:
  introduction: 6cccb1690d444dd2
  apply-tags: dfa06440d6c97396
  create-tags: 97aa7a1a0f420951
  template-tags: 3ddcc6c204aa843f
  edit-tags: bb9dfb8a5abe7a27
  edit-tag-in-thread-or-poll: b71467aa1248d110
  tag-contributions: b42bdd723f9d5ddc
  find-tagged-contributions: 98ec0cbfdec75f7f
  global-search: f0642d120d74931f
generated:
  introduction: 3a471d0d9d1c7607
  apply-tags: 4ed5855d6661fd60
  create-tags: a65dd2c7087b5810
  template-tags: 6d737bca03ef08b3
  edit-tags: 78c57684b88ee68d
  edit-tag-in-thread-or-poll: f1f1d98176e7cf83
  tag-contributions: 0f4d21323437c34a
  find-tagged-contributions: b6d6d56647f6d76b
  global-search: a69a18eb60b1d393
title: Kategori tags
title_source: c86f6830bf302394
title_generated: 84692c834c74333c
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/discussions/tags/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Kategori tags

Kategori tags hjælper dig med at finde diskussioner, afstemninger, konklusioner og kommentarer om et emne eller arbejdsområde.

Tags tilhører hele organisationen. Et tag oprettet i en hovedgruppe deles med dens undergrupper, så du kan følge relateret arbejde på tværs af grupper. Loomio viser tags alfabetisk med en farvet prik ved siden af hvert navn.

På **Alle grupper** eller en gruppeside skal du vælge **Tags** over listen med tråde, afstemninger eller opgaver og vælge et tag for at vise elementer med det tag. Skriv i filterfeltet for at søge i en lang liste.

![](tags_view.png)

<!-- translation-section: apply-tags -->

## Anvend tags

Du kan tilføje tags til dine egne diskussioner, afstemninger, konklusioner og kommentarer. Gruppeadmins, trådadmins og personer med tilladelse til at redigere diskussionens kontekst kan tilføje tags til alle elementer i en ulåst tråd. I direkte tråde kan alle deltagere tilføje tags til alle elementer.

Når du starter en tråd eller afstemning, skal du vælge feltet **Tags** og vælge et eller flere tags.

![](tags_add_new.png)

Begynd at skrive for at filtrere listen. Vælg et tag igen, eller vælg **×** på tagget for at fjerne det.

<!-- translation-section: create-tags -->

## Opret tags

Hvem der kan oprette tags, afhænger af roller og tilladelser i gruppen:

- **Hovedgruppens admins** kan altid oprette tags til hovedgruppen og dens undergrupper.
- **Undergruppens admins** kan oprette tags, når de tilføjer tags til indhold i deres undergruppe.
- **Gruppemedlemmer**, der kan tilføje tags til indhold, kan også oprette tags, når **Medlemmer kan oprette tags** er slået til (slået til som standard). Hvis en gruppeadmin slår indstillingen fra, kan medlemmer kun bruge organisationens eksisterende tags og standardtags fra skabeloner i den gruppe.

For at oprette et tag, mens du starter en tråd eller afstemning, skal du skrive navnet i feltet **Tags** og trykke på Enter.

![opret nyt tag](tags_create_new.png)

![nyt tag oprettet](tags_created_new.png)

Brug korte, genkendelige navne som Økonomi, Ledelse, Emballage eller Cafésamarbejder.

<!-- translation-section: template-tags -->

## Tags i skabeloner

Diskussions- og afstemningsskabeloner gemmer navne på standardtags. Alle, der kan oprette eller redigere en skabelon, kan ændre dens standardtags. Når du gemmer en skabelon, føjes navnene ikke til organisationens tagliste, og hvis du omdøber eller sletter et tag i organisationen, ændres skabelonernes standardtags ikke.

Når nogen starter en diskussion eller afstemning fra en skabelon, anvender Loomio organisationens tags med tilsvarende navne eller opretter nye, hvis forfatteren har tilladelse:

- **Medlemmer, der kan oprette tags**, beholder alle skabelonens standardtags.
- **Medlemmer uden tilladelse til at oprette tags** beholder organisationens eksisterende tags og alle standardtags defineret i skabeloner i den gruppe, hvor indholdet oprettes. Tagnavne fra en anden gruppes skabelon udelades, hvis de ikke matcher.

<!-- translation-section: edit-tags -->

## Rediger tags

Kun hovedgruppens admins kan omdøbe tags, ændre deres farve, flette dem eller slette dem. Ændringer gælder i hele organisationen, inklusive alle undergrupper.

Åbn **Tags** på gruppesiden, og vælg **Rediger tags**, eller åbn **Indstillinger**, og vælg **Kategori tags**.

![rediger kategori tags](tags_edit_new.png)

Vælg blyantikonet ved siden af et tag for at redigere det.

![rediger kategori tags](tags_edit_new_pencil.png)

Skift taggets navn, eller vælg en farve, og vælg derefter **Gem**.

![rediger taggets farve](tags_edit_name.png)

For at flette et tag ind i et andet skal du vælge fletteikonet ved siden af det og vælge det tag, du vil beholde. Alle elementer med det gamle tag flyttes til det valgte tag.

For at slette et tag skal du vælge **Slet** (eller papirkurvsikonet). Det fjerner tagget fra alle diskussioner, afstemninger, konklusioner og kommentarer i organisationen.

![slet tag](tags_delete.png)

<!-- translation-section: edit-tag-in-thread-or-poll -->

### Rediger tags i en tråd eller afstemning

For at ændre tags på en eksisterende tråd eller afstemning skal du åbne den og vælge tagknappen ved siden af dens nuværende tags nær titlen.

Vælg tags for at tilføje eller fjerne dem. Ændringer gemmes med det samme.

Tagvælgeren viser tags, der bruges i den aktuelle gruppe, ubrugte tags i organisationen og elementets valgte tags. I en organisation med flere grupper skal du vælge **Vis tags fra andre grupper** for at medtage tags, der kun bruges i andre grupper, eller **Vis tags brugt i denne gruppe** for at begrænse listen igen.

![rediger tags i en tråd](tags_thread_edit.png)

<!-- translation-section: tag-contributions -->

## Tilføj tags til bidrag

Åbn menuen med tre prikker (**⋯**) på en afstemning, konklusion eller kommentar, og vælg **Anvend tags**. Tilføj eller fjern tags i tagvælgeren; ændringer gemmes med det samme. Når et bidrag har tags, vises dets tags og tagknap til højre på linjen med forfatterens navn.

Tags gælder for det element, du vælger. Stemmer og stemmesedler kan ikke få tags.

<!-- translation-section: find-tagged-contributions -->

## Find bidrag med tags

Når en kommentar, afstemning eller konklusion i en tråd har et tag, vises afsnittet **Tags** i trådens sidepanel (eller navigationspanelet på mobilen).

Vælg et tag for at filtrere tråden, så den viser matchende elementer og de elementer, de svarer på. For at vende tilbage til hele tråden skal du vælge **×** på filterlinjen, vælge tagget igen eller vælge **Ryd** i sidepanelet.

![Tags i trådens sidepanel](tags_thread_sidebar.png)

<!-- translation-section: global-search -->

## Søg efter tag

På **Alle grupper**, en gruppeside eller en persons profilside skal du vælge et tag i menuen **Tags** for at se elementer med det tag.

For at indsnævre søgningen yderligere skal du vælge ikonet **Søg** på samme filterlinje og indtaste søgeord for at søge i diskussioner, kommentarer, afstemninger, stemmer og konklusioner med det valgte tag. Ryd tagfilteret, eller vælg **×** i søgefeltet for at vende tilbage til hele listen.
