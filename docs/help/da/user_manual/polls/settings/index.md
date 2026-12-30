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
  introduction: '0094f92b26a11eec'
  add-content: b043035ac396cfa2
  voting-options: d9f0d0aeb9bd0495
  edit-voting-options: 4d4843e75d5055fc
  reminder: cf7d0c734bba6278
  anonymous-voting: f07bebc05230e503
  vote-reason: 9f2a348cb578a1c1
  hide-results: 065171b8d3299076
  editing-settings-before-voting-opens: '0189ebfcfd47208e'
  managing-polls: c19cde20a3a92735
  edit-poll: 3b4665b8bd2934a2
  save-as-template: 9c7fd38a9cd1c6aa
  notification-history: a900e906e224eaa1
  export-poll: 79fdf6d61b2c6053
  print: dd002020dc4c221c
  delete: cf9d5c43ced6a4f9
  save-bookmark: f528f7b7fe47ac8a
  step-1-details: c1febae2c2c7ee30
  poll-settings: be4546f2066a21e1
  weighted-voting: 100891062a8d0d38
  quorum: 81c0ddd037ebf878
  shuffle-options: 0d8368ed015eb762
  step-2-voters: d7689f45990fd13e
  step-3-open-and-close: 239bd0239ddb23c0
  open-change-closing-time-close-and-reopen: 6531e95183a01540
title: Indstillinger
title_source: 74a883a037bc227f
title_generated: 9d44679e4d50d1a8
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
needs_review:
  quorum: use "kvorum" instead of "quorum" for "quorum"
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Indstillinger for forslag og afstemninger

Oprettelse af et forslag eller en afstemning følger tre trin:

1. **Detaljer** – titel, detaljer, valgmuligheder og afstemningsindstillinger.
2. **Vælgere** – hvem der kan stemme.
3. **Åbn og luk** – hvornår afstemningen åbner og lukker, og om vælgerne skal have besked.

Intet gemmes eller sendes, før du afslutter trin 3, så du kan bevæge dig frit frem og tilbage, mens du opsætter din afstemning.

Når en afstemning er gemt, kan trådadmins åbne dens detaljer igen, administrere vælgere eller justere dens åbnings- og lukketider fra afstemningskortet.

<!-- translation-section: step-1-details -->

## Trin 1: Detaljer

Start med at vælge en skabelon til forslag eller afstemning, og gennemgå derefter titel, detaljer, stemmemuligheder og afstemningsindstillinger.

![Forslagsformularen, fra titel og detaljer til stemmemuligheder og indstillinger](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Titel og detaljer

- **Gruppe:** Kontrollér, at den rigtige gruppe er valgt, når du opretter en enkeltstående afstemning.
- **Titel:** Giv dit forslag eller din afstemning en kort og tydelig titel.
- **Detaljer:** Forklar, hvad du beder folk om at beslutte, og hvad der sker, hvis forslaget bliver vedtaget.

Skabeloner indeholder oplæg, som du kan bruge eller erstatte. Du kan vedhæfte filer, indsætte billeder og tabeller og tilføje overskrifter og lister med [formateringsværktøjerne](/en/user_manual/discussions/formatting) for at dele supplerende oplysninger og gøre længere forslag lette at læse.

<!-- translation-section: voting-options -->

### Stemmemuligheder

Hver skabelon indeholder standardmuligheder for afstemningen. Afhængigt af skabelonen kan du redigere, fjerne, ændre rækkefølgen af eller tilføje muligheder, så de passer til din beslutningsproces:

- Vælg blyantikonet for at redigere en stemmemulighed.
- Vælg papirkurvsikonet for at fjerne en stemmemulighed.
- Træk i håndtaget for at ændre rækkefølgen af stemmemulighederne.
- Vælg **Tilføj en mulighed** for at tilføje en stemmemulighed, når skabelonen tillader brugerdefinerede muligheder.

<!-- translation-section: edit-voting-options -->

### Rediger stemmemuligheder

Vælg blyantikonet ud for en stemmemulighed for at redigere den:

- **Mulighedens navn:** Et kort navn til muligheden.
- **Ikon:** Et ikon til muligheden, f.eks. tommelfinger op, tommelfinger ned, Undlader at stemme eller Blokerer.
- **Betydning:** En sætning, der forklarer, hvad det betyder at vælge denne mulighed.
- **Spørgsmål til begrundelse:** Et spørgsmål, der opfordrer vælgerne til at forklare deres valg.
- **Krav om stemmeandel** og **Tæller kun med til kvorum:** Tilgængelig på forslag til at angive tærskler for vedtagelse eller afvisning eller til at lade en mulighed som f.eks. **Stemmer blankt** tælle med til kvorum uden at udvande procentdelene for andre muligheder. Se [Krav om stemmeandel](/en/user_manual/polls/vote_share_requirements/).

![Dialogboksen Rediger stemmemulighed med Mulighedens navn, Ikon, Betydning og Spørgsmål til begrundelse](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Afstemningsindstillinger

Indstil, hvordan stemmer registreres, optælles og vises direkte under stemmemulighederne i trin 1.

![Afstemningsindstillinger, der viser anonym afstemning, vægtet afstemning, kvorum, påmindelser, synlighed af resultater og stemmebegrundelser](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Anonym afstemning

Når anonym afstemning er aktiveret, gemmer Loomio stemmer adskilt fra vælgernes identitet. Resultatet er skjult, indtil afstemningen lukker, og vælgerne kan ikke tilføje stemmebegrundelser, gennemgå deres afgivne stemme eller ændre den.

Se [Anonym afstemning](/en/user_manual/polls/anonymous_voting) for at læse om, hvordan identiteter adskilles fra stemmer, hvad der gemmes, og hvilke begrænsninger denne beskyttelse har.

> [!WARNING]
> Når afstemningen er åbnet, kan du ikke slå anonym afstemning til eller fra. Du kan ikke genåbne en anonym afstemning, efter at den er lukket.

<!-- translation-section: weighted-voting -->

#### Vægtet afstemning

Aktivér **Brug vægtet afstemning** for at give vælgerne forskellige stemmevægte. Resultatet viser både almindelige og vægtede optællinger (eller kun vægtede optællinger, når det kombineres med anonym afstemning). Se [Vægtet afstemning](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Kvorum

Angiv den mindste procentdel af stemmeberettigede vælgere (eller stemmeberettiget stemmevægt), der skal deltage, for at resultatet er gyldigt. Lad feltet stå tomt, hvis du ikke har brug for et kvorum. Se [Kvorum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Påmindelse

Send en notifikation med teksten "Lukker snart" 24 timer før afstemningen lukker for at opfordre til deltagelse eller give folk mulighed for at gennemgå deres stemme.

Muligheder:

- Ingen
- Forfatter
- Personer, der ikke har stemt (standard)
- Alle vælgere

Ved en anonym afstemning, der varer mindst 24 timer, sender Loomio automatisk en påmindelse i de sidste 24 timer til stemmeberettigede personer, der ikke har stemt. Denne påmindelse kan ikke ændres i afstemningens indstillinger.

<!-- translation-section: hide-results -->

#### Skjul resultater

Skjul afstemningens resultater, så folk kan stemme uden at se, hvordan andre har stemt:

- **Skjul ikke resultater:** Stemmer og begrundelser vises, efterhånden som folk stemmer.
- **Indtil en stemme er afgivet:** Folk kan se stemmer og begrundelser, når de har afgivet deres egen stemme.
- **Indtil afstemningen lukker:** Resultater, svar på stemmer og omtaler i begrundelser forbliver skjulte, indtil afstemningen lukker. Du kan forlænge fristen, mens afstemningen er åben, men du kan ikke genåbne den, når den er lukket.

<!-- translation-section: shuffle-options -->

#### Bland muligheder

Vælg **Vis muligheder i tilfældig rækkefølge** (tilgængelig for Flervalg, Prikafstemning, Vurderingsafstemning, Rangering og Valg) for at mindske rækkefølgepåvirkning.

<!-- translation-section: vote-reason -->

#### Stemmebegrundelse

Bed vælgerne om at forklare, hvorfor de stemte, som de gjorde. De tilgængelige indstillinger afhænger af skabelonen:

- **Valgfrit:** Vælgerne kan selv vælge, om de vil give en stemmebegrundelse.
- **Kræves for uenighed eller blokering:** Vælgerne skal give en begrundelse, når de vælger en mulighed med ikonet Uenig eller Blokerer.
- **Påkrævet ved blokering:** Vælgerne skal give en begrundelse, når de vælger en mulighed med ikonet Blokerer.
- **Påkrævet:** Alle vælgere skal give en begrundelse.
- **Deaktiveret:** Fjerner feltet til stemmebegrundelse.

De betingede indstillinger følger stemmeikonet frem for mulighedens navn, så de gælder stadig, hvis du omdøber Uenig til Indvending. Skabelonen Samtykke bruger som standard **Kræves for uenighed eller blokering**, skabelonen Konsensus bruger som standard **Påkrævet ved blokering**, og andre skabeloner bruger som standard **Valgfrit**. Afstemningens forfatter kan ændre denne indstilling for den enkelte afstemning.

**Begræns begrundelsen til højst 500 tegn:** Markeret som standard for at holde stemmebegrundelser korte. Fjern markeringen for at tillade længere begrundelser.

Når dine detaljer og indstillinger er klar, skal du vælge **Næste: Vælgere**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Trin 2: Vælgere

Vælg, hvem der skal modtage en stemme. Feltet **Find eller inviter vælgere** er på forhånd udfyldt med skabelonens standardmålgruppe af vælgere – **Alle i gruppen** (eller **Alle i tråden** i en direkte tråd), **Delegerede** eller tomt for **Kun valgte personer**.

![Trin 2 i oprettelsen af en afstemning, der viser trinnet Vælgere med All Hands Sailing Club valgt](proposal_voters.png)

Du kan justere målgrupper, udvide en gruppe for at fjerne enkeltpersoner eller tilføje personer efter navn eller e-mailadresse. Når afstemningens egen gruppe eller tråd er valgt, er **Giv også stemmer til personer, der slutter sig til denne gruppe senere** (eller **denne tråd senere**) markeret som standard; fjern markeringen for at bruge en fast vælgerliste.

Se [Administrer vælgere](/en/user_manual/polls/manage_voters) for alle detaljer om valg af målgrupper, invitation af gæster og justering af individuelle stemmevægte.

Vælg **Næste: Åbn og luk**, når du er klar til at indstille tidspunkter og notifikationer.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Trin 3: Åbn og luk

Beslut, hvornår afstemningen åbner, hvornår den lukker, og om vælgerne skal have besked.

![Trin 3 i oprettelsen af en afstemning, der viser indstillinger for åbnings- og lukketider samt notifikationer](proposal_open_and_close.png)

- **Hvornår åbner afstemningen?**
  - **Åbn afstemningen nu:** Gemmer afstemningen og åbner den med det samme.
  - **Planlæg åbningstidspunkt:** Gemmer afstemningen og åbner den automatisk på den dato og det tidspunkt, du vælger. Lad **Giv vælgerne besked, når afstemningen åbner** være markeret for at give dem besked automatisk, når den åbner, eller fjern markeringen for at åbne uden besked.
  - **Gem som kladde (åbn senere):** Gemmer afstemningen uden at åbne den og uden et fastsat åbningstidspunkt. Brug dette, når du vil samarbejde om detaljerne, invitere vælgere løbende eller justere individuelle stemmevægte, før afstemningen åbner.
- **Hvornår lukker afstemningen?** Udfyldt på forhånd ud fra skabelonens standardvarighed og vist i din lokale tidszone. Giv folk tilstrækkelig tid til at stemme – for eksempel ved at lukke før et møde eller undgå weekender, så påmindelser kommer frem på et passende tidspunkt.
- **Send notifikationer:** Når du åbner afstemningen nu, kan du lade **Send notifikationer** være markeret for at give de valgte vælgere besked, og eventuelt tilføje en kort besked, der forklarer, hvad de skal tage stilling til. Fjern markeringen for at åbne afstemningen uden at sende notifikationer.

En afstemning skal have mindst én vælger og et fremtidigt lukketidspunkt, før afstemningen kan åbne.

<!-- translation-section: editing-settings-before-voting-opens -->

### Før afstemningen åbner

Personer, der kan læse tråden, kan se en kladde eller en planlagt afstemning, men de kan ikke stemme, før afstemningen åbner. Før afstemningen åbner, kan alle med tilladelse til at redigere afstemningen stadig ændre dens detaljer, muligheder og indstillinger – herunder anonym afstemning og resultaternes synlighed – og trådadmins kan tilføje eller fjerne vælgere og redigere individuelle stemmevægte under [Administrer vælgere](/en/user_manual/polls/manage_voters).

Når afstemningen åbner, er anonym afstemning låst, resultater, der er skjult indtil lukning, kan ikke vises før tid, og i anonyme afstemninger er fjernelse af vælgere og stemmevægte låst permanent.

<!-- translation-section: managing-polls -->

## Administrer en afstemning

Brug handlingsknapperne på afstemningskortet, eller åbn menuen med de tre prikker (**⋯**) nederst til højre.

![Et afstemningskort med administrationsmenuen med de tre prikker åben](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Rediger afstemning

Vælg **Rediger** (på handlingslinjen for kladdeafstemninger eller i menuen med de tre prikker) for at ændre afstemningens titel, detaljer, muligheder eller indstillinger.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Åbn, omplanlæg, luk eller genåbn

- **Åbn afstemning / Åbn og luk:** På en kladde eller en planlagt afstemning kan du åbne afstemningen med det samme, planlægge et åbningstidspunkt eller justere lukketidspunktet og åbningsnotifikationer.
- **Skift lukketidspunkt:** På en åben afstemning kan du forlænge eller fremrykke slutdatoen og -tidspunktet.
- **Luk før tid:** Afslut afstemningen med det samme, når alle har stemt, eller afstemningen ikke længere behøver at være åben.
- **Genåbn:** På en lukket afstemning kan du indstille en ny slutdato og et nyt tidspunkt for at tillade stemmer igen. Afstemninger, der skjuler resultater, indtil afstemningen lukker, herunder anonyme afstemninger, kan ikke genåbnes; du kan forlænge deres lukketidspunkt, mens de stadig er åbne.

<!-- translation-section: save-as-template -->

### Gem som skabelon

Vælg **Gem som skabelon** for at genbruge afstemningens indhold, stemmemuligheder, forklaringer og indstillinger. Gennemgå den udfyldte formular, giv skabelonen et navn og en undertitel, og vælg **Gem skabelon**. Folk i gruppen kan derefter vælge den, når de starter en ny afstemning.

Gruppeadmins og moderatorer kan gemme skabeloner. Medlemmer kan også gemme dem, når [Medlemmer kan oprette skabeloner](/en/user_manual/groups/settings/permissions#members-can-create-templates) er aktiveret. Se [Afstemningsskabeloner](/en/user_manual/polls/poll_templates) for flere oplysninger.

<!-- translation-section: notification-history -->

### Notifikationshistorik

**Notifikationshistorik** viser, hvem der har modtaget en notifikation, og om hver notifikation er blevet læst.

![Dialogboksen Notifikationshistorik, der viser, hvem der har modtaget en notifikation om en afstemning, og om hver notifikation er blevet læst](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Eksporter resultater

Vælg **Eksporter resultater (XLSX)** eller **Eksporter resultater (CSV)** for at downloade afstemningens status og resultater som et regneark til analyse eller arkivering. Lukkede STV-valg kan også eksporteres i BLT-format til genoptælling.

<!-- translation-section: print -->

### Print

Åbn trådens menu med de tre prikker, og vælg **Print** for at åbne en HTML-visning af diskussionen og dens afstemninger, som er egnet til udskrivning. Du kan udskrive den eller gemme den som PDF til offentliggørelse eller arkivering.

![En HTML-rapport egnet til udskrivning over en diskussion og dens afstemningsresultater](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Slet

Vælg **Slet afstemning**, og bekræft for at fjerne afstemningen permanent. Slettede afstemninger kan ikke gendannes. Markeringen **Varen er fjernet** bliver stående i tråden.

<!-- translation-section: save-bookmark -->

### Gem bogmærke

Vælg **Gem bogmærke** for at føje afstemningen til dine bogmærker, så du hurtigt kan finde den senere.
