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
  introduction: 5d96ebfca9001039
  administering-your-group: fbbd7bdf1eaff044
  managing-subgroups: b987f28bf3605e5a
  removing-members: 12941526e297cef7
  leaving-group: 8674a5ecef0258b4
  set-title: d78356c72cd3f7ea
  member-email-addresses: 428f1f88fb6850d0
title: Medlemsadministrasjon
title_source: 23ac3a7fe9ee72a2
title_generated: 9da217635419b484
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Medlemsadministrasjon

Gruppeadministratorer administrerer medlemmer fra fanen **Medlemmer** på gruppesiden. Åpne handlingsmenyen ved siden av et medlem for å angi tittelen deres, gjøre dem til gruppeadministrator eller delegat, eller fjerne dem fra gruppen.

![Handlingsmeny for medlemmer på medlemssiden til Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrer gruppen din

En Loomio-gruppe har to roller: **medlem** og **gruppeadministrator**.

Gruppeadministratorer kan legge til og fjerne medlemmer, administrere medlemmenes tillatelser, endre gruppens personverninnstillinger, administrere abonnementer, se medlemmenes e-postadresser og eksportere gruppedata.

Den som oppretter en gruppe, blir gruppeadministrator som standard. Vi anbefaler å ha minst to gruppeadministratorer, slik at noen alltid kan administrere gruppen. En gruppe kan ha så mange gruppeadministratorer som dere trenger.

For å gjøre et medlem til gruppeadministrator, åpne handlingsmenyen ved siden av navnet deres på fanen **Medlemmer** og velg **Gjør til administrator**.

![Valget Gjør til administrator i handlingsmenyen til et medlem](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Administrer undergrupper

Administratorer i hovedgruppen kan bli med i alle undergrupper som ikke er hemmelige, og deretter gjøre seg selv til administrator i undergruppen.

Velg **Bli med i gruppen** på undergruppens side.

![Knappen Bli med i gruppen i en lukket undergruppe i Oatmilk Cooperative](member_join_subgroup.png)

Når du er medlem av undergruppen, åpne handlingsmenyen ved siden av navnet ditt på fanen **Medlemmer** og velg **Gjør til administrator**.

>[!Note]
>Dette gjelder ikke [**hemmelige** undergrupper](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Fjern medlemmer

For å fjerne noen, åpne handlingsmenyen ved siden av navnet deres og velg **Fjern fra gruppen**.

![Valget Fjern fra gruppen i handlingsmenyen til et medlem](member_remove.png)

Når noen fjernes fra en gruppe:

- Personen mister tilgang til gruppen og undergruppene og mottar ikke lenger varsler fra gruppen.
- Eksisterende kommentarer og stemmer fra personen blir stående.
- Private avstemninger forsvinner fra personens oversikt og avstemningsliste. Offentlige avstemninger kan fortsatt leses, men personen kan ikke stemme uten å bli invitert tilbake. Hvis personen forlater gruppen mens en avstemning er lukket, beholder de ikke stemmeretten dersom avstemningen gjenåpnes.

Du kan legge til fjernede medlemmer igjen senere. Når de blir med igjen, får de tilbake tilgangen og de eksisterende stemmene sine i aktive avstemninger.

<!-- translation-section: leaving-group -->

## Forlat en gruppe

For å forlate en gruppe, åpne **Innstillinger** på gruppesiden og velg **Forlat gruppen**.

Å forlate gruppen har samme virkning på tilgangen til gruppen og undergruppene som å bli fjernet av en gruppeadministrator.

![Valget Forlat gruppen på innstillingssiden til Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Angi tittel

Et medlems tittel viser rollen deres i gruppen eller organisasjonen de representerer. Du eller en gruppeadministrator kan angi eller endre tittelen din ved å velge **Angi tittel** fra handlingsmenyen ved siden av navnet ditt på fanen **Medlemmer**.

![Valget Angi tittel i handlingsmenyen til et medlem](member_set_title.png)

Du kan ha ulike titler i ulike undergrupper.

<!-- translation-section: member-email-addresses -->

## Medlemmenes e-postadresser

Bare gruppeadministratorer kan se medlemmenes e-postadresser.

For å se alle medlemmenes e-postadresser i gruppen og undergruppene, [eksporter gruppedataene](/en/user_manual/groups/data_export) som en CSV-fil og åpne den i Microsoft Excel eller Google Sheets.

Du kan også søke etter medlemmer med e-postadresse på fanen **Medlemmer** for å finne og administrere en bestemt person.
