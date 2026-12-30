---
sections:
  introduction: 6369d1f51634d37d
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: 8c3c4cd3127a2d75
  start-a-new-template: 59c0a1a61246a7a4
  edit-a-default-template: '055408064ba78e41'
  configure-the-template: ab42ea306fb376f1
  template-title-subtitle-and-help: 21d104c88e7e0730
  voting-method: e595e2b3c2f6d56c
  example-title-details-and-tags: 593ed99e29c34990
  response-options: 6385d94edae805b2
  duration-and-settings: ef808a63ad199637
  manage-the-template-list: c24f258c750fcfed
  who-can-manage-templates: 6f967b2e58443784
generated:
  introduction: 848f3cf254fcd440
  create-a-poll-template: d7cab9f29c216896
  save-a-poll-as-a-template: aab0c139439f33bd
  start-a-new-template: 3806fcff355244f7
  edit-a-default-template: 44d06fa431a7eaac
  configure-the-template: c1d2e6d783e11c2d
  template-title-subtitle-and-help: 8635d958a5ea7d82
  voting-method: 9ab0e539beb76858
  example-title-details-and-tags: 41a78a0dfb9f0532
  response-options: 2240d8dc535dba41
  duration-and-settings: 87e5fad3d1789b83
  manage-the-template-list: 56bde042a70d4913
  who-can-manage-templates: 3536d33047de017a
title: Avstemningsmaler
title_source: 114cca246e357304
title_generated: 9301c7ee5d6e0de8
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Avstemningsmaler

Hver avstemning i Loomio følger den samme arbeidsflyten – å invitere velgere, sende påminnelser, samle inn stemmer og begrunnelser, lukke avstemningen og dele en konklusjon. En **avstemningsmal** samler alle innstillingene for en gjentakende beslutning i et gjenbrukbart utgangspunkt: avstemningsmetode, plassholder for tittel, veiledende detaljer, svaralternativer, varighet, påminnelser, hvem som kan stemme, kvorum og krav til stemmeandel.

Når noen velger **Start en avstemning** eller **Ny avstemning**, ser de gruppens aktive maler. Nye grupper starter med tre standardmaler – **Forslag**, **Flervalg** og **Tidsavstemning** – slik at det er enkelt å komme i gang. Når du velger en mal, fylles den lagrede veiledningen, alternativene og innstillingene inn, og du kan justere dem for den enkelte avstemningen uten å endre selve malen.

Bruk denne siden til å lagre gruppens egne beslutningsprosesser som maler, legge til flere metoder fra **Galleri for avstemningsmaler** eller organisere gruppens malliste. Hvis du vil sammenligne avstemningsmetoder først, se [Forslag og avstemninger](/en/user_manual/polls/intro_to_decisions).

<!-- translation-section: create-a-poll-template -->

## Opprett en avstemningsmal

<!-- translation-section: save-a-poll-as-a-template -->

### Lagre en faktisk avstemning som mal

Den enkleste måten å bygge opp maler for gruppen din på, er fra en faktisk beslutning som fungerte godt. Start med en standardmal som **Forslag**, juster detaljene, svaralternativene, varigheten, kvorumet eller påminnelsene for en ekte avstemning, og gjennomfør den med gruppen din.

Når avstemningen lukkes og du deler en konklusjon, vises **Lagre som mal** direkte i handlingslinjen til avstemningen (for avstemninger som ikke allerede er opprettet fra en egendefinert mal). Du kan også velge **Lagre som mal** fra handlingsmenyen (`...`) til hvilken som helst avstemning når som helst.

Når du lagrer fra en avstemning, kopieres de gjenbrukbare innstillingene og alternativene, standardvarigheten beregnes ut fra hvor lenge avstemningen pågikk, og avstemningens tittel flyttes til **Plassholder for tittel** slik at du ikke ved et uhell tar med en engangstittel inn i fremtidige avstemninger. Avstemningsdatoer, velgere, stemmer, resultat og konklusjonen lagres ikke. Gi malen et gjenbrukbart navn, gjør eventuelle beslutningsspesifikke detaljer mer generelle, og velg **Lagre mal**.

<!-- translation-section: start-a-new-template -->

### Utforsk Galleri for avstemningsmaler eller start fra bunnen av

Velg **Utforsk flere maler** under gruppens maler for å åpne **Galleri for avstemningsmaler**. Fra galleriet kan du:

- klikke på en hvilken som helst ferdiglaget **Forslag**-mal (**Forslag**, **Stemningssjekk**, **Samtykke**, **Konsensus** eller **Flertall**) eller **Avstemning**-metode (**Flervalg**, **Tidsavstemning**, **Rangering**, **Poengavstemning**, **Prikkavstemning**, **Valg** eller **Påmelding til arrangement**) for å starte en engangsavstemning umiddelbart;
- velge **Legg til i gruppe** ved siden av en gallerimal for å se gjennom, tilpasse og lagre en kopi i gruppens malliste;
- velge **Ny mal** øverst i galleriet for å bygge en egendefinert mal fra bunnen av; eller
- velge **Importer JSON** nederst i galleriet for å importere en mal som er eksportert fra en annen gruppe.

![Listen over avstemningsmaler med knappen Ny mal uthevet](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Rediger en standardmal

Hvis du vil tilpasse en av gruppens standardmaler (for eksempel legge til en kvorumregel eller endre standardvarigheten på **Forslag**), åpner du handlingsmenyen (`...`) og velger **Rediger mal**. Når du lagrer, opprettes en egendefinert mal for gruppen din som erstatter standardversjonen i gruppens liste.

<!-- translation-section: configure-the-template -->

## Malinnstillinger

Gi malen et navn og en undertittel som gjør det tydelig når den skal velges. Juster eventuelle andre felt slik at malen gjenspeiler hvordan gruppen din tar den typen beslutning, og velg deretter **Lagre mal**.

![Skjemaet for avstemningsmalen Regatta funding motion som viser tittel, undertittel, hjelpetekst og avstemningsmetode](poll_template_new.png)

For frittstående avstemninger begrenser **Bare administratorer kan legge til vedlegg** muligheten til å legge til nye filer og bilder i teksten (også i svar og tilsvar) til gruppeadminer, moderatorer og trådadminer. Avstemninger i en eksisterende tråd følger trådens innstilling for vedlegg. Endringer i en mal påvirker bare fremtidige avstemninger.

<!-- translation-section: template-title-subtitle-and-help -->

### Malens tittel, undertittel og hjelp

Bruk malens navn og undertittel til å forklare når noen bør velge denne malen fra **Start en avstemning**. Legg veiledning om prosessen, beslutningsregler og lenker til gruppens retningslinjer i **Hjelp til malen** – teksten vises øverst i avstemningsskjemaet når noen bruker malen.

<!-- translation-section: voting-method -->

### Avstemningsmetode

Velg hvordan deltakerne skal svare, og hvordan Loomio beregner resultatet:

- [Forslag](/en/user_manual/polls/proposals): ta stilling til en påstand eller et handlingsforslag med forhåndsdefinerte standpunkter;
- [Flervalg](/en/user_manual/polls/choose): velg ett eller flere alternativer fra en liste;
- [Tidsavstemning](/en/user_manual/polls/meeting_polls): angi tilgjengelighet på tvers av tidspunkter;
- [Rangering](/en/user_manual/polls/rank): ranger alternativene etter preferanse;
- [Poengavstemning](/en/user_manual/polls/score): vurder hvert alternativ på en tallskala;
- [Prikkavstemning](/en/user_manual/polls/allocate): fordel et begrenset antall poeng;
- [Valg](/en/user_manual/polls/stv): ranger kandidater i et valg med én overførbar stemme (STV); og
- [Påmelding til arrangement](/en/user_manual/polls/events): planlegg et arrangement og bekreft hvem som kommer.

Når du endrer avstemningsmetoden, oppdateres feltene og resultatreglene som er tilgjengelige i malen.

<!-- translation-section: example-title-details-and-tags -->

### Standardtittel, plassholder for tittel, detaljer og tagger

La **Standardtittel** stå tom og bruk **Plassholder for tittel** til et eksempel når hver avstemning trenger en egen tittel. Bruk **Detaljer** til gjentakende ledetekster eller overskrifter (for eksempel bakgrunn, beslutning og konsekvenser) som hjelper forfatterne med å skrive tydelige forslag. Legg bare til standardtagger for kategorier når de gjelder hver gang malen brukes.

<!-- translation-section: response-options -->

### Svaralternativer

Metoder som Forslag og Flervalg lar deg definere forhåndsinnstilte svaralternativer. Velg blyantikonet ved siden av et alternativ for å redigere:

- **Alternativets navn**: den korte svarbetegnelsen;
- **Ikon**: alternativets visuelle markør;
- **Betydning**: hva det uttrykker å velge alternativet;
- **Spørsmål om begrunnelse**: spørsmålet som vises når noen begrunner stemmen sin; og
- **Resultatregler**: valgfrie [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements) eller **Utelat fra avgitte stemmer** (brukes på **Avstår** slik at blanke stemmer teller mot kvorum uten å vanne ut stemmeandelen).

Definer alternativene slik at deltakerne kan skille dem fra hverandre uten å gjette, og tilpass ordlyden til beslutningsreglene gruppen din faktisk bruker.

<!-- translation-section: duration-and-settings -->

### Varighet og innstillinger

Angi en standardvarighet som passer for de fleste bruksområdene til malen. Forfattere kan fortsatt justere avslutningstidspunktet for den enkelte avstemningen.

Bruk **Hvem kan stemme?** for å velge hvem som er forhåndsvalgt i steg 2 (**Velgere**) når noen starter en avstemning fra denne malen: **Alle i gruppen**, **Delegater** eller **Bare utvalgte personer**. Se [Administrer velgere](/en/user_manual/polls/manage_voters).

Andre standardinnstillinger styrer synligheten til resultatet, [anonym avstemning](/en/user_manual/polls/anonymous_voting), [vektet avstemning](/en/user_manual/polls/weighted_voting), krav om begrunnelse for stemmen, påminnelser, [kvorum](/en/user_manual/polls/quorum), [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements) og hvordan den enkelte metoden fungerer. Se [Innstillinger for forslag og avstemninger](/en/user_manual/polls/settings) for detaljer.

<!-- translation-section: manage-the-template-list -->

## Administrer maler

Fra **Start en avstemning** eller **Ny avstemning** åpner du handlingsmenyen (`...`) ved siden av en mal for å:

- **Rediger mal** for å oppdatere det gjenbrukbare innholdet og standardinnstillingene;
- **Lag en kopi** for å lage en variant av en egendefinert mal for en lignende prosess;
- **Eksporter JSON** for å ta sikkerhetskopi eller dele malen med en annen gruppe;
- **Endre rekkefølge** for å dra malene til den rekkefølgen gruppen bruker mest; eller
- **Fjern** for å ta malen ut av gruppens malliste.

![Gruppens malliste med handlingsmenyen for Regatta funding motion åpen](template_manage.png)

Når du fjerner en mal, holdes gruppens **Start en avstemning**-liste ryddig uten at du mister arbeidet ditt:

- Fjernede innebygde maler forblir tilgjengelige i **Galleri for avstemningsmaler** under **Forslag** eller **Avstemninger** hvis du vil legge dem til senere.
- Fjernede egendefinerte maler blir liggende under **Egendefinerte maler** i **Galleri for avstemningsmaler**, der du kan velge **Legg til i gruppe** for å gjenopprette dem eller velge sletteikonet for å slette dem permanent.

Å redigere, fjerne eller slette en mal endrer aldri forslag eller avstemninger som allerede er startet fra den.

<!-- translation-section: who-can-manage-templates -->

### Hvem kan administrere maler

Gruppeadminer og moderatorer kan opprette og administrere avstemningsmaler i gruppen sin, mens gruppeadminer administrerer synlighet og rekkefølge for standardmaler. Gruppeadminer kan også aktivere [Medlemmer kan lage maler](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Gruppeinnstillinger** → **Tillatelser** slik at medlemmer kan opprette maler og administrere malene de selv har laget.
