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
  introduction: 32d74d11104ffb3b
  group-admin: 39f220347ac82229
  moderator: 461d0b5d947f5774
  member: f5f9492af282ef1d
  thread-admin: 3b5e052241abdd8b
  guest: 40a4b6a427b0ff4f
  comparing-roles: a3fcccfa4d6ca2ca
  changing-roles: 63a81ea41644a69e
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

Grupper har tre medlemskapsroller: **gruppeadmin**, **moderator** og **medlem**. Enkelte diskusjoner og avstemninger kan også involvere **trådadministratorer** (som administrerer én enkelt tråd) og **gjester** (ikke-medlemmer som er invitert til en bestemt tråd eller avstemning). Roller lar deg fordele fasilitering og moderering uten å gi alle full administrativ kontroll over gruppen.

Bruk [Gruppetillatelser](/en/user_manual/groups/settings/permissions) sammen med roller for å konfigurere hva vanlige medlemmer kan gjøre, og om moderatorer kan administrere medlemskap.

<!-- translation-section: group-admin -->

## Gruppeadmin

Gruppeadministratorer har full kontroll over gruppen: profil, personvern, tillatelser, funksjoner, abonnementer, roller, fjerning av medlemmer, e-postadresser i medlemslisten, stemmevekter, delegerte velgere, undergrupper, chat-integrasjoner, dataeksport og sletting av gruppen. Administratorer i hovedgruppen administrerer også organisasjonens kategoritagger.

Gruppeadministratorer har også alle moderator- og trådadmin-rettigheter i hver tråd og avstemning i gruppen. Vi anbefaler å ha minst to gruppeadministratorer slik at noen alltid kan administrere gruppen.

<!-- translation-section: moderator -->

## Moderator

Moderatorer håndterer daglig fasilitering og moderering på tvers av gruppen. De har tilgang som **trådadmin** i hver tråd og avstemning i gruppen, og kan alltid starte diskusjoner og avstemninger, varsle alle i gruppen, invitere gjester (når gruppens abonnement støtter gjester), opprette tagger mens de tagger elementer, og opprette, redigere, skjule eller slette egendefinerte diskusjons- og avstemningsmaler – selv når disse tillatelsene er slått av for medlemmer.

Moderatorer kan ikke redigere gruppeinnstillinger, personvern, tillatelser, roller, abonnementer, delegerte velgere, stemmevekter eller chat-integrasjoner; se medlemmers e-postadresser; sende ventende invitasjoner på nytt; eksportere eller slette gruppen; endre rekkefølgen på maler eller skjule innebygde standardmaler for avstemninger; eller gi nytt navn til, endre farge på, slå sammen eller slette kategoritagger. Moderatorer kan heller ikke opprette undergrupper med mindre [Medlemmer kan opprette undergrupper](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) er aktivert, og moderatorer i hovedgruppen har ingen utvidet tilgang i undergrupper.

Moderatorer kan forkaste, gjenopprette eller slette enhver kommentar permanent i en ulåst tråd. De kan bare redigere en annen persons kommentar når [Administratorer kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er aktivert.

Under [Hvem kan invitere medlemmer og godkjenne forespørsler](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) kan gruppeadministratorer også la moderatorer invitere personer, gjennomgå forespørsler om å bli med, fjerne vanlige medlemmer og avbryte ventende invitasjoner. Bare gruppeadministratorer kan fjerne gruppeadministratorer eller andre moderatorer.

<!-- translation-section: member -->

## Medlem

Medlemmer leser, kommenterer og stemmer i gruppens tråder og avstemninger. Bruk [Gruppetillatelser](/en/user_manual/groups/settings/permissions) for å styre hva medlemmer kan opprette eller administrere, som å starte diskusjoner, starte avstemninger, varsle alle i gruppen, invitere gjester eller opprette tagger og maler.

<!-- translation-section: thread-admin -->

## Trådadmin

En **trådadmin** administrerer én enkelt diskusjon eller avstemning uten å ha en rolle på gruppenivå. Når du starter en tråd, blir du trådadmin for den tråden, og gruppeadministratorer, moderatorer eller eksisterende trådadministratorer kan forfremme andre deltakere til trådadmin fra trådens medlemsliste.

Trådadministratorer kan endre trådinnstillinger, feste, flytte, låse, låse opp eller slette tråden, flytte elementer mellom tråder de administrerer, fjerne gjester, administrere avstemninger i tråden og forkaste, gjenopprette eller slette kommentarer permanent i den (og redigere andre personers kommentarer når [Administratorer kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er aktivert).

Hvis du bare vil at noen skal fasilitere en bestemt diskusjon eller avstemning i stedet for hele gruppen, gjør dem til trådadmin på den tråden i stedet for moderator.

<!-- translation-section: guest -->

## Gjest

En **gjest** er noen utenfor gruppen som er invitert til en bestemt diskusjon eller avstemning – eller som starter en diskusjon når [Ikke-medlemmer kan starte diskusjoner](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) er aktivert. Å invitere gjester til en gruppetråd eller avstemning krever et abonnement som støtter gjestetilgang, og avhenger av [Medlemmer kan invitere gjester](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Gjester kan lese tråden (inkludert tidligere kommentarer), legge inn kommentarer og svar, og stemme i avstemninger de er invitert til (inkludert åpne avstemninger som er stilt inn til å gi stemmerett til nye trådmedlemmer). Muligheten deres til å redigere eller slette sine egne kommentarer permanent følger gruppens kommentartillatelser.

Gjester blir ikke gruppemedlemmer, kan ikke se andre private tråder eller gruppens medlemsliste, og kan ikke invitere personer, varsle hele gruppen, opprette tagger eller starte avstemninger (med mindre de blir gjort til trådadmin på den tråden). Gruppeadministratorer, moderatorer og trådadministratorer kan fjerne en gjest fra en tråd når som helst. Se [Invitere personer til en diskusjon](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Sammenligning av roller

| Rettighet | Gruppeadmin | Moderator | Medlem | Gjest |
| --- | --- | --- | --- | --- |
| Redigere gruppeinnstillinger, roller, fakturering, stemmevekter, delegater, chat-integrasjoner, eller eksportere og slette gruppen | Alltid | Nei | Nei | Nei |
| Gi nytt navn til, endre farge på, slå sammen eller slette kategoritagger | Admin i hovedgruppen | Nei | Nei | Nei |
| Opprette undergrupper | Alltid | Kan konfigureres i [Gruppetillatelser](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Kan konfigureres i [Gruppetillatelser](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Nei |
| Fjerne gruppeadministratorer eller moderatorer | Alltid | Nei | Nei | Nei |
| Fjerne vanlige medlemmer og avbryte ventende invitasjoner | Alltid | Når de har lov til å invitere medlemmer | Bare egne ventende invitasjoner | Nei |
| Invitere medlemmer og gjennomgå forespørsler om å bli med | Alltid | Kan konfigureres i [Gruppetillatelser](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Kan konfigureres i [Gruppetillatelser](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Nei |
| Feste, flytte, låse eller slette tråder, administrere avstemninger og forkaste eller slette kommentarer | Alltid | Alltid | Bare trådadministratorer (inkludert tråder du starter) | Bare trådadministratorer |
| Redigere en annen persons kommentarer | Når [Administratorer kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er på | Når [Administratorer kan redigere medlemmers kommentarer](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) er på | Bare trådadministratorer, når innstillingen er på | Bare trådadministratorer, når innstillingen er på |
| Starte tråder og avstemninger, varsle alle i gruppen, invitere gjester, opprette tagger og egendefinerte maler | Alltid | Alltid | Kan konfigureres i [Gruppetillatelser](/en/user_manual/groups/settings/permissions) | Nei (unntatt avstemninger hvis trådadmin) |
| Lese, kommentere og stemme | Alle gruppetråder og avstemninger | Alle gruppetråder og avstemninger | Alle gruppetråder og avstemninger | Bare inviterte tråder og avstemninger |

<!-- translation-section: changing-roles -->

## Endre rollen til et medlem

For å endre noens rolle, åpne fanen **Medlemmer** på gruppesiden, velg **Handlinger** (eller klikk på medlemmenes avatarer), velg ett eller flere medlemmer, og velg **Rolle → Admin**, **Moderator** eller **Medlem**. En gruppe må beholde minst én gruppeadmin.

Gruppeadministratorer og moderatorer kan også velge seg selv og åpne **Rolle** for å gå ned til en lavere rolle. I en ikke-hemmelig undergruppe kan en admin i hovedgruppen som blir med i undergruppen, velge seg selv og velge **Rolle → Admin** for å bli undergruppeadmin.
