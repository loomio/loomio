---
sections:
  introduction: 9115902e6fca447b
  add-content: e3c7c62bb0425b9d
  voting-options: 21a5a182cf6ae979
  edit-voting-options: a72bf7042ff1898c
  reminder: be3d4e7f9c1e3e29
  anonymous-voting: e95c834d072182a3
  vote-reason: b5e9bad6c0539705
  hide-results: 70edb487a1a04223
  editing-settings-before-voting-opens: 7dcdb6a4c3f2fd78
  managing-polls: ba0aa9f0f1421ef5
  edit-poll: c3ad4afdb94744ec
  save-as-template: 324025a4cf6ef89d
  notification-history: d74b1b46e1d493c9
  export-poll: 9fbe3cf82d6ad8fe
  print: 2da2e01156057ab4
  delete: a5b07b52a329787f
  save-bookmark: 5415dd146c0190c1
  step-1-details: a787b535329cc1a7
  poll-settings: 232775bd14deff83
  weighted-voting: e58747a73ac730f0
  quorum: 4a03e782f0049b22
  shuffle-options: 4384f5e093ba1536
  step-2-voters: 8a64396289cdeed7
  step-3-open-and-close: c89120bde7b824b4
  open-change-closing-time-close-and-reopen: a12679ecceeceae5
generated:
  introduction: 657c8777ebdc279e
  add-content: 863e77a90c82609d
  voting-options: e2eca3c954fe6aaf
  edit-voting-options: 79ebb6f2de1bc72a
  reminder: 3bd593b0c015967a
  anonymous-voting: 84d81a7d425dce5b
  vote-reason: 506f9255497e08ee
  hide-results: 2c96af4e3739ac58
  editing-settings-before-voting-opens: 3a4be98a7ccc9995
  managing-polls: f30e857d8b6fe603
  edit-poll: e93974e50b0bbe49
  save-as-template: 3d11daff8eaa25b5
  notification-history: bd04ae04a11cf5c3
  export-poll: 0c927bb43f59a16a
  print: 604ee918bd8b9d36
  delete: 8d1d7d9cee571409
  save-bookmark: 0644dc60b33aaf06
  step-1-details: '010638ec718df589'
  poll-settings: '09b067acb9653fc4'
  weighted-voting: 78a8b1ac6cba8af0
  quorum: 1eb6fca61937e468
  shuffle-options: 4b67cd71e6d5c12f
  step-2-voters: 2f19a6519e2593cc
  step-3-open-and-close: adfab3dc84fce02c
  open-change-closing-time-close-and-reopen: ef7bf159e5e5187a
title: Innstillinger
title_source: 74a883a037bc227f
title_generated: f61135856052856a
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Innstillinger for forslag og avstemninger

Å opprette et forslag eller en avstemning følger tre steg:

1. **Detaljer** – tittel, detaljer, stemmealternativer og avstemningsinnstillinger.
2. **Velgere** – hvem som kan stemme.
3. **Åpne og lukke** – når avstemningen åpner og lukker, og om velgerne skal varsles.

Ingenting lagres eller sendes før du fullfører steg 3, så du kan bevege deg fritt frem og tilbake mens du setter opp avstemningen.

Etter at en avstemning er lagret, kan trådadministratorer åpne detaljene igjen, administrere velgere eller justere tidspunktene for åpning og lukking fra avstemningskortet.

<!-- translation-section: step-1-details -->

## Trinn 1: Detaljer

Start med å velge en mal for forslag eller avstemning, og gå deretter gjennom tittel, detaljer, stemmealternativer og avstemningsinnstillinger.

![Forslagsskjemaet, fra tittel og detaljer til stemmealternativer og innstillinger](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Tittel og detaljer

- **Gruppe:** Kontroller at riktig gruppe er valgt når du oppretter en frittstående avstemning.
- **Tittel:** Gi forslaget eller avstemningen en kort og tydelig tittel.
- **Detaljer:** Forklar hva du ber folk ta stilling til, og hva som skjer hvis forslaget blir vedtatt.

Malene inneholder innledende hjelpetekster som du kan bruke eller erstatte. Du kan legge ved filer, sette inn bilder og tabeller og legge til overskrifter og lister med [formateringsverktøyene](/en/user_manual/discussions/formatting) for å dele utfyllende informasjon og gjøre lengre forslag lette å lese.

<!-- translation-section: voting-options -->

### Stemmealternativer

Hver mal har standard stemmealternativer. Avhengig av malen kan du redigere, fjerne, endre rekkefølgen på eller legge til alternativer som passer til beslutningsprosessen din:

- Velg blyantikonet for å redigere et stemmealternativ.
- Velg søppelbøtteikonet for å fjerne et stemmealternativ.
- Dra i håndtaket for å endre rekkefølgen på stemmealternativene.
- Velg **Legg til et alternativ** for å legge til et stemmealternativ når malen tillater egendefinerte alternativer.

<!-- translation-section: edit-voting-options -->

### Rediger stemmealternativer

Velg blyantikonet ved siden av et stemmealternativ for å redigere det:

- **Alternativnavn:** Et kort navn på alternativet.
- **Ikon:** Et ikon for alternativet, for eksempel tommel opp, tommel ned, Avstår eller Blokkerer.
- **Betydning:** En setning som forklarer hva det innebærer å velge dette alternativet.
- **Spørsmål til begrunnelse:** Et spørsmål som oppfordrer velgerne til å forklare valget sitt.
- **Krav til stemmeandel** og **Tell bare mot kvorum:** Tilgjengelig på forslag for å angi grenser for vedtak eller avslag, eller for å la et alternativ som **Avstår** telle mot kvorum uten å vanne ut prosentandelene til de andre alternativene. Se [Krav til stemmeandel](/en/user_manual/polls/vote_share_requirements/).

![Dialogboksen Rediger stemmealternativ med Alternativnavn, Ikon, Betydning og Spørsmål til begrunnelse](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Avstemningsinnstillinger

Angi hvordan stemmer registreres, telles og vises rett under stemmealternativene i trinn 1.

![Avstemningsinnstillinger som viser anonym stemmegivning, vektet avstemning, kvorum, påminnelser, synlighet for resultat og stemmebegrunnelser](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Anonym stemmegivning

Når dette er aktivert, lagrer Loomio stemmene atskilt fra velgernes identitet. Resultatet forblir skjult til stemmegivningen lukkes, og velgerne kan ikke legge til stemmebegrunnelser, se gjennom den innsendte stemmen sin eller endre den.

Se [Anonym stemmegivning](/en/user_manual/polls/anonymous_voting) for informasjon om hvordan identiteter holdes atskilt fra stemmer, hva som beholdes, og begrensningene ved denne beskyttelsen.

> [!WARNING]
> Når stemmegivningen har åpnet, kan du ikke slå anonym stemmegivning av eller på. Du kan ikke gjenåpne en anonym avstemning etter at den er lukket.

<!-- translation-section: weighted-voting -->

#### Vektet avstemning

Aktiver **Bruk vektet avstemning** for å gi velgerne ulike stemmevekter. Resultatet viser både vanlige og vektede totaler (eller bare vektede totaler når det kombineres med anonym stemmegivning). Se [Vektet avstemning](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Kvorum

Angi minste prosentandel av stemmeberettigede velgere (eller stemmeberettiget stemmevekt) som må delta for at resultatet skal være gyldig. La feltet stå tomt hvis du ikke trenger kvorum. Se [Kvorum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Påminnelse

Send et varsel om at avstemningen «Lukkes snart» 24 timer før den lukkes, for å oppmuntre til deltakelse eller gi folk mulighet til å se gjennom stemmen sin.

Alternativer:

- Ingen
- Forfatter
- Personer som ikke har stemt (standard)
- Alle velgere

For en anonym avstemning som varer i minst 24 timer, sender Loomio automatisk en påminnelse i løpet av de siste 24 timene til stemmeberettigede personer som ikke har stemt. Denne påminnelsen kan ikke endres i avstemningsinnstillingene.

<!-- translation-section: hide-results -->

#### Skjul resultater

Skjul resultatene fra avstemningen slik at folk kan stemme uten å se hva andre har stemt:

- **Ikke skjul resultater:** Stemmer og begrunnelser vises etter hvert som folk stemmer.
- **Til en stemme er avgitt:** Folk kan se stemmevalg og begrunnelser etter at de har avgitt sin egen stemme.
- **Til avstemningen lukkes:** Resultater, svar på stemmer og omtaler i begrunnelser holdes skjult til avstemningen lukkes. Du kan forlenge fristen mens avstemningen er åpen, men du kan ikke gjenåpne den etter at den er lukket.

<!-- translation-section: shuffle-options -->

#### Bland alternativer

Velg **Vis alternativene i tilfeldig rekkefølge** (tilgjengelig for flervalg, prikkavstemning, poengavstemning, rangering og valg) for å redusere rekkefølgeeffekt.

<!-- translation-section: vote-reason -->

#### Stemmebegrunnelse

Be velgerne forklare hvorfor de stemte som de gjorde. Tilgjengelige innstillinger avhenger av malen:

- **Valgfritt:** Velgerne kan velge om de vil gi en stemmebegrunnelse.
- **Påkrevd ved Uenig eller Blokkerer:** Velgerne må gi en begrunnelse når de velger et alternativ med ikonet Uenig eller Blokkerer.
- **Påkrevd ved Blokkerer:** Velgerne må gi en begrunnelse når de velger et alternativ med ikonet Blokkerer.
- **Påkrevd:** Alle velgere må gi en begrunnelse.
- **Deaktivert:** Fjerner feltet for stemmebegrunnelse.

De betingede innstillingene følger stemmeikonet og ikke alternativnavnet, så de gjelder fortsatt hvis du endrer navnet fra Uenig til Innvending. Samtykke-malen har **Påkrevd ved Uenig eller Blokkerer** som standard, konsensusmalen har **Påkrevd ved Blokkerer** som standard, og andre maler har **Valgfritt** som standard. Avstemningens forfatter kan endre denne innstillingen for en enkelt avstemning.

**Begrens begrunnelsen til maksimalt 500 tegn:** Merket av som standard for å holde stemmebegrunnelsene korte. Fjern avmerkingen for å tillate lengre begrunnelser.

Når detaljene og innstillingene er klare, velger du **Neste: Velgere**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Steg 2: Velgere

Velg hvem som skal få en stemme. Feltet **Finn eller inviter velgere** er forhåndsutfylt med malens standardmålgruppe for velgere – **Alle i gruppen** (eller **Alle i tråden** i en direktetråd), **Delegater** eller tomt for **Bare utvalgte personer**.

![Steg 2 i opprettelsen av en avstemning som viser Velgere-steget med All Hands Sailing Club valgt](proposal_voters.png)

Du kan justere målgrupper, utvide en gruppe for å fjerne enkeltpersoner eller legge til personer etter navn eller e-postadresse. Når avstemningens egen gruppe eller tråd er valgt, er **Gi også stemme til personer som blir med i denne gruppen senere** (eller **denne tråden senere**) avkrysset som standard; fjern avkrysningen for en fast velgerliste.

Se [Administrer velgere](/en/user_manual/polls/manage_voters) for fullstendige detaljer om hvordan du velger målgrupper, inviterer gjester og justerer individuelle stemmevekter.

Velg **Neste: Åpne og lukke** når du er klar til å angi tidspunkt og varsler.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Steg 3: Åpne og lukke

Bestem når avstemningen åpner, når den lukker, og om velgerne skal varsles.

![Steg 3 i opprettelsen av en avstemning som viser innstillinger for åpning, lukking og varsler](proposal_open_and_close.png)

- **Når åpner avstemningen?**
  - **Åpne avstemningen nå:** Lagrer avstemningen og åpner stemmegivningen umiddelbart.
  - **Planlegg åpningstidspunkt:** Lagrer avstemningen og åpner stemmegivningen automatisk på datoen og tidspunktet du velger. La **Varsle velgerne når avstemningen åpner** være avkrysset for å varsle dem automatisk når den åpner, eller fjern avkrysningen for å åpne uten varsel.
  - **Lagre som utkast (åpne senere):** Lagrer avstemningen uåpnet uten å angi et åpningstidspunkt. Bruk dette når du vil samarbeide om detaljer, invitere velgere gradvis eller justere egendefinerte stemmevekter før avstemningen åpner.
- **Når lukker avstemningen?** Forhåndsutfylt fra malens standardvarighet og vist i din lokale tidssone. Sett av nok tid til at folk rekker å stemme – for eksempel ved å lukke før et møte eller unngå helger slik at påminnelser kommer på et nyttig tidspunkt.
- **Send varsler:** Når du åpner avstemningen nå, lar du **Send varsler** være avkrysset for å varsle velgerne du valgte, og legger eventuelt til en kort melding som forklarer hva de skal ta stilling til. Fjern avkrysningen for å åpne avstemningen uten å sende varsler.

En avstemning må ha minst én velger og et fremtidig lukketidspunkt før stemmegivningen kan åpne.

<!-- translation-section: editing-settings-before-voting-opens -->

### Før avstemningen åpner

Personer som kan lese tråden, kan se et utkast eller en planlagt avstemning, men de kan ikke stemme før avstemningen åpner. Før avstemningen åpner, kan alle med tillatelse til å redigere avstemningen fortsatt endre detaljer, alternativer og innstillinger – inkludert anonym avstemning og synlighet for resultat – og trådadminer kan legge til eller fjerne velgere og redigere individuelle stemmevekter under [Administrer velgere](/en/user_manual/polls/manage_voters).

Når avstemningen åpner, låses anonym avstemning, skjulte resultater frem til lukking kan ikke vises tidligere, og i anonyme avstemninger låses fjerning av velgere og stemmevekter permanent.

<!-- translation-section: managing-polls -->

## Administrer en avstemning

Bruk handlingsknappene på avstemningskortet eller åpne menyen med tre prikker (**⋯**) nederst til høyre.

![Et avstemningskort med administrasjonsmenyen med tre prikker åpen](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Rediger avstemning

Velg **Rediger** (på handlingslinjen for utkast til avstemninger, eller i menyen med tre prikker) for å endre avstemningens tittel, detaljer, alternativer eller innstillinger.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Åpne, endre tidspunkt, lukke eller gjenåpne

- **Åpne avstemning / Åpne og lukke:** På et utkast eller en planlagt avstemning kan du åpne avstemningen umiddelbart, planlegge et åpningstidspunkt eller justere lukketidspunktet og åpningsvarslene.
- **Endre lukketidspunkt:** På en åpen avstemning kan du forlenge eller fremskynde sluttdatoen og -tidspunktet.
- **Lukk tidlig:** Avslutt avstemningen med en gang når alle har stemt eller avstemningen ikke lenger trenger å være åpen.
- **Gjenåpne:** På en lukket avstemning kan du angi en ny sluttdato og et nytt tidspunkt for å tillate stemmegivning igjen. Avstemninger som skjuler resultatet til avstemningen lukker, inkludert anonyme avstemninger, kan ikke gjenåpnes; du kan forlenge lukketidspunktet mens de fortsatt er åpne.

<!-- translation-section: save-as-template -->

### Lagre som mal

Velg **Lagre som mal** for å gjenbruke avstemningens innhold, stemmealternativer, forklaringer og innstillinger. Se gjennom det forhåndsutfylte skjemaet, gi malen et navn og en undertittel, og velg **Lagre mal**. Folk i gruppen kan deretter velge den når de starter en ny avstemning.

Gruppeadminer og moderatorer kan lagre maler. Medlemmer kan også lagre dem når [Medlemmer kan opprette maler](/en/user_manual/groups/settings/permissions#members-can-create-templates) er aktivert. Se [Avstemningsmaler](/en/user_manual/polls/poll_templates) for mer informasjon.

<!-- translation-section: notification-history -->

### Varselhistorikk

**Varselhistorikk** viser hvem som ble varslet, og om hvert varsel er lest.

![Vinduet Varselhistorikk som viser hvem som ble varslet om en avstemning, og om hvert varsel er lest](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Eksporter resultat

Velg **Eksporter resultat (XLSX)** eller **Eksporter resultat (CSV)** for å laste ned avstemningens status og resultat som et regneark for analyse eller arkivering. Lukkede STV-valg kan også eksporteres i BLT-format for omtelling.

<!-- translation-section: print -->

### Skriv ut

Åpne trådens meny med tre prikker og velg **Skriv ut** for å åpne en utskriftsvennlig HTML-visning av diskusjonen og avstemningene i den. Du kan skrive den ut eller lagre den som PDF for publisering eller arkivering.

![En utskriftsvennlig HTML-rapport av en diskusjon og avstemningsresultatene i den](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Slett

Velg **Slett avstemning** og bekreft for å fjerne avstemningen permanent. Slettede avstemninger kan ikke gjenopprettes. En markør med teksten **Element fjernet** blir stående i tråden.

<!-- translation-section: save-bookmark -->

### Lagre bokmerke

Velg **Lagre bokmerke** for å legge avstemningen til i bokmerkene dine, slik at du raskt finner den igjen senere.
