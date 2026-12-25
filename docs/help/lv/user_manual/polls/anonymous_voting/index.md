---
sections:
  introduction: ffcecd2f4297c47d
  how-anonymous-voting-protects-voters: 9573be85521a9f50
  while-voting-is-open: 773cce0aefa7c05f
  votes-cannot-be-changed: 3a99e6c3f48e10ee
  why-anonymous-votes-do-not-have-reasons: 4027d6c1fbf4d29c
  results-and-exports: 54ec14dcdb1ca9a3
  participation-verification: e7bfa5263dde4a0b
  reminders: f711a180ae7c948f
  what-coordinators-and-administrators-can-see: d873cd48677fc324
  limits-of-anonymous-voting: 63bad9a15d9c04f2
  questions: 60cc6f1a0163ec5d
  can-a-coordinator-see-how-i-voted: bfa1baf48f41cdd1
  can-i-see-my-vote-after-submitting-it: 435010e0c2ecf488
  can-i-change-or-withdraw-my-vote: 676d5401bf4d73cc
  will-i-receive-an-email-confirming-my-vote: 9660f10e8ffb9f9c
  does-a-public-poll-reveal-more-information: '087defb00bb8b99f'
  is-anonymous-voting-suitable-for-every-election: 9fae56c0661f0ec9
generated:
  introduction: cb351331a86ae3a2
  how-anonymous-voting-protects-voters: 228bca04ba739c42
  while-voting-is-open: 63f7f461ce1f4d20
  votes-cannot-be-changed: 4f134b865b8d7d35
  why-anonymous-votes-do-not-have-reasons: bcc026dec5061a9c
  results-and-exports: 9f3c3420fbde102b
  participation-verification: c0f9b462454a1dc8
  reminders: 2206ae88f1e92a44
  what-coordinators-and-administrators-can-see: e6c343aeaec6de49
  limits-of-anonymous-voting: 4165b6292d08507e
  questions: 36f4dcdc220c553e
  can-a-coordinator-see-how-i-voted: eaf7f97143856577
  can-i-see-my-vote-after-submitting-it: cc96fdfe4a309769
  can-i-change-or-withdraw-my-vote: fad2c66cc8b6134a
  will-i-receive-an-email-confirming-my-vote: 55083de8be860e17
  does-a-public-poll-reveal-more-information: 61a3767ee183be51
  is-anonymous-voting-suitable-for-every-election: b64a2d640d3267e8
title: Anonīma balsošana
title_source: 1bc4567506ad4d51
title_generated: 44bea24035977dda
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonīma balsošana

Anonīma balsošana, saukta arī par aizklātu balsošanu, nodala informāciju par to, kurš ir balsojis, no pašām balsīm. Pēc aptaujas slēgšanas ikviens, kurš var redzēt rezultātus, var redzēt, kuri dalībnieki piedalījās, bet neviens Loomio lietotājs nevar sasaistīt balsi ar cilvēku, kurš to nodeva.

Šajā lapā ir paskaidrots, kā darbojas anonīma balsošana, kāda informācija tiek saglabāta un kādi ir šīs aizsardzības ierobežojumi.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Kā anonīma balsošana aizsargā balsotājus

Anonīmā aptaujā tiek uzturētas divas atsevišķas ierakstu kopas:

| Dalības ieraksti | Iesniegtās balsis |
| --- | --- |
| Kurš ir tiesīgs balsot | Izvēlētie varianti vai punkti |
| Kurš tika uzaicināts un kurš uzaicināja | Aptauja, kurai pieder balss |
| Vai katrs balsstiesīgais cilvēks ir balsojis | Nav vārda vai lietotāja konta |
| Nav izvēlēto variantu vai punktu | Nav saites ar dalības ierakstu |

Šos ierakstus nesaista nekāds kopīgs ID. Iesniegtajās balsīs netiek iekļauts arī iesniegšanas laiks, ielūguma informācija, balss pamatojums, pielikumi un citi metadati, kas varētu identificēt balsotāju.

Šī nodalīšana notiek brīdī, kad balss tiek saglabāta — tā nepaļaujas tikai uz vārdu paslēpšanu saskarnē.

![Iestatījums Anonīma balsošana, veidojot aptauju](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Kamēr balsošana ir atvērta

Rezultāti paliek paslēpti visiem līdz aptaujas slēgšanai, tostarp pavediena administratoriem, grupas administratoriem un instances administratoriem.

Kad kāds balso:

- balss tiek saglabāta bez vārda vai dalības ieraksta;
- dalības ierakstā tiek atzīmēts, ka persona ir balsojusi;
- netiek izveidots balsošanas notikums, paziņojums, e-pasts, komentārs vai aktivitātes ieraksts;
- pēc iesniegšanas netiek atgriezta izvēļu kopija; un
- ekrānā tiek parādīts tikai apstiprinājums, ka balss ir reģistrēta.

![Atvērta anonīma aptauja, kas apstiprina, ka tava balss ir reģistrēta, ar rezultātiem, kas paslēpti līdz slēgšanai](anonymous_vote_recorded.png)

Dalības ierakstā netiek saglabāts precīzs laiks, kad persona balsoja, un iesniegtās balsis netiek sakārtotas pēc iesniegšanas laika.

<!-- translation-section: votes-cannot-be-changed -->

## Balsis nevar mainīt

Katrs balsstiesīgais cilvēks var balsot vienu reizi. Iesniegtu anonīmu balsi nevar apskatīt, mainīt, atsaukt vai aizstāt — to nevar pat administrators.

Lai kāds varētu izgūt vai aizstāt savu balsi, būtu nepieciešama saite starp šo cilvēku un viņa balsi, no kā anonīma balsošana apzināti izvairās.

Pirms iesniegšanas rūpīgi pārbaudi savas izvēles.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Kāpēc anonīmām balsīm nav pamatojuma

Anonīmām balsīm nevar pievienot balss pamatojumu vai pielikumu. Pamatojumos var būt vārdi, personas dati, rakstīšanas stila iezīmes vai pieminēšanas, kas identificē balsotāju un var atvieglot atsevišķu balsu atpazīšanu rezultātos.

Dalībnieki joprojām var apspriest aptauju tās pavedienā. Šie komentāri ir parasti vārdiski ieraksti un nav saistīti ar anonīmu balsi.

<!-- translation-section: results-and-exports -->

## Rezultāti un eksports

Pēc aptaujas slēgšanas Loomio aprēķina rezultātus no nodalītajām balsīm un parāda attiecīgā aptaujas veida kopsummas.

Loomio nepublicē balsu ID, iesniegšanas secību vai iesniegšanas laiku. Aptauju CSV un XLSX eksporta failos ir apkopotie rezultāti un balsstiesīgo balsotāju dalības saraksts, nevis atsevišķa rinda katrai balsij. Vienīgais izņēmums ir slēgtas STV vēlēšanas, kuras var eksportēt arī BLT formātā pārskaitīšanai. BLT eksportā ir uzskaitīti kandidātu sarindojumi (grupēti, ja vairāki biļeteni sakrīt) bez balsotāju identitātēm vai biļetenu metadatiem. Soli pa solim pārbaudes norādījumus skati sadaļā [Aptaujas rezultātu audits](/en/user_manual/polls/auditing_results).

Ja anonīmā aptaujā ir iespējota arī [svērtā balsošana](/en/user_manual/polls/weighted_voting), pirms balsošanas sākuma sadaļā **Pārvaldīt balsotājus** vari pielāgot atsevišķus svarus vai noņemt balsotājus. Tiklīdz balsošana tiek atvērta, balsu svari tiek neatgriezeniski bloķēti, un katrs iesniegums tiek tieši pieskaitīts katra varianta svērtajām kopsummām, nevis saglabāts kā atsevišķs biļetens; visi balsotāji, kuri tiek pievienoti balsošanas laikā, saņem savu pašreizējo grupas balss svaru (vai `1`, ja viņi nav grupas dalībnieki). Pēc aptaujas slēgšanas rezultātos tiek rādītas tikai svērtās kopsummas bez balsotāju skaita pa variantiem.

Anonīmu aptauju pēc slēgšanas nevar atvērt no jauna.

<!-- translation-section: participation-verification -->

## Kurš piedalījās

Pēc anonīmas aptaujas slēgšanas ikviens, kurš var redzēt tās rezultātus, var redzēt, kurš piedalījās. Kamēr balsošana ir atvērta, to nevar redzēt neviens.

Izvēlies **Skatīt balsis**, lai redzētu sarakstu. Tajā vienmēr ir redzams, kurš bija tiesīgs balsot, un nekad nav redzams, kā vai kad kāds balsoja. Tas, vai katrs cilvēks ir balsojis, parādās tikai tad, ja piedalījās pietiekami daudz cilvēku: vismaz aptaujas kvorums (ja tas ir iestatīts), pretējā gadījumā vismaz puse no balsstiesīgajiem balsotājiem, un nekad mazāk par trim balsīm.

![Dalības saraksts Skatīt balsis slēgtā anonīmā aptaujā, kurā redzami balsstiesīgie balsotāji, neatklājot viņu izvēles](anonymous_view_votes.png)

Grupas dalībnieki un aptaujas balsotāji redz arī, kad katrs cilvēks pievienojās grupai un kurš viņu uzaicināja. Grupas administratori redz arī e-pasta adreses, lai atšķirtu cilvēkus ar vienādu vārdu. Slēgtās svērtās anonīmās aptaujās, tiklīdz ir sasniegts dalības slieksnis, grupas dalībnieki, aptaujas balsotāji un aptaujas administratori redz katra balsotāja bloķēto svaru, lai ikviens grupā varētu pārbaudīt svērtās summas; zem šī sliekšņa katrs balsotājs redz tikai savu svaru.

Tā kā ikviens, kurš var redzēt rezultātus, var redzēt, kurš balsoja, vienpusējs rezultāts var atklāt, kā cilvēki balsoja. Piemēram, ja katra balss ir Piekrītu, tad visi, kuri balsoja, piekrita.

Administratori var pievienot balsstiesīgos balsotājus pirms balsošanas sākuma vai kamēr balsošana ir atvērta, pat pēc tam, kad citi jau ir balsojuši. Balsotājus no anonīmas aptaujas var noņemt tikai pirms balsošanas sākuma.

<!-- translation-section: reminders -->

## Atgādinājumi

Anonīmai aptaujai, kas ilgst vismaz 24 stundas, balsstiesīgie cilvēki, kuri nav balsojuši, saņem vienu automātisku atgādinājumu pēdējo 24 stundu laikā.

Loomio atlasa saņēmējus tikai no dalības ierakstiem, nepārbaudot iesniegtās balsis.

Aptaujās ar balsošanas periodu, kas ir īsāks par 24 stundām, šis automātiskais atgādinājums netiek sūtīts.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Ko var redzēt administratori

Lietotnē pavediena administrators, grupas administrators vai instances administrators var redzēt:

- aptauju un tās balsstiesīgos balsotājus;
- vai katrs balsstiesīgais cilvēks ir balsojis (ja viņa loma atļauj piekļuvi un ir balsojuši pietiekami daudz cilvēku); un
- apkopotos rezultātus pēc aptaujas slēgšanas.

Viņi nevar izmantot lietotni, lai redzētu:

- kuras izvēles pieder konkrētam cilvēkam;
- atsevišķas balsis vai balsošanas tendences;
- kad balss tika iesniegta; vai
- balss pamatojumu, pielikumu, notikumu vai paziņojumu, kas saistīts ar balsi.

<!-- translation-section: limits-of-anonymous-voting -->

## Anonīmas balsošanas ierobežojumi

Anonīma balsošana neļauj Loomio lietotājiem sasaistīt balsi ar balsotāju. Tā nav kriptogrāfiska aizsardzība pret servera operatoru, kurš var pārbaudīt datubāzi, dublējumkopijas, servera žurnālus, procesu atmiņu, tīkla trafiku vai modificētu kodu.

Norādes var sniegt arī paši rezultāti. Maza grupa, vienbalsīgs balsojums, unikāla izvēļu kombinācija, atšķirīgi vai lieli balsu svari vai ārpus aptaujas izteikti komentāri var atvieglot secināšanu par kāda cilvēka balsi.

Pirms paļauties uz lietotnes līmeņa anonīmu balsošanu, apsver grupas lielumu un lēmuma jutīgumu.

<!-- translation-section: questions -->

## Jautājumi

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Vai kāds var redzēt, kā es balsoju?

Nē. Neviens Loomio lietotājs nevar tevi sasaistīt ar tavu balsi. Kad ir balsojuši pietiekami daudz cilvēku, ikviens, kurš var redzēt rezultātus, var redzēt, vai tu piedalījies. Pirms šis slieksnis ir sasniegts, paslēpts paliek pat tas, vai tu balsoji.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Vai pēc balss iesniegšanas varu to apskatīt?

Nē. Loomio apstiprina, ka tava balss ir reģistrēta, un notīra tavas izvēles no ekrāna. Loomio nevar izgūt tavu balsi, neizveidojot saikni, no kuras anonīma balsošana izvairās.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Vai varu mainīt vai atsaukt savu balsi?

Nē. Tā kā starp tevi un tavu balsi nav saiknes, Loomio nevar noteikt, kuru balsi mainīt vai dzēst.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Vai saņemšu e-pastu ar apstiprinājumu par savu balsi?

Nē. Balsošana parāda tikai apstiprinājumu ekrānā un atjaunina tavu dalības ierakstu. Tā nenosūta e-pastu un neizveido paziņojumu vai aktivitātes ierakstu.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Vai publiska aptauja atklāj vairāk informācijas?

Pēc publiskas aptaujas slēgšanas ikviens var redzēt tās rezultātus un to, kuri piedalījās. Nav iespējams redzēt atsevišķas balsis vai informāciju par dalību un ielūgumiem.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Vai anonīma balsošana ir piemērota visām vēlēšanām?

Nē. Tā nodrošina lietotnes līmeņa nodalījumu starp balsotājiem un balsīm. Vēlēšanām, kurās nepieciešama aizsardzība pret servera operatoriem vai neatkarīga kriptogrāfiska verifikācija, ir vajadzīga sistēma, kas izveidota šādām prasībām.
