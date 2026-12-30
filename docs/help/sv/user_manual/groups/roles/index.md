---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: f2111a086f4bc3e8
  group-admin: 49b3e10e033523ee
  moderator: b2c6adb466ae9f4b
  member: f8905d2a0b31d5ce
  thread-admin: f76f1a149f437362
  guest: cdac9e491c30842d
  comparing-roles: 4a60514dda958ef3
  changing-roles: 84ebf62c35aff3ad
title: Roller
title_source: c25337055464f8d3
title_generated: 4c5811fcb4a6d2d1
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Grupproller

Grupper har tre medlemsroller: **gruppadmin**, **moderator** och **medlem**. Enskilda diskussioner och omröstningar kan också ha **trådadmins** (som hanterar en enskild tråd) och **gäster** (icke-medlemmar som bjuds in till en specifik tråd eller omröstning). Roller gör det möjligt att dela på ansvaret för facilitering och moderering utan att ge alla full administrativ kontroll över gruppen.

Använd [Gruppbehörigheter](/en/user_manual/groups/settings/permissions) tillsammans med roller för att ställa in vad vanliga medlemmar kan göra och om moderatorer kan hantera medlemskap.

<!-- translation-section: group-admin -->

## Gruppadmin

Gruppadmins har full kontroll över gruppen: profil, integritet, behörigheter, funktioner, prenumerationer, roller, borttagning av medlemmar, e-postadresser i medlemslistan, röstvikter, delegerade väljare, undergrupper, chattintegrationer, dataexport och radering av gruppen. Admins i huvudgruppen hanterar även organisationens kategoritaggar.

Gruppadmins har dessutom alla moderator- och trådadmin-behörigheter i varje tråd och omröstning i gruppen. Vi rekommenderar att ni har minst två gruppadmins så att någon alltid kan hantera gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer sköter den dagliga faciliteringen och modereringen i hela gruppen. De har **trådadmin**-behörighet i varje tråd och omröstning i gruppen och kan alltid starta diskussioner och omröstningar, avisera alla i gruppen, bjuda in gäster (när gruppens plan stöder gäster), skapa taggar när de taggar objekt samt skapa, redigera, dölja eller radera anpassade diskussions- och omröstningsmallar – även när dessa behörigheter är avstängda för medlemmar.

Moderatorer kan inte redigera gruppinställningar, integritet, behörigheter, roller, prenumerationer, delegerade väljare, röstvikter eller chattintegrationer; se medlemmars e-postadresser; skicka om väntande inbjudningar; exportera eller radera gruppen; ändra ordning på mallar eller dölja inbyggda standardmallar för omröstningar; eller byta namn på, ändra färg på, slå ihop eller radera kategoritaggar. Moderatorer kan inte heller skapa undergrupper om inte [Medlemmar kan skapa undergrupper](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) är aktiverat, och moderatorer i huvudgruppen har inga utökade behörigheter i undergrupper.

Moderatorer kan kasta, återställa eller permanent radera vilken kommentar som helst i en olåst tråd. De kan bara redigera någon annans kommentar när [Admins kan redigera medlemmars kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) är aktiverat.

Under [Vem som kan bjuda in medlemmar och godkänna förfrågningar](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) kan gruppadmins även tillåta moderatorer att bjuda in personer, granska medlemsansökningar, ta bort vanliga medlemmar och avbryta väntande inbjudningar. Endast gruppadmins kan ta bort gruppadmins eller andra moderatorer.

<!-- translation-section: member -->

## Medlem

Medlemmar läser, kommenterar och röstar i gruppens trådar och omröstningar. Använd [Gruppbehörigheter](/en/user_manual/groups/settings/permissions) för att styra vad medlemmar kan skapa eller hantera, till exempel att starta diskussioner, starta omröstningar, avisera alla i gruppen, bjuda in gäster eller skapa taggar och mallar.

<!-- translation-section: thread-admin -->

## Trådadmin

En **trådadmin** hanterar en enskild diskussion eller omröstning utan att ha en roll för hela gruppen. När du startar en tråd blir du trådadmin för den tråden, och gruppadmins, moderatorer eller befintliga trådadmins kan utse andra deltagare till trådadmin via trådens medlemslista.

Trådadmins kan ändra trådinställningar, fästa, flytta, låsa, låsa upp eller radera tråden, flytta objekt mellan trådar som de administrerar, ta bort gäster, hantera omröstningar i tråden samt kasta, återställa eller permanent radera kommentarer i den (och redigera andras kommentarer när [Admins kan redigera medlemmars kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) är aktiverat).

Om du bara vill att någon ska facilitera en specifik diskussion eller omröstning i stället för hela gruppen, gör personen till trådadmin för den tråden i stället för moderator.

<!-- translation-section: guest -->

## Gäst

En **gäst** är någon utanför gruppen som bjuds in till en specifik diskussion eller omröstning – eller som startar en diskussion när [Icke-medlemmar kan starta diskussioner](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) är aktiverat. För att bjuda in gäster till en grupptråd eller omröstning krävs en plan som stöder gäståtkomst, och det beror på inställningen [Medlemmar kan bjuda in gäster](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Gäster kan läsa tråden (inklusive tidigare kommentarer), skriva kommentarer och svar samt rösta i omröstningar som de är inbjudna till (inklusive öppna omröstningar som är inställda på att ge röster till nya deltagare i tråden). Deras möjlighet att redigera eller permanent radera sina egna kommentarer följer gruppens kommentarbehörigheter.

Gäster blir inte gruppmedlemmar, kan inte se andra privata trådar eller gruppens medlemslista och kan inte bjuda in personer, avisera hela gruppen, skapa taggar eller starta omröstningar (om de inte utses till trådadmin för den tråden). Gruppadmins, moderatorer och trådadmins kan ta bort en gäst från en tråd när som helst. Se [Bjuda in personer till en diskussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Jämförelse av roller

| Behörighet | Gruppadmin | Moderator | Medlem | Gäst |
| --- | --- | --- | --- | --- |
| Redigera gruppinställningar, roller, fakturering, röstvikter, ombud, chattintegrationer eller exportera och radera gruppen | Alltid | Nej | Nej | Nej |
| Byta namn på, ändra färg på, slå ihop eller radera kategoritaggar | Huvudgruppens admin | Nej | Nej | Nej |
| Skapa undergrupper | Alltid | Kan ställas in i [Gruppbehörigheter](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Kan ställas in i [Gruppbehörigheter](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Nej |
| Ta bort gruppadmins eller moderatorer | Alltid | Nej | Nej | Nej |
| Ta bort vanliga medlemmar och avbryta väntande inbjudningar | Alltid | När behörighet att bjuda in medlemmar är aktiverad | Endast egna väntande inbjudningar | Nej |
| Bjuda in medlemmar och granska medlemsansökningar | Alltid | Kan ställas in i [Gruppbehörigheter](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Kan ställas in i [Gruppbehörigheter](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Nej |
| Fästa, flytta, låsa eller radera trådar, hantera omröstningar samt kasta eller radera kommentarer | Alltid | Alltid | Endast trådadmins (inklusive trådar du startar) | Endast trådadmins |
| Redigera någon annans kommentarer | När [Admins kan redigera medlemmars kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) är på | När [Admins kan redigera medlemmars kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) är på | Endast trådadmins, när inställningen är på | Endast trådadmins, när inställningen är på |
| Starta trådar och omröstningar, avisera alla i gruppen, bjuda in gäster, skapa taggar och anpassade mallar | Alltid | Alltid | Kan ställas in i [Gruppbehörigheter](/en/user_manual/groups/settings/permissions) | Nej (förutom omröstningar som trådadmin) |
| Läsa, kommentera och rösta | Alla trådar och omröstningar i gruppen | Alla trådar och omröstningar i gruppen | Alla trådar och omröstningar i gruppen | Endast inbjudna trådar och omröstningar |

<!-- translation-section: changing-roles -->

## Ändra en medlems roll

För att ändra någons roll öppnar du fliken **Medlemmar** på gruppsidan, väljer **Åtgärder** (eller klickar på medlemmarnas profilbilder), markerar en eller flera medlemmar och väljer **Roll → Admin**, **Moderator** eller **Medlem**. En grupp måste alltid ha minst en gruppadmin.

Gruppadmins och moderatorer kan också markera sig själva och öppna **Roll** för att byta till en lägre roll. I en undergrupp som inte är hemlig kan en admin i huvudgruppen som går med i undergruppen markera sig själv och välja **Roll → Admin** för att bli undergruppadmin.
