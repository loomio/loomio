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
  introduction: f76951a617cdf4a3
  who-can-invite-members-and-approve-requests: 4bcea193b9b2611d
  members-can-invite-guests: 31a266ede7279e54
  members-can-notify-everyone-in-the-group: faa45db3e03d349a
  members-can-create-subgroups: 3b9614c066bc13be
  members-can-start-new-discussions: d0957bab36890437
  non-members-can-start-discussions: 3f8d1532c791aa47
  members-can-manage-discussions-and-comments: 7a0d7b07fa67ec28
  members-can-create-tags: 74ffcbf54b8478e7
  members-can-edit-their-own-comments: da8e1ed6b5a73d74
  members-can-delete-their-own-comments: 00d5e292c6995fea
  members-can-start-polls: c561a0d7707908cf
  members-can-create-templates: 0c7257c9954c1238
  admins-can-edit-members-comments: c3d5a04d7989a9a7
  parent-group-members-can-see-private-threads: 20d9733703562be8
title: Rettigheder
title_source: abccc78cc93c0793
title_generated: 81896735225c2c33
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Grupperettigheder

Grupperettigheder styrer, hvem der kan invitere medlemmer, hvad medlemmer kan oprette eller administrere, og (for ikke-hemmelige grupper) om ikke-medlemmer kan starte diskussioner. På gruppesiden åbner du **Indstillinger** og vælger **Rettigheder**.

![Indstillinger for grupperettigheder](group_group_settings_permissions.png)

Gruppeadmins bevarer altid fuld administrationsadgang, og moderatorer bevarer altid adgang til facilitering og moderation af tråde. Se [Grupperoller](/en/user_manual/groups/roles) for at sammenligne rollerne **gruppeadmin**, **moderator**, **medlem**, **trådadmin** og **gæst**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Hvem kan invitere medlemmer og godkende anmodninger

Styrer, hvem der kan invitere nye folk til at blive medlem af gruppen, dele eller nulstille det genanvendelige gruppeinvitationslink samt godkende, afvise eller ignorere anmodninger om medlemskab:

- **Kun gruppeadmins:** Kun gruppeadmins kan invitere medlemmer og gennemgå anmodninger om medlemskab.
- **Moderatorer og gruppeadmins:** Moderatorer kan også invitere medlemmer, gennemgå anmodninger om medlemskab, fjerne almindelige medlemmer og annullere enhver afventende invitation. Kun gruppeadmins kan fjerne gruppeadmins eller andre moderatorer, gensende afventende invitationer eller se leveringshistorik for invitationer.
- **Alle medlemmer:** Alle medlemmer kan invitere nye folk, gennemgå anmodninger om medlemskab og annullere afventende invitationer, de selv har sendt. Moderatorer kan også fjerne almindelige medlemmer og annullere enhver afventende invitation.

Se [Medlemmer](/en/user_manual/groups/member_management) for arbejdsgange for invitationer og anmodninger om medlemskab.

<!-- translation-section: members-can-invite-guests -->

## Medlemmer kan invitere gæster

Giver medlemmer mulighed for at invitere folk uden for gruppen som gæster til bestemte diskussioner eller afstemninger, når gruppens abonnement understøtter gæsteadgang. Gæster kan kun deltage i de tråde eller afstemninger, de er inviteret til, og kan ikke se andre private diskussioner i gruppen.

Gruppeadmins og moderatorer kan altid invitere gæster, når abonnementet understøtter det. Se [Gæst](/en/user_manual/groups/roles#guest) og [Inviter folk til en diskussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Medlemmer kan give alle i gruppen besked

Giver medlemmer mulighed for at give alle i gruppen besked, når de starter eller redigerer en diskussion, bruger **Inviter folk** i en tråd eller bruger `@mentioning` på gruppen i en kommentar. Gruppeadmins og moderatorer kan altid give gruppen besked.

Denne indstilling gælder ikke for afstemninger: Alle, der kan starte en afstemning, kan invitere og give vælgere besked om den afstemning.

<!-- translation-section: members-can-create-subgroups -->

## Medlemmer kan oprette undergrupper

Kun tilgængelig i hovedgrupper. Giver medlemmer og moderatorer mulighed for at oprette nye undergrupper under hovedgruppen og blive gruppeadmins for de undergrupper, de opretter. Når indstillingen er slået fra, kan kun hovedgruppens admins oprette undergrupper. Se [Undergrupper](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Medlemmer kan starte nye diskussioner

Giver medlemmer mulighed for at starte nye diskussioner i gruppen og flytte tråde ind i gruppen fra andre steder. Når indstillingen er slået fra, kan kun gruppeadmins og moderatorer starte nye diskussioner, mens medlemmer stadig kan læse, kommentere og stemme i eksisterende tråde.

<!-- translation-section: non-members-can-start-discussions -->

## Ikke-medlemmer kan starte diskussioner

Kun tilgængelig i åbne og lukkede grupper (ikke tilgængelig for hemmelige grupper). Giver indloggede Loomio-brugere uden for gruppen mulighed for at starte en diskussion ved hjælp af en af gruppens diskussionsskabeloner. Afsenderen deltager i tråden som gæst uden at blive medlem af gruppen eller få adgang til andre private diskussioner. Se [Indsaml private henvendelser](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Medlemmer kan administrere diskussioner og kommentarer

Giver medlemmer mulighed for at redigere titel og kontekst for enhver ulåst diskussion i gruppen, tilføje eller fjerne kategoritags på enhver tråd, kommentar, afstemning eller konklusion samt dele eller redigere konklusioner på lukkede afstemninger.

Fastgørelse, flytning, låsning, oplåsning eller sletning af tråde, ændring af trådindstillinger, flytning af elementer mellem tråde samt kassering eller sletning af andres kommentarer er fortsat forbeholdt gruppeadmins, moderatorer og [trådadmins](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Medlemmer kan oprette tags

Giver medlemmer mulighed for at oprette nye kategoritags, når de tagger tråde, afstemninger, konklusioner eller kommentarer. Når indstillingen er slået fra, kan medlemmer kun anvende eksisterende organisationstags og standardtags fra gruppens skabeloner, mens gruppeadmins og moderatorer stadig kan oprette tags, mens de tagger.

Omdøbning, ændring af farve, sammenlægning og sletning af organisationstags er altid forbeholdt hovedgruppens admins. Se [Kategoritags](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Medlemmer kan redigere deres egne kommentarer

Giver medlemmer mulighed for når som helst at redigere deres egne kommentarer i ulåste tråde, hvor hver ændring gemmes i en revisionshistorik. Slå dette fra, hvis din gruppe ønsker, at kommentarer forbliver uændrede efter udgivelse. Se [Kommentarer](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Medlemmer kan slette deres egne kommentarer

Giver medlemmer mulighed for permanent at slette deres egne kasserede kommentarer, når ingen har svaret på dem. Selv når indstillingen er slået fra, kan medlemmer stadig kassere og gendanne deres egne kommentarer, og gruppeadmins, moderatorer og trådadmins kan permanent slette enhver kasseret kommentar uden svar. Se [Kommentarer](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Medlemmer kan starte afstemninger

Giver medlemmer mulighed for at starte forslag og afstemninger i gruppens diskussioner eller direkte i gruppen. Gruppeadmins, moderatorer og trådadmins (i deres egne tråde) kan altid starte afstemninger.

<!-- translation-section: members-can-create-templates -->

## Medlemmer kan oprette skabeloner

Giver medlemmer mulighed for at oprette diskussions- og afstemningsskabeloner – herunder at gemme en eksisterende diskussion eller afstemning som en skabelon – og at redigere, skjule eller slette skabeloner, de selv har oprettet. Gruppeadmins og moderatorer kan altid oprette og administrere tilpassede skabeloner, mens kun gruppeadmins kan ændre rækkefølgen på skabeloner eller skjule indbyggede standardafstemningsskabeloner. Se [Diskussionsskabeloner](/en/user_manual/discussions/templates) og [Afstemningsskabeloner](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Admins kan redigere medlemmers kommentarer

Giver gruppeadmins, moderatorer og trådadmins mulighed for at redigere kommentarer skrevet af andre i ulåste tråde, hvor hver ændring registreres i kommentarens redigeringshistorik. Slå dette fra, hvis din gruppe er enig om, at kun den oprindelige forfatter skal kunne redigere sin kommentartekst.

Selv når dette er slået fra, kan gruppeadmins, moderatorer og trådadmins stadig kassere, gendanne eller slette kommentarer.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Medlemmer af hovedgruppen kan se private tråde

Tilgængelig i undergrupper med privatlivsindstillingen **Lukket** eller **Synlig for hovedgruppen**. Giver medlemmer af hovedgruppen mulighed for at læse undergruppens private tråde og afstemninger uden at blive medlem af undergruppen. Læsere fra hovedgruppen bliver ikke medlemmer af undergruppen og får ikke ret til at kommentere eller stemme, medmindre de inviteres. Se [Undergrupper](/en/user_manual/groups/subgroups#permissions).
