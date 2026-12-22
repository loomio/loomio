---
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 6533458a1df86e0e
  invite-people-to-vote-in-a-poll: b718dba6add0ac8b
  choose-an-audience: c7f3db8722b1eeb7
  check-your-recipients: ff45383907a37e54
  invite-guests-or-experts: 2b005b46fe931aa3
  remove-people-from-the-poll: 2b7ff6e3bb9ce997
  remind-people-to-vote: f8549f5dced31f79
  view-notification-history: 380c3dd1c88f2c6d
  new-members-setting: 6aa2519862e45294
  manage-voters-after-saving: 8bfbf9c3602666b8
  adding-voters-before-vs-after-opening: 5e82577553318d90
  remind: c704ccde7f9377b9
title: Administrer velgere
title_source: 10858faa0464257e
title_generated: 12413a04979f4789
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Administrer velgere

Velg hvem som kan stemme i trinn 2 (**Velgere**) når du oppretter et forslag eller en avstemning, og åpne **Administrer velgere** på avstemningen igjen når som helst etterpå for å se over velgerne, legge til eller fjerne personer, eller justere stemmevekter.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Velg velgere

Når du oppretter en avstemning, er trinn 2 (**Velgere**) forhåndsutfylt med malens standard velgergruppe – gruppen din (eller tråden), dens [delegater](/en/user_manual/groups/delegated_voters), eller tomt slik at du kan velge bestemte personer. Ingenting lagres eller sendes før trinn 3 (**Åpne og lukke**).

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

Velg en mottakergruppe for å inkludere disse personene samlet. Hvis du for eksempel velger **All Hands Sailing Club**, inkluderes alle i den gruppen. Du kan også velge et tilkoblet chatterom for å publisere invitasjonen der. Når du publiserer i et chatterom, blir ikke medlemmene der lagt til som velgere.

<!-- translation-section: check-your-recipients -->

### Kontroller hvem som er inkludert

Når du har valgt en mottakergruppe, viser feltet navnet og hvor mange personer som vil bli inkludert. Kontroller antallet før du fortsetter.

Velg navnet på mottakergruppen for å vise de enkelte personene. Deretter kan du velge **×** ved siden av en person for å utelate vedkommende fra denne avstemningen. Dette fjerner ikke personen fra gruppen.

![Mottakergruppen utvidet til en liste med navngitte personer, hver med en knapp for å fjerne personen](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Legg til personer med navn eller e-postadresse

Du kan også skrive inn navnet på en person og velge vedkommende fra forslagene, eller skrive inn en e-postadresse for å invitere noen nye. Du kan legge til flere personer samtidig.

![En invitasjon adressert til et gruppemedlem og en gjest via e-post, med en melding klar til å sendes](proposal_invite_guest.png)

Gjester får tilgang til denne avstemningen. Hvis avstemningen er i en tråd, kan de også lese tråden og kommentarene i den. Invitasjonen gir dem ikke adgang til å kommentere i tråden, stemme i andre avstemninger i tråden eller se andre tråder i gruppen.

<!-- translation-section: new-members-setting -->

### Automatisk stemme til nye medlemmer

Når avstemningens egen gruppe (eller tråd, i en direktetråd) er valgt, er **Gi også stemme til personer som blir med i denne gruppen senere** (eller **denne tråden senere**) avmerket som standard, slik at fremtidige medlemmer automatisk får en stemme. Fjern avmerkingen når du ønsker en fast velgerliste, for eksempel ved et valg med skjæringsdato. Når du inviterer delegater eller enkeltpersoner, får ikke nye gruppemedlemmer automatisk en stemme.

Når du oppretter en avstemning, velger du **Neste: Åpne og lukke** for å åpne avstemningen nå, planlegge et åpningstidspunkt eller velge **Lagre som utkast (åpne senere)** (for eksempel hvis du vil justere egendefinerte [stemmevekter](/en/user_manual/polls/weighted_voting) før avstemningen åpner). Se [Trinn 3: Åpne og lukke](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Administrer velgere i en lagret avstemning

Velg **Administrer velgere** i et utkast, en planlagt eller en åpen avstemning for å se den gjeldende velgerlisten, legge til eller fjerne velgere, eller justere stemmevekter. Eksisterende velgere vises med de sist tillagte personene først; skriv inn et navn i **Finn eller inviter velgere** for å filtrere listen, eller bruk sidekontrollene for å bla gjennom lengre lister.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Legge til velgere før kontra mens avstemningen er åpen

- **Før avstemningen åpner (utkast eller planlagt):** Når du legger til personer i **Administrer velgere**, legges de til uten at det sendes varsler (**Legg til velgere**). Når du er klar til å varsle velgerne og starte avstemningen, bruker du **Åpne avstemning** eller **Åpne og lukke** på avstemningen.
- **Mens avstemningen er åpen:** Velg personer eller mottakergrupper, legg eventuelt til en melding som forklarer hva de skal ta stilling til, og velg **Inviter**. La **Send varsler** være avmerket for å varsle personene du inviterer, eller fjern avmerkingen for å legge dem til uten varsel.

Når automatisk stemmerett for nye medlemmer er aktivert, kan trådadministratorer også slå den av i **Administrer velgere**.

<!-- translation-section: remove-people-from-the-poll -->

### Fjern velgere og rediger stemmevekter

Velg papirkurvknappen ved siden av en person og bekreft med **Fjern velger** for å fjerne personens stemmerett i denne avstemningen. For eksempel kan en person som setter opp en styreavstemning, fjerne seg selv hvis vedkommende ikke har stemmerett.

![Vinduet Administrer velgere med eksisterende velgere, der papirkurvknappen til en velger er fremhevet](proposal_invite_remove.png)

Velgere kan ikke fjernes fra en anonym avstemning etter at avstemningen har åpnet.

I avstemninger med [vektet avstemning](/en/user_manual/polls/weighted_voting) kan trådadministratorer velge vekten ved siden av en velgers navn for å redigere den, eller velge **Angi alle stemmevekter** for å tilbakestille alles vekt. I anonyme vektede avstemninger kan stemmevekter bare redigeres før avstemningen åpner.

<!-- translation-section: remind-people-to-vote -->

## Minn velgere på å stemme og sjekk historikk

<!-- translation-section: remind -->

### Minn personer på å stemme

Velg **Minn på** i en åpen avstemning, velg mottakerne (for eksempel **Personer som ikke har stemt**), legg til en melding og velg **Minn på** for å sende den.

For å minne velgere på flere åpne avstemninger samtidig åpner du fanen **Avstemninger**, velger avstemningsikonene for avstemningene du vil inkludere, og velger **Minn på**. Du kan minne personer som ikke har stemt, eller alle som er invitert til å stemme; hvis noen av de valgte avstemningene er anonyme, kan påminnelser bare sendes til alle som er invitert til å stemme.

![En påminnelse adressert til personer som ikke har stemt, med en melding om fristen for beslutningen](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Vis varselhistorikk

Åpne avstemningens meny med tre prikker (**⋯**) og velg **Varselhistorikk** for å se hvem som ble invitert, når hver invitasjon ble sendt, og om den ble lest når denne informasjonen er tilgjengelig.

![Varselhistorikk som viser mottakerne av en invitasjon til en avstemning](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

For å åpne, endre tidspunkt for, lukke tidlig eller gjenåpne en avstemning, se [Administrere en avstemning](../settings/#open-reschedule-close-or-reopen).
