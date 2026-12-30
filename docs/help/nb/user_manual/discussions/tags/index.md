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
  introduction: 18a11bd1eba0d2c8
  apply-tags: 6727aa107675a5a5
  create-tags: 58897783fa2430be
  template-tags: 84fba01b373f8f8b
  edit-tags: 1261e310df7cfb40
  edit-tag-in-thread-or-poll: 367ef7df98b50f11
  tag-contributions: 5fee5ff94d8f71aa
  find-tagged-contributions: def9c93db6e10e0d
  global-search: 5ae0c263df9ad602
title: Kategoritagger
title_source: c86f6830bf302394
title_generated: c5f94381ff2d2ed5
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/tags/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Kategoritagger

Kategoritagger hjelper deg med å finne diskusjoner, avstemninger, konklusjoner og kommentarer om et tema eller arbeidsområde.

Tagger tilhører hele organisasjonen. En tagg som opprettes i en hovedgruppe, deles med undergruppene, slik at du kan følge relatert arbeid på tvers av grupper. Loomio viser tagger i alfabetisk rekkefølge med en farget prikk ved siden av hvert navn.

På **Alle grupper** eller en gruppeside velger du **Tagger** over listen over tråder, avstemninger eller oppgaver og velger en tagg for å vise elementer med den taggen. Skriv i filterfeltet for å søke i en lang liste.

![Filtermenyen Tagger for gruppen, som viser tagger for All Hands Sailing Club og Rediger tagger](tags_view.png)

<!-- translation-section: apply-tags -->

## Legg til tagger

Du kan legge til tagger på dine egne diskusjoner, avstemninger, konklusjoner og kommentarer. Gruppeadminer, moderatorer, trådadminer og personer med tillatelse til å redigere diskusjonens kontekst kan legge til tagger på alle elementer i en ulåst tråd. I direktetråder kan alle deltakere legge til tagger på alle elementer.

Når du starter en tråd eller avstemning, velger du feltet **Tagger** og én eller flere tagger. Begynn å skrive for å filtrere listen. Velg en tagg på nytt, eller velg **×** på taggen, for å fjerne den.

<!-- translation-section: create-tags -->

## Opprett tagger

Hvem som kan opprette tagger, avhenger av roller og tillatelser i gruppen:

- **Adminer i hovedgruppen** kan alltid opprette tagger for hovedgruppen og undergruppene.
- **Adminer i undergrupper og moderatorer** kan opprette tagger når de legger til tagger på innhold i gruppen sin.
- **Gruppemedlemmer** som kan legge til tagger på innhold, kan også opprette tagger når [Medlemmer kan lage tagger](/en/user_manual/groups/settings/permissions#members-can-create-tags) er aktivert (aktivert som standard). Hvis en gruppeadmin deaktiverer dette, kan medlemmer bare bruke eksisterende tagger i organisasjonen og standardtagger fra maler i den gruppen.

For å opprette en tagg når du starter en tråd eller avstemning, skriver du navnet i feltet **Tagger** og trykker på Enter.

![Legger til en klubbtagg og skriver inn en ny Boatyard-tagg i feltet Tagger](tags_create_new.png)

Bruk korte, gjenkjennelige navn som Økonomi, Styring, Regattaer eller Klubbflåte.

<!-- translation-section: template-tags -->

## Tagger i maler

Diskusjons- og avstemningsmaler lagrer navn på standardtagger. Alle som kan opprette eller redigere en mal, kan endre standardtaggene i den. Når du lagrer en mal, legges ikke disse navnene til i organisasjonens taggliste. Hvis du endrer navnet på eller sletter en tagg i organisasjonen, endres heller ikke standardtaggene i malene.

Når noen starter en diskusjon eller avstemning fra en mal, legger Loomio til samsvarende tagger fra organisasjonen eller oppretter nye hvis forfatteren har tillatelse:

- **Medlemmer som kan opprette tagger**, beholder alle standardtaggene i malen.
- **Medlemmer uten tillatelse til å opprette tagger** beholder eksisterende tagger i organisasjonen og alle standardtagger som er definert av maler i gruppen der innholdet opprettes. Taggnavn fra en annen gruppes mal utelates hvis de ikke samsvarer med disse.

<!-- translation-section: edit-tags -->

## Rediger tagger

Bare adminer i hovedgruppen kan endre navn og farge på, slå sammen eller slette tagger. Endringene gjelder i hele organisasjonen, inkludert alle undergrupper.

På gruppesiden åpner du **Tagger** og velger **Rediger tagger**, eller åpner **Innstillinger** og velger **Kategoritagger**.

Velg blyantikonet ved siden av en tagg for å endre navnet eller velge en farge, og velg deretter **Lagre**.

![Modalvinduet Administrer kategoritagger der navn og farge på en tagg redigeres](tags_edit_name.png)

For å slå sammen en tagg med en annen velger du sammenslåingsikonet ved siden av den og velger taggen du vil beholde. Alle elementer med den gamle taggen flyttes til den valgte taggen.

For å slette en tagg velger du **Slett** (eller papirkurvikonet). Dette fjerner taggen fra alle diskusjoner, avstemninger, konklusjoner og kommentarer i organisasjonen.

<!-- translation-section: edit-tag-in-thread-or-poll -->

### Rediger tagger i en tråd eller avstemning

For å endre tagger på en eksisterende tråd eller avstemning åpner du den og velger taggknappen ved siden av de gjeldende taggene nær tittelen.

Velg tagger for å legge dem til eller fjerne dem. Endringene lagres umiddelbart.

Taggvelgeren viser tagger som brukes i den gjeldende gruppen, ubrukte tagger i organisasjonen og elementets valgte tagger. I en organisasjon med flere grupper velger du **Vis tagger fra andre grupper** for å inkludere tagger som bare brukes i andre grupper, eller **Vis tagger brukt i denne gruppen** for å begrense listen igjen.

![Innebygd taggvelger åpnet i et trådhode](tags_thread_edit.png)

<!-- translation-section: tag-contributions -->

## Legg til tagger på bidrag

Åpne menyen med tre prikker (**⋯**) på en avstemning, konklusjon eller kommentar, og velg **Legg til tagger**. Legg til eller fjern tagger i taggvelgeren. Endringene lagres umiddelbart. Når et bidrag har tagger, vises taggene og taggknappen til høyre på linjen med forfatterens navn.

Tagger gjelder for elementet du velger. Stemmer og stemmesedler kan ikke ha tagger.

<!-- translation-section: find-tagged-contributions -->

## Finn bidrag med tagger

Når en kommentar, avstemning eller konklusjon i en tråd har en tagg, vises en seksjon med navnet **Tagger** i trådens sidefelt (eller i navigasjonspanelet på mobil).

Velg en tagg for å filtrere tråden til elementer med taggen og elementene de svarer på. For å gå tilbake til hele tråden velger du **×** på filterlinjen, velger taggen på nytt eller velger **Tøm** i sidefeltet.

![Tagger i trådens sidefelt](tags_thread_sidebar.png)

<!-- translation-section: global-search -->

## Søk etter tagg

På **Alle grupper**, en gruppeside eller en persons profilside velger du en tagg fra menyen **Tagger** for å bla gjennom elementer med den taggen.

For å begrense listen ytterligere velger du **Søk**-ikonet på samme filterlinje og skriver inn søkeord for å søke i diskusjoner, kommentarer, avstemninger, stemmer og konklusjoner med taggen. Fjern taggfilteret eller velg **×** i søkefeltet for å gå tilbake til hele listen.
