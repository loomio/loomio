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
  introduction: e7a570dd422ee729
  invite-people-to-vote-in-a-poll: 555775f6c4e4c995
  choose-an-audience: 3d28db6104cb8045
  check-your-recipients: c6e56efa2b70dfda
  invite-guests-or-experts: 6323ca31a72f091a
  send-the-invitations: 512b7c7463f1d35f
  engage-people-while-a-poll-is-running: 8f387c66aa5a6e67
  add-voters-to-the-poll: c2baaf68fb89ac0f
  remove-people-from-the-poll: 9001396c9df97c11
  remind-people-to-vote: 7d91ca29446918d7
  view-notification-history: bf7be9387fc484ea
  close-early: 7cb053765e2241fc
  reopen: 3539224d1646fc4d
title: Administrer vælgere
title_source: 10858faa0464257e
title_generated: b831b5e0b2c268a5
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Administrer vælgere

Brug **Administrer vælgere** til at give personer stemmeret og invitere dem til at deltage i et forslag eller en afstemning.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Inviter personer til at stemme

Når du starter eller planlægger en afstemning, åbnes **Administrer vælgere** automatisk og er på forhånd udfyldt med skabelonens standardmålgruppe af vælgere – din gruppe (eller tråd), dens [delegerede](/en/user_manual/groups/delegated_voters) eller tom, så du kan vælge bestemte personer. Hvis du lukker vinduet uden at tilføje vælgere, viser afstemningen en opfordring til at åbne **Administrer vælgere** igen og tildele stemmer. Du kan også åbne vinduet når som helst ved at vælge **Administrer vælgere** på afstemningen.

<!-- translation-section: choose-an-audience -->

### Vælg modtagere

Vælg det tomme felt **Find eller inviter vælgere** for at se forslag. De vises i denne rækkefølge:

- din gruppe
- **Delegerede fra** din gruppe, hvis din gruppe har [delegerede vælgere](/en/user_manual/groups/delegated_voters)
- tilknyttede chatrum, f.eks. Slack eller Microsoft Teams
- undergrupper og hovedgruppen
- enkelte medlemmer

I en [direkte tråd](/en/user_manual/discussions/direct_discussions) tilbyder listen **Alle i tråden** i stedet for en gruppe.

![Vinduet Administrer vælgere med forslag til gruppen, dens delegerede, et chatrum og en undergruppe](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Vælg en modtagergruppe for at invitere personerne samlet. Hvis du f.eks. vælger **All Hands Sailing Club**, inkluderes alle i den gruppe. Du kan også vælge et tilknyttet chatrum for at sende invitationen der. Når du sender en invitation til et chatrum, tilføjes dets medlemmer ikke som vælgere.

<!-- translation-section: check-your-recipients -->

### Kontrollér, hvem der er inkluderet

Når du vælger en modtagergruppe, viser feltet dens navn og antallet af personer, der er inkluderet. Kontrollér antallet, før du sender invitationen.

Vælg modtagergruppens navn for at vise de enkelte personer. Du kan derefter vælge **×** ud for en person for at udelade vedkommende fra denne invitation. Det fjerner ikke personen fra gruppen.

![Modtagergruppen udvidet til navngivne personer, hver med en knap til at fjerne dem](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Tilføj personer via navn eller e-mail

Du kan også skrive en persons navn og vælge vedkommende fra forslagene eller indtaste en e-mailadresse for at invitere en ny person. Du kan tilføje flere personer til samme invitation.

![En invitation til et gruppemedlem og en gæst via e-mail med en besked klar til afsendelse](proposal_invite_guest.png)

Gæster får adgang til denne afstemning. Hvis afstemningen ligger i en tråd, kan de også læse tråden og dens kommentarer. Invitationen giver dem ikke mulighed for at kommentere i tråden, stemme i dens andre afstemninger eller se andre tråde i gruppen.

<!-- translation-section: send-the-invitations -->

### Send invitationerne

Når afstemningens egen gruppe (eller tråd, i en direkte tråd) er valgt, er **Giv også stemmer til personer, der slutter sig til denne gruppe senere** (eller **denne tråd senere**) markeret som standard, så fremtidige medlemmer automatisk får en stemme. Fjern markeringen, hvis du vil have en fast vælgerliste, for eksempel ved et valg med en skæringsdato. Når du inviterer delegerede eller enkeltpersoner, får nye gruppemedlemmer ikke automatisk en stemme.

Tilføj en besked, der forklarer, hvad du beder personerne om at beslutte, og vælg derefter **Inviter**. Lad **Send notifikationer** være markeret for at give de inviterede besked, eller fjern markeringen for at tilføje vælgere uden at sende en notifikation – for eksempel når du vil justere [stemmevægte](/en/user_manual/polls/weighted_voting), før du giver vælgerne besked.

Ved en planlagt afstemning (herunder en planlagt anonym afstemning) skal du lade **Giv vælgerne besked, når afstemningen åbner** være markeret for automatisk at give vælgerne besked på åbningstidspunktet, eller fjerne markeringen for at åbne afstemningen uden besked, og derefter vælge **Tilføj vælgere**.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## Når du har inviteret personer

<!-- translation-section: add-voters-to-the-poll -->

### Tilføj flere vælgere

Du kan til enhver tid åbne **Administrer vælgere** igen for at tilføje personer, også før en planlagt afstemning åbner. Når automatisk stemmeret for nye medlemmer er aktiveret, kan du også slå den fra her, og ved planlagte afstemninger kan du ændre, om vælgerne får besked, når afstemningen åbner. Vinduet viser også eksisterende vælgere med de senest tilføjede personer først. Skriv et navn for at finde en person, eller brug sideknapperne til at bladre i en længere liste.

<!-- translation-section: remove-people-from-the-poll -->

### Fjern personer fra afstemningen

Vælg papirkurvsknappen ud for en person, og bekræft med **Fjern vælger** for at fjerne personens stemmeret i denne afstemning. En person, der opretter en bestyrelsesafstemning, kan f.eks. fjerne sig selv, hvis vedkommende ikke har stemmeret.

![Vinduet Administrer vælgere med eksisterende vælgere, hvor papirkurvsknappen for en vælger er fremhævet](proposal_invite_remove.png)

Personer kan ikke fjernes fra en anonym afstemning. I afstemninger med [stemmevægte](/en/user_manual/polls/weighted_voting) kan trådens administratorer også gennemgå og redigere stemmevægtene her.

<!-- translation-section: remind-people-to-vote -->

### Mind personer om at stemme

Vælg **Minde om** på afstemningen, vælg modtagerne (f.eks. **Personer, der ikke har stemt**), tilføj en besked, og vælg **Minde om** for at sende den.

For at minde vælgere på tværs af flere åbne afstemninger på én gang skal du åbne fanen **Afstemninger**, vælge afstemningsikonerne for de afstemninger, du vil inkludere, og vælge **Minde om**. Du kan minde personer, der ikke har stemt, eller alle, der er inviteret til at stemme; hvis en af de valgte afstemninger er anonym, kan påmindelser kun sendes til alle, der er inviteret til at stemme.

![En påmindelse til personer, der ikke har stemt, med en besked om fristen for beslutningen](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Se notifikationshistorik

Åbn afstemningens menu med tre prikker (**⋯**), og vælg **Notifikationshistorik** for at se, hvem der blev inviteret, hvornår hver invitation blev sendt, og om den blev læst, når denne oplysning er tilgængelig.

![Notifikationshistorik med modtagerne af en invitation til en afstemning](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Luk tidligt

Vælg **Luk tidligt**, når alle har stemt, eller afstemningen ikke længere behøver at være åben.

<!-- translation-section: reopen -->

### Åbn igen

Vælg **Åbn igen** på en lukket afstemning, og angiv en ny slutdato og et nyt klokkeslæt. Afstemninger, der skjuler resultater, indtil afstemningen lukker, herunder anonyme afstemninger, kan ikke genåbnes; du kan forlænge deres sluttidspunkt, mens de stadig er åbne.
