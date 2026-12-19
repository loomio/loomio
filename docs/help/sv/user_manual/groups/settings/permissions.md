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
  introduction: 5e41f2b36177f6aa
  group-admin: be15adca42f882d4
  moderator: ff51cc39ac965599
  member: 692c82d99d549fdf
  comparing-roles: b4bd81c47158ebc4
  group-permissions: 714edf9b9fb7a22f
  changing-roles: 88ad4fc68032a571
title: Roller och behörigheter
title_source: 17060310ffb1e91b
title_generated: 6d88ebfe8ee0551a
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Roller och behörigheter

Grupper har tre roller: **admin**, **moderator** och **medlem**.

<!-- translation-section: group-admin -->

## Admin

Admins har full kontroll över gruppen: inställningar, integritet, behörigheter, roller, prenumerationer, e-postadresser i medlemslistan, röstvikter, chattbottar, dataexport och borttagning.

Vi rekommenderar att ni har minst två admins så att någon alltid kan hantera gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer kan alltid starta trådar och omröstningar, skicka tillkännagivanden, bjuda in gäster, skapa taggar och mallar samt redigera, flytta, fästa, stänga eller ta bort valfri tråd, kommentar eller omröstning i gruppen – även när dessa behörigheter är avstängda för medlemmar.

Moderatorer kan inte redigera gruppinställningar, se medlemmars e-postadresser, ställa in röstvikter, hantera fakturering, exportera eller ta bort gruppen eller göra andra personer till admins eller moderatorer.

Under **Behörigheter** nedan kan admins också tillåta moderatorer att bjuda in personer, granska förfrågningar om att gå med och ta bort medlemmar. Bara admins kan ta bort admins eller andra moderatorer.

<!-- translation-section: member -->

## Medlem

Medlemmar läser, kommenterar och röstar i gruppens trådar och omröstningar. Använd behörighetsinställningarna nedan för att styra vad medlemmar kan skapa eller hantera.

<!-- translation-section: comparing-roles -->

## Jämför roller

| Möjlighet | Admin | Moderator | Medlem |
| --- | --- | --- | --- |
| Redigera gruppinställningar, roller, fakturering, röstvikter, chattbottar samt exportera och ta bort gruppen | Alltid | Nej | Nej |
| Ta bort admins eller moderatorer | Alltid | Nej | Nej |
| Ta bort medlemmar och avbryta väntande inbjudningar | Alltid | När moderatorer får bjuda in medlemmar | Endast egna inbjudningar |
| Bjuda in medlemmar och godkänna förfrågningar om att gå med | Alltid | Kan ställas in nedan | Kan ställas in nedan |
| Redigera, flytta, fästa, stänga eller ta bort valfri tråd, kommentar eller omröstning | Alltid | Alltid | Endast egna trådar |
| Starta trådar och omröstningar, skicka tillkännagivanden, bjuda in gäster, skapa taggar och mallar | Alltid | Alltid | Kan ställas in nedan |
| Läsa, kommentera och rösta i gruppens trådar och omröstningar | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppbehörigheter

Öppna **Inställningar** på gruppsidan och välj **Behörigheter** för att styra vem som kan bjuda in medlemmar, vad medlemmar kan göra och (för grupper som inte är hemliga) om personer som inte är medlemmar kan starta diskussioner.

![Gruppens behörighetsinställningar](group_group_settings_permissions.png)

Använd **Vem kan bjuda in medlemmar och godkänna förfrågningar** för att välja om inbjudningar och förfrågningar om att gå med ska hanteras av **Alla medlemmar**, **Moderatorer och gruppadmins** eller **Endast gruppadmins**. När moderatorer har tillåtelse att bjuda in medlemmar kan de också ta bort medlemmar och avbryta väntande inbjudningar (bara admins kan ta bort admins eller moderatorer).

Andra behörigheter styr om medlemmar kan:

- Bjuda in gäster
- Meddela alla i gruppen om en tråd eller genom att använda `@mentioning` för gruppen (skapare av omröstningar kan alltid bjuda in och meddela väljare i omröstningar de startar)
- Skapa undergrupper
- Starta och hantera diskussioner
- Skapa och hantera taggar
- Redigera eller ta bort kommentarer där inställningen tillåter det
- Starta förslag och omröstningar
- Skapa mallar för diskussioner och omröstningar

För grupper som inte är hemliga kan admins också tillåta personer som inte är medlemmar att starta diskussioner. Den som startar en diskussion utan att vara medlem blir gäst i den tråden, men blir inte medlem i gruppen och får inte tillgång till andra privata diskussioner.

Inställningen **Administratörer kan redigera medlemmars kommentarer** låter admins redigera innehåll som medlemmar har skrivit. Aktivera den bara om din grupp har kommit överens om att admins ska kunna ändra medlemmars kommentarer.

<!-- translation-section: changing-roles -->

## Ändra en medlems roll

För att ändra någons roll öppnar du fliken **Medlemmar** på gruppsidan, markerar en eller flera medlemmar genom att klicka på deras avatarer och väljer **Roll → Admin**, **Moderator** eller **Medlem**. En grupp måste ha kvar minst en admin.

Admins och moderatorer kan också markera sin egen avatar och öppna **Roll** för att gå ner till en lägre roll. I en undergrupp som inte är hemlig kan en admin i huvudgruppen som går med i undergruppen markera sin egen avatar och välja **Roll → Admin** för att bli admin i undergruppen.
