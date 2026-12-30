---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: 71cc0ad2b820e7aa
  how-templates-are-used: d833ba3b95619b72
  choose-who-is-notified-by-default: c68639a55788dabb
  template-settings: 13c3ae88594fdeff
  example-bottle-trial-review: cb5ec904c5f48057
  create-a-template: c3980fcd7e4c2199
  save-an-existing-discussion-as-a-template: b0bfee9ac6f825e1
  manage-the-template-list: f47b0076201b646f
  share-templates-between-groups: c409b13df03b866d
  let-members-create-templates: 2e6889775418b863
  templates-for-non-members: b7076ddfe7ad5569
  related: 3911c16b04fd8577
title: Diskusjonsmaler
title_source: 5ac608aa42806d13
title_generated: f00894d287f36c4e
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Diskusjonsmaler

Diskusjonsmaler hjelper gruppen din med å starte diskusjoner på samme måte hver gang. En mal kan inneholde tittel, kontekst, tagger og instruksjoner til den som starter diskusjonen. Den angir også standardinnstillinger, som om hele gruppen skal varsles og hvilke avstemninger som skal foreslås.

Hver ny diskusjon i en gruppe starter fra en mal. Når noen velger **Start diskusjon**, viser Loomio gruppens maler. Selv **Tom mal** er en mal, så gruppen din kan endre standardinnstillingene for den også.

Maler passer godt til prosesser gruppen din gjentar, som prosjektgjennomganger, rådgivningsprosesser, møteforberedelser, beslutninger om finansiering eller godkjenning av dokumenter. Den som starter diskusjonen, kan fortsatt redigere alt før den startes.

<!-- translation-section: how-templates-are-used -->

## Slik brukes maler

1. Et medlem velger **Start diskusjon** på gruppesiden.
2. Loomio viser gruppens synlige maler. Hver mal viser tittel og undertittel.
3. Medlemmet velger en mal. Loomio åpner skjemaet for en ny diskusjon, ferdig utfylt fra malen.
4. Malens hjelpetekst vises øverst i skjemaet som veiledning.
5. Medlemmet redigerer tittel, kontekst, tagger og invitasjonsliste og velger deretter **Start diskusjon**.

![Liste over gruppens diskusjonsmaler som viser malen Søknad om regattastøtte](list.png)

Endringer i en mal påvirker bare diskusjoner som startes etter endringen. Diskusjoner som allerede er startet fra malen, beholder innholdet og innstillingene sine.

<!-- translation-section: choose-who-is-notified-by-default -->

## Velg hvem som varsles som standard

Innstillingen **Inviter** styrer hvem skjemaet for en ny diskusjon inviterer som standard. Den har to alternativer:

- **Alle i gruppen**: Gruppen vises i feltet **Inviter** i diskusjonsskjemaet, og alle medlemmene varsles når diskusjonen starter.
- **Ingen**: Feltet **Inviter** er tomt i utgangspunktet. Ingen varsles med mindre forfatteren legger til personer.

Loomios innebygde maler, inkludert **Tom mal**, bruker **Alle i gruppen**. Hvis gruppen din ikke ønsker at hver ny diskusjon skal varsle alle medlemmene, rediger malene gruppen bruker og sett **Inviter** til **Ingen**.

![Skjema for ny diskusjon forhåndsutfylt fra malen Søknad om regattastøtte](use.png)

Forfatteren kan alltid endre invitasjonslisten før diskusjonen startes. Forfatteren kan fjerne gruppen slik at ingen varsles, eller legge til bestemte personer i stedet. Denne innstillingen påvirker bare varsler. Gruppemedlemmene kan fortsatt finne og lese diskusjonen i gruppen, uansett hvilket alternativ du velger.

Gruppen legges bare til i invitasjonslisten når forfatteren har tillatelse til å varsle hele gruppen. Gruppeadministratorer og moderatorer kan alltid gjøre dette. Medlemmer kan gjøre det når [Medlemmer kan varsle alle i gruppen](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group) er aktivert.

<!-- translation-section: template-settings -->

## Malinnstillinger

Gruppeadministratorer og moderatorer kan redigere en mal fra handlingsmenyen ved siden av den i mallisten. Skjemaet har disse innstillingene:

![Skjema for malinnstillinger for Søknad om regattastøtte](form.png)

- **Malens tittel**: Det korte navnet som vises i mallisten.
- **Malens undertittel**: Én linje som forklarer når malen skal brukes.
- **Hjelp til malen**: Instruksjoner som vises øverst i skjemaet for en ny diskusjon. Bruk hjelpeteksten til å forklare prosessen og lenke til ressurser. Den er ikke en del av diskusjonen.
- **Gruppe**: Om malen starter en diskusjon i gruppen eller en direkte diskusjon. En direkte diskusjon er bare synlig for dem som er invitert til den.
- **Standardtittel**: En tittel som fylles inn for hver ny diskusjon. Forfatteren kan redigere den.
- **Eksempeltittel**: Et eksempel som vises i et tomt tittelfelt. Bruk dette når en standardtittel ikke passer til alle diskusjoner.
- **Tagger**: Tagger som legges til i hver ny diskusjon. Forfatteren kan fjerne dem.
- **Kontekst**: Diskusjonens innledende tekst. Bruk overskrifter, spørsmål eller lenker til å veilede folk i hva de skal skrive.
- **Inviter**: Om alle i gruppen skal inviteres som standard. Se [Velg hvem som varsles som standard](#choose-who-is-notified-by-default).
- **Avstemningsmaler**: Avstemninger som foreslås for denne prosessen. De vises i skjemaet for en ny diskusjon. De vises også først når noen starter en avstemning i diskusjonen. De starter ikke automatisk.
- **Bare én avstemning om gangen**: Hindre at en ny avstemning startes før den gjeldende avstemningen er lukket. Ikke avkrysset som standard for nye maler.
- **Maksimal kommentarlengde**: En valgfri maksimal lengde for kommentarer.
- **Bare administratorer kan legge til vedlegg**: Begrens hvem som kan legge til nye filer og bilder i teksten, til gruppeadministratorer, moderatorer og trådadministratorer i diskusjoner som startes fra denne malen.

Bruk bare en standardtittel når den vil fortsette å være dekkende. Skriv ellers en eksempeltittel som oppfordrer forfatteren til å navngi den konkrete gjennomgangen, perioden, dokumentet eller beslutningen.

<!-- translation-section: example-bottle-trial-review -->

## Eksempel: søknad om regattastøtte

All Hands Sailing Club bruker en standardmal hver gang en flåte søker om regattastøtte. Malen heter "Søknad om regattastøtte" og har en standardtittel. Den legger til taggen "Regatta og finansiering". Konteksten inneholder en budsjettoversiktstabell og ber om at kassereren sjekker reservene før avstemningen. Den anbefaler en stemningssjekk etterfulgt av Samtykke.

Dette fungerer som en mal fordi formålet og vurderingsgrunnlaget er det samme i hver runde. Bare observasjonene og beslutningene endrer seg.

<!-- translation-section: create-a-template -->

## Lag en mal

Gruppeadministratorer og moderatorer kan velge **Ny mal** fra mallisten. Velg et eksempel fra Loomios galleri eller start med en tom mal, tilpass den og lagre den.

Du kan søke i eller filtrere galleriet. Et eksempel legges ikke til i gruppen din før du lagrer det.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Lagre en eksisterende diskusjon som mal

Velg **Lagre som mal** fra handlingsmenyen under konteksten i en diskusjon. Den nye malen beholder diskusjonens tittel, kontekst, tagger og trådinnstillinger. Legg til en undertittel for malen, gå gjennom innholdet og velg **Lagre mal**. Den lagrede malen vises i gruppens malliste.

Gruppeadministratorer og moderatorer kan bruke denne handlingen. Medlemmer kan også bruke den når [Medlemmer kan opprette maler](/en/user_manual/groups/settings/permissions#members-can-create-templates) er aktivert. Handlingen er tilgjengelig for diskusjoner i en gruppe.

<!-- translation-section: manage-the-template-list -->

## Administrer mallisten

Når en gruppe opprettes, legger Loomio til et sett med maler som passer til gruppetypen. Bare **Tom mal** og **Øvingsdiskusjon** er synlige i starten. De andre er skjult, og gruppeadministratorer kan gjøre dem synlige.

Gruppeadministratorer og moderatorer kan bruke handlingsmenyen ved siden av en mal til å:

- redigere innholdet og innstillingene;
- skjule den fra mallisten;
- gjøre den synlig fra **Skjulte maler**;
- endre rekkefølgen på synlige maler (bare gruppeadministratorer);
- eksportere den som en JSON-fil; eller
- slette den.

Når du skjuler en mal, beholdes den til senere bruk. Når du sletter en mal, slettes ikke diskusjoner som er startet fra den.

<!-- translation-section: share-templates-between-groups -->

## Del maler mellom grupper

Velg **Eksporter json** i handlingsmenyen til en mal for å laste den ned som en fil. For å bruke den i en annen gruppe, velg **Ny mal** og deretter **Importer json**. Skjemaet åpnes med det importerte innholdet, slik at du kan gå gjennom det før du lagrer.

Lenker til egendefinerte avstemningsmaler er ikke inkludert i filen. Eksporter og importer disse avstemningsmalene separat.

<!-- translation-section: let-members-create-templates -->

## La medlemmer opprette maler

Som standard kan bare gruppeadministratorer og moderatorer opprette og redigere maler. En gruppeadministrator kan aktivere [Medlemmer kan opprette maler](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Gruppeinnstillinger** → **Tillatelser**.

Når dette er aktivert, kan medlemmer opprette diskusjonsmaler og avstemningsmaler og administrere malene de selv har opprettet. Gruppeadministratorer og moderatorer kan administrere alle egendefinerte maler i gruppen. Et medlems mal vises i gruppens malliste så snart den er lagret, så bli enige om navngivning og rutiner for gjennomgang før du aktiverer denne tillatelsen.

<!-- translation-section: templates-for-non-members -->

## Maler for personer som ikke er medlemmer

Hvis **Personer som ikke er medlemmer, kan starte diskusjoner** er aktivert, velger personer utenfor gruppen fra den samme mallisten. Diskusjonsskjemaet deres inviterer aldri gruppen som standard. Se [Samle inn private innspill](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Relatert

- [Avstemningsmaler](/en/user_manual/polls/poll_templates)
