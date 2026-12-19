---
sections:
  introduction: 4dfc411e9ec40783
  setting-up-a-proposal-or-poll: 9e0347d976f79179
  proposal-and-poll-templates: a5eba2fc53c4cfff
  add-content: 6811509f271e7050
  voting-options: b47ac1f6083b1a21
  edit-voting-options: 62c5302c9244cb78
  opening-time: fb9825029ffac66d
  who-can-vote: ed1f0dd8bef42c67
  more-settings: '09680b2824446948'
  reminder: 673e6181f026afe0
  anonymous-voting: 70e89af6ff170bc8
  vote-reason: 7a344a90df78511e
  hide-results: a59502626d4b75c6
  editing-settings-before-voting-opens: a3e52c6542c3eb4c
  managing-polls: 44d457c956ea2ae5
  edit-poll: d544d21f39ce060f
  save-as-template: 2ddaebfb13ea40e4
  notification-history: d74b1b46e1d493c9
  export-poll: d94d6cba846d9b25
  print: 2da2e01156057ab4
  delete: 6c23f5be74bf5b7f
  save-bookmark: 5415dd146c0190c1
generated:
  introduction: faa764d66ac47465
  setting-up-a-proposal-or-poll: 8e5e5e1b5bf1e5a0
  proposal-and-poll-templates: d02738189a212daf
  add-content: 289a8f4c026bfb75
  voting-options: 435d362a6f4c86e6
  edit-voting-options: 8d7dac62ddef7159
  opening-time: b85fdac75d32bfce
  who-can-vote: 724f27ec7f4da8ec
  more-settings: 4af5050928cd7d5a
  reminder: 8f2807fab364cac3
  anonymous-voting: f7a995f2a78ab683
  vote-reason: 0b5331c0b3d76d0e
  hide-results: f9e5f328d584bd41
  editing-settings-before-voting-opens: 2ff47fb9f6b76f1c
  managing-polls: 89afd59f6609d3b5
  edit-poll: f4db921fe9a9311a
  save-as-template: 2327edc85f146ecc
  notification-history: a900e906e224eaa1
  export-poll: 4164038ef0e58d58
  print: dd002020dc4c221c
  delete: 744a57238fa2d283
  save-bookmark: f528f7b7fe47ac8a
title: Indstillinger
title_source: 74a883a037bc227f
title_generated: 9d44679e4d50d1a8
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
needs_review:
  more-settings: use "kvorum" instead of "quorum" for "quorum"
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Indstillinger for forslag og afstemninger

Indstil, hvordan et forslag eller en afstemning fungerer, hvem der kan stemme, og hvordan resultatet vises. De fleste indstillinger er tilgængelige, når du opretter eller redigerer en afstemning.

<!-- translation-section: setting-up-a-proposal-or-poll -->

## Opsætning af et forslag eller en afstemning

<!-- translation-section: proposal-and-poll-templates -->

### Skabeloner til forslag og afstemninger

Vælg den skabelon til forslag eller afstemning, du vil bruge.

![Formularen til forslag med titel og detaljer, stemmemuligheder, varighed og det sammenfoldede panel Flere indstillinger](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Titel og detaljer

- **Gruppe:** Kontrollér, at den rigtige gruppe er valgt til dit forslag eller din afstemning.
- **Titel:** Giv dit forslag eller din afstemning en kort og tydelig titel.
- **Detaljer:** Forklar, hvad du beder folk om at beslutte, og hvad der sker, hvis forslaget bliver vedtaget.

Skabeloner indeholder oplæg, som du kan bruge eller erstatte. Du kan vedhæfte filer, indsætte billeder og tabeller og tilføje overskrifter og lister med [formateringsværktøjerne](/en/user_manual/discussions/formatting) for at dele supplerende oplysninger og gøre længere forslag lette at læse.

<!-- translation-section: voting-options -->

### Stemmemuligheder

Hver skabelon indeholder standardmuligheder for afstemningen. Afhængigt af skabelonen kan du redigere, fjerne, ændre rækkefølgen af eller tilføje muligheder, så de passer til din beslutningsproces:

- Vælg blyantikonet for at redigere en stemmemulighed.
- Vælg papirkurvsikonet for at fjerne en stemmemulighed.
- Træk i håndtaget for at ændre rækkefølgen af stemmemulighederne.
- Vælg **Tilføj valgmulighed** for at tilføje en stemmemulighed, når skabelonen tillader brugerdefinerede muligheder.

<!-- translation-section: edit-voting-options -->

### Rediger stemmemuligheder

Vælg blyantikonet ud for en stemmemulighed for at redigere den:

- **Mulighedens navn:** Et kort navn til muligheden.
- **Ikon:** Et ikon til muligheden, f.eks. tommelfinger op, tommelfinger ned, Undlader at stemme eller Blokerer.
- **Betydning:** En sætning, der forklarer, hvad det betyder at vælge denne mulighed.
- **Spørgsmål til begrundelse:** Et spørgsmål, der opfordrer vælgerne til at forklare deres valg.
- **Krav om stemmeandel** og **Udelad fra afgivne stemmer:** Tilgængelig på forslag til at angive tærskler for vedtagelse eller afvisning eller til at udelade en mulighed som f.eks. **Stemmer blankt** fra afgivne stemmer. Se [Krav om stemmeandel](/en/user_manual/polls/vote_share_requirements/).

![Dialogboksen Rediger stemmemulighed med Mulighedens navn, Ikon, Betydning og Spørgsmål til begrundelse](proposal_edit_option.png)

<!-- translation-section: opening-time -->

### Varighed

Som standard åbner afstemningen med det samme, når du starter den. Hvis den skal åbne senere, skal du fjerne markeringen i **Afstemningen åbner med det samme** og vælge en åbningsdato og et tidspunkt.

Planlægning giver dig mulighed for at give folk tid til at diskutere, før afstemningen åbner, eller forberede afstemninger og tilføje vælgere på forhånd. Folk kan se en planlagt afstemning, før den åbner, men de kan først stemme på åbningstidspunktet. Du kan vælge, om vælgerne får besked, når afstemningen åbner, under [Administrer vælgere](/en/user_manual/polls/manage_voters).

Hvis du vil åbne en planlagt afstemning før tid, skal du vælge **Rediger afstemning**, markere **Afstemningen åbner med det samme** og gemme.

- **Slutdato og tidspunkt:** Vælg, hvornår afstemningen lukker. Giv folk tid nok til at stemme – luk f.eks. før et møde, eller undgå weekender, så påmindelser kommer på et passende tidspunkt. Du kan lukke en afstemning før tid eller forlænge den, mens den er åben.

<!-- translation-section: who-can-vote -->

### Hvem kan stemme?

Når du har startet eller planlagt en afstemning, åbnes **Administrer vælgere** automatisk, så du kan udstede stemmer og eventuelt give vælgerne besked. Modtagerfeltet er som udgangspunkt udfyldt med skabelonens standardmålgruppe for vælgere – **Alle i gruppen** (eller **Alle i tråden** i en direkte tråd), **Delegerede**, eller tomt ved **Kun udvalgte personer**.

Du kan tilpasse, hvem der modtager en stemme, før du inviterer dem, vælge om nye medlemmer af gruppen eller tråden automatisk skal modtage en stemme, når du inviterer din egen gruppe eller tråd, og tilføje eller fjerne vælgere senere. Se [Administrer vælgere](/en/user_manual/polls/manage_voters).

<!-- translation-section: more-settings -->

## Flere indstillinger

Åbn **Flere indstillinger** for at konfigurere påmindelser, anonym afstemning, stemmebegrundelser, visning af resultater, [kvorum](/en/user_manual/polls/quorum/), [vægtet afstemning](/en/user_manual/polls/weighted_voting/) og **Vis muligheder i tilfældig rækkefølge** (tilgængelig i afstemninger med Valg, Score, Fordeling og Rangering for at mindske rækkefølgens indflydelse på stemmerne).

![Det udvidede panel Flere indstillinger, der viser påmindelser, anonym afstemning, stemmebegrundelser, visning af resultater, kvorum og vægtet afstemning](settings_advanced.png)

<!-- translation-section: reminder -->

### Påmindelse

Send en notifikation med teksten "Lukker snart" 24 timer før afstemningen lukker for at opfordre til deltagelse eller give folk mulighed for at gennemgå deres stemme.

Muligheder:

- Ingen
- Forfatter
- Personer, der ikke har stemt (standard)
- Alle vælgere

Ved en anonym afstemning, der varer mindst 24 timer, sender Loomio automatisk en påmindelse i de sidste 24 timer til stemmeberettigede personer, der ikke har stemt. Denne påmindelse kan ikke ændres i afstemningens indstillinger.

<!-- translation-section: anonymous-voting -->

### Anonym afstemning

Når anonym afstemning er aktiveret, gemmer Loomio stemmer adskilt fra vælgernes identitet. Resultatet er skjult, indtil afstemningen lukker, og vælgerne kan ikke tilføje stemmebegrundelser, gennemgå deres afgivne stemme eller ændre den.

Se [Anonym afstemning](/en/user_manual/polls/anonymous_voting) for at læse om, hvordan identiteter adskilles fra stemmer, hvad der gemmes, og hvilke begrænsninger denne beskyttelse har.

> [!WARNING]
> Når afstemningen er åbnet, kan du ikke slå anonym afstemning til eller fra. Du kan ikke genåbne en anonym afstemning, efter at den er lukket.

<!-- translation-section: vote-reason -->

### Stemmebegrundelse

Bed vælgerne om at forklare, hvorfor de stemte, som de gjorde. De tilgængelige indstillinger afhænger af skabelonen:

- **Valgfrit:** Vælgerne kan selv vælge, om de vil give en stemmebegrundelse.
- **Kræves for uenighed eller blokering:** Vælgerne skal give en begrundelse, når de vælger en mulighed med ikonet Uenig eller Blokerer.
- **Påkrævet ved blokering:** Vælgerne skal give en begrundelse, når de vælger en mulighed med ikonet Blokerer.
- **Påkrævet:** Alle vælgere skal give en begrundelse.
- **Deaktiveret:** Fjerner feltet til stemmebegrundelse.

De betingede indstillinger følger stemmeikonet frem for mulighedens navn, så de gælder stadig, hvis du omdøber Uenig til Indvending. Skabelonen Samtykke bruger som standard **Kræves for uenighed eller blokering**, skabelonen Konsensus bruger som standard **Påkrævet ved blokering**, og andre skabeloner bruger som standard **Valgfrit**. Afstemningens forfatter kan ændre denne indstilling for den enkelte afstemning.

**Begræns begrundelsen til højst 500 tegn:** Markeret som standard for at holde stemmebegrundelser korte. Fjern markeringen for at tillade længere begrundelser.

<!-- translation-section: hide-results -->

### Skjul resultater

Skjul afstemningens resultater, så folk kan stemme uden at se, hvordan andre har stemt:

- **Indtil en stemme er afgivet:** Folk kan se stemmer og begrundelser, når de har afgivet deres egen stemme.
- **Indtil afstemningen lukker:** Resultater, svar på stemmer og omtaler i begrundelser forbliver skjulte, indtil afstemningen lukker. Du kan forlænge fristen, mens afstemningen er åben, men du kan ikke genåbne den, når den er lukket.

<!-- translation-section: editing-settings-before-voting-opens -->

### Redigering af indstillinger før afstemningen åbner

Før afstemningen åbner, kan alle med tilladelse til at redigere afstemningen ændre dens detaljer og indstillinger, herunder anonym afstemning og resultaternes synlighed. Når afstemningen åbner, er indstillingen for anonymitet låst, og resultater, der er skjult indtil lukning, kan ikke vises før tid.

<!-- translation-section: managing-polls -->

## Administrer afstemninger

Åbn menuen med de tre prikker nederst til højre i afstemningen.

![Et afstemningskort med administrationsmenuen med de tre prikker åben](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Rediger afstemning

Vælg **Rediger afstemning** for at ændre afstemningens indhold eller indstillinger.

<!-- translation-section: save-as-template -->

### Gem som skabelon

Vælg **Gem som skabelon** for at genbruge afstemningens indhold, stemmemuligheder, forklaringer og indstillinger. Gennemgå den udfyldte formular, giv skabelonen et navn og en undertitel, og vælg **Gem skabelon**. Folk i gruppen kan derefter vælge den, når de starter en ny afstemning.

Gruppeadmins kan gemme skabeloner. Medlemmer kan også gemme dem, når **Medlemmer kan oprette skabeloner** er aktiveret i gruppens tilladelser. Se [Afstemningsskabeloner](/en/user_manual/polls/poll_templates) for flere oplysninger.

<!-- translation-section: notification-history -->

### Notifikationshistorik

**Notifikationshistorik** viser, hvem der har modtaget en notifikation, og om hver notifikation er blevet læst.

![Dialogboksen Notifikationshistorik, der viser, hvem der har modtaget en notifikation om en afstemning, og om hver notifikation er blevet læst](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Eksporter afstemning

Vælg **Eksport** for at downloade afstemningens status og resultater som en regnearksfil (.csv) til analyse eller arkivering.

<!-- translation-section: print -->

### Print

Åbn trådens menu med de tre prikker, og vælg **Print** for at åbne en HTML-visning af diskussionen og dens afstemninger, som er egnet til udskrivning. Du kan udskrive den eller gemme den som PDF til offentliggørelse eller arkivering.

![En HTML-rapport egnet til udskrivning over en diskussion og dens afstemningsresultater](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Slet

Vælg **Slet**, og bekræft for at fjerne afstemningen permanent. Slettede afstemninger kan ikke gendannes. Markeringen **Varen er fjernet** bliver stående i tråden.

<!-- translation-section: save-bookmark -->

### Gem bogmærke

Vælg **Gem bogmærke** for at føje afstemningen til dine bogmærker, så du hurtigt kan finde den senere.
