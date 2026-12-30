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
  introduction: 2f09a94528f89fda
  who-can-invite-members-and-approve-requests: 8f676abcc95f721a
  members-can-invite-guests: a5efda877dce3eea
  members-can-notify-everyone-in-the-group: e68e0f98ea36d1e2
  members-can-create-subgroups: 7c1de1a4e1b56448
  members-can-start-new-discussions: 6588485c10eadd4b
  non-members-can-start-discussions: 67b81f3e6b80fdde
  members-can-manage-discussions-and-comments: e1ef2463a116b003
  members-can-create-tags: da7550b1ef50323b
  members-can-edit-their-own-comments: cb0f8c3f1c902d3e
  members-can-delete-their-own-comments: 1580228e38529ff3
  members-can-start-polls: a0e29f05188516b5
  members-can-create-templates: ea7fb33163c3e24c
  admins-can-edit-members-comments: 7396cb97158c1e2a
  parent-group-members-can-see-private-threads: 8326f3b86696748c
title: Tillatelser
title_source: abccc78cc93c0793
title_generated: 3c5ae2cd0ebf748d
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Gruppetillatelser

Gruppetillatelser styrer hvem som kan invitere medlemmer, hva medlemmer kan opprette eller administrere, og (for ikke-hemmelige grupper) om ikke-medlemmer kan starte diskusjoner. På gruppesiden åpner du **Innstillinger** og velger **Tillatelser**.

![Innstillinger for gruppetillatelser](group_group_settings_permissions.png)

Gruppeadmins beholder alltid full administrasjonstilgang, og moderatorer beholder alltid tilgang til fasilitering og trådmoderering. Se [Grupperoller](/en/user_manual/groups/roles) for å sammenligne rollene **gruppeadmin**, **moderator**, **medlem**, **trådadmin** og **gjest**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Hvem kan invitere medlemmer og godkjenne forespørsler

Styrer hvem som kan invitere nye personer til å bli med i gruppen, dele eller tilbakestille den gjenbrukbare gruppeinvitasjonslenken, og godkjenne, avslå eller ignorere medlemskapsforespørsler:

- **Kun gruppeadmins:** Kun gruppeadmins kan invitere medlemmer og behandle medlemskapsforespørsler.
- **Moderatorer og gruppeadmins:** Moderatorer kan også invitere medlemmer, behandle medlemskapsforespørsler, fjerne vanlige medlemmer og avbryte enhver ventende invitasjon. Kun gruppeadmins kan fjerne gruppeadmins eller andre moderatorer, sende ventende invitasjoner på nytt eller se leveringshistorikk for invitasjoner.
- **Alle medlemmer:** Ethvert medlem kan invitere nye personer, behandle medlemskapsforespørsler og avbryte ventende invitasjoner de selv har sendt. Moderatorer kan også fjerne vanlige medlemmer og avbryte enhver ventende invitasjon.

Se [Medlemmer](/en/user_manual/groups/member_management) for arbeidsflyter for invitasjoner og medlemskapsforespørsler.

<!-- translation-section: members-can-invite-guests -->

## Medlemmer kan invitere gjester

Lar medlemmer invitere personer utenfor gruppen som gjester til bestemte diskusjoner eller avstemninger når gruppens abonnement støtter gjestetilgang. Gjester kan bare delta i trådene eller avstemningene de er invitert til, og kan ikke se andre private diskusjoner i gruppen.

Gruppeadmins og moderatorer kan alltid invitere gjester når abonnementet støtter det. Se [Gjest](/en/user_manual/groups/roles#guest) og [Invitere personer til en diskusjon](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Medlemmer kan varsle alle i gruppen

Lar medlemmer varsle alle i gruppen når de starter eller redigerer en diskusjon, bruker **Inviter folk** i en tråd, eller bruker `@mentioning` for gruppen i en kommentar. Gruppeadmins og moderatorer kan alltid varsle gruppen.

Denne innstillingen gjelder ikke for avstemninger: alle som kan starte en avstemning, kan invitere og varsle velgere i den avstemningen.

<!-- translation-section: members-can-create-subgroups -->

## Medlemmer kan opprette undergrupper

Kun tilgjengelig i hovedgrupper. Lar medlemmer og moderatorer opprette nye undergrupper under hovedgruppen og bli gruppeadmins for undergruppene de oppretter. Når dette er slått av, er det bare gruppeadmins i hovedgruppen som kan opprette undergrupper. Se [Undergrupper](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Medlemmer kan starte nye diskusjoner

Lar medlemmer starte nye diskusjoner i gruppen og flytte tråder inn i gruppen fra andre steder. Når dette er slått av, er det bare gruppeadmins og moderatorer som kan starte nye diskusjoner, mens medlemmer fortsatt kan lese, kommentere og stemme i eksisterende tråder.

<!-- translation-section: non-members-can-start-discussions -->

## Ikke-medlemmer kan starte diskusjoner

Kun tilgjengelig i åpne og lukkede grupper (ikke tilgjengelig for hemmelige grupper). Lar innloggede Loomio-brukere utenfor gruppen starte en diskusjon ved hjelp av en av gruppens diskusjonsmaler. Innsenderen blir med i den tråden som gjest uten å bli gruppemedlem eller få tilgang til andre private diskusjoner. Se [Samle inn private innsendinger](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Medlemmer kan administrere diskusjoner og kommentarer

Lar medlemmer redigere tittel og kontekst for enhver ulåst diskusjon i gruppen, legge til eller fjerne kategoritagger på enhver tråd, kommentar, avstemning eller konklusjon, og dele eller redigere konklusjoner på lukkede avstemninger.

Å feste, flytte, låse, låse opp eller slette tråder, endre trådinnstillinger, flytte elementer mellom tråder og forkaste eller slette andre personers kommentarer er fortsatt forbeholdt gruppeadmins, moderatorer og [trådadmins](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Medlemmer kan opprette tagger

Lar medlemmer opprette nye kategoritagger når de tagger tråder, avstemninger, konklusjoner eller kommentarer. Når dette er slått av, kan medlemmer bare bruke eksisterende organisasjonstagger og standardtagger fra gruppens maler, mens gruppeadmins og moderatorer fortsatt kan opprette tagger mens de tagger.

Å gi nytt navn til, endre farge på, slå sammen og slette organisasjonstagger er alltid forbeholdt gruppeadmins i hovedgruppen. Se [Kategoritagger](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Medlemmer kan redigere sine egne kommentarer

Lar medlemmer redigere sine egne kommentarer i ulåste tråder når som helst, med endringshistorikk for hver endring. Slå av dette hvis gruppen din ønsker at kommentarer skal forbli uendret etter publisering. Se [Kommentarer](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Medlemmer kan slette sine egne kommentarer

Lar medlemmer permanent slette sine egne forkastede kommentarer når ingen har svart på dem. Selv når dette er slått av, kan medlemmer fortsatt forkaste og gjenopprette sine egne kommentarer, og gruppeadmins, moderatorer og trådadmins kan permanent slette enhver forkastet kommentar uten svar. Se [Kommentarer](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Medlemmer kan starte avstemninger

Lar medlemmer starte forslag og avstemninger i gruppediskusjoner eller direkte i gruppen. Gruppeadmins, moderatorer og trådadmins (i sine egne tråder) kan alltid starte avstemninger.

<!-- translation-section: members-can-create-templates -->

## Medlemmer kan opprette maler

Lar medlemmer opprette diskusjons- og avstemningsmaler – inkludert å lagre en eksisterende diskusjon eller avstemning som en mal – og redigere, skjule eller slette maler de selv har laget. Gruppeadministratorer og moderatorer kan alltid opprette og administrere egendefinerte maler, mens bare gruppeadministratorer kan endre rekkefølgen på maler eller skjule innebygde standardmaler for avstemninger. Se [Diskusjonsmaler](/en/user_manual/discussions/templates) og [Avstemningsmaler](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Administratorer kan redigere medlemmers kommentarer

Lar gruppeadministratorer, moderatorer og trådadministratorer redigere kommentarer skrevet av andre i ulåste tråder, der hver endring registreres i kommentarens endringshistorikk. Slå av denne innstillingen hvis gruppen er enig om at bare den opprinnelige forfatteren skal kunne redigere kommentarteksten sin.

Selv når denne er slått av, kan gruppeadministratorer, moderatorer og trådadministratorer fortsatt forkaste, gjenopprette eller slette kommentarer.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Medlemmer i hovedgruppen kan se private tråder

Tilgjengelig i undergrupper med personverninnstillingen **Lukket** eller **Synlig for hovedgruppen**. Lar medlemmer av hovedgruppen lese undergruppens private tråder og avstemninger uten å bli med i undergruppen. Lesere fra hovedgruppen blir ikke medlemmer i undergruppen og får ikke rett til å kommentere eller stemme med mindre de blir invitert. Se [Undergrupper](/en/user_manual/groups/subgroups#permissions).
