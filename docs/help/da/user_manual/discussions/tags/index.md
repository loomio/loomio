---
sections:
  introduction: 554c8d31c12cd411
  apply-tags: 5015231a2f0676d9
  create-tags: 69db1ae32e190b2f
  template-tags: 3ddcc6c204aa843f
  edit-tags: cbb1fea902d930a3
  edit-tag-in-thread-or-poll: 5c3e8fb59721d63d
  tag-contributions: b42bdd723f9d5ddc
  find-tagged-contributions: 98ec0cbfdec75f7f
  global-search: f0642d120d74931f
generated:
  introduction: 8bad124c598ca975
  apply-tags: 85250b309ae72976
  create-tags: bcd07c8343b48426
  template-tags: 6d737bca03ef08b3
  edit-tags: 9bad7408f4a62a5f
  edit-tag-in-thread-or-poll: bf862cd297ba5ccc
  tag-contributions: 0f4d21323437c34a
  find-tagged-contributions: b6d6d56647f6d76b
  global-search: a69a18eb60b1d393
title: Kategori tags
title_source: c86f6830bf302394
title_generated: 84692c834c74333c
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/tags/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Kategori tags

Kategori tags hjælper dig med at finde diskussioner, afstemninger, konklusioner og kommentarer om et emne eller arbejdsområde.

Tags tilhører hele organisationen. Et tag oprettet i en hovedgruppe deles med dens undergrupper, så du kan følge relateret arbejde på tværs af grupper. Loomio viser tags alfabetisk med en farvet prik ved siden af hvert navn.

På **Alle grupper** eller en gruppeside skal du vælge **Tags** over listen med tråde, afstemninger eller opgaver og vælge et tag for at vise elementer med det tag. Skriv i filterfeltet for at søge i en lang liste.

![Gruppens filtermenu Tags, der viser tags for All Hands Sailing Club og Rediger tags](tags_view.png)

<!-- translation-section: apply-tags -->

## Anvend tags

Du kan tilføje tags til dine egne diskussioner, afstemninger, konklusioner og kommentarer. Gruppeadmins, moderatorer, trådadmins og personer med tilladelse til at redigere diskussionens kontekst kan tilføje tags til alle elementer i en ulåst tråd. I direkte tråde kan alle deltagere tilføje tags til alle elementer.

Når du starter en tråd eller afstemning, skal du vælge feltet **Tags** og vælge et eller flere tags. Begynd at skrive for at filtrere listen. Vælg et tag igen, eller vælg **×** på tagget for at fjerne det.

<!-- translation-section: create-tags -->

## Opret tags

Hvem der kan oprette tags, afhænger af roller og tilladelser i gruppen:

- **Hovedgruppens admins** kan altid oprette tags til hovedgruppen og dens undergrupper.
- **Undergruppens admins og moderatorer** kan oprette tags, når de tilføjer tags til indhold i deres gruppe.
- **Gruppemedlemmer**, der kan tilføje tags til indhold, kan også oprette tags, når [Medlemmer kan oprette tags](/en/user_manual/groups/settings/permissions#members-can-create-tags) er slået til (slået til som standard). Hvis en gruppeadmin slår indstillingen fra, kan medlemmer kun bruge organisationens eksisterende tags og standardtags fra skabeloner i den gruppe.

For at oprette et tag, mens du starter en tråd eller afstemning, skal du skrive navnet i feltet **Tags** og trykke på Enter.

![Tilføjelse af et klubtag og indtastning af et nyt Boatyard-tag i feltet Tags](tags_create_new.png)

Brug korte, genkendelige navne som Økonomi, Ledelse, Regattaer eller Klubflåde.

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

Vælg blyantikonet ved siden af et tag for at ændre dets navn eller vælge en farve, og vælg derefter **Gem**.

![Dialogboksen til administration af kategori tags under redigering af et tags navn og farve](tags_edit_name.png)

For at flette et tag ind i et andet skal du vælge fletteikonet ved siden af det og vælge det tag, du vil beholde. Alle elementer med det gamle tag flyttes til det valgte tag.

For at slette et tag skal du vælge **Slet** (eller papirkurvsikonet). Det fjerner tagget fra alle diskussioner, afstemninger, konklusioner og kommentarer i organisationen.

<!-- translation-section: edit-tag-in-thread-or-poll -->

### Rediger tags i en tråd eller afstemning

For at ændre tags på en eksisterende tråd eller afstemning skal du åbne den og vælge tagknappen ved siden af dens nuværende tags nær titlen.

Vælg tags for at tilføje eller fjerne dem. Ændringer gemmes med det samme.

Tagvælgeren viser tags, der bruges i den aktuelle gruppe, ubrugte tags i organisationen og elementets valgte tags. I en organisation med flere grupper skal du vælge **Vis tags fra andre grupper** for at medtage tags, der kun bruges i andre grupper, eller **Vis tags brugt i denne gruppe** for at begrænse listen igen.

![Indlejret tagvælger åbnet i en tråds overskrift](tags_thread_edit.png)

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
