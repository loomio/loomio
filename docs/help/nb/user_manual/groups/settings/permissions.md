---
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: c6e6f2f08ab511fa
  group-admin: fd8adf152cd041ae
  moderator: 77251a36bcf8c1bd
  member: 62809b319d45828a
  comparing-roles: e2f836cb17f2e460
  group-permissions: fc43b251d5b01770
  changing-roles: 1dd48ff4b04fd25c
title: Roller og tillatelser
title_source: 17060310ffb1e91b
title_generated: 3844a5a94d45e676
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Roller og tillatelser

Grupper har tre medlemsroller: **gruppeadmin**, **moderator** og **medlem**. Roller og tillatelser fungerer sammen slik at du kan fordele oppgaver knyttet til tilrettelegging og moderering uten å gi alle full administrativ kontroll.

<!-- translation-section: group-admin -->

## Gruppeadmin

Gruppeadmins har full kontroll over gruppen, inkludert profil, personvern, tillatelser, abonnementer, medlemsroller, fjerning av admins eller moderatorer, e-postadresser i medlemslisten, stemmevekter, chatboter, dataeksport og sletting. Gruppeadmins kan også utføre alle handlinger som er tilgjengelige for moderatorer og medlemmer.

Vi anbefaler å ha minst to gruppeadmins slik at noen alltid kan administrere gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer tilrettelegger for daglige diskusjoner og beslutningstaking i hele gruppen. En moderator har **trådadmin**-tillatelser i alle tråder og avstemninger i gruppen, og kan alltid starte tråder, starte avstemninger, sende kunngjøringer, invitere gjester, opprette tagger og opprette maler – selv når disse tillatelsene er slått av for vanlige medlemmer.

Moderatorer kan ikke endre gruppeinnstillinger eller tillatelser, endre andres roller, fjerne gruppeadmins eller andre moderatorer, se medlemmers e-postadresser i medlemslisten, angi stemmevekter for gruppen, administrere fakturering eller eksportere eller slette gruppen. De fleste handlinger for å fjerne innhold i tråder og avstemninger forkaster elementer i stedet for å slette dem permanent, noe som gjør moderering tryggere.

Som standard kan bare gruppeadmins invitere nye medlemmer, godkjenne forespørsler om medlemskap og fjerne medlemmer. Gruppeadmins kan tillate moderatorer (eller alle medlemmer) å håndtere invitasjoner og forespørsler om medlemskap i tillatelsesinnstillingene nedenfor; når moderatorer har denne tillatelsen, kan de også fjerne vanlige medlemmer og avbryte ventende invitasjoner.

Hvis du bare vil at noen skal administrere én enkelt diskusjon eller avstemning i stedet for hele gruppen, kan du gjøre dem til **trådadmin** i den tråden i stedet for gruppemoderator.

<!-- translation-section: member -->

## Medlem

Medlemmer deltar i diskusjoner, kommentarer og avstemninger. Hva medlemmer kan opprette eller administrere – som å starte tråder, starte avstemninger, redigere diskusjoner eller sende kunngjøringer – styres av tillatelsesinnstillingene nedenfor.

<!-- translation-section: comparing-roles -->

## Sammenligning av roller

| Mulighet | Gruppeadmin | Moderator | Medlem |
| --- | --- | --- | --- |
| Administrere gruppeinnstillinger, personvern, tillatelser, roller, fakturering, chatboter, stemmevekter, eller eksportere og slette gruppen | Alltid | Nei | Nei |
| Fjerne gruppeadmins eller moderatorer | Alltid | Nei | Nei |
| Fjerne vanlige medlemmer og avbryte ventende invitasjoner | Alltid | Når tillatt å invitere medlemmer | Bare egne invitasjoner |
| Invitere medlemmer og godkjenne forespørsler om medlemskap | Alltid | Kan konfigureres nedenfor | Kan konfigureres nedenfor |
| Moderere enhver tråd, kommentar eller avstemning i gruppen (trådadmin overalt) | Alltid | Alltid | Bare egne tråder |
| Starte tråder og avstemninger, sende kunngjøringer, legge til gjester, opprette tagger og maler | Alltid | Alltid | Kan konfigureres nedenfor |
| Lese, kommentere og stemme i gruppens tråder og avstemninger | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppetillatelser

Åpne **Innstillinger** på gruppesiden og velg **Tillatelser** for å styre hvem som kan invitere medlemmer, hva vanlige medlemmer kan gjøre, og (for grupper som ikke er hemmelige) om personer som ikke er medlemmer kan starte diskusjoner.

![Innstillinger for gruppetillatelser](group_group_settings_permissions.png)

Bruk **Hvem kan invitere medlemmer og godkjenne forespørsler** for å velge om invitasjoner og forespørsler om medlemskap skal håndteres av **Alle medlemmer**, **Moderatorer og gruppeadmins** eller **Bare gruppeadmins**. Når moderatorer har tillatelse til å invitere medlemmer, kan de også fjerne vanlige medlemmer og avbryte ventende invitasjoner (bare gruppeadmins kan fjerne gruppeadmins eller moderatorer).

Andre tillatelser styrer om vanlige medlemmer kan:

- Invitere gjester
- Sende kunngjøringer
- Opprette undergrupper
- Starte og administrere diskusjoner
- Opprette og administrere tagger
- Redigere eller slette kommentarer der innstillingen tillater det
- Starte forslag og avstemninger
- Opprette maler for diskusjoner og avstemninger

For grupper som ikke er hemmelige, kan gruppeadmins også tillate at personer som ikke er medlemmer, starter diskusjoner. En person som starter en diskusjon uten å være medlem, blir gjest i den tråden, men blir ikke gruppemedlem og får ikke tilgang til andre private diskusjoner.

Innstillingen **Gruppeadminer kan redigere medlemmenes kommentarer** lar gruppeadmins redigere innhold skrevet av medlemmer. Slå på dette bare hvis gruppen din har blitt enig om at gruppeadmins skal kunne endre medlemmenes kommentarer.

<!-- translation-section: changing-roles -->

## Endre rollen til et medlem

For å endre rollen til noen åpner du fanen **Medlemmer** på gruppesiden, åpner handlingsmenyen ved siden av navnet deres og velger **Admin**, **Moderator** eller **Medlem** under **Rolle**.

Gruppeadmins og moderatorer kan også åpne sin egen handlingsmeny for å gå ned til en lavere rolle. I en undergruppe som ikke er hemmelig, kan en gruppeadmin fra hovedgruppen som blir med i undergruppen, åpne sin egen handlingsmeny og velge **Admin** for å bli undergruppeadmin.
