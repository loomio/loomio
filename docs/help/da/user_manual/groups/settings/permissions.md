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
  introduction: af03055d2e8fb737
  group-admin: e5f11fa5b34e3d76
  moderator: 875b55bab0209d65
  member: d3d69d4784ef0b91
  comparing-roles: 6403178f0d43d9a0
  group-permissions: 0b4dd70a08221b58
  changing-roles: 9195b5e2271403e0
title: Roller og rettigheder
title_source: 17060310ffb1e91b
title_generated: e843f5a3aaa4f283
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Roller og rettigheder

Grupper har tre roller: **admin**, **moderator** og **medlem**.

<!-- translation-section: group-admin -->

## Admin

Admins har fuld kontrol over gruppen: indstillinger, privatliv, rettigheder, roller, abonnementer, e-mailadresser i medlemsoversigten, stemmevægte, chatbots, dataeksport og sletning.

Vi anbefaler at have mindst to admins, så der altid er nogen, der kan administrere gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer kan altid starte tråde og afstemninger, sende meddelelser, invitere gæster, oprette tags og skabeloner samt redigere, flytte, fastgøre, lukke eller fjerne enhver tråd, kommentar eller afstemning i gruppen – også når disse rettigheder er slået fra for medlemmer.

Moderatorer kan ikke redigere gruppeindstillinger, se medlemmers e-mailadresser, indstille stemmevægte, administrere fakturering, eksportere eller slette gruppen eller gøre andre til admins eller moderatorer.

Under **Rettigheder** nedenfor kan admins også give moderatorer tilladelse til at invitere personer, gennemgå medlemsanmodninger og fjerne medlemmer. Kun admins kan fjerne admins eller andre moderatorer.

<!-- translation-section: member -->

## Medlem

Medlemmer læser, kommenterer og stemmer i gruppens tråde og afstemninger. Brug rettighedsindstillingerne nedenfor til at styre, hvad medlemmer kan oprette eller administrere.

<!-- translation-section: comparing-roles -->

## Sammenligning af roller

| Mulighed | Admin | Moderator | Medlem |
| --- | --- | --- | --- |
| Redigere gruppeindstillinger, roller, fakturering, stemmevægte, chatbots eller eksportere og slette gruppen | Altid | Nej | Nej |
| Fjerne admins eller moderatorer | Altid | Nej | Nej |
| Fjerne medlemmer og annullere afventende invitationer | Altid | Når de må invitere medlemmer | Kun egne invitationer |
| Invitere medlemmer og godkende medlemsanmodninger | Altid | Kan indstilles nedenfor | Kan indstilles nedenfor |
| Redigere, flytte, fastgøre, lukke eller fjerne enhver tråd, kommentar eller afstemning | Altid | Altid | Kun egne tråde |
| Starte tråde og afstemninger, sende meddelelser, invitere gæster, oprette tags og skabeloner | Altid | Altid | Kan indstilles nedenfor |
| Læse, kommentere og stemme i gruppens tråde og afstemninger | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppens rettigheder

Åbn **Indstillinger** på gruppesiden, og vælg **Rettigheder** for at styre, hvem der kan invitere medlemmer, hvad medlemmer kan gøre, og (for grupper, der ikke er hemmelige) om personer, der ikke er medlemmer, kan starte diskussioner.

![Indstillinger for gruppens rettigheder](group_group_settings_permissions.png)

Brug **Hvem kan invitere medlemmer og godkende anmodninger** til at vælge, om invitationer og medlemsanmodninger håndteres af **Alle medlemmer**, **Moderatorer og gruppeadmins** eller **Kun gruppeadmins**. Når moderatorer må invitere medlemmer, kan de også fjerne medlemmer og annullere afventende invitationer (kun admins kan fjerne admins eller moderatorer).

Andre rettigheder styrer, om medlemmer kan:

- Invitere gæster
- Give alle i gruppen besked om en tråd eller ved `@mentioning` af gruppen (oprettere af en afstemning kan altid invitere og give vælgere besked om afstemninger, de selv starter)
- Oprette undergrupper
- Starte og administrere diskussioner
- Oprette og administrere tags
- Redigere eller slette kommentarer, hvor indstillingen tillader det
- Starte forslag og afstemninger
- Oprette skabeloner til diskussioner og afstemninger

I grupper, der ikke er hemmelige, kan admins også tillade personer, der ikke er medlemmer, at starte diskussioner. En person, der starter en diskussion uden at være medlem, bliver gæst i den pågældende tråd, men bliver ikke medlem af gruppen og får ikke adgang til andre private diskussioner.

Indstillingen **Administratorer kan redigere medlemmers kommentarer** giver admins mulighed for at redigere indhold skrevet af medlemmer. Aktivér kun denne indstilling, hvis din gruppe har aftalt, at admins skal kunne ændre medlemmers kommentarer.

<!-- translation-section: changing-roles -->

## Ændring af et medlems rolle

For at ændre nogens rolle skal du åbne fanen **Medlemmer** på gruppesiden, vælge et eller flere medlemmer ved at klikke på deres avatarer og vælge **Rolle → Admin**, **Moderator** eller **Medlem**. En gruppe skal beholde mindst én admin.

Admins og moderatorer kan også vælge deres egen avatar og åbne **Rolle** for at skifte til en lavere rolle. I en undergruppe, der ikke er hemmelig, kan en hovedgruppeadmin, der melder sig ind i undergruppen, vælge sin egen avatar og vælge **Rolle → Admin** for at blive undergruppeadmin.
