---
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 8e81bee05eba24ca
  administering-your-group: 2515525f233f84e0
  managing-subgroups: 6475c2656baf0510
  removing-members: a2b032a2790b5afb
  leaving-group: caf8fce17e5e4b0a
  set-title: cec43ea62767912c
  member-email-addresses: 3c0fef108a4cb07b
title: Medlemshåndtering
title_source: 23ac3a7fe9ee72a2
title_generated: 502fa4fde3b4b95c
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Medlemshåndtering

På fanen **Medlemmer** på gruppesiden kan du se medlemslisten, filtrere og søge efter personer samt administrere medlemskabsindstillinger:

- **[Roller og rettigheder](/en/user_manual/groups/settings/permissions):** Tildel **Admin**, **Moderator** eller **Medlem** fra en persons handlingsmenu, og sammenlign, hvad hver rolle kan gøre.
- **[Inviter personer](/en/user_manual/groups/inviting_people):** Inviter nye medlemmer via e-mail eller delbart link, gensend afventende invitationer, og gennemgå anmodninger om medlemskab.
- **[Delegerede vælgere](/en/user_manual/groups/delegated_voters):** Marker medlemmer som delegerede, så de kan inviteres som stemmeberettiget målgruppe.
- **[Vægtet afstemning](/en/user_manual/polls/weighted_voting):** Brug **Rediger stemmevægte** til at indstille standardstemmevægte for medlemmer.
- **Titler, e-mails og fjernelse:** Indstil medlemmers titler, søg efter e-mailadresse, eller fjern personer fra gruppen med handlingerne nedenfor.

![Handlingsmenu for et medlem på Oatmilk Cooperatives medlemsside](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrer din gruppe

En Loomio-gruppe har tre roller: **gruppeadmin**, **moderator** og **medlem**. Se [Roller og rettigheder](/en/user_manual/groups/settings/permissions) for en fuld sammenligning af, hvad hver rolle kan gøre.

Gruppeadmins kan tilføje og fjerne medlemmer, administrere medlemmernes rettigheder, ændre gruppens privatlivsindstillinger, administrere abonnementer, se medlemmernes e-mailadresser og eksportere gruppedata. Moderatorer kan oprette tråde og afstemninger samt moderere enhver tråd eller kommentar i gruppen uden at have adgang til gruppeadministration.

Den person, der opretter en gruppe, er som udgangspunkt gruppeadmin. Vi anbefaler at have mindst to gruppeadmins, så der altid er nogen, der kan administrere gruppen. En gruppe kan have så mange gruppeadmins og moderatorer, som du har brug for.

For at ændre en persons rolle skal du åbne handlingsmenuen ud for personens navn på fanen **Medlemmer** og vælge **Medlem**, **Moderator** eller **Admin**.

![Handlingen Gør admin i et medlems menu](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Administrer undergrupper

Admins i hovedgruppen kan blive medlem af enhver undergruppe, der ikke er hemmelig, og derefter gøre sig selv til admin i undergruppen.

Vælg **Bliv medlem** på undergruppens side.

![Knappen Bliv medlem i en lukket undergruppe i Oatmilk Cooperative](member_join_subgroup.png)

Når du er medlem af undergruppen, skal du åbne handlingsmenuen ud for dit navn på fanen **Medlemmer** og vælge **Admin**.

>[!Note]
>Dette gælder ikke for [undergrupper med indstillingen **Hemmelig**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Fjern medlemmer

Gruppeadmins kan fjerne alle fra gruppen. Moderatorer, der har tilladelse til at invitere medlemmer og godkende anmodninger om medlemskab, kan også fjerne almindelige medlemmer og annullere afventende invitationer, men kun gruppeadmins kan fjerne gruppeadmins eller moderatorer.

For at fjerne et medlem skal du åbne handlingsmenuen ud for medlemmets navn og vælge **Fjern fra gruppen**.

![Handlingen Fjern fra gruppen i et medlems menu](member_remove.png)

Når en person fjernes fra en gruppe:

- Personen mister adgang til gruppen og dens undergrupper og modtager ikke længere notifikationer fra gruppen.
- Personens eksisterende kommentarer og stemmer bevares.
- Private afstemninger forsvinder fra personens oversigt og afstemningsliste. Offentlige afstemninger kan stadig læses, men personen kan ikke stemme uden at blive inviteret tilbage. Hvis personen forlader gruppen, mens en afstemning er lukket, bevarer personen ikke retten til at stemme, hvis afstemningen genåbnes.

Du kan tilføje fjernede medlemmer igen senere. Når de bliver medlem igen, får de adgang igen, og deres eksisterende stemmer i aktive afstemninger gendannes.

<!-- translation-section: leaving-group -->

## Forlad en gruppe

For at forlade en gruppe skal du åbne **Indstillinger** på gruppesiden og vælge **Forlad gruppen**.

At forlade gruppen har samme virkning på adgangen til gruppen og dens undergrupper som at blive fjernet af en gruppeadmin.

![Handlingen Forlad gruppen på Oatmilk Cooperatives indstillingsside](member_leave_group.png)

<!-- translation-section: set-title -->

## Indstil titel

Et medlems titel viser medlemmets rolle i gruppen eller den organisation, medlemmet repræsenterer. Du eller en gruppeadmin kan indstille eller ændre din titel ved at vælge **Indstil titel** i handlingsmenuen ud for dit navn på fanen **Medlemmer**.

![Handlingen Indstil titel i et medlems menu](member_set_title.png)

Du kan have forskellige titler i forskellige undergrupper.

<!-- translation-section: member-email-addresses -->

## Medlemmernes e-mailadresser

Kun gruppeadmins kan se medlemmernes e-mailadresser.

For at se alle medlemmernes e-mailadresser på tværs af gruppen og dens undergrupper skal du [eksportere gruppedataene](/en/user_manual/groups/data_export) som en CSV-fil og åbne den i Microsoft Excel eller Google Sheets.

Du kan også søge efter medlemmer via e-mailadresse på fanen **Medlemmer** for at finde og administrere en bestemt person.
