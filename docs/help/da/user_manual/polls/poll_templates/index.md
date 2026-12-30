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
  introduction: d9b914fc964e885d
  create-a-poll-template: a607c5c28fd01152
  save-a-poll-as-a-template: 3441aa2e04f655d2
  start-a-new-template: d6e2d97a30e709da
  edit-a-default-template: 5ef34f4cc0550fbc
  configure-the-template: 5d6a017b49e2b694
  template-title-subtitle-and-help: 9df78d56d8935a24
  voting-method: 43f16ec4596201d7
  example-title-details-and-tags: 2380715950089a3a
  response-options: 6bbb002052efe670
  duration-and-settings: faa7102f77c1f1db
  manage-the-template-list: 15792c7ac30003d3
  who-can-manage-templates: ae5fcf8a33b85bab
title: Afstemningsskabeloner
title_source: 114cca246e357304
title_generated: f5378f565b00696f
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
needs_review:
  duration-and-settings: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Afstemningsskabeloner

Alle afstemninger i Loomio følger den samme arbejdsgang – at invitere vælgere, sende påmindelser, indsamle stemmer og begrundelser, lukke afstemningen og dele en konklusion. En **afstemningsskabelon** samler alle indstillinger for en tilbagevendende beslutning i et genanvendeligt udgangspunkt: afstemningsmetode, titelpladsholder, detaljer, svarmuligheder, varighed, påmindelser, vælgermålgruppe, kvorum og krav til vedtagelse.

Når nogen vælger **Start en afstemning** eller **Ny afstemning**, ser de din gruppes aktive skabeloner. Nye grupper starter med tre standardskabeloner – **Forslag**, **Flere valgmuligheder** og **Tidsafstemning** – så det er nemt at komme i gang. Når du vælger en skabelon, udfyldes dens gemte vejledning, muligheder og indstillinger, som du kan tilpasse til den enkelte afstemning uden at ændre selve skabelonen.

Brug denne side til at gemme din gruppes egne beslutningsprocesser som skabeloner, tilføje flere metoder fra **Galleri med afstemningsskabeloner** eller organisere din gruppes skabelonliste. Hvis du vil sammenligne afstemningsmetoder først, se [Forslag og afstemninger](/en/user_manual/polls/intro_to_decisions).

<!-- translation-section: create-a-poll-template -->

## Opret en afstemningsskabelon

<!-- translation-section: save-a-poll-as-a-template -->

### Gem en rigtig afstemning som skabelon

Den nemmeste måde at opbygge skabeloner til din gruppe på er ud fra en rigtig beslutning, der fungerede godt. Start med en standardskabelon som **Forslag**, tilpas detaljer, svarmuligheder, varighed, kvorum eller påmindelser til en konkret afstemning, og gennemfør den med din gruppe.

Når afstemningen lukker, og du deler en konklusion, vises **Gem som skabelon** direkte i afstemningens handlingslinje (for afstemninger, der ikke allerede er oprettet fra en tilpasset skabelon). Du kan også når som helst vælge **Gem som skabelon** i handlingsmenuen (`...`) for enhver afstemning.

Når du gemmer fra en afstemning, kopieres dens genanvendelige indstillinger og muligheder, standardvarigheden beregnes ud fra hvor længe afstemningen kørte, og afstemningens titel flyttes til **Titelpladsholder**, så du ikke ved et uheld genbruger en engangstitel i fremtidige afstemninger. Afstemningsdatoer, vælgere, stemmer, resultater og konklusionen gemmes ikke. Giv skabelonen et genanvendeligt navn, gør eventuelle beslutningsspecifikke detaljer generelle, og vælg **Gem skabelon**.

<!-- translation-section: start-a-new-template -->

### Gennemse Galleri med afstemningsskabeloner eller start fra bunden

Vælg **Se flere skabeloner** under din gruppes skabeloner for at åbne **Galleri med afstemningsskabeloner**. Fra galleriet kan du:

- klikke på en hvilken som helst udvalgt **Forslag**-skabelon (**Forslag**, **Sense check**, **Samtykke**, **Konsensus** eller **Flertal**) eller **Afstemning**-metode (**Flere valgmuligheder**, **Tidsafstemning**, **Rangering**, **Vurderingsafstemning**, **Prikafstemning**, **Valg** eller **Begivenhedstilmelding**) for at starte en engangsafstemning med det samme;
- vælge **Tilføj til gruppe** ud for en hvilken som helst galleriskabelon for at gennemgå, tilpasse og gemme en kopi på din gruppes skabelonliste;
- vælge **Ny skabelon** øverst i galleriet for at opbygge en tilpasset skabelon fra bunden; eller
- vælge **Importer JSON** nederst i galleriet for at importere en skabelon, der er eksporteret fra en anden gruppe.

![Afstemningsskabelonlisten med knappen Ny skabelon fremhævet](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Rediger en standardskabelon

For at tilpasse en af din gruppes standardskabeloner (f.eks. tilføje en regel om kvorum eller ændre standardvarigheden på **Forslag**) skal du åbne dens handlingsmenu (`...`) og vælge **Rediger skabelon**. Når du gemmer, oprettes en tilpasset skabelon til din gruppe, som erstatter standardversionen på gruppens liste.

<!-- translation-section: configure-the-template -->

## Skabelonindstillinger

Giv skabelonen et navn og en undertitel, der gør det tydeligt, hvornår den skal vælges. Tilpas de øvrige felter, så skabelonen afspejler, hvordan din gruppe træffer den type beslutning, og vælg derefter **Gem skabelon**.

![Afstemningsskabelonformularen for Regatta-finansieringsforslaget med titel, undertitel, hjælpetekst og afstemningsmetode](poll_template_new.png)

For selvstændige afstemninger betyder **Kun admins kan vedhæfte filer**, at kun gruppeadmins, moderatorer og trådadmins kan tilføje nye filer og billeder i teksten (også i svar og svar på kommentarer). Afstemninger i en eksisterende tråd følger trådens indstilling for vedhæftede filer. Ændringer af en skabelon påvirker kun fremtidige afstemninger.

<!-- translation-section: template-title-subtitle-and-help -->

### Skabelonens titel, undertitel og hjælp

Brug skabelonens navn og undertitel til at forklare, hvornår nogen bør vælge denne skabelon under **Start en afstemning**. Skriv vejledning til processen, beslutningsregler og links til gruppens retningslinjer i **Hjælp til skabeloner** – teksten vises øverst i afstemningsformularen, når nogen bruger skabelonen.

<!-- translation-section: voting-method -->

### Afstemningsmetode

Vælg, hvordan deltagerne svarer, og hvordan Loomio beregner resultatet:

- [Forslag](/en/user_manual/polls/proposals): svar på et udsagn eller en handlingsplan med definerede standpunkter;
- [Flere valgmuligheder](/en/user_manual/polls/choose): vælg en eller flere muligheder fra en liste;
- [Tidsafstemning](/en/user_manual/polls/meeting_polls): angiv tilgængelighed på tværs af tidspunkter;
- [Rangering](/en/user_manual/polls/rank): sæt mulighederne i rækkefølge efter præference;
- [Vurderingsafstemning](/en/user_manual/polls/score): vurder hver mulighed på en talskala;
- [Prikafstemning](/en/user_manual/polls/allocate): fordel et begrænset antal point;
- [Valg](/en/user_manual/polls/stv): ranger kandidater i et STV-valg (Single Transferable Vote); og
- [Begivenhedstilmelding](/en/user_manual/polls/events): planlæg en begivenhed og bekræft, hvem der deltager.

Når du ændrer afstemningsmetoden, opdateres de felter og resultatregler, der er tilgængelige i skabelonen.

<!-- translation-section: example-title-details-and-tags -->

### Standardtitel, titelpladsholder, detaljer og tags

Lad **Standardtitel** stå tom, og brug **Titelpladsholder** til et eksempel, når hver afstemning kræver en ny titel. Brug **Detaljer** til tilbagevendende spørgsmål eller overskrifter (som baggrund, beslutning og konsekvenser), der hjælper forfattere med at skrive klare forslag. Tilføj kun foruddefinerede kategoritags, når de gælder, hver gang skabelonen bruges.

<!-- translation-section: response-options -->

### Svarmuligheder

Metoder som Forslag og Flere valgmuligheder lader dig definere forudindstillede svarmuligheder. Vælg blyantsikonet ud for en mulighed for at redigere:

- **Mulighedens navn**: den korte svartekst;
- **Ikon**: dens visuelle markør;
- **Betyder**: hvad valget af muligheden udtrykker;
- **Årsagsprompt**: det spørgsmål, der vises, når nogen begrunder deres stemme; og
- **Resultatregler**: valgfrie [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements) eller **Udelad fra afgivne stemmer** (bruges på **Stemmer blankt**, så blanke stemmer tæller med i kvorum uden at udvande stemmeandelen).

Definer mulighederne, så deltagerne kan skelne dem fra hinanden uden at gætte, og tilpas formuleringen til de beslutningsregler, din gruppe faktisk bruger.

<!-- translation-section: duration-and-settings -->

### Varighed og indstillinger

Angiv en standardvarighed, der passer til de fleste anvendelser af skabelonen. Forfattere kan stadig justere sluttidspunktet for en enkelt afstemning.

Brug **Hvem kan stemme?** til at vælge, hvilken målgruppe der er forhåndsvalgt i trin 2 (**Vælgere**), når nogen starter en afstemning fra denne skabelon: **Alle i gruppen**, **Delegerede** eller **Kun udvalgte personer**. Se [Administrer vælgere](/en/user_manual/polls/manage_voters).

Andre standardindstillinger styrer resultaternes synlighed, [anonym afstemning](/en/user_manual/polls/anonymous_voting), [vægtet afstemning](/en/user_manual/polls/weighted_voting), krav om stemmebegrundelser, påmindelser, [kvorum](/en/user_manual/polls/quorum), [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements) og adfærd for den enkelte afstemningsmetode. Se [Indstillinger for forslag og afstemninger](/en/user_manual/polls/settings) for flere oplysninger.

<!-- translation-section: manage-the-template-list -->

## Administrer skabeloner

Åbn handlingsmenuen (`...`) ud for en skabelon fra **Start en afstemning** eller **Ny afstemning** for at:

- **Rediger skabelon** for at opdatere dens genanvendelige indhold og standardindstillinger;
- **Lav en kopi** for at oprette en ny tilpasset skabelon til en lignende proces;
- **Eksporter JSON** for at tage backup af skabelonen eller dele den med en anden gruppe;
- **Omarranger** for at trække skabelonerne i den rækkefølge, din gruppe bruger mest; eller
- **Fjern** for at fjerne skabelonen fra din gruppes skabelonliste.

![Gruppens skabelonliste med handlingsmenuen for Regatta-finansieringsforslaget åben](template_manage.png)

Når du fjerner en skabelon, holder du din gruppes **Start en afstemning**-liste overskuelig uden at miste dit arbejde:

- Fjernede indbyggede skabeloner forbliver tilgængelige i **Galleri med afstemningsskabeloner** under **Forslag** eller **Afstemninger**, hvis du vil tilføje dem igen senere.
- Fjernede tilpassede skabeloner forbliver under **Tilpassede skabeloner** i **Galleri med afstemningsskabeloner**, hvor du kan vælge **Tilføj til gruppe** for at gendanne dem eller vælge sletteikonet for at slette dem permanent.

Redigering, fjernelse eller sletning af en skabelon ændrer aldrig forslag eller afstemninger, der allerede er startet fra den.

<!-- translation-section: who-can-manage-templates -->

### Hvem kan administrere skabeloner

Gruppeadmins og moderatorer kan oprette og administrere afstemningsskabeloner i deres gruppe, mens gruppeadmins administrerer synlighed og rækkefølge for standardskabeloner. Gruppeadmins kan også aktivere [Medlemmer kan oprette skabeloner](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Gruppeindstillinger** → **Rettigheder**, så medlemmer kan oprette skabeloner og administrere de skabeloner, de selv har oprettet.
