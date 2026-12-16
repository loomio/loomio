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
  introduction: 4df477e818561d71
  group-admin: 4a4c1ba77d3447ff
  moderator: 62d298dab99d4c8c
  member: 22de8c1e22be284e
  comparing-roles: 6bc92297c3a296d4
  group-permissions: a400926cbc9b6510
  changing-roles: 61bbc614d6b432dd
title: Roller og rettigheder
title_source: 17060310ffb1e91b
title_generated: e843f5a3aaa4f283
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Roller og rettigheder

Grupper har tre medlemsroller: **gruppeadmin**, **moderator** og **medlem**. Roller og rettigheder fungerer sammen, så du kan dele opgaver med facilitering og moderation uden at give alle fuld administrativ kontrol.

<!-- translation-section: group-admin -->

## Gruppeadmin

Gruppeadmins har fuld kontrol over gruppen, herunder dens profil, privatliv, rettigheder, abonnementer, medlemsroller, fjernelse af admins eller moderatorer, e-mailadresser i medlemsoversigten, stemmevægte, chatbots, dataeksport og sletning. Gruppeadmins kan også udføre alle handlinger, som moderatorer og medlemmer har adgang til.

Vi anbefaler at have mindst to gruppeadmins, så der altid er nogen, der kan administrere gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer faciliterer daglige diskussioner og beslutninger i hele gruppen. En moderator har **trådadmin**-rettigheder i alle tråde og afstemninger i gruppen og kan altid starte tråde, starte afstemninger, sende meddelelser, invitere gæster, oprette tags og oprette skabeloner – også når disse rettigheder er slået fra for almindelige medlemmer.

Moderatorer kan ikke ændre gruppeindstillinger eller rettigheder, ændre andres roller, fjerne gruppeadmins eller andre moderatorer, se medlemmers e-mailadresser i oversigten, indstille gruppens stemmevægte, administrere fakturering eller eksportere eller slette gruppen. De fleste handlinger til fjernelse af indhold i tråde og afstemninger kasserer elementer i stedet for at slette dem permanent, så risikoen ved moderation holdes lav.

Som standard kan kun gruppeadmins invitere nye medlemmer, godkende medlemsanmodninger og fjerne medlemmer. Gruppeadmins kan give moderatorer (eller alle medlemmer) tilladelse til at håndtere invitationer og medlemsanmodninger i rettighedsindstillingerne nedenfor. Når moderatorer har denne rettighed, kan de også fjerne almindelige medlemmer og annullere afventende invitationer.

Hvis du kun vil have nogen til at administrere en enkelt diskussion eller afstemning i stedet for hele gruppen, skal du gøre dem til **trådadmin** i den pågældende tråd i stedet for gruppemoderator.

<!-- translation-section: member -->

## Medlem

Medlemmer deltager i diskussioner, kommentarer og afstemninger. Hvad medlemmer kan oprette eller administrere – såsom at starte tråde, starte afstemninger, redigere diskussioner eller sende meddelelser – styres af rettighedsindstillingerne nedenfor.

<!-- translation-section: comparing-roles -->

## Sammenligning af roller

| Mulighed | Gruppeadmin | Moderator | Medlem |
| --- | --- | --- | --- |
| Administrere gruppeindstillinger, privatliv, rettigheder, roller, fakturering, chatbots, stemmevægte eller eksportere og slette gruppen | Altid | Nej | Nej |
| Fjerne gruppeadmins eller moderatorer | Altid | Nej | Nej |
| Fjerne almindelige medlemmer og annullere afventende invitationer | Altid | Når de må invitere medlemmer | Kun egne invitationer |
| Invitere medlemmer og godkende medlemsanmodninger | Altid | Kan indstilles nedenfor | Kan indstilles nedenfor |
| Moderere enhver tråd, kommentar eller afstemning i gruppen (trådadmin overalt) | Altid | Altid | Kun egne tråde |
| Starte tråde og afstemninger, sende meddelelser, tilføje gæster, oprette tags og skabeloner | Altid | Altid | Kan indstilles nedenfor |
| Læse, kommentere og stemme i gruppens tråde og afstemninger | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppens rettigheder

Åbn **Indstillinger** på gruppesiden, og vælg **Rettigheder** for at styre, hvem der kan invitere medlemmer, hvad almindelige medlemmer kan gøre, og (for grupper, der ikke er hemmelige) om personer, der ikke er medlemmer, kan starte diskussioner.

![Indstillinger for gruppens rettigheder](group_group_settings_permissions.png)

Brug **Hvem kan invitere medlemmer og godkende anmodninger** til at vælge, om invitationer og medlemsanmodninger håndteres af **Alle medlemmer**, **Moderatorer og gruppeadmins** eller **Kun gruppeadmins**. Når moderatorer må invitere medlemmer, kan de også fjerne almindelige medlemmer og annullere afventende invitationer (kun gruppeadmins kan fjerne gruppeadmins eller moderatorer).

Andre rettigheder styrer, om almindelige medlemmer kan:

- Invitere gæster
- Sende meddelelser
- Oprette undergrupper
- Starte og administrere diskussioner
- Oprette og administrere tags
- Redigere eller slette kommentarer, hvor indstillingen tillader det
- Starte forslag og afstemninger
- Oprette skabeloner til diskussioner og afstemninger

I grupper, der ikke er hemmelige, kan gruppeadmins også tillade personer, der ikke er medlemmer, at starte diskussioner. En person, der starter en diskussion uden at være medlem, bliver gæst i den pågældende tråd, men bliver ikke medlem af gruppen og får ikke adgang til andre private diskussioner.

Indstillingen **Administratorer kan redigere medlemmers kommentarer** giver gruppeadmins mulighed for at redigere indhold skrevet af medlemmer. Aktivér kun denne indstilling, hvis din gruppe har aftalt, at gruppeadmins skal kunne ændre medlemmers kommentarer.

<!-- translation-section: changing-roles -->

## Ændring af et medlems rolle

For at ændre nogens rolle skal du åbne fanen **Medlemmer** på gruppesiden, åbne handlingsmenuen ved siden af deres navn og vælge **Admin**, **Moderator** eller **Medlem** under **Rolle**.

Gruppeadmins og moderatorer kan også åbne deres egen handlingsmenu for at skifte til en lavere rolle. I en undergruppe, der ikke er hemmelig, kan en hovedgruppeadmin, der melder sig ind i undergruppen, åbne sin egen handlingsmenu og vælge **Admin** for at blive undergruppeadmin.
