---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: 4d6a62abe20bea27
  results: dedcfb0984f2df8e
generated:
  introduction: 19be70450f987ad7
  set-members-vote-weights: 07df86f2d8a3e6f0
  use-weighted-voting-in-a-poll: 2ddf9fbfcada036f
  results: fb6fc0b45b3b3e57
title: Svērtā balsošana
title_source: 0b971991dfcacbab
title_generated: 02ddbf03ff0d4ed8
source_revision: 89589545d9135b93765032bcb60a957ddda69d35
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-23'
---

<!-- translation-section: introduction -->

# Svērtā balsošana

Svērtā balsošana ļauj dažām balsīm būt nozīmīgākām par citām, piešķirot katram balsotājam balss svaru. Piemēram:

- Dzīvojamo māju kopiena katram īpašumam piešķir vienu balsi. Dalībniekam, kurš pārstāv trīs īpašumus, balss svars ir `3`.
- Darbinieku kooperatīvs piešķir balsstiesības pēc noteikta dalības laika. Jaunāki dalībnieki saņem balss svaru `0`, lai viņi varētu pievienoties diskusijai un izmēģināt balsošanu, neietekmējot rezultātus.
- Uzņēmums piešķir akcionāriem balsis atbilstoši viņu īpašumdaļai. Kādam, kuram pieder 12,5% akciju, balss svars ir `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Iestati dalībnieku balsu svarus

Grupas administrators var atvērt grupas lapu **Dalībnieki** un izvēlēties **Rediģēt balsu svarus**. Ievadi svarus (`0` vai lielāku skaitli, līdz trim cipariem aiz komata) un izvēlies **Saglabāt balsu svarus**. Vari meklēt pēc vārda vai e-pasta, lai atrastu kādu dalībnieku, vai izvēlēties **Iestatīt visus balsu svarus**, lai visiem dalībniekiem piešķirtu vienādu svaru.

![Grupas dalībnieku balsu svari](member-weights.png)

Dalībnieka balss svars tiek nokopēts katrā aptaujā brīdī, kad viņš tiek pievienots. Vēlākas izmaiņas neietekmē jau esošās aptaujas.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Izmanto svērto balsošanu aptaujā

Aptaujas formā izvēlies **Izmantot svērto balsošanu**. Neanonīmās aptaujās svērto balsošanu vari ieslēgt vai izslēgt arī pēc balsošanas atvēršanas (anonīmās aptaujās tā tiek fiksēta, kad balsošana tiek atvērta). To izslēdzot, visu balsu svars aptaujā tiek atiestatīts uz `1`, un visi šai aptaujai pielāgotie svari tiek zaudēti.

Ja tava grupa regulāri izmanto svērto balsošanu kādā procesā, ieslēdz **Izmantot svērto balsošanu** [aptaujas veidnē](/en/user_manual/polls/poll_templates). No šīs veidnes izveidotajās aptaujās svērtā balsošana būs ieslēgta pēc noklusējuma.

![Iestatījums Izmantot svērto balsošanu aptaujā](poll-setting.png)

Svērtā balsošana darbojas ar šiem aptauju veidiem: [Priekšlikums](/en/user_manual/polls/proposals), [Vairāku variantu izvēle](/en/user_manual/polls/choose), [Punktu sadale](/en/user_manual/polls/allocate), [Vērtēšanas aptauja](/en/user_manual/polls/score) un [Sarindošana](/en/user_manual/polls/rank).

Svērto balsošanu vari apvienot ar [anonīmo balsošanu](/en/user_manual/polls/anonymous_voting) tajos pašos aptauju veidos. Kad abi iestatījumi ir ieslēgti, iestati aptauju šādi:

1. 1. solī (**Detaļas**) ieslēdz gan **Balsis ir anonīmas**, gan **Izmantot svērto balsošanu**.
2. 2. solī (**Balsotāji**) izvēlies, kuri balsos.
3. 3. solī (**Atvēršana un slēgšana**) izvēlies **Saglabāt kā melnrakstu (atvērt vēlāk)**, ja tev nepieciešams pielāgot individuālos balsu svarus ārpus grupas noklusējuma vērtībām.
4. Melnraksta aptaujā atver **Pārvaldīt balsotājus**, lai pielāgotu individuālos svarus vai noņemtu balsotājus, un pēc tam izvēlies **Atvērt balsošanu**.

Kad balsošana ir atvērta, balsu svari tiek neatgriezeniski fiksēti un katra balss tiek pieskaitīta tieši svērtajām kopsummām, nevis saglabāta kā individuāls biļetens. Rezultātos tiek rādītas tikai svērtās kopsummas bez balsotāju skaita par katru variantu.

Kamēr anonīma svērtā aptauja ir atvērta, sadaļā **Pārvaldīt balsotājus** joprojām vari pievienot balsotājus. Katrs pēc atvēršanas pievienotais balsotājs saņem savu pašreizējo grupas balss svaru (vai `1`, ja viņš nav grupas dalībnieks), un pēc tam šo svaru aptaujā vairs nevar mainīt. Ja kāds pievienojas grupai pēc balsošanas atvēršanas un viņam nepieciešams pielāgots svars, iestati viņa svaru grupas lapā **Dalībnieki**, pirms pievieno viņu aptaujai, un atstāj neatzīmētu opciju **Piešķirt balsis arī cilvēkiem, kuri pievienosies šai grupai vēlāk**, lai viņš netiktu automātiski pievienots ar svaru `1`.

Izvēlies **Pārvaldīt balsotājus** un pēc tam izvēlies svaru blakus kāda vārdam, lai mainītu viena balsotāja svaru, vai izvēlies **Iestatīt visus balss svarus**, lai mainītu svaru visiem. Vari nokopēt katra dalībnieka svaru no grupas vai piešķirt visiem vienādu vērtību. Balsotāji, kuri nav grupas dalībnieki, saņem svaru `1`. Anonīmās svērtajās aptaujās balsu svarus var mainīt tikai pirms balsošanas atvēršanas.

![Balsotāji aptaujā ar individuāliem balsu svariem](poll-voter-weights.png)

<!-- translation-section: results -->

## Rezultāti

Neanonīmās aptaujās rezultātos līdzās tiek rādītas parastās kopsummas un svērtās kopsummas:

- Priekšlikuma un Vairāku variantu izvēles aptaujās tiek rādītas **Balsis** un **Svērtās balsis**.
- Punktu sadales, Vērtēšanas un Sarindošanas aptaujās tiek rādīti **Punkti** un **Svērtie punkti**.

Anonīmās svērtajās aptaujās rezultātos tiek rādītas tikai svērtās kopsummas un procenti, lai balsotāju skaitu par katru variantu nevarētu apvienot ar svērtajām kopsummām un tādējādi identificēt atsevišķus balsotājus. Punktu sadales un Sarindošanas aptaujās netiek rādīti arī vidējie rādītāji par katru variantu; Vērtēšanas aptaujās tiek saglabāti svērtie vidējie rādītāji.

Diagrammā tiek attēloti svērtie rezultāti. Izvēlies citas kolonnas virsrakstu, lai diagrammā attēlotu to. Neanonīmās aptaujās ikviens, kurš var redzēt balsis, var redzēt arī katra balsotāja svaru. Anonīmās aptaujās administratori var redzēt katra balsotāja svaru, bet katrs balsotājs var redzēt savu svaru.

Priekšlikuma un Vairāku variantu izvēles aptaujās rinda **Nav balsojis** kolonnā **Balsis** rāda atlikušo balsotāju skaitu, bet kolonnā **Svērtās balsis** — atlikušo svaru. Šīs kolonnas un **% no balsstiesīgā balss svara** diagrammā iekļauj arī tos, kuri nav balsojuši. Kolonna **% no nodotā balss svara** atstāj rindu **Nav balsojis** tukšu un neiekļauj to diagrammā.

Balsu svari attiecas arī uz [kvorumu](/en/user_manual/polls/quorum) un [balsu īpatsvara prasībām](/en/user_manual/polls/vote_share_requirements).

Zemāk redzamajā piemērā Mateo balso **Piekrītu** ar svaru `2`. Trīs cilvēki balso **Nepiekrītu** ar svariem `1`, `0` un `0`. Divi cilvēki ar svariem `2` un `1` nav balsojuši.

Variantam Piekrītu ir viena no četrām nodotajām balsīm, taču divas trešdaļas no nodotā balss svara. Piedalījusies puse no balsstiesīgā balss svara, tāpēc 60 procentu kvorums nav sasniegts.

![Priekšlikuma rezultāti ar balsīm un svērtajām balsīm](weighted-proposal-result.png)
