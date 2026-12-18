---
sections:
  introduction: 4ec7d13335b07a50
  enable-private-submissions: 013e00c5ac4d7a7e
  set-up-a-private-submission-process: cb0361b8044af3e3
  make-a-submission: 6569e9bec0df508c
  review-submissions: 267be9e3c705c196
generated:
  introduction: 8c4f758486aeeb2b
  enable-private-submissions: 244e39bbb1000552
  set-up-a-private-submission-process: f9bf68af84cfad15
  make-a-submission: 4db2f79f4f691351
  review-submissions: 5b3aa14de88e3b92
title: Samle inn private innsendelser
title_source: e82ab76916d594f4
title_generated: be47c7e783144bc0
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/discussions/private_submissions/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Samle inn private innsendelser

Bruk en lukket gruppe til å samle inn private innsendelser fra personer utenfor gruppen. Hver innsendelse blir en egen diskusjon der innsenderen og vurderingsteamet kan utveksle informasjon, stille spørsmål og registrere en beslutning. Innsendere kan ikke se andre private diskusjoner eller innsendelser i gruppen.

Dette passer godt for nominasjoner der kandidatopplysninger eller listen over nominerte må holdes privat under utvelgelsen. En person kan nominere seg selv eller andre til et valg, en komité eller et styreverv, mens utvelgelsespanelet vurderer hver nominasjon i en egen tråd.

Andre vanlige bruksområder er:

- Klager, varsler om overgrep og omsorgssvikt, sikkerhetsbekymringer og hendelsesrapporter
- Anker og forespørsler om å revurdere en beslutning i en enkeltsak
- Forespørsler om mekling, konfliktløsning eller personlig støtte
- Søknader med personopplysninger, økonomiske opplysninger eller opplysninger om kvalifikasjonskrav, for eksempel søknader om økonomisk nødhjelp eller stipend
- Lukkede bud eller anbud som må holdes private under vurderingen

Denne arbeidsflyten holder innsendelsene private for andre innsendere, men er ikke anonym. Innsendere trenger en brukerkonto, og alle medlemmer av den lukkede gruppen kan se alle innsendelser. Gå gjennom hvem som er medlem av gruppen før du bruker den til sensitiv informasjon.

<!-- translation-section: enable-private-submissions -->

## Aktiver private innsendelser

Du må være gruppeadmin i gruppen eller undergruppen der du vil samle inn innsendelser.

1. Åpne gruppen.
2. Åpne **Innstillinger**, og velg **Rediger gruppeinnstillinger**.
3. Åpne **Tillatelser**.
4. Aktiver **Personer som ikke er medlemmer, kan starte diskusjoner**.
5. Lagre gruppeinnstillingene.

![Fanen Tillatelser i gruppeinnstillingene, med Personer som ikke er medlemmer, kan starte diskusjoner markert](non_members_can_start_discussions.png)

Dette alternativet vises bare for **åpne** og **lukkede** grupper – ikke **hemmelige** grupper. Hvis du ikke ser det, åpne **Personvern** i gruppeinnstillingene, sett **Gruppens personvern** til **Lukket** (anbefalt for private innsendelser) eller **Åpen**, og gå tilbake til **Tillatelser**.

Når du aktiverer denne tillatelsen, blir ikke gruppens diskusjoner offentlige. En person som ikke er medlem, kan starte en diskusjon og få tilgang til tråden som gjest, men kan ikke se andre private diskusjoner i gruppen.

<!-- translation-section: set-up-a-private-submission-process -->

## Sett opp en prosess for private innsendelser

1. Opprett en egen undergruppe for innsendelser, og sett personvernet til **Lukket**. En undergruppe holder innsendelsene atskilt fra hovedgruppens øvrige arbeid.
2. Legg til vurderingsteamet eller utvelgelsespanelet som medlemmer av undergruppen. Alle medlemmer av undergruppen kan se alle innsendelser, så legg bare til personer som trenger tilgang.
3. Opprett én eller flere [diskusjonsmaler](/en/user_manual/discussions/templates) i undergruppen med spørsmålene og opplysningene innsenderne skal svare på og oppgi.
4. Sett medlemskap til **Kun med invitasjon** hvis innsendere ikke skal kunne be om å bli med i undergruppen.
5. [Aktiver private innsendelser](#enable-private-submissions) i undergruppens tillatelser.
6. Test prosessen med en konto som ikke er medlem av undergruppen.
7. Del undergruppens side med innsenderne. De må logge inn på en brukerkonto før de sender inn.

<!-- translation-section: make-a-submission -->

## Send inn

Innsenderen åpner undergruppen og velger **Ny tråd**. Loomio viser undergruppens diskusjonsmaler. Innsenderen velger riktig mal, svarer på spørsmålene og starter diskusjonen.

![Visning for ikke-medlemmer av den lukkede undergruppen Youth Scholarships som viser knappen Ny tråd og ingen private innsendelser fra andre søkere](non_member_submission_view.png)

Diskusjonen tilhører undergruppen, og Loomio legger til innsenderen som gjest i tråden, ikke som medlem av undergruppen. Innsenderen kan delta i sin egen tråd sammen med vurderingsteamet, men kan ikke se andre private diskusjoner eller innsendelser i undergruppen.

<!-- translation-section: review-submissions -->

## Vurder innsendelser

Medlemmer av undergruppen kan se alle tråder med innsendelser i undergruppen. De kan stille oppfølgingsspørsmål og bruke kommentarer, avstemninger eller andre verktøy for å fullføre vurderingen.

Hvis andre trenger å bidra med en vurdering, kan et medlem av undergruppen med tillatelse invitere dem til tråden. Etter at noen har sendt inn en nominasjon, kan panelet for eksempel invitere den nominerte til tråden. Den inviterte personen blir med som gjest uten å få tilgang til andre private diskusjoner i undergruppen.

Når fristen for innsendelser er ute, deaktiver **Personer som ikke er medlemmer, kan starte diskusjoner**. Eksisterende tråder med innsendelser og gjestetilgang forblir uendret.
