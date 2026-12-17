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
  introduction: 7d7b689a38f0114a
  group-admin: 9568437ebb6a709d
  moderator: ff5d9adee3f00bdc
  member: 3667db3b28099cf7
  comparing-roles: 1c2c54825e38b09a
  group-permissions: 31b45eb43e06660c
  changing-roles: 818028f8834cd855
title: Roller och behörigheter
title_source: 17060310ffb1e91b
title_generated: 6d88ebfe8ee0551a
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Roller och behörigheter

Grupper har tre medlemsroller: **gruppadmin**, **moderator** och **medlem**. Roller och behörigheter samverkar så att ni kan dela på uppgifter kring facilitering och moderering utan att ge alla fullständig administrativ kontroll.

<!-- translation-section: group-admin -->

## Gruppadmin

Gruppadmins har full kontroll över gruppen, inklusive dess profil, integritet, behörigheter, prenumerationer, medlemsroller, att ta bort admins eller moderatorer, e-postadresser i medlemslistan, röstvikter, chattbottar, dataexport och borttagning. Gruppadmins kan också utföra alla åtgärder som är tillgängliga för moderatorer och medlemmar.

Vi rekommenderar att ni har minst två gruppadmins så att någon alltid kan hantera gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer underlättar dagliga diskussioner och beslutsfattande i hela gruppen. En moderator har behörighet som **trådadmin** i varje tråd och omröstning i gruppen, och kan alltid starta trådar, starta omröstningar, skicka tillkännagivanden, bjuda in gäster, skapa taggar och skapa mallar – även när dessa behörigheter är avstängda för vanliga medlemmar.

Moderatorer kan inte ändra gruppinställningar eller behörigheter, ändra andra personers roller, ta bort gruppadmins eller andra moderatorer, se medlemmars e-postadresser i medlemslistan, ställa in gruppens röstvikter, hantera fakturering eller exportera eller ta bort gruppen. De flesta åtgärder för att ta bort innehåll i trådar och omröstningar lägger bort objekt i stället för att radera dem permanent, vilket gör modereringen lågrisk.

Som standard kan bara gruppadmins bjuda in nya medlemmar, godkänna förfrågningar om att gå med och ta bort medlemmar. Gruppadmins kan tillåta moderatorer (eller alla medlemmar) att hantera inbjudningar och förfrågningar om att gå med i behörighetsinställningarna nedan. När moderatorer har den behörigheten kan de också ta bort vanliga medlemmar och avbryta väntande inbjudningar.

Om du bara vill att någon ska hantera en enskild diskussion eller omröstning i stället för hela gruppen, gör personen till **trådadmin** i den tråden i stället för moderator i gruppen.

<!-- translation-section: member -->

## Medlem

Medlemmar deltar i diskussioner, kommentarer och omröstningar. Vad medlemmar kan skapa eller hantera – till exempel att starta trådar, starta omröstningar, redigera diskussioner eller skicka tillkännagivanden – styrs av behörighetsinställningarna nedan.

<!-- translation-section: comparing-roles -->

## Jämför roller

| Möjlighet | Gruppadmin | Moderator | Medlem |
| --- | --- | --- | --- |
| Hantera gruppinställningar, integritet, behörigheter, roller, fakturering, chattbottar, röstvikter samt exportera och ta bort gruppen | Alltid | Nej | Nej |
| Ta bort gruppadmins eller moderatorer | Alltid | Nej | Nej |
| Ta bort vanliga medlemmar och avbryta väntande inbjudningar | Alltid | När moderatorer får bjuda in medlemmar | Endast egna inbjudningar |
| Bjuda in medlemmar och godkänna förfrågningar om att gå med | Alltid | Kan ställas in nedan | Kan ställas in nedan |
| Moderera valfri tråd, kommentar eller omröstning i gruppen (trådadmin överallt) | Alltid | Alltid | Endast egna trådar |
| Starta trådar och omröstningar, skicka tillkännagivanden, lägga till gäster, skapa taggar och mallar | Alltid | Alltid | Kan ställas in nedan |
| Läsa, kommentera och rösta i gruppens trådar och omröstningar | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Gruppbehörigheter

Öppna **Inställningar** på gruppsidan och välj **Behörigheter** för att styra vem som kan bjuda in medlemmar, vad vanliga medlemmar kan göra och (för grupper som inte är hemliga) om personer som inte är medlemmar kan starta diskussioner.

![Gruppens behörighetsinställningar](group_group_settings_permissions.png)

Använd **Vem kan bjuda in medlemmar och godkänna förfrågningar** för att välja om inbjudningar och förfrågningar om att gå med ska hanteras av **Alla medlemmar**, **Moderatorer och gruppadmins** eller **Endast gruppadmins**. När moderatorer har tillåtelse att bjuda in medlemmar kan de också ta bort vanliga medlemmar och avbryta väntande inbjudningar (bara gruppadmins kan ta bort gruppadmins eller moderatorer).

Andra behörigheter styr om vanliga medlemmar kan:

- Bjuda in gäster
- Skicka tillkännagivanden
- Skapa undergrupper
- Starta och hantera diskussioner
- Skapa och hantera taggar
- Redigera eller ta bort kommentarer där inställningen tillåter det
- Starta förslag och omröstningar
- Skapa mallar för diskussioner och omröstningar

För grupper som inte är hemliga kan gruppadmins också tillåta personer som inte är medlemmar att starta diskussioner. Den som startar en diskussion utan att vara medlem blir gäst i den tråden, men blir inte medlem i gruppen och får inte tillgång till andra privata diskussioner.

Inställningen **Administratörer kan redigera medlemmars kommentarer** låter gruppadmins redigera innehåll som medlemmar har skrivit. Aktivera den bara om din grupp har kommit överens om att gruppadmins ska kunna ändra medlemmars kommentarer.

<!-- translation-section: changing-roles -->

## Ändra en medlems roll

För att ändra någons roll öppnar du fliken **Medlemmar** på gruppsidan, öppnar åtgärdsmenyn bredvid personens namn och väljer **Admin**, **Moderator** eller **Medlem** under **Roll**.

Gruppadmins och moderatorer kan också öppna sin egen åtgärdsmeny för att gå ner till en lägre roll. I en undergrupp som inte är hemlig kan en admin i huvudgruppen som går med i undergruppen öppna sin egen åtgärdsmeny och välja **Admin** för att bli admin i undergruppen.
