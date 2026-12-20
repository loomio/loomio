---
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 5ee97d2bb42720c2
  group-admin: 601b12dcef25cf1a
  moderator: 352a7a9c629032dd
  member: 52a30eed00007126
  comparing-roles: efaeff731cd31a3a
  group-permissions: 26f950106eb82333
  changing-roles: d3f16e5a722f6b65
title: Roller og tillatelser
title_source: 17060310ffb1e91b
title_generated: 3844a5a94d45e676
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Roller og tillatelser

Grupper har tre roller: **admin**, **moderator** og **medlem**.

<!-- translation-section: group-admin -->

## Admin

Admins har full kontroll over gruppen: innstillinger, personvern, tillatelser, roller, abonnementer, e-postadresser i medlemslisten, stemmevekter, chatboter, dataeksport og sletting.

Vi anbefaler å ha minst to admins slik at noen alltid kan administrere gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer kan alltid starte tråder og avstemninger, sende kunngjøringer, invitere gjester, opprette tagger og maler, og redigere, flytte, feste, lukke eller fjerne enhver tråd, kommentar eller avstemning i gruppen – selv når disse tillatelsene er slått av for medlemmer.

Moderatorer kan ikke redigere gruppeinnstillinger, se medlemmers e-postadresser, angi stemmevekter, administrere fakturering, eksportere eller slette gruppen, eller gjøre andre personer til admins eller moderatorer.

Under **Tillatelser** nedenfor kan admins også tillate moderatorer å invitere personer, gjennomgå forespørsler om medlemskap og fjerne medlemmer. Bare admins kan fjerne admins eller andre moderatorer.

<!-- translation-section: member -->

## Medlem

Medlemmer leser, kommenterer og stemmer i gruppens tråder og avstemninger. Bruk tillatelsesinnstillingene nedenfor for å styre hva medlemmer kan opprette eller administrere.

<!-- translation-section: comparing-roles -->

## Sammenligning av roller

| Mulighet | Admin | Moderator | Medlem |
| --- | --- | --- | --- |
| Redigere gruppeinnstillinger, roller, fakturering, stemmevekter, chatboter, eller eksportere og slette gruppen | Alltid | Nei | Nei |
| Fjerne admins eller moderatorer | Alltid | Nei | Nei |
| Fjerne medlemmer og avbryte ventende invitasjoner | Alltid | Når tillatt å invitere medlemmer | Bare egne invitasjoner |
| Invitere medlemmer og godkjenne forespørsler om medlemskap | Alltid | Kan konfigureres nedenfor | Kan konfigureres nedenfor |
| Redigere, flytte, feste, lukke eller fjerne enhver tråd, kommentar eller avstemning | Alltid | Alltid | Bare egne tråder |
| Starte tråder og avstemninger, sende kunngjøringer, invitere gjester, opprette tagger og maler | Alltid | Alltid | Kan konfigureres nedenfor |
| Lese, kommentere og stemme i gruppens tråder og avstemninger | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppetillatelser

Åpne **Innstillinger** på gruppesiden og velg **Tillatelser** for å styre hvem som kan invitere medlemmer, hva medlemmer kan gjøre, og (for grupper som ikke er hemmelige) om personer som ikke er medlemmer kan starte diskusjoner.

![Innstillinger for gruppetillatelser](group_group_settings_permissions.png)

Bruk **Hvem kan invitere medlemmer og godkjenne forespørsler** for å velge om invitasjoner og forespørsler om medlemskap skal håndteres av **Alle medlemmer**, **Moderatorer og gruppeadmins** eller **Bare gruppeadmins**. Når moderatorer har tillatelse til å invitere medlemmer, kan de også fjerne medlemmer og avbryte ventende invitasjoner (bare admins kan fjerne admins eller moderatorer).

Andre tillatelser styrer om medlemmer kan:

- Invitere gjester
- Varsle alle i gruppen om en tråd eller ved `@mentioning` av gruppen (forfattere av avstemninger kan alltid invitere og varsle velgere i avstemninger de starter)
- Opprette undergrupper
- Starte og administrere diskusjoner
- Opprette og administrere tagger
- Redigere eller slette kommentarer der innstillingen tillater det
- Starte forslag og avstemninger
- Opprette maler for diskusjoner og avstemninger

For grupper som ikke er hemmelige, kan admins også tillate at personer som ikke er medlemmer, starter diskusjoner. En person som starter en diskusjon uten å være medlem, blir gjest i den tråden, men blir ikke gruppemedlem og får ikke tilgang til andre private diskusjoner.

Innstillingen **Gruppeadminer kan redigere medlemmenes kommentarer** lar admins redigere innhold skrevet av medlemmer. Slå på dette bare hvis gruppen din har blitt enig om at admins skal kunne endre medlemmenes kommentarer.

<!-- translation-section: changing-roles -->

## Endre rollen til et medlem

For å endre rollen til noen åpner du fanen **Medlemmer** på gruppesiden, velger ett eller flere medlemmer ved å klikke på avatarene deres, og velger **Rolle → Admin**, **Moderator** eller **Medlem**. En gruppe må beholde minst én admin.

Admins og moderatorer kan også velge sin egen avatar og åpne **Rolle** for å gå ned til en lavere rolle. I en undergruppe som ikke er hemmelig, kan en gruppeadmin fra hovedgruppen som blir med i undergruppen, velge sin egen avatar og velge **Rolle → Admin** for å bli undergruppeadmin.
