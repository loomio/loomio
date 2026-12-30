---
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: b5f103cbe1869e5d
  who-can-invite-members-and-approve-requests: 5f0174ea7bbaf1b2
  members-can-invite-guests: 2036aa87113301e1
  members-can-notify-everyone-in-the-group: b15dc65b31df7f9a
  members-can-create-subgroups: a6d4ce1f5eb15d0e
  members-can-start-new-discussions: dfd8f0f6000c0e8a
  non-members-can-start-discussions: ddce309d95ec80c3
  members-can-manage-discussions-and-comments: bc190705616fb158
  members-can-create-tags: eaaeeef88ff21cad
  members-can-edit-their-own-comments: b4bccd0d9cadf820
  members-can-delete-their-own-comments: f8ee76fbb0965464
  members-can-start-polls: 97df5abd429b6803
  members-can-create-templates: c338e6218ae12b60
  admins-can-edit-members-comments: 42de265d932cd2ea
  parent-group-members-can-see-private-threads: dd228de3ac1bb7e4
title: Behörigheter
title_source: abccc78cc93c0793
title_generated: 660fce7024400a85
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Gruppbehörigheter

Gruppbehörigheter styr vem som kan bjuda in medlemmar, vad medlemmar kan skapa eller hantera och (för grupper som inte är hemliga) om icke-medlemmar kan starta diskussioner. På gruppsidan öppnar du **Inställningar** och väljer **Behörigheter**.

![Inställningar för gruppbehörigheter](group_group_settings_permissions.png)

Gruppadmins behåller alltid full hanteringsåtkomst, och moderatorer behåller alltid åtkomst till facilitering och trådmoderering. Se [Grupproller](/en/user_manual/groups/roles) för att jämföra rollerna **gruppadmin**, **moderator**, **medlem**, **trådadmin** och **gäst**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Vem som kan bjuda in medlemmar och godkänna förfrågningar

Styr vem som kan bjuda in nya personer till gruppen, dela eller återställa den återanvändbara inbjudningslänken till gruppen samt godkänna, avslå eller ignorera medlemsförfrågningar:

- **Endast gruppadmins:** Endast gruppadmins kan bjuda in medlemmar och granska medlemsförfrågningar.
- **Moderatorer och gruppadmins:** Moderatorer kan också bjuda in medlemmar, granska medlemsförfrågningar, ta bort vanliga medlemmar och avbryta väntande inbjudningar. Endast gruppadmins kan ta bort gruppadmins eller andra moderatorer, skicka om väntande inbjudningar eller visa leveranshistorik för inbjudningar.
- **Alla medlemmar:** Alla medlemmar kan bjuda in nya personer, granska medlemsförfrågningar och avbryta väntande inbjudningar som de själva har skickat. Moderatorer kan också ta bort vanliga medlemmar och avbryta vilken väntande inbjudan som helst.

Se [Medlemmar](/en/user_manual/groups/member_management) för arbetsflöden kring inbjudningar och medlemsförfrågningar.

<!-- translation-section: members-can-invite-guests -->

## Medlemmar kan bjuda in gäster

Tillåter medlemmar att bjuda in personer utanför gruppen som gäster till specifika diskussioner eller omröstningar när gruppens plan har stöd för gäståtkomst. Gäster kan bara delta i de trådar eller omröstningar de har bjudits in till och kan inte se andra privata diskussioner i gruppen.

Gruppadmins och moderatorer kan alltid bjuda in gäster när planen har stöd för det. Se [Gäst](/en/user_manual/groups/roles#guest) och [Bjuda in deltagare till en diskussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Medlemmar kan meddela alla i gruppen

Tillåter medlemmar att meddela alla i gruppen när de startar eller redigerar en diskussion, använder **Bjud in deltagare** i en tråd eller använder `@mentioning` för gruppen i en kommentar. Gruppadmins och moderatorer kan alltid meddela gruppen.

Den här inställningen gäller inte för omröstningar: alla som kan starta en omröstning kan bjuda in och meddela väljare i den omröstningen.

<!-- translation-section: members-can-create-subgroups -->

## Medlemmar kan skapa undergrupper

Endast tillgängligt i huvudgrupper. Tillåter medlemmar och moderatorer att skapa nya undergrupper under huvudgruppen och bli gruppadmins för de undergrupper de skapar. När inställningen är avstängd kan endast huvudgruppens admins skapa undergrupper. Se [Undergrupper](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Medlemmar kan starta nya diskussioner

Tillåter medlemmar att starta nya diskussioner i gruppen och flytta in trådar till gruppen från andra ställen. När inställningen är avstängd kan endast gruppadmins och moderatorer starta nya diskussioner, medan medlemmar fortfarande kan läsa, kommentera och rösta i befintliga trådar.

<!-- translation-section: non-members-can-start-discussions -->

## Icke-medlemmar kan starta diskussioner

Endast tillgängligt i öppna och stängda grupper (inte tillgängligt för hemliga grupper). Tillåter inloggade Loomio-användare utanför gruppen att starta en diskussion med hjälp av en av gruppens diskussionsmallar. Den som skickar in går med i den tråden som gäst utan att bli gruppmedlem eller få åtkomst till andra privata diskussioner. Se [Samla in privata bidrag](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Medlemmar kan hantera diskussioner och kommentarer

Tillåter medlemmar att redigera titel och kontext för alla olåsta diskussioner i gruppen, lägga till eller ta bort kategoritaggar på trådar, kommentarer, omröstningar eller slutsatser samt dela eller redigera slutsatser för stängda omröstningar.

Att fästa, flytta, låsa, låsa upp eller radera trådar, ändra trådinställningar, flytta innehåll mellan trådar samt kasta eller radera andras kommentarer är fortfarande begränsat till gruppadmins, moderatorer och [trådadmins](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Medlemmar kan skapa taggar

Tillåter medlemmar att skapa nya kategoritaggar när de taggar trådar, omröstningar, slutsatser eller kommentarer. När inställningen är avstängd kan medlemmar endast använda befintliga organisationstaggar och standardtaggar från gruppens mallar, medan gruppadmins och moderatorer fortfarande kan skapa taggar när de taggar.

Att byta namn på, ändra färg på, slå ihop och radera organisationstaggar är alltid begränsat till huvudgruppens admins. Se [Kategoritaggar](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Medlemmar kan redigera sina egna kommentarer

Tillåter medlemmar att när som helst redigera sina egna kommentarer i olåsta trådar, med en ändringshistorik för varje ändring. Stäng av detta om din grupp vill att kommentarer ska förbli oförändrade efter att de har publicerats. Se [Kommentarer](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Medlemmar kan radera sina egna kommentarer

Tillåter medlemmar att permanent radera sina egna kastade kommentarer när ingen har svarat på dem. Även när inställningen är avstängd kan medlemmar fortfarande kasta och återställa sina egna kommentarer, och gruppadmins, moderatorer och trådadmins kan permanent radera alla kastade kommentarer utan svar. Se [Kommentarer](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Medlemmar kan starta omröstningar

Tillåter medlemmar att starta förslag och omröstningar i gruppdiskussioner eller direkt i gruppen. Gruppadmins, moderatorer och trådadmins (i sina egna trådar) kan alltid starta omröstningar.

<!-- translation-section: members-can-create-templates -->

## Medlemmar kan skapa mallar

Låter medlemmar skapa diskussions- och omröstningsmallar – inklusive att spara en befintlig diskussion eller omröstning som en mall – samt redigera, dölja eller ta bort mallar som de själva har skapat. Gruppadmins och moderatorer kan alltid skapa och hantera anpassade mallar, medan endast gruppadmins kan ändra ordning på mallar eller dölja inbyggda standardmallar för omröstningar. Se [Diskussionsmallar](/en/user_manual/discussions/templates) och [Omröstningsmallar](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Admins kan redigera medlemmars kommentarer

Låter gruppadmins, moderatorer och trådadmins redigera kommentarer skrivna av andra i olåsta trådar, där varje ändring sparas i kommentarens redigeringshistorik. Stäng av den här inställningen om din grupp är överens om att endast den ursprungliga författaren ska kunna redigera sin kommentarstext.

Även när inställningen är avstängd kan gruppadmins, moderatorer och trådadmins fortfarande kasta, återställa eller ta bort kommentarer.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Medlemmar i huvudgruppen kan se privata trådar

Tillgänglig i undergrupper med sekretessinställningen **Stängd** eller **Synlig för huvudgruppen**. Låter medlemmar i huvudgruppen läsa undergruppens privata trådar och omröstningar utan att gå med i undergruppen. Läsare från huvudgruppen blir inte medlemmar i undergruppen och får inte rätt att kommentera eller rösta om de inte bjuds in. Se [Undergrupper](/en/user_manual/groups/subgroups#permissions).
