---
sections:
  introduction: d684b4e01211a1a1
  removing-members: ea94fe3e71268e1d
  leaving-group: c4c0a65af228ad0b
  set-title: 6b374ac3ef177f32
  member-email-addresses: 0e800419a7bdacc6
  send-invitations-via-email: 904c499356067344
  invite-many-at-once: b16b041c438139ef
  invite-people-to-subgroups: 6c2ac41cc7ac721d
  share-a-link-to-your-group: 3206f1085da2d300
  request-to-join-group: f168a33680677781
  review-membership-requests: 650a1702c2f36a58
  managing-invitations: 144f5ae0beb7f29b
  invitation-notification-history: 653e004e90fc7151
  re-send-invitations: 340ee726e7700efa
  cancelling-invitations: 2df37a364dfeaf72
generated:
  introduction: 9fbb1089aed5415c
  removing-members: 941608b009056e7e
  leaving-group: b7ddaa2f06a61306
  set-title: 1a381ea8003813fb
  member-email-addresses: 3c0fef108a4cb07b
  send-invitations-via-email: f5740574d676870b
  invite-many-at-once: f2f69413c407abf4
  invite-people-to-subgroups: fb7e7daeb035e29a
  share-a-link-to-your-group: 492a212a77c7414b
  request-to-join-group: 9c6292aa04fc1fed
  review-membership-requests: b15d7ecd40dced34
  managing-invitations: bbba5380a202a014
  invitation-notification-history: d66437f2adc48678
  re-send-invitations: 268c9a5de5119535
  cancelling-invitations: b9378c9e66c71eef
title: Inviter og administrer medlemmer
title_source: cd83b406c47bdccf
title_generated: eaf39fda9f7bfcce
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Medlemmer

På fanen **Medlemmer** på din gruppeside kan du se og søge i medlemslisten, invitere nye personer, gennemgå medlemsanmodninger og administrere medlemskaber.

- **[Grupperoller](/en/user_manual/groups/roles):** Vælg et eller flere medlemmer på fanen **Medlemmer**, og brug **Rolle** til at tildele **Admin**, **Moderator** eller **Medlem**, og sammenlign, hvad hver rolle kan gøre.
- **[Grupperettigheder](/en/user_manual/groups/settings/permissions):** Bestem, hvem der kan invitere medlemmer, gennemgå medlemsanmodninger og oprette eller administrere gruppeindhold.
- **[Delegerede vælgere](/en/user_manual/groups/delegated_voters):** Marker medlemmer som delegerede, så de kan inviteres som stemmeberettiget målgruppe.
- **[Vægtet afstemning](/en/user_manual/polls/weighted_voting):** Brug **Rediger stemmevægte** til at indstille standardstemmevægte for medlemmer.

Klik på et medlems række på fanen **Medlemmer** for at se deres profil, eller vælg deres avatar for at vise afkrydsningsfelter og handlingsværktøjslinjen. Du kan udføre handlinger for en enkelt person, vælge flere personer eller udvide en markering af hele siden til alle matchende medlemmer under de aktuelle filtre. Ændringer af rolle, titel og delegeret har knappen **Fortryd** i bekræftelsesbanneret.

![Værktøjslinje til valg af medlemmer på All Hands Sailing Clubs medlemsside](member_management.png)

<!-- translation-section: send-invitations-via-email -->

## Send invitationer via e-mail

Vælg **Inviter** på fanen **Medlemmer** (eller på kortet **Medlemmer** på gruppesiden) for at sende en e-mail med et engangs-invitationslink. Modtageren kan deltage med en eksisterende Loomio-konto eller oprette en ny.

![Formular til e-mailinvitation med modtageradresser, afkrydsningsfelter for undergrupper og invitationsbesked](group_invite_email.png)

<!-- translation-section: invite-many-at-once -->

### Inviter mange på én gang

Du kan invitere op til 100 personer på én gang ved at indtaste eller indsætte e-mailadresser adskilt af kommaer eller mellemrum.

Når du inviterer personer til en gruppe i en organisation, kan du også vælge hovedgruppen eller relaterede undergrupper, som du er medlem af. Udvid en valgt gruppe til enkeltpersoner for at fjerne dem, du ikke ønsker at invitere. Personer, der allerede er medlemmer, udelades automatisk.

>[!Tip]
>Du kan kopiere en kolonne med e-mailadresser fra Google Sheets eller Microsoft Excel og indsætte den direkte i invitationsfeltet.

Når du vælger **Inviter**, sender Loomio et unikt engangs-invitationslink til hver adresse på dit aktuelle sprog.

<!-- translation-section: invite-people-to-subgroups -->

### Inviter personer til undergrupper

Når du inviterer personer til en hovedgruppe, kan du tilføje dem til en eller flere undergrupper samtidig. Sæt kryds ved de undergrupper, de skal være medlem af, når de accepterer invitationen.

<!-- translation-section: share-a-link-to-your-group -->

## Del et link til din gruppe

Vælg **Del** for at oprette et genanvendeligt invitationslink til et nyhedsbrev, en chatkanal, en e-mail eller en hjemmeside. Slå **Medtag en introduktion** til for at kopiere en kort besked sammen med linket.

![Modalvindue for delbart invitationslink med genanvendeligt link og kopieringsknap](group_invite_sharable_link.png)

For at forhindre personer i at blive medlem via et eksisterende link skal du vælge **Nulstil linket**. Dette gør det gamle link ugyldigt og opretter et nyt.

<!-- translation-section: request-to-join-group -->

## Anmod om at blive medlem af en gruppe

Personer kan anmode om at blive medlem af en åben eller lukket gruppe via gruppens URL, f.eks. `https://www.loomio.com/group-name`. Besøgende ser gruppens offentlige oplysninger og vælger **Bliv medlem** for at besvare introduktionsspørgsmålet og sende deres anmodning.

Introduktionsspørgsmålet giver ansøgere mulighed for at præsentere sig selv og forklare, hvorfor de ønsker at blive medlem.

![Formular til medlemsanmodning med en ansøger, der præsenterer sig for All Hands Sailing Club](group_request_to_join.png)

Under [Gruppens privatliv](/en/user_manual/groups/settings/privacy#how-people-join) kan du vælge **Anmod om at deltage** for at kræve gennemgang af medlemsanmodninger. Du kan også tilpasse introduktionsspørgsmålet i gruppeindstillingerne.

<!-- translation-section: review-membership-requests -->

### Gennemgå medlemsanmodninger

Gruppeadmins – samt moderatorer eller medlemmer med tilladelse under [Hvem kan invitere medlemmer og godkende anmodninger](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) – kan gennemgå anmodninger under **Medlemsanmodninger** på fanen **Medlemmer**. Vælg en eller flere afventende anmodninger for at åbne handlingsværktøjslinjen (eller brug valgknappen over listen).

![Panel for medlemsanmodninger, der fremhæver værktøjslinjen med Godkend, Nedgang og Ignorér](group_review_request_to_join.png)

Fra værktøjslinjen kan du:

- **Godkend** for at tilføje ansøgeren som medlem og give vedkommende besked.
- **Nedgang** for at sende en fælles forklaring via e-mail og notifikation; ansøgeren kan sende en ny anmodning senere.
- **Ignorér** for at lukke anmodningen uden at give ansøgeren besked eller tillade en ny anmodning (med en **Fortryd**-mulighed i bekræftelsesbanneret).

<!-- translation-section: managing-invitations -->

## Håndtering af invitationer

Åbn filtermenuen på fanen **Medlemmer**, og vælg **Invitationer** for at se afventende invitationer. Vælg en eller flere afventende invitationer ved at klikke på deres avatarer for at håndtere dem fra handlingsværktøjslinjen.

![Værktøjslinje for afventende invitationer med muligheder for at sende igen, rolle, titel, historik og fjerne](group_invite_actions.png)

Du kan også tildele en rolle eller indstille en titel (f.eks. "Race Officer"), før en person accepterer.

<!-- translation-section: invitation-notification-history -->

### Invitationens leveringshistorik

Hvis nogen ikke modtager deres invitationsmail, kan en gruppeadmin tjekke leveringsstatus. Vælg personens avatar på fanen **Medlemmer**, og vælg **Historik** for at se, hvornår invitationerne blev sendt, samt eventuelle registrerede leveringsproblemer.

<!-- translation-section: re-send-invitations -->

### Send invitationer igen

Hvis nogen har mistet eller overset deres invitationsmail, skal du vælge en eller flere afventende invitationer på fanen **Medlemmer** og vælge **Send igen**.

<!-- translation-section: cancelling-invitations -->

### Annuller invitationer

Hvis du har indtastet en forkert e-mailadresse eller ikke længere ønsker at invitere nogen, skal du vælge en eller flere afventende invitationer på fanen **Medlemmer** og vælge **Fjern**.

<!-- translation-section: set-title -->

## Indstil titel

Et medlems titel viser medlemmets rolle i gruppen eller den organisation, medlemmet repræsenterer. Vælg din avatar på fanen **Medlemmer**, og vælg **Indstil titel** for at opdatere din egen titel. Gruppeadmins kan vælge et eller flere medlemmer og vælge **Indstil titel** for at indstille eller rydde titler for flere personer på én gang.

![Modalvindue til Indstil titel, der viser et medlems rolletitel i All Hands Sailing Club](member_set_title_modal.png)

Du kan have forskellige titler i forskellige undergrupper.

<!-- translation-section: member-email-addresses -->

## Medlemmernes e-mailadresser

Kun gruppeadmins kan se medlemmernes e-mailadresser.

For at se alle medlemmernes e-mailadresser på tværs af gruppen og dens undergrupper skal du [eksportere gruppedataene](/en/user_manual/groups/data_export) som en CSV-fil og åbne den i Microsoft Excel eller Google Sheets.

Du kan også søge efter medlemmer via e-mailadresse på fanen **Medlemmer** for at finde og administrere en bestemt person.

<!-- translation-section: removing-members -->

## Fjern medlemmer

Gruppeadmins kan fjerne alle fra gruppen. Moderatorer, der har tilladelse under [Hvem kan invitere medlemmer og godkende anmodninger](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), kan også fjerne almindelige medlemmer og annullere afventende invitationer, men kun gruppeadmins kan fjerne gruppeadmins eller moderatorer.

For at fjerne en eller flere personer skal du vælge deres avatarer på fanen **Medlemmer** og vælge **Fjern**. I en hovedgruppe med undergrupper kan du også vælge accepterede medlemmer og vælge **Tilføj til undergruppe** for at tilføje dem til en undergruppe sammen.

Når en person fjernes fra en gruppe:

- Personen mister adgang til gruppen og dens undergrupper og modtager ikke længere notifikationer fra gruppen.
- Personens eksisterende kommentarer og stemmer bevares.
- Private afstemninger forsvinder fra personens oversigt og afstemningsliste. Offentlige afstemninger kan stadig læses, men personen kan ikke stemme uden at blive inviteret tilbage. Hvis personen forlader gruppen, mens en afstemning er lukket, bevarer personen ikke retten til at stemme, hvis afstemningen genåbnes.

Du kan tilføje fjernede medlemmer igen senere. Når de bliver medlem igen, får de adgang igen, og deres eksisterende stemmer i aktive afstemninger gendannes.

<!-- translation-section: leaving-group -->

## Forlad en gruppe

For at forlade en gruppe skal du åbne **Indstillinger** på gruppesiden og vælge **Forlad gruppen**.

At forlade gruppen har samme virkning på adgangen til gruppen og dens undergrupper som at blive fjernet af en gruppeadmin.
