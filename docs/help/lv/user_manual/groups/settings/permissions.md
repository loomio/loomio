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
  introduction: 4d9086dcab551265
  who-can-invite-members-and-approve-requests: 7b875eeda218d3e2
  members-can-invite-guests: 4614933a45f4a803
  members-can-notify-everyone-in-the-group: be7cc09d6abe00e7
  members-can-create-subgroups: 3e96c9a23de332ef
  members-can-start-new-discussions: ef29946ff7f1c922
  non-members-can-start-discussions: a5d4361faaa75656
  members-can-manage-discussions-and-comments: e13c8cc179da20ef
  members-can-create-tags: 995352fba02f0e4a
  members-can-edit-their-own-comments: 3037206ff0362e86
  members-can-delete-their-own-comments: 1a77b3cf95fb0a63
  members-can-start-polls: e45c30f9657b3b6b
  members-can-create-templates: d67e9d79b0ead775
  admins-can-edit-members-comments: e5e1c9734e4a57a9
  parent-group-members-can-see-private-threads: 7e178ef0dc5c0148
title: Atļaujas
title_source: abccc78cc93c0793
title_generated: 700e618b689bafd7
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Grupas atļaujas

Grupas atļaujas nosaka, kurš var ielūgt dalībniekus, ko dalībnieki var izveidot vai pārvaldīt un (grupās, kas nav slepenas) vai cilvēki ārpus grupas var sākt diskusijas. Grupas lapā atver **Iestatījumi** un izvēlies **Atļaujas**.

![Grupas atļauju iestatījumi](group_group_settings_permissions.png)

Grupas administratori vienmēr saglabā pilnu pārvaldības piekļuvi, un moderatori vienmēr saglabā vadīšanas un pavedienu moderēšanas piekļuvi. Skati [Grupas lomas](/en/user_manual/groups/roles), lai salīdzinātu **grupas administratora**, **moderatora**, **dalībnieka**, **pavediena administratora** un **viesa** lomas.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Kurš var ielūgt dalībniekus un apstiprināt pieprasījumus

Nosaka, kurš var ielūgt jaunus cilvēkus pievienoties grupai, kopīgot vai atiestatīt atkārtoti izmantojamo grupas ielūguma saiti un apstiprināt, noraidīt vai ignorēt pievienošanās pieprasījumus:

- **Tikai grupas administratori:** tikai grupas administratori var ielūgt dalībniekus un pārskatīt pievienošanās pieprasījumus.
- **Moderatori un grupas administratori:** moderatori var arī ielūgt dalībniekus, pārskatīt pievienošanās pieprasījumus, noņemt parastos dalībniekus un atcelt jebkuru neapstiprinātu ielūgumu. Tikai grupas administratori var noņemt grupas administratorus vai citus moderatorus, atkārtoti nosūtīt neapstiprinātus ielūgumus vai skatīt ielūgumu piegādes vēsturi.
- **Visi dalībnieki:** jebkurš dalībnieks var ielūgt jaunus cilvēkus, pārskatīt pievienošanās pieprasījumus un atcelt savus nosūtītos neapstiprinātos ielūgumus. Moderatori var arī noņemt parastos dalībniekus un atcelt jebkuru neapstiprinātu ielūgumu.

Skati [Dalībnieki](/en/user_manual/groups/member_management), lai uzzinātu par ielūgumu un pievienošanās pieprasījumu darbplūsmām.

<!-- translation-section: members-can-invite-guests -->

## Dalībnieki var ielūgt viesus

Ļauj dalībniekiem ielūgt cilvēkus ārpus grupas kā viesus uz konkrētām diskusijām vai aptaujām, ja grupas plāns atbalsta viesu piekļuvi. Viesi var piedalīties tikai tajos pavedienos vai aptaujās, uz kuriem ir ielūgti, un nevar redzēt citas privātās diskusijas grupā.

Grupas administratori un moderatori vienmēr var ielūgt viesus, ja plāns to atbalsta. Skati [Viesis](/en/user_manual/groups/roles#guest) un [Cilvēku ielūgšana diskusijā](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Dalībnieki var paziņot visiem grupā

Ļauj dalībniekiem paziņot visiem grupā, sākot vai rediģējot diskusiju, izmantojot **Ielūgt cilvēkus** pavedienā vai izmantojot `@mentioning` grupai komentārā. Grupas administratori un moderatori vienmēr var paziņot grupai.

Šis iestatījums neattiecas uz aptaujām: jebkurš, kurš var sākt aptauju, var ielūgt un paziņot balsotājiem šajā aptaujā.

<!-- translation-section: members-can-create-subgroups -->

## Dalībnieki var izveidot apakšgrupas

Pieejams tikai pamatgrupās. Ļauj dalībniekiem un moderatoriem izveidot jaunas apakšgrupas zem pamatgrupas un kļūt par pašu izveidoto apakšgrupu grupas administratoriem. Kad tas ir izslēgts, apakšgrupas var izveidot tikai pamatgrupas administratori. Skati [Apakšgrupas](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Dalībnieki var sākt jaunas diskusijas

Ļauj dalībniekiem sākt jaunas diskusijas grupā un pārvietot pavedienus uz grupu no citurienes. Kad tas ir izslēgts, jaunas diskusijas var sākt tikai grupas administratori un moderatori, bet dalībnieki joprojām var lasīt, komentēt un balsot esošajos pavedienos.

<!-- translation-section: non-members-can-start-discussions -->

## Cilvēki ārpus grupas var sākt diskusijas

Pieejams tikai atvērtās un slēgtās grupās (nav pieejams slepenās grupās). Ļauj Loomio lietotājiem ārpus grupas, kuri ir pieteikušies, sākt diskusiju, izmantojot kādu no grupas diskusiju veidnēm. Iesniedzējs pievienojas šim pavedienam kā viesis, nekļūstot par grupas dalībnieku un neiegūstot piekļuvi citām privātajām diskusijām. Skati [Privātu iesniegumu apkopošana](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Dalībnieki var pārvaldīt diskusijas un komentārus

Ļauj dalībniekiem rediģēt jebkuras neatbloķētas diskusijas nosaukumu un kontekstu grupā, pievienot vai noņemt kategoriju birkas jebkuram pavedienam, komentāram, aptaujai vai secinājumam un kopīgot vai rediģēt secinājumus slēgtās aptaujās.

Pavedienu piespraušana, pārvietošana, bloķēšana, atbloķēšana vai dzēšana, pavediena iestatījumu maiņa, vienumu pārvietošana starp pavedieniem un citu cilvēku komentāru atmešana vai dzēšana joprojām ir pieejama tikai grupas administratoriem, moderatoriem un [pavediena administratoriem](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Dalībnieki var izveidot birkas

Ļauj dalībniekiem izveidot jaunas kategoriju birkas, pievienojot birkas pavedieniem, aptaujām, secinājumiem vai komentāriem. Kad tas ir izslēgts, dalībnieki var pievienot tikai esošās organizācijas birkas un noklusējuma birkas no grupas veidnēm, savukārt grupas administratori un moderatori joprojām var izveidot birkas to pievienošanas laikā.

Organizācijas birku pārdēvēšana, krāsas maiņa, apvienošana un dzēšana vienmēr ir pieejama tikai pamatgrupas administratoriem. Skati [Kategoriju birkas](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Dalībnieki var rediģēt savus komentārus

Ļauj dalībniekiem jebkurā laikā rediģēt savus komentārus nebloķētos pavedienos, saglabājot katras izmaiņas vēsturi. Izslēdz šo iestatījumu, ja tava grupa vēlas, lai komentāri pēc publicēšanas paliktu nemainīti. Skati [Komentāri](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Dalībnieki var dzēst savus komentārus

Ļauj dalībniekiem neatgriezeniski dzēst savus atmestos komentārus, ja neviens uz tiem nav atbildējis. Pat tad, kad šis iestatījums ir izslēgts, dalībnieki joprojām var atmest un atjaunot savus komentārus, un grupas administratori, moderatori un pavediena administratori var neatgriezeniski dzēst jebkuru atmestu komentāru bez atbildēm. Skati [Komentāri](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Dalībnieki var sākt aptaujas

Ļauj dalībniekiem sākt priekšlikumus un aptaujas grupas diskusijās vai tieši grupā. Grupas administratori, moderatori un pavediena administratori (savos pavedienos) vienmēr var sākt aptaujas.

<!-- translation-section: members-can-create-templates -->

## Dalībnieki var veidot veidnes

Ļauj dalībniekiem veidot diskusiju un aptauju veidnes — tostarp saglabāt esošu diskusiju vai aptauju kā veidni —, kā arī rediģēt, paslēpt vai dzēst pašu izveidotās veidnes. Grupas administratori un moderatori vienmēr var veidot un pārvaldīt pielāgotas veidnes, savukārt tikai grupas administratori var mainīt veidņu secību vai paslēpt iebūvētās noklusējuma aptauju veidnes. Skati [Diskusiju veidnes](/en/user_manual/discussions/templates) un [Aptauju veidnes](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Administratori var rediģēt dalībnieku komentārus

Ļauj grupas administratoriem, moderatoriem un pavediena administratoriem rediģēt citu cilvēku rakstītos komentārus neaizslēgtos pavedienos, katras izmaiņas saglabājot komentāra rediģēšanas vēsturē. Izslēdz šo iestatījumu, ja tava grupa vienojas, ka komentāra tekstu drīkst rediģēt tikai tā sākotnējais autors.

Pat tad, ja šis iestatījums ir izslēgts, grupas administratori, moderatori un pavediena administratori joprojām var atmest, atjaunot vai dzēst komentārus.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Pamatgrupas dalībnieki var redzēt privātos pavedienus

Pieejams apakšgrupās ar privātuma iestatījumu **Slēgts** vai **Redzams pamatgrupai**. Ļauj pamatgrupas dalībniekiem lasīt apakšgrupas privātos pavedienus un aptaujas, nepievienojoties apakšgrupai. Pamatgrupas lasītāji nekļūst par apakšgrupas dalībniekiem un neiegūst tiesības komentēt vai balsot, ja vien netiek uzaicināti. Skati [Apakšgrupas](/en/user_manual/groups/subgroups#permissions).
