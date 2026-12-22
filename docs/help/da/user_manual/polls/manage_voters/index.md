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
  introduction: e53e4778af1c29eb
  invite-people-to-vote-in-a-poll: 16ed703582415756
  choose-an-audience: cc9e7b5f654f8e45
  check-your-recipients: a3995b8c043ef2be
  invite-guests-or-experts: af45a74bd1239e92
  remove-people-from-the-poll: 9264a774f6445a2e
  remind-people-to-vote: 0244b0597822b94b
  view-notification-history: 8b97726b7765cf01
  new-members-setting: 41575118abf4521a
  manage-voters-after-saving: c5da03f18b9090a7
  adding-voters-before-vs-after-opening: bad21bbae782693f
  remind: b621f1a4fe57ac01
title: Administrer vælgere
title_source: 10858faa0464257e
title_generated: b831b5e0b2c268a5
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Administrer vælgere

Vælg, hvem der kan stemme i trin 2 (**Vælgere**), når du opretter et forslag eller en afstemning, og åbn **Administrer vælgere** på afstemningen igen når som helst bagefter for at gennemgå vælgere, tilføje eller fjerne personer eller justere stemmevægte.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Vælg vælgere

Når du opretter en afstemning, er trin 2 (**Vælgere**) på forhånd udfyldt med skabelonens standardmålgruppe af vælgere – din gruppe (eller tråd), dens [delegerede](/en/user_manual/groups/delegated_voters) eller tom, så du kan vælge bestemte personer. Intet gemmes eller sendes før trin 3 (**Åbn og luk**).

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

Vælg en modtagergruppe for at inkludere personerne samlet. Hvis du f.eks. vælger **All Hands Sailing Club**, inkluderes alle i den gruppe. Du kan også vælge et tilknyttet chatrum for at sende invitationen der – når du sender en invitation til et chatrum, tilføjes dets medlemmer ikke som vælgere.

<!-- translation-section: check-your-recipients -->

### Kontrollér, hvem der er inkluderet

Når du vælger en modtagergruppe, viser feltet dens navn og antallet af personer, der bliver inkluderet. Kontrollér antallet, før du fortsætter.

Vælg modtagergruppens navn for at vise de enkelte personer. Du kan derefter vælge **×** ud for en person for at udelade vedkommende fra denne afstemning. Det fjerner ikke personen fra gruppen.

![Modtagergruppen udvidet til navngivne personer, hver med en knap til at fjerne dem](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Tilføj personer via navn eller e-mail

Du kan også skrive en persons navn og vælge vedkommende fra forslagene eller indtaste en e-mailadresse for at invitere en ny person. Du kan tilføje flere personer på én gang.

![En invitation til et gruppemedlem og en gæst via e-mail med en besked klar til afsendelse](proposal_invite_guest.png)

Gæster får adgang til denne afstemning. Hvis afstemningen ligger i en tråd, kan de også læse tråden og dens kommentarer. Invitationen giver dem ikke mulighed for at kommentere i tråden, stemme i dens andre afstemninger eller se andre tråde i gruppen.

<!-- translation-section: new-members-setting -->

### Automatiske stemmer til nye medlemmer

Når afstemningens egen gruppe (eller tråd i en direkte tråd) er valgt, er **Giv også stemmer til personer, der slutter sig til denne gruppe senere** (eller **denne tråd senere**) markeret som standard, så fremtidige medlemmer automatisk får en stemme. Fjern markeringen, når du ønsker en fast vælgerliste, f.eks. til et valg med skæringsdato. Når du inviterer delegerede eller enkeltpersoner, får nye gruppemedlemmer ikke automatisk en stemme.

Når du opretter en afstemning, skal du vælge **Næste: Åbn og luk** for at åbne afstemningen nu, planlægge et åbningstidspunkt eller vælge **Gem som kladde (åbn senere)** (f.eks. hvis du vil justere tilpassede [stemmevægte](/en/user_manual/polls/weighted_voting), før afstemningen åbner). Se [Trin 3: Åbn og luk](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Administrer vælgere på en gemt afstemning

Vælg **Administrer vælgere** på en kladde, planlagt eller åben afstemning for at se den aktuelle vælgerliste, tilføje eller fjerne vælgere eller justere stemmevægte. Eksisterende vælgere vises med de senest tilføjede personer først; skriv et navn i **Find eller inviter vælgere** for at filtrere listen, eller brug sidekontrollerne til at gennemse længere lister.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Tilføjelse af vælgere før og mens afstemningen er åben

- **Før afstemningen åbner (kladde eller planlagt):** Når du tilføjer personer i **Administrer vælgere**, tilføjes de uden at sende notifikationer (**Tilføj vælgere**). Når du er klar til at give vælgerne besked og starte afstemningen, skal du bruge **Åbn afstemning** eller **Åbn og luk** på afstemningen.
- **Mens afstemningen er åben:** Vælg personer eller modtagergrupper, tilføj en valgfri besked, der forklarer, hvad de beslutter, og vælg **Inviter**. Lad **Send notifikationer** være markeret for at give de inviterede besked, eller fjern markeringen for at tilføje dem uden notifikation.

Når automatisk afstemning for nye medlemmer er aktiveret, kan trådens administratorer også slå det fra i **Administrer vælgere**.

<!-- translation-section: remove-people-from-the-poll -->

### Fjern vælgere og rediger stemmevægte

Vælg papirkurvsknappen ud for en person, og bekræft med **Fjern vælger** for at fjerne personens stemmeret i denne afstemning. En person, der opretter en bestyrelsesafstemning, kan f.eks. fjerne sig selv, hvis vedkommende ikke har stemmeret.

![Vinduet Administrer vælgere med eksisterende vælgere, hvor papirkurvsknappen for en vælger er fremhævet](proposal_invite_remove.png)

Vælgere kan ikke fjernes fra en anonym afstemning, efter at afstemningen er åbnet.

I afstemninger med [vægtet afstemning](/en/user_manual/polls/weighted_voting) kan trådens administratorer vælge vægten ud for en vælgers navn for at redigere den, eller vælge **Angiv alle stemmevægte** for at nulstille alles vægt. I anonyme vægtede afstemninger kan stemmevægte kun redigeres, før afstemningen åbner.

<!-- translation-section: remind-people-to-vote -->

## Påmind vælgere og se historik

<!-- translation-section: remind -->

### Mind personer om at stemme

Vælg **Minde om** på en åben afstemning, vælg modtagerne (f.eks. **Personer, der ikke har stemt**), tilføj en besked, og vælg **Minde om** for at sende den.

For at minde vælgere på tværs af flere åbne afstemninger på én gang skal du åbne fanen **Afstemninger**, vælge afstemningsikonerne for de afstemninger, du vil inkludere, og vælge **Minde om**. Du kan minde personer, der ikke har stemt, eller alle, der er inviteret til at stemme; hvis en af de valgte afstemninger er anonym, kan påmindelser kun sendes til alle, der er inviteret til at stemme.

![En påmindelse til personer, der ikke har stemt, med en besked om fristen for beslutningen](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Se notifikationshistorik

Åbn afstemningens menu med tre prikker (**⋯**), og vælg **Notifikationshistorik** for at se, hvem der blev inviteret, hvornår hver invitation blev sendt, og om den blev læst, når denne oplysning er tilgængelig.

![Notifikationshistorik med modtagerne af en invitation til en afstemning](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

For at åbne, omplanlægge, lukke tidligt eller genåbne en afstemning, se [Administration af en afstemning](../settings/#open-reschedule-close-or-reopen).
