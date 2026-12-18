---
sections:
  introduction: 4ec7d13335b07a50
  enable-private-submissions: 013e00c5ac4d7a7e
  set-up-a-private-submission-process: cb0361b8044af3e3
  make-a-submission: 6569e9bec0df508c
  review-submissions: 267be9e3c705c196
generated:
  introduction: 518f2d2e18dd43fd
  enable-private-submissions: c2e31d0c28872e2e
  set-up-a-private-submission-process: 5c040ea22135687d
  make-a-submission: 9cc8afea4819692d
  review-submissions: 2add041bef6b5116
title: Indsaml private indsendelser
title_source: e82ab76916d594f4
title_generated: 74a178df371b8c25
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/discussions/private_submissions/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Indsaml private indsendelser

Brug en lukket gruppe til at indsamle private indsendelser fra personer uden for gruppen. Hver indsendelse bliver til en separat diskussion, hvor indsenderen og vurderingsteamet kan udveksle oplysninger, stille spørgsmål og registrere en beslutning. Indsendere kan ikke se andre private diskussioner eller indsendelser i gruppen.

Det fungerer godt til indstillinger af kandidater, når kandidatoplysninger eller kandidatlisten skal holdes privat under udvælgelsen. En person kan indstille sig selv eller en anden til et valg, et udvalg eller en bestyrelsespost, mens udvælgelsespanelet gennemgår hver indstilling i sin egen tråd.

Andre almindelige anvendelser omfatter:

- Klager, indberetninger om beskyttelse af udsatte personer, sikkerhedsbekymringer og hændelsesrapporter
- Klager over beslutninger og anmodninger om at genoverveje en beslutning i en konkret sag
- Anmodninger om mægling, konfliktløsning eller personlig støtte
- Ansøgninger med personlige eller økonomiske oplysninger eller oplysninger om opfyldelse af betingelser, f.eks. ansøgninger om økonomisk hjælp eller stipendier
- Lukkede bud eller tilbud, der skal holdes private under vurderingen

Denne arbejdsgang holder indsendelser private mellem indsenderne, men den er ikke anonym. Indsendere skal have en brugerkonto, og alle medlemmer af den lukkede gruppe kan se alle indsendelser. Gennemgå, hvem der er medlem af gruppen, før du bruger den til følsomme oplysninger.

<!-- translation-section: enable-private-submissions -->

## Aktivér private indsendelser

Du skal være admin for den gruppe eller undergruppe, hvor du vil indsamle indsendelser.

1. Åbn gruppen.
2. Åbn **Indstillinger**, og vælg **Rediger gruppe indstillinger**.
3. Åbn **Rettigheder**.
4. Aktivér **Ikke-medlemmer kan starte diskussioner**.
5. Gem gruppeindstillingerne.

![Fanen Rettigheder i gruppeindstillingerne med Ikke-medlemmer kan starte diskussioner fremhævet](non_members_can_start_discussions.png)

Denne indstilling vises kun for grupper med indstillingen **Offentlig** eller **Lukket** – ikke **Hemmelig**. Hvis du ikke kan se den, skal du åbne **Privatindstillinger** i gruppeindstillingerne, sætte **Gruppens privatindstillinger** til **Lukket** (anbefalet til private indsendelser) eller **Offentlig** og vende tilbage til **Rettigheder**.

Når du aktiverer denne rettighed, bliver gruppens diskussioner ikke offentlige. Et ikke-medlem kan starte en diskussion og få adgang til tråden som gæst, men kan ikke se andre private diskussioner i gruppen.

<!-- translation-section: set-up-a-private-submission-process -->

## Opret en proces for private indsendelser

1. Opret en særskilt undergruppe til indsendelser, og sæt dens privatindstillinger til **Lukket**. En undergruppe holder indsendelser adskilt fra hovedgruppens øvrige arbejde.
2. Tilføj vurderingsteamet eller udvælgelsespanelet som medlemmer af undergruppen. Alle medlemmer af undergruppen kan se alle indsendelser, så tilføj kun personer, der har brug for adgang.
3. Opret en eller flere [diskussionsskabeloner](/en/user_manual/discussions/templates) i undergruppen med de spørgsmål og oplysninger, indsenderne skal besvare og angive.
4. Sæt medlemskab til **Kun med invitation**, hvis indsendere ikke skal kunne anmode om at blive medlem af undergruppen.
5. [Aktivér private indsendelser](#enable-private-submissions) i undergruppens rettigheder.
6. Test forløbet med en konto, der ikke er medlem af undergruppen.
7. Del undergruppens side med indsenderne. De skal logge ind på en brugerkonto, før de indsender noget.

<!-- translation-section: make-a-submission -->

## Send en indsendelse

Indsenderen åbner undergruppen og vælger **Ny tråd**. Loomio viser undergruppens diskussionsskabeloner. Indsenderen vælger den relevante skabelon, besvarer dens spørgsmål og starter diskussionen.

![Visning for ikke-medlemmer af den lukkede undergruppe Youth Scholarships, der viser knappen Ny tråd og ingen private indsendelser fra andre ansøgere](non_member_submission_view.png)

Diskussionen tilhører undergruppen, og Loomio tilføjer indsenderen som gæst i tråden – ikke som medlem af undergruppen. Indsenderen kan deltage i sin egen tråd sammen med vurderingsteamet, men kan ikke se andre private diskussioner eller indsendelser i undergruppen.

<!-- translation-section: review-submissions -->

## Gennemgå indsendelser

Undergruppens medlemmer kan se alle indsendelsestråde i undergruppen. De kan stille opfølgende spørgsmål og bruge kommentarer, afstemninger eller andre værktøjer til at gennemføre vurderingen.

Hvis en anden person skal bidrage til vurderingen, kan et medlem af undergruppen med den nødvendige rettighed invitere personen til tråden. Når nogen har indstillet en kandidat, kan panelet f.eks. invitere kandidaten til tråden. Den inviterede person deltager som gæst uden at få adgang til andre private diskussioner i undergruppen.

Deaktivér **Ikke-medlemmer kan starte diskussioner**, når der lukkes for indsendelser. Eksisterende indsendelsestråde og gæsteadgang forbliver uændrede.
