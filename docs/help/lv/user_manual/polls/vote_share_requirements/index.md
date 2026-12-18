---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: 63423307d9ad1eab
  eligible-voters-and-votes-cast: 3596517e8a93af5f
  different-vote-share-requirements: 92d8f1b7544ceebf
  detailed-example: 7ddc37405b08731a
title: Balsu īpatsvara prasības
title_source: a654891ca817844e
title_generated: b3e7c9d94d593c1d
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Balsu īpatsvara prasības

Iestati balsu īpatsvara prasību variantam, ja priekšlikuma apstiprināšanai nepieciešams minimālais atbalsta procents vai iebildumu procentam jāpaliek zem noteikta maksimuma.

Vari apvienot balsu īpatsvara prasības ar [kvorumu](/en/user_manual/polls/quorum/), lai pieprasītu gan pietiekamu līdzdalību, gan noteiktu balsu sadalījumu.

Priekšlikuma formā atlasi rediģēšanas ikonu blakus variantam.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Balsstiesīgie balsotāji un nodotās balsis

Procentu var aprēķināt, balstoties uz **Nodotajām balsīm** vai **Balsstiesīgajiem balsotājiem**.

**Balsstiesīgie balsotāji** ir visi, kuri var balsot priekšlikumā. **Nodotās balsis** ir tikai tās balsis, kas ir iesniegtas.

Prasība par 75 procentu piekrišanu no balsstiesīgajiem balsotājiem tiek izpildīta tikai tad, ja šo variantu izvēlas vismaz 75 procenti no visiem balsstiesīgajiem balsotājiem.

Prasība par 60 procentu piekrišanu no nodotajām balsīm tiek izpildīta, ja 60 procenti no iesniegtajām balsīm atbalsta šo variantu neatkarīgi no kopējās aktivitātes. Pievieno kvorumu, ja tavs process prasa arī minimālo līdzdalības līmeni.

Izmantojot [svērto balsošanu](/en/user_manual/polls/weighted_voting), abās bāzēs tiek izmantots balss svars. **Nodotais balss svars** salīdzina varianta svērto kopsummu ar visu nodoto balss svaru. **Balsstiesīgais balss svars** salīdzina to ar visu balsstiesīgo balsotāju svaru, ieskaitot cilvēkus, kuri nav balsojuši. Piemēram, viens balsotājs ar 70 no 100 balsstiesīgā balss svara var izpildīt 60 procentu piekrišanas prasību, kas balstīta uz balsstiesīgo balss svaru.

<!-- translation-section: different-vote-share-requirements -->

## Dažādas balsu īpatsvara prasības

Priekšlikumam var būt prasības vairāk nekā vienam variantam. Piemēram:

- Piekrišanai jābūt vismaz 75 procentiem no balsstiesīgajiem balsotājiem.
- Atturēšanās nedrīkst pārsniegt 30 procentus no nodotajām balsīm.
- Bloķēšana nedrīkst pārsniegt 0 procentus no nodotajām balsīm.

Varianta iestatīšana uz **Ne vairāk kā 0%** ir izplatīta prakse. Tas nozīmē, ka priekšlikums nevar tikt apstiprināts, ja kāds izvēlas šo variantu. Izmanto to variantam **Bloķēju**, lai viens bloķējums apturētu priekšlikumu.

Izmantojot svērto balsošanu, 0 procentu prasību pārsniedz tikai bloķējums ar pozitīvu balss svaru. Bloķējums ar svaru `0` rezultātam svaru nepievieno.

Prasības vari pievienot arī [aptaujas veidnei](/en/user_manual/polls/poll_templates/), lai jauni no šīs veidnes izveidoti priekšlikumi tās izmantotu pēc noklusējuma.

<!-- translation-section: detailed-example -->

## Detalizēts piemērs

All Hands Sailing Club balso par statūtu priekšlikumu noteikt 2026.–27. gada biedru naudu 165 $ apmērā standarta dalībniekiem un 75 $ apmērā studentiem un grūtībās nonākušajiem. Balsot var pieci komitejas dalībnieki.

Kluba statūti prasa, lai piekristu vismaz 75 procenti balsstiesīgo balsotāju. Raiens rediģē priekšlikuma variantu **Piekrītu**, ieslēdz tā balsu īpatsvara prasību un iestata to uz **Vismaz 75% no Balsstiesīgajiem balsotājiem**.

![Variants Piekrītu ar prasību vismaz 75 procenti no balsstiesīgajiem balsotājiem, kur redzams Balsstiesīgo balsotāju un Nodoto balsu atlasītājs](./agree-vote-option.png)

Raiens iestata arī 60 procentu kvorumu. Raiens un Džo balso par piekrišanu. Visas iesniegtās balsis atbalsta priekšlikumu, taču tās veido tikai 40 procentus no balsstiesīgajiem balsotājiem, tāpēc neviena no prasībām nav sasniegta.

![Divi no pieciem cilvēkiem ir balsojuši par piekrišanu, un neviena no prasībām nav sasniegta](./first-vote-breakdown.png)

Pēc tam piekrīt arī Hanna un Tesa, bet Liams nepiekrīt. Visi pieci cilvēki ir nobalsojuši, sasniedzot kvorumu, un četri no pieciem balsstiesīgajiem balsotājiem piekrīt. 80 procentu piekrišana pārsniedz 75 procentu balsu īpatsvara prasību, tāpēc abām prasībām redzamas zaļas atzīmes.

![Visi pieci cilvēki ir nobalsojuši, un abas prasības ir sasniegtas](./final-vote-breakdown.png)
