---
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  invite-guests-or-experts: 8cad53202bef398e
  send-the-invitations: cba897c1771abe8c
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
generated:
  introduction: 3b69051d296e65c3
  invite-people-to-vote-in-a-poll: caa6d37a82d507d4
  choose-an-audience: 63902b8626f1b322
  check-your-recipients: 526c9daace8a74ed
  invite-guests-or-experts: 25a9081fd52aca0a
  send-the-invitations: 40fb79b189c00ce0
  engage-people-while-a-poll-is-running: 72c6d92c44886746
  add-voters-to-the-poll: e6c9e5e4b2bdde8c
  remove-people-from-the-poll: 2860929c3695ae8f
  remind-people-to-vote: 4240c32535fd04ff
  view-notification-history: f8e8d33788f60532
  close-early: 5450e4ffd3288806
  reopen: 461dbf0bceeace64
title: Administrer velgere
title_source: 10858faa0464257e
title_generated: 12413a04979f4789
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Administrer velgere

Bruk **Administrer velgere** for å gi personer stemmerett og invitere dem til å delta i et forslag eller en avstemning.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Inviter personer til å stemme

Når du starter eller planlegger en avstemning, åpnes **Administrer velgere** automatisk, forhåndsutfylt med malens standard velgergruppe – gruppen din (eller tråden), dens [delegater](/en/user_manual/groups/delegated_voters), eller tomt slik at du kan velge bestemte personer. Hvis du lukker vinduet uten å legge til velgere, viser avstemningen en melding om å åpne **Administrer velgere** igjen og gi stemmer. Du kan også åpne vinduet når som helst ved å velge **Administrer velgere** i avstemningen.

<!-- translation-section: choose-an-audience -->

### Velg mottakere

Velg det tomme feltet **Finn eller inviter velgere** for å se forslag. De vises i denne rekkefølgen:

- gruppen din
- **Delegater for** gruppen din, hvis gruppen har [delegerte velgere](/en/user_manual/groups/delegated_voters)
- tilkoblede chatterom, for eksempel Slack eller Microsoft Teams
- undergrupper og hovedgruppen
- enkeltmedlemmer

I en [direktetråd](/en/user_manual/discussions/direct_discussions) viser listen **Alle i tråden** i stedet for en gruppe.

![Vinduet Administrer velgere med forslag til gruppen, delegatene, et chatterom og en undergruppe](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Velg en mottakergruppe for å invitere disse personene samlet. Hvis du for eksempel velger **All Hands Sailing Club**, inkluderes alle i den gruppen. Du kan også velge et tilkoblet chatterom for å publisere invitasjonen der. Når du publiserer i et chatterom, blir ikke medlemmene der lagt til som velgere.

<!-- translation-section: check-your-recipients -->

### Kontroller hvem som er inkludert

Når du har valgt en mottakergruppe, viser feltet navnet og hvor mange personer som er inkludert. Kontroller antallet før du sender invitasjonen.

Velg navnet på mottakergruppen for å vise de enkelte personene. Deretter kan du velge **×** ved siden av en person for å utelate vedkommende fra denne invitasjonen. Dette fjerner ikke personen fra gruppen.

![Mottakergruppen utvidet til en liste med navngitte personer, hver med en knapp for å fjerne personen](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Legg til personer med navn eller e-postadresse

Du kan også skrive inn navnet på en person og velge vedkommende fra forslagene, eller skrive inn en e-postadresse for å invitere noen nye. Du kan legge til flere personer i samme invitasjon.

![En invitasjon adressert til et gruppemedlem og en gjest via e-post, med en melding klar til å sendes](proposal_invite_guest.png)

Gjester får tilgang til denne avstemningen. Hvis avstemningen er i en tråd, kan de også lese tråden og kommentarene i den. Invitasjonen gir dem ikke adgang til å kommentere i tråden, stemme i andre avstemninger i tråden eller se andre tråder i gruppen.

<!-- translation-section: send-the-invitations -->

### Send invitasjonene

Når avstemningens egen gruppe (eller tråd, i en direktetråd) er valgt, er **Gi også stemme til personer som blir med i denne gruppen senere** (eller **denne tråden senere**) merket av som standard, slik at fremtidige medlemmer automatisk får en stemme. Fjern avmerkingen når du ønsker et fast manntall, for eksempel ved valg med en skjæringsdato. Når du inviterer delegater eller enkeltpersoner, får nye gruppemedlemmer ikke automatisk en stemme.

Legg til en melding som forklarer hva du ber personene om å ta stilling til, og velg deretter **Inviter**. La **Send varsler** være merket av for å varsle dem du inviterer, eller fjern avmerkingen for å legge til velgere uten å sende et varsel – for eksempel når du vil justere [stemmevekter](/en/user_manual/polls/weighted_voting) før du varsler velgerne.

For en planlagt avstemning (inkludert en planlagt anonym avstemning) lar du **Varsle velgerne når avstemningen åpner** være merket av for å varsle velgerne automatisk når avstemningen åpner, eller fjerner avmerkingen for å åpne avstemningen uten varsel, og velger deretter **Legg til velgere**.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## Etter at du har invitert personer

<!-- translation-section: add-voters-to-the-poll -->

### Legg til flere velgere

Du kan når som helst åpne **Administrer velgere** igjen for å legge til personer, også før en planlagt avstemning åpner. Når automatisk stemmerett for nye medlemmer er slått på, kan du også slå det av her, og for planlagte avstemninger kan du endre om velgerne skal varsles når avstemningen åpner. Vinduet viser også eksisterende velgere, med de sist tillagte personene først. Skriv inn et navn for å finne noen, eller bruk sideknappene for å bla gjennom en lengre liste.

<!-- translation-section: remove-people-from-the-poll -->

### Fjern personer fra avstemningen

Velg papirkurvknappen ved siden av en person og bekreft med **Fjern velger** for å fjerne personens stemmerett i denne avstemningen. For eksempel kan en person som setter opp en styreavstemning, fjerne seg selv hvis vedkommende ikke har stemmerett.

![Vinduet Administrer velgere med eksisterende velgere, der papirkurvknappen til en velger er fremhevet](proposal_invite_remove.png)

Personer kan ikke fjernes fra en anonym avstemning. I avstemninger med [stemmevekter](/en/user_manual/polls/weighted_voting) kan trådadministratorer også kontrollere og redigere vektene her.

<!-- translation-section: remind-people-to-vote -->

### Minn personer på å stemme

Velg **Minn på** i avstemningen, velg mottakerne (for eksempel **Personer som ikke har stemt**), legg til en melding og velg **Minn på** for å sende den.

For å minne velgere på flere åpne avstemninger samtidig åpner du fanen **Avstemninger**, velger avstemningsikonene for avstemningene du vil inkludere, og velger **Minn på**. Du kan minne personer som ikke har stemt, eller alle som er invitert til å stemme; hvis noen av de valgte avstemningene er anonyme, kan påminnelser bare sendes til alle som er invitert til å stemme.

![En påminnelse adressert til personer som ikke har stemt, med en melding om fristen for beslutningen](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Vis varselhistorikk

Åpne avstemningens meny med tre prikker (**⋯**) og velg **Varselhistorikk** for å se hvem som ble invitert, når hver invitasjon ble sendt, og om den ble lest når denne informasjonen er tilgjengelig.

![Varselhistorikk som viser mottakerne av en invitasjon til en avstemning](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Lukk tidlig

Velg **Lukk tidlig** når alle har stemt, eller når avstemningen ikke lenger trenger å være åpen.

<!-- translation-section: reopen -->

### Gjenåpne

Velg **Gjenåpne** på en lukket avstemning, og angi en ny sluttdato og et nytt klokkeslett. Avstemninger som skjuler resultatet til avstemningen lukkes, inkludert anonyme avstemninger, kan ikke gjenåpnes; du kan utsette lukketidspunktet mens de fortsatt er åpne.
