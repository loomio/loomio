---
sections:
  introduction: c3332a7f31fd933f
  removing-members: 94afe17a706cb773
  leaving-group: c4c0a65af228ad0b
  set-title: b860d251a5d7e6e8
  member-email-addresses: 0e800419a7bdacc6
  send-invitations-via-email: 904c499356067344
  invite-many-at-once: b16b041c438139ef
  invite-people-to-subgroups: 6c2ac41cc7ac721d
  share-a-link-to-your-group: 3206f1085da2d300
  request-to-join-group: f168a33680677781
  review-membership-requests: adb2b38a2093dabe
  managing-invitations: b169967a7433ee8c
  invitation-notification-history: edfe660cfce18887
  re-send-invitations: eeaab3068492c3d1
  cancelling-invitations: 90a59e1905eafbf6
generated:
  introduction: cb2b3ff19530a11b
  removing-members: 9fa81bb0e6841f39
  leaving-group: b7ddaa2f06a61306
  set-title: 96315a59ff0b8d37
  member-email-addresses: 3c0fef108a4cb07b
  send-invitations-via-email: f5740574d676870b
  invite-many-at-once: f2f69413c407abf4
  invite-people-to-subgroups: fb7e7daeb035e29a
  share-a-link-to-your-group: 492a212a77c7414b
  request-to-join-group: 9c6292aa04fc1fed
  review-membership-requests: 04abca90bfd628ed
  managing-invitations: a95c1d978836fb56
  invitation-notification-history: 28a9a0b1a7828d4b
  re-send-invitations: 94c300afb678f9cf
  cancelling-invitations: e6b502490a13f434
title: Medlemmer
title_source: 1044a4c056d0d685
title_generated: b831ba316ad9972e
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Medlemmer

På fanen **Medlemmer** på din gruppeside kan du se og søge i medlemslisten, invitere nye personer, gennemgå medlemsanmodninger og administrere medlemskaber.

- **[Roller og rettigheder](/en/user_manual/groups/settings/permissions):** Tildel **Admin**, **Moderator** eller **Medlem** fra en persons handlingsmenu, og sammenlign, hvad hver rolle kan gøre.
- **[Delegerede vælgere](/en/user_manual/groups/delegated_voters):** Marker medlemmer som delegerede, så de kan inviteres som stemmeberettiget målgruppe.
- **[Vægtet afstemning](/en/user_manual/polls/weighted_voting):** Brug **Rediger stemmevægte** til at indstille standardstemmevægte for medlemmer.

![Handlingsmenu for et medlem på All Hands Sailing Clubs medlemsside](member_management.png)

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

Gruppeadmins og medlemmer med tilladelse til at tilføje medlemmer kan gennemgå anmodninger under **Medlemsanmodninger** på fanen **Medlemmer**.

![Panel for medlemsanmodninger, der fremhæver handlingerne Godkend og Nedgang](group_review_request_to_join.png)

For hver anmodning kan du:

- **Godkend** for at tilføje ansøgeren som medlem og give vedkommende besked.
- **Ignorér** for at lukke anmodningen uden at give ansøgeren besked eller tillade en ny anmodning.
- **Nedgang** for at sende en forklaring via e-mail og notifikation; ansøgeren kan sende en ny anmodning senere.

<!-- translation-section: managing-invitations -->

## Håndtering af invitationer

Åbn filtermenuen på fanen **Medlemmer**, og vælg **Invitationer** for at se afventende invitationer. Brug handlingsmenuen ud for en invitation til at håndtere den.

![Handlingsmenu for afventende invitation med muligheder for leveringshistorik, gensendelse og annullering](group_invite_actions.png)

Du kan også gøre en inviteret person til gruppeadmin eller indstille vedkommendes titel (f.eks. "Race Officer"), før invitationen accepteres.

<!-- translation-section: invitation-notification-history -->

### Invitationens leveringshistorik

Hvis nogen ikke modtager deres invitationsmail, kan en gruppeadmin tjekke leveringsstatus. Åbn handlingsmenuen ud for deres navn på fanen **Medlemmer**, og vælg **Invitationens leveringshistorik** for at se, hvornår invitationerne blev sendt, samt eventuelle registrerede leveringsproblemer.

<!-- translation-section: re-send-invitations -->

### Send invitationer igen

Hvis nogen har mistet eller overset deres invitationsmail, skal du åbne handlingsmenuen ud for deres navn på fanen **Medlemmer** og vælge **Send invitationen igen**.

<!-- translation-section: cancelling-invitations -->

### Annuller invitationer

Hvis du har indtastet en forkert e-mailadresse eller ikke længere ønsker at invitere nogen, skal du åbne handlingsmenuen ud for deres invitation på fanen **Medlemmer** og vælge **Fortryd invitation**.

<!-- translation-section: set-title -->

## Indstil titel

Et medlems titel viser medlemmets rolle i gruppen eller den organisation, medlemmet repræsenterer. Du eller en gruppeadmin kan indstille eller ændre din titel ved at vælge **Indstil titel** i handlingsmenuen ud for dit navn på fanen **Medlemmer**.

![Modalvindue til Indstil titel, der viser et medlems rolletitel i All Hands Sailing Club](member_set_title_modal.png)

Du kan have forskellige titler i forskellige undergrupper.

<!-- translation-section: member-email-addresses -->

## Medlemmernes e-mailadresser

Kun gruppeadmins kan se medlemmernes e-mailadresser.

For at se alle medlemmernes e-mailadresser på tværs af gruppen og dens undergrupper skal du [eksportere gruppedataene](/en/user_manual/groups/data_export) som en CSV-fil og åbne den i Microsoft Excel eller Google Sheets.

Du kan også søge efter medlemmer via e-mailadresse på fanen **Medlemmer** for at finde og administrere en bestemt person.

<!-- translation-section: removing-members -->

## Fjern medlemmer

Gruppeadmins kan fjerne alle fra gruppen. Moderatorer, der har tilladelse til at invitere medlemmer og godkende anmodninger om medlemskab, kan også fjerne almindelige medlemmer og annullere afventende invitationer, men kun gruppeadmins kan fjerne gruppeadmins eller moderatorer.

For at fjerne et medlem skal du åbne handlingsmenuen ud for medlemmets navn og vælge **Fjern fra gruppen**.

Når en person fjernes fra en gruppe:

- Personen mister adgang til gruppen og dens undergrupper og modtager ikke længere notifikationer fra gruppen.
- Personens eksisterende kommentarer og stemmer bevares.
- Private afstemninger forsvinder fra personens oversigt og afstemningsliste. Offentlige afstemninger kan stadig læses, men personen kan ikke stemme uden at blive inviteret tilbage. Hvis personen forlader gruppen, mens en afstemning er lukket, bevarer personen ikke retten til at stemme, hvis afstemningen genåbnes.

Du kan tilføje fjernede medlemmer igen senere. Når de bliver medlem igen, får de adgang igen, og deres eksisterende stemmer i aktive afstemninger gendannes.

<!-- translation-section: leaving-group -->

## Forlad en gruppe

For at forlade en gruppe skal du åbne **Indstillinger** på gruppesiden og vælge **Forlad gruppen**.

At forlade gruppen har samme virkning på adgangen til gruppen og dens undergrupper som at blive fjernet af en gruppeadmin.
