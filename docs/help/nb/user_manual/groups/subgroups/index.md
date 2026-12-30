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
  introduction: a9ade006203fdd1c
  add-a-subgroup: b83ecdca2f1433a7
  subgroup-settings: 77fea43422f25efe
  privacy: f9112e3739490755
  permissions: 81e158d5bf2d5123
  find-subgroups: 3cfaa105b0bacb4a
  invite-to-a-subgroup: 8664b0db4316ce28
  simultaneously-invite-people-to-subgroups-and-parent-group: c73e19d7f9eeae6a
  administer-a-subgroup: 59718476a0bbe71c
  delete-a-subgroup: 851c1c49e4390050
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

Undergrupper gir komiteer, styrer eller arbeidsteam sitt eget område i en hovedgruppe. Bruk en **undergruppe** når et team trenger sin egen medlemsliste eller personverngrense, bruk [kategoritagger](/en/user_manual/discussions/tags) for å organisere temaer alle i gruppen kan se, eller [delegerte velgere](/en/user_manual/groups/delegated_voters) når alle diskuterer sammen, men bare en delgruppe stemmer.

Undergrupper fungerer som vanlige grupper og har de fleste av de samme funksjonene og innstillingene. Du kan være medlem av en undergruppe, for eksempel et styre, uten å være medlem av hovedgruppen.

<!-- translation-section: add-a-subgroup -->

## Legg til en undergruppe

>[!Note]
>Hvem som kan legge til undergrupper, styres av hovedgruppens [tillatelsesinnstillinger](/en/user_manual/groups/settings/permissions#members-can-create-subgroups). Som standard kan bare administratorer i hovedgruppen opprette undergrupper.

For å opprette en undergruppe åpner du hovedgruppens side, velger **Ny undergruppe** i sidepanelet, skriver inn et navn, velger en personverninnstilling og velger **Start undergruppe**.

![Skjema for ny undergruppe for Race and Safety Team](subgroups_new.png)

Når undergruppen er klar, [inviter folk](/en/user_manual/groups/member_management) til å bli med. Du kan endre undergruppens [profil](/en/user_manual/groups/settings/profile), [personvern](/en/user_manual/groups/settings/privacy) og [tillatelser](/en/user_manual/groups/settings/permissions) under **Innstillinger** på undergruppens side, og tildele [roller](/en/user_manual/groups/roles) på fanen **Medlemmer**.

<!-- translation-section: subgroup-settings -->

## Innstillinger for undergrupper

<!-- translation-section: privacy -->

### Personvern

Undergrupper støtter de samme personvern- og innmeldingsalternativene som hovedgrupper (se [Gruppens personvern](/en/user_manual/groups/settings/privacy) for fullstendige definisjoner), pluss ett alternativ spesielt for undergrupper: **Synlig for hovedgruppen**, der medlemmer av hovedgruppen kan finne undergruppen mens trådene forblir private for undergruppens medlemmer og inviterte gjester.

Når hovedgruppen er privat, kan undergrupper bare være **Synlig for hovedgruppen** eller **Hemmelig**. Endre en undergruppes personvern eller innmeldingsregler når som helst under **Innstillinger → Personvern**.

<!-- translation-section: permissions -->

### Tillatelser

Slå på [Medlemmer av hovedgruppen kan se private tråder](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads) under **Tillatelser** for å la hovedgruppens medlemmer lese undergruppens tråder uten å bli med. Disse leserne får verken stemmerett eller medlemskap i undergruppen.

![Innstilling som lar hovedgruppens medlemmer se private tråder i undergruppen](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## Finn undergrupper

Velg hovedgruppens navn i sidepanelet for å se undergruppene. På hovedgruppens sider for **Tråder**, **Avstemninger**, **Medlemmer**, **Filer**, **Oppgaver** og **Bokmerker** bruker du filteret **Undergrupper** til å bytte mellom **Bare denne gruppen**, **Mine undergrupper** og **Alle undergrupper**, eller gå direkte til en undergruppe.

![Undergruppene til All Hands Sailing Club oppført i sidepanelet](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## Inviter til en undergruppe

Du kan [invitere folk til en undergruppe](/en/user_manual/groups/member_management) på samme måte som du inviterer dem til en hovedgruppe. Hvis de allerede er medlem av hovedgruppen eller en annen undergruppe du er med i, skriver du inn navnet deres eller velger den gruppen. Utvid deretter gruppen til enkeltpersoner og fjern dem du ikke vil invitere.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### Inviter folk til undergrupper og hovedgruppen samtidig

Når du velger **Inviter** på hovedgruppens **Medlemmer**-fane, krysser du av for undergruppene du vil at de inviterte skal bli med i samtidig.

![Valg av hovedgruppen og undergruppen i invitasjonsskjemaet](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## Administrer en undergruppe

Undergrupper kan ha egne gruppeadministratorer, uavhengig av hovedgruppens administratorer.

En administrator i hovedgruppen kan bli med i enhver undergruppe som ikke er hemmelig, og gjøre seg selv til administrator i undergruppen. Velg **Bli med i gruppen** på undergruppens side, velg deretter avataren din på fanen **Medlemmer** og velg **Rolle → Admin**.

>[!Note]
>Dette gjelder ikke [**Hemmelig**-undergrupper](#privacy).

<!-- translation-section: delete-a-subgroup -->

## Slett en undergruppe

Gruppeadministratorer kan slette en undergruppe på samme måte som de [sletter en gruppe](/en/user_manual/groups/deleting_your_group). Kontroller at du er på undergruppens side, ikke hovedgruppens side, før du sletter.
