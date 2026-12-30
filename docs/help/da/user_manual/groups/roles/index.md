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
  introduction: ba63721402a6317f
  group-admin: ab1104097ec1ff30
  moderator: 95bb47af564c85bd
  member: 86df921ca54f735e
  thread-admin: 01ce09443db776d6
  guest: 6f071211f402ec08
  comparing-roles: d1f02bd4ddda28a3
  changing-roles: ef03676edd20f5e7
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

# Grupperoller

Grupper har tre medlemsroller: **gruppeadmin**, **moderator** og **medlem**. Enkelte diskussioner og afstemninger kan også involvere **trådadmins** (som administrerer en enkelt tråd) og **gæster** (ikke-medlemmer inviteret til en bestemt tråd eller afstemning). Roller giver dig mulighed for at dele ansvaret for facilitering og moderation uden at give alle fuld administrativ kontrol over gruppen.

Brug [Gruppetilladelser](/en/user_manual/groups/settings/permissions) sammen med roller til at indstille, hvad almindelige medlemmer kan gøre, og om moderatorer kan administrere medlemskaber.

<!-- translation-section: group-admin -->

## Gruppeadmin

Gruppeadmins har fuld kontrol over gruppen: profil, privatliv, tilladelser, funktioner, abonnementer, roller, fjernelse af medlemmer, e-mailadresser i medlemslisten, stemmevægte, delegerede vælgere, undergrupper, chatintegrationer, dataeksport og sletning af gruppen. Admins i hovedgruppen administrerer også organisationens kategoritags.

Gruppeadmins har også alle moderator- og trådadmin-rettigheder i hver tråd og afstemning i gruppen. Vi anbefaler at have mindst to gruppeadmins, så der altid er nogen, der kan administrere gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer håndterer den daglige facilitering og moderation i hele gruppen. De har **trådadmin**-adgang til hver tråd og afstemning i gruppen og kan altid starte diskussioner og afstemninger, give alle i gruppen besked, invitere gæster (når gruppens abonnement understøtter gæster), oprette tags, mens de tagger indhold, samt oprette, redigere, skjule eller slette brugerdefinerede diskussions- og afstemningsskabeloner – også når disse tilladelser er slået fra for medlemmer.

Moderatorer kan ikke redigere gruppeindstillinger, privatliv, tilladelser, roller, abonnementer, delegerede vælgere, stemmevægte eller chatintegrationer; se medlemmers e-mailadresser; gensende afventende invitationer; eksportere eller slette gruppen; ændre rækkefølgen på skabeloner eller skjule indbyggede standardskabeloner til afstemninger; eller omdøbe, ændre farve på, flette eller slette kategoritags. Moderatorer kan heller ikke oprette undergrupper, medmindre [Medlemmer kan oprette undergrupper](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) er aktiveret, og moderatorer i hovedgruppen har ingen udvidet adgang i undergrupper.

Moderatorer kan kassere, gendanne eller permanent slette enhver kommentar i en ulåst tråd. De kan kun redigere en anden persons kommentar, når [Admins kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er aktiveret.

Under [Hvem kan invitere medlemmer og godkende anmodninger](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) kan gruppeadmins også give moderatorer tilladelse til at invitere personer, gennemgå anmodninger om medlemskab, fjerne almindelige medlemmer og annullere afventende invitationer. Kun gruppeadmins kan fjerne gruppeadmins eller andre moderatorer.

<!-- translation-section: member -->

## Medlem

Medlemmer læser, kommenterer og stemmer i gruppens tråde og afstemninger. Brug [Gruppetilladelser](/en/user_manual/groups/settings/permissions) til at styre, hvad medlemmer kan oprette eller administrere, såsom at starte diskussioner, starte afstemninger, give alle i gruppen besked, invitere gæster eller oprette tags og skabeloner.

<!-- translation-section: thread-admin -->

## Trådadmin

En **trådadmin** administrerer en enkelt diskussion eller afstemning uden at have en rolle på gruppeniveau. Når du starter en tråd, bliver du trådadmin for den tråd, og gruppeadmins, moderatorer eller eksisterende trådadmins kan gøre andre deltagere til trådadmin fra trådens medlemsliste.

Trådadmins kan ændre trådindstillinger, fastgøre, flytte, låse, låse op for eller slette tråden, flytte indhold mellem tråde, de administrerer, fjerne gæster, administrere afstemninger i tråden samt kassere, gendanne eller permanent slette kommentarer i den (og redigere andre personers kommentarer, når [Admins kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er aktiveret).

Hvis du kun ønsker, at nogen skal facilitere en bestemt diskussion eller afstemning i stedet for hele gruppen, skal du gøre dem til trådadmin i den tråd i stedet for moderator.

<!-- translation-section: guest -->

## Gæst

En **gæst** er en person uden for gruppen, som inviteres til en bestemt diskussion eller afstemning – eller som starter en diskussion, når [Ikke-medlemmer kan starte diskussioner](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) er aktiveret. At invitere gæster til en gruppetråd eller -afstemning kræver et abonnement, der understøtter gæsteadgang, og afhænger af [Medlemmer kan invitere gæster](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Gæster kan læse tråden (herunder tidligere kommentarer), skrive kommentarer og svar samt stemme i afstemninger, de er inviteret til (herunder åbne afstemninger, der er indstillet til at give stemmer til nye trådmedlemmer). Deres mulighed for at redigere eller permanent slette egne kommentarer følger gruppens kommentartilladelser.

Gæster bliver ikke gruppemedlemmer, kan ikke se andre private tråde eller gruppens medlemsliste og kan ikke invitere personer, give hele gruppen besked, oprette tags eller starte afstemninger (medmindre de gøres til trådadmin i tråden). Gruppeadmins, moderatorer og trådadmins kan til enhver tid fjerne en gæst fra en tråd. Se [Inviter personer til en diskussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Sammenligning af roller

| Mulighed | Gruppeadmin | Moderator | Medlem | Gæst |
| --- | --- | --- | --- | --- |
| Redigere gruppeindstillinger, roller, fakturering, stemmevægte, delegerede, chatintegrationer eller eksportere og slette gruppen | Altid | Nej | Nej | Nej |
| Omdøbe, ændre farve på, flette eller slette kategoritags | Hovedgruppeadmin | Nej | Nej | Nej |
| Oprette undergrupper | Altid | Kan indstilles i [Gruppetilladelser](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Kan indstilles i [Gruppetilladelser](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Nej |
| Fjerne gruppeadmins eller moderatorer | Altid | Nej | Nej | Nej |
| Fjerne almindelige medlemmer og annullere afventende invitationer | Altid | Når de må invitere medlemmer | Kun egne afventende invitationer | Nej |
| Invitere medlemmer og gennemgå anmodninger om medlemskab | Altid | Kan indstilles i [Gruppetilladelser](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Kan indstilles i [Gruppetilladelser](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Nej |
| Fastgøre, flytte, låse eller slette tråde, administrere afstemninger samt kassere eller slette kommentarer | Altid | Altid | Kun trådadmins (inkl. tråde, du starter) | Kun trådadmins |
| Redigere en anden persons kommentarer | Når [Admins kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er slået til | Når [Admins kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er slået til | Kun trådadmins, når indstillingen er slået til | Kun trådadmins, når indstillingen er slået til |
| Starte tråde og afstemninger, give alle i gruppen besked, invitere gæster, oprette tags og brugerdefinerede skabeloner | Altid | Altid | Kan indstilles i [Gruppetilladelser](/en/user_manual/groups/settings/permissions) | Nej (undtagen afstemninger som trådadmin) |
| Læse, kommentere og stemme | Alle gruppens tråde og afstemninger | Alle gruppens tråde og afstemninger | Alle gruppens tråde og afstemninger | Kun inviterede tråde og afstemninger |

<!-- translation-section: changing-roles -->

## Skift et medlems rolle

For at ændre nogens rolle skal du åbne fanen **Medlemmer** på gruppesiden, vælge **Handlinger** (eller klikke på medlemmernes avatarer), vælge et eller flere medlemmer og vælge **Rolle → Admin**, **Moderator** eller **Medlem**. En gruppe skal beholde mindst én gruppeadmin.

Gruppeadmins og moderatorer kan også vælge sig selv og åbne **Rolle** for at træde ned til en lavere rolle. I en ikke-hemmelig undergruppe kan en hovedgruppeadmin, der melder sig ind i undergruppen, vælge sig selv og vælge **Rolle → Admin** for at blive undergruppeadmin.
