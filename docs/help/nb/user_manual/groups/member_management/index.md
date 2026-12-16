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
  introduction: 0b2fc37cad1da8a2
  administering-your-group: e09529252f7a0803
  managing-subgroups: 851d399a490250fb
  removing-members: 5be3dfcd7eedca31
  leaving-group: 8674a5ecef0258b4
  set-title: d78356c72cd3f7ea
  member-email-addresses: 428f1f88fb6850d0
title: Medlemsadministrasjon
title_source: 23ac3a7fe9ee72a2
title_generated: 9da217635419b484
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Medlemsadministrasjon

På fanen **Medlemmer** på gruppesiden kan du se medlemslisten, filtrere og søke etter personer og administrere medlemskapsinnstillinger:

- **[Roller og tillatelser](/en/user_manual/groups/settings/permissions):** Tildel **Admin**, **Moderator** eller **Medlem** fra en persons handlingsmeny, og sammenlign hva hver rolle kan gjøre.
- **[Inviter personer](/en/user_manual/groups/inviting_people):** Inviter nye medlemmer via e-post eller en delbar lenke, send ventende invitasjoner på nytt og gjennomgå forespørsler om å bli med.
- **[Delegerte velgere](/en/user_manual/groups/delegated_voters):** Merk medlemmer som delegater slik at de kan inviteres som stemmeberettigede.
- **[Vektet avstemning](/en/user_manual/polls/weighted_voting):** Bruk **Rediger stemmevekter** for å angi standard stemmevekt for medlemmer.
- **Titler, e-postadresser og fjerning:** Angi medlemstitler, søk etter e-postadresse eller fjern personer fra gruppen med handlingene nedenfor.

![Handlingsmeny for medlemmer på medlemssiden til Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrer gruppen din

En Loomio-gruppe har tre roller: **gruppeadministrator**, **moderator** og **medlem**. Se [Roller og tillatelser](/en/user_manual/groups/settings/permissions) for en fullstendig sammenligning av hva hver rolle kan gjøre.

Gruppeadministratorer kan legge til og fjerne medlemmer, administrere medlemmenes tillatelser, endre gruppens personverninnstillinger, administrere abonnementer, se medlemmenes e-postadresser og eksportere gruppedata. Moderatorer kan starte tråder og avstemninger og moderere alle tråder eller kommentarer i gruppen uten å ha tilgang til gruppeadministrasjon.

Den som oppretter en gruppe, blir gruppeadministrator som standard. Vi anbefaler å ha minst to gruppeadministratorer, slik at noen alltid kan administrere gruppen. En gruppe kan ha så mange gruppeadministratorer og moderatorer som dere trenger.

For å endre noens rolle, åpne handlingsmenyen ved siden av navnet deres på fanen **Medlemmer** og velg **Medlem**, **Moderator** eller **Admin**.

![Valget Gjør til administrator i handlingsmenyen til et medlem](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Administrer undergrupper

Administratorer i hovedgruppen kan bli med i alle undergrupper som ikke er hemmelige, og deretter gjøre seg selv til administrator i undergruppen.

Velg **Bli med i gruppen** på undergruppens side.

![Knappen Bli med i gruppen i en lukket undergruppe i Oatmilk Cooperative](member_join_subgroup.png)

Når du er medlem av undergruppen, åpne handlingsmenyen ved siden av navnet ditt på fanen **Medlemmer** og velg **Admin**.

>[!Note]
>Dette gjelder ikke [undergrupper som er **Hemmelig**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Fjern medlemmer

Gruppeadministratorer kan fjerne hvem som helst fra gruppen. Moderatorer som har tillatelse til å invitere medlemmer og godkjenne forespørsler om å bli med, kan også fjerne vanlige medlemmer og avbryte ventende invitasjoner, men bare gruppeadministratorer kan fjerne gruppeadministratorer eller moderatorer.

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
