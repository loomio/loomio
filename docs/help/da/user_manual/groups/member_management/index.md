---
sections:
  introduction: bc7d2de9abc2ea86
  administering-your-group: 7ae1b105c20977fc
  managing-subgroups: 2e4bdee3283e8ef8
  removing-members: d70807bdd968d594
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 5657cf7ce395dc28
  administering-your-group: 498c0290974f071e
  managing-subgroups: 03fa9bd96717ea10
  removing-members: c81de1d773f36455
  leaving-group: caf8fce17e5e4b0a
  set-title: cec43ea62767912c
  member-email-addresses: 3c0fef108a4cb07b
title: Medlemshåndtering
title_source: 23ac3a7fe9ee72a2
title_generated: 502fa4fde3b4b95c
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Medlemshåndtering

Gruppeadmins administrerer medlemmer fra fanen **Medlemmer** på gruppesiden. Åbn handlingsmenuen ud for et medlem for at indstille medlemmets titel, gøre medlemmet til gruppeadmin eller delegeret eller fjerne medlemmet fra gruppen.

![Handlingsmenu for et medlem på Oatmilk Cooperatives medlemsside](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrer din gruppe

En Loomio-gruppe har to roller: **medlem** og **gruppeadmin**.

Gruppeadmins kan tilføje og fjerne medlemmer, administrere medlemmernes rettigheder, ændre gruppens privatlivsindstillinger, administrere abonnementer, se medlemmernes e-mailadresser og eksportere gruppedata.

Den person, der opretter en gruppe, er som udgangspunkt gruppeadmin. Vi anbefaler at have mindst to gruppeadmins, så der altid er nogen, der kan administrere gruppen. En gruppe kan have så mange gruppeadmins, som du har brug for.

For at gøre et medlem til gruppeadmin skal du åbne handlingsmenuen ud for medlemmets navn på fanen **Medlemmer** og vælge **Gør admin**.

![Handlingen Gør admin i et medlems menu](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Administrer undergrupper

Admins i hovedgruppen kan blive medlem af enhver undergruppe, der ikke er hemmelig, og derefter gøre sig selv til admin i undergruppen.

Vælg **Bliv medlem** på undergruppens side.

![Knappen Bliv medlem i en lukket undergruppe i Oatmilk Cooperative](member_join_subgroup.png)

Når du er medlem af undergruppen, skal du åbne handlingsmenuen ud for dit navn på fanen **Medlemmer** og vælge **Gør admin**.

>[!Note]
>Dette gælder ikke for [undergrupper med indstillingen **Hemmelig**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Fjern medlemmer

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
