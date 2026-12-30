---
sections:
  introduction: 49a0477eb751de0d
  add-a-subgroup: 8a631b3b657f6deb
  subgroup-settings: 737225cc4bebe7e8
  privacy: 07ec94be54263e88
  permissions: f1ac4d6f3caafbf5
  find-subgroups: 227cfafaa888bf28
  invite-to-a-subgroup: 62cbfc6751a7c65a
  simultaneously-invite-people-to-subgroups-and-parent-group: 34753576900578d3
  administer-a-subgroup: cc226f28a97b90cf
  delete-a-subgroup: 4cc93cd908d342b9
generated:
  introduction: fcbef9ee1279ea97
  add-a-subgroup: 30383e7f07f2dc54
  subgroup-settings: 34397680f81d1667
  privacy: 73d366bd007f6d82
  permissions: 4b4e6d80b5ae6a09
  find-subgroups: 96509880908e6bc4
  invite-to-a-subgroup: 9fd6f2f28b1f2a8b
  simultaneously-invite-people-to-subgroups-and-parent-group: e012a62c348dff79
  administer-a-subgroup: 5498ecee9c927f18
  delete-a-subgroup: d30d63e43505d0d0
title: Undergrupper
title_source: 9f81e728f70cae3e
title_generated: 27acd230d3a121e4
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/subgroups/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Undergrupper

Undergrupper giver udvalg, bestyrelser eller arbejdsteams deres eget dedikerede område i en hovedgruppe. Brug en **undergruppe**, når et team har brug for sin egen medlemsliste eller privatlivsgrænse; brug [kategoritags](/en/user_manual/discussions/tags) til at organisere emner, som alle i gruppen kan se, eller [delegerede vælgere](/en/user_manual/groups/delegated_voters), når alle diskuterer sammen, men kun en delmængde stemmer.

Undergrupper fungerer som almindelige grupper og har de fleste af de samme funktioner og indstillinger. En person kan være medlem af en undergruppe, for eksempel en bestyrelse, uden at være medlem af hovedgruppen.

<!-- translation-section: add-a-subgroup -->

## Tilføj en undergruppe

>[!Note]
>Hvem der kan tilføje undergrupper, styres af hovedgruppens [rettighedsindstillinger](/en/user_manual/groups/settings/permissions#members-can-create-subgroups). Som standard kan kun hovedgruppens administratorer oprette undergrupper.

For at oprette en undergruppe skal du åbne hovedgruppens side, vælge **Ny undergruppe** i sidepanelet, indtaste et navn, vælge en privatindstilling og vælge **Opret undergruppe**.

![Formular til oprettelse af en ny undergruppe for Race and Safety Team](subgroups_new.png)

Når undergruppen er klar, kan du [invitere personer](/en/user_manual/groups/member_management) til at deltage. Du kan ændre undergruppens [profil](/en/user_manual/groups/settings/profile), [privatindstillinger](/en/user_manual/groups/settings/privacy) og [rettigheder](/en/user_manual/groups/settings/permissions) under **Indstillinger** på undergruppens side, og tildele [roller](/en/user_manual/groups/roles) på fanen **Medlemmer**.

<!-- translation-section: subgroup-settings -->

## Indstillinger for undergrupper

<!-- translation-section: privacy -->

### Privatindstillinger

Undergrupper understøtter de samme privat- og tilmeldingsindstillinger som hovedgrupper (se [Gruppens privatindstillinger](/en/user_manual/groups/settings/privacy) for fulde definitioner) samt én mulighed særligt for undergrupper: **Synlig for hovedgruppen**, hvor hovedgruppens medlemmer kan finde undergruppen, mens dens tråde forbliver private for undergruppens medlemmer og inviterede gæster.

Når hovedgruppen er privat, kan undergrupper kun være **Synlig for hovedgruppen** eller **Hemmelig**. Du kan når som helst ændre en undergruppes privat- eller tilmeldingsregler under **Indstillinger → Privatindstillinger**.

<!-- translation-section: permissions -->

### Rettigheder

Slå [Hovedgruppens medlemmer kan se private tråde](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads) til under **Rettigheder** for at lade hovedgruppens medlemmer læse undergruppens tråde uden at melde sig ind. Disse læsere får hverken stemmeret eller medlemskab af undergruppen.

![Indstilling, der lader hovedgruppens medlemmer se private tråde i undergruppen](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## Find undergrupper

Vælg hovedgruppens navn i sidepanelet for at se dens undergrupper. På hovedgruppens sider **Tråde**, **Afstemninger**, **Medlemmer**, **Filer**, **Opgaver** og **Bogmærker** kan du bruge filteret **Undergrupper** til at skifte mellem **Kun denne gruppe**, **Mine undergrupper** og **Alle undergrupper** eller gå direkte til en undergruppe.

![Undergrupper i All Hands Sailing Club vist i sidepanelet](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## Inviter til en undergruppe

Du kan [invitere personer til en undergruppe](/en/user_manual/groups/member_management) på samme måde, som du inviterer dem til en hovedgruppe. Hvis de allerede er medlemmer af hovedgruppen eller en anden undergruppe, du er med i, kan du skrive deres navn eller vælge den pågældende gruppe. Udvid derefter gruppen til enkeltpersoner, og fjern dem, du ikke vil invitere.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### Inviter personer til undergrupper og hovedgruppen samtidig

Når du vælger **Inviter** på fanen **Medlemmer** i hovedgruppen, skal du markere de undergrupper, du ønsker, at de inviterede personer også skal være medlemmer af.

![Valg af hovedgruppe og undergruppe i invitationsformularen](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## Administrer en undergruppe

Undergrupper kan have deres egne gruppeadministratorer, som er forskellige fra hovedgruppens administratorer.

En administrator i hovedgruppen kan melde sig ind i enhver undergruppe, der ikke er hemmelig, og gøre sig selv til administrator i undergruppen. Vælg **Bliv medlem** på undergruppens side, vælg derefter din avatar på fanen **Medlemmer**, og vælg **Rolle → Admin**.

>[!Note]
>Dette gælder ikke for [**Hemmelig**-undergrupper](#privacy).

<!-- translation-section: delete-a-subgroup -->

## Slet en undergruppe

Gruppeadministratorer kan slette en undergruppe på samme måde, som de [sletter en gruppe](/en/user_manual/groups/deleting_your_group). Sørg for, at du er på undergruppens side og ikke hovedgruppens side, før du sletter.
