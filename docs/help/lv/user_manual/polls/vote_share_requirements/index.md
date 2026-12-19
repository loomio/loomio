---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: 63423307d9ad1eab
  eligible-voters-and-votes-cast: bbc008c3e93c4594
  different-vote-share-requirements: 5b7b6f1e4c8e2aea
  detailed-example: 7ddc37405b08731a
  exclude-from-votes-cast: 90090b49a242aebd
title: Balsu īpatsvara prasības
title_source: a654891ca817844e
title_generated: b3e7c9d94d593c1d
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Balsu īpatsvara prasības

Iestati balsu īpatsvara prasību variantam, ja priekšlikuma apstiprināšanai nepieciešams minimālais atbalsta procents vai iebildumu procentam jāpaliek zem noteikta maksimuma.

Vari apvienot balsu īpatsvara prasības ar [kvorumu](/en/user_manual/polls/quorum/), lai pieprasītu gan pietiekamu līdzdalību, gan noteiktu balsu sadalījumu.

Priekšlikuma formā atlasi rediģēšanas ikonu blakus variantam.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Balsstiesīgie balsotāji un nodotās balsis

Procentu var aprēķināt, balstoties uz **Nodotajām balsīm** vai **Balsstiesīgajiem balsotājiem**, izmantojot vienu no četriem salīdzinājumiem: **Vismaz**, **Vairāk nekā**, **Ne vairāk kā** vai **Mazāk nekā**.

**Balsstiesīgie balsotāji** ir visi, kuri var balsot priekšlikumā. **Nodotās balsis** ir tikai tās balsis, kas ir iesniegtas.

Prasība **Vismaz 75%** no balsstiesīgajiem balsotājiem tiek izpildīta tad, ja šo variantu izvēlas 75 procenti vai vairāk no visiem balsstiesīgajiem balsotājiem. Prasība **Vairāk nekā 50%** no nodotajām balsīm pieprasa stingri vairāk nekā pusi no iesniegtajām balsīm, tāpēc precīzs 50–50 sadalījums netiek apstiprināts.

Prasība, kas balstīta uz nodotajām balsīm, izvērtē tikai iesniegtās balsis neatkarīgi no kopējās aktivitātes. Pievieno [kvorumu](/en/user_manual/polls/quorum/), ja tavs process prasa arī minimālo līdzdalības līmeni.

Izmantojot [svērto balsošanu](/en/user_manual/polls/weighted_voting), abās bāzēs tiek izmantots balss svars. **Nodotais balss svars** salīdzina varianta svērto kopsummu ar visu nodoto balss svaru. **Balsstiesīgais balss svars** salīdzina to ar visu balsstiesīgo balsotāju svaru, ieskaitot cilvēkus, kuri nav balsojuši. Piemēram, viens balsotājs ar 70 no 100 balsstiesīgā balss svara var izpildīt 60 procentu piekrišanas prasību, kas balstīta uz balsstiesīgo balss svaru.

<!-- translation-section: exclude-from-votes-cast -->

## Varianta izslēgšana no nodotajām balsīm

Atzīmē **Izslēgt no nodotajām balsīm** pie atbildes varianta — visbiežāk **Atturos** —, ja tavi noteikumi ieskaita atturēšanos līdzdalībā un kvorumā, bet neiekļauj to nodoto balsu procentuālajā aprēķinā.

Piemēram, priekšlikumā ar variantiem **Jā**, **Nē** un **Atturos**, izslēdzot **Atturos** no nodotajām balsīm un iestatot **Jā** uz **Vairāk nekā 50% no nodotajām balsīm**, priekšlikums tiek pieņemts vienmēr, kad vairāk cilvēku balso **Jā** nekā **Nē**, neatkarīgi no tā, cik daudzi izvēlas **Atturos**. Ikviens, kurš balso **Atturos**, joprojām tiek ieskaitīts līdzdalībā un kvorumā.

No nodotajām balsīm izslēgtu variantu nevar pārbaudīt attiecībā pret bāzi **Nodotās balsis** (vai **Nodotais balss svars**), taču to joprojām var pārbaudīt attiecībā pret bāzi **Balsstiesīgie balsotāji** (vai **Balsstiesīgais balss svars**).

<!-- translation-section: different-vote-share-requirements -->

## Dažādas balsu īpatsvara prasības

Priekšlikumam var būt prasības vairāk nekā vienam variantam. Piemēram:

- Piekrišanai jābūt vismaz 75 procentiem no balsstiesīgajiem balsotājiem.
- Atturēšanās nedrīkst pārsniegt 30 procentus no nodotajām balsīm.
- Bloķēšana nedrīkst pārsniegt 0 procentus no nodotajām balsīm.

Varianta iestatīšana uz **Ne vairāk kā 0%** ir izplatīta prakse. Tas nozīmē, ka priekšlikums nevar tikt apstiprināts, ja kāds izvēlas šo variantu. Izmanto to variantam **Bloķēju**, lai viens bloķējums apturētu priekšlikumu. Iebūvētā veidne **Vairākums** izmanto **Vairāk nekā 50% no Nodotajām balsīm** variantam **Jā**.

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
