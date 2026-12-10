---
sections:
  introduction: 6faf3959a24d633a
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: 36dc7b5d410d0eea
  start-a-new-template: 4f14910d88b22de8
  edit-a-default-template: 6f1e7050d20ed373
  configure-the-template: 5fdb36299dd771b8
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: 3ad5838dfcb67da0
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: e6ef2fb08eb66840
  duration-and-settings: 9b3c78d3c0d4986a
  manage-the-template-list: a58617ec50baf468
  who-can-manage-templates: 2f0ab3bdaf9d093a
generated:
  introduction: 82ed6ab03d465a4f
  create-a-poll-template: 324c50b406ece29b
  save-a-poll-as-a-template: 210fa4a722ea250a
  start-a-new-template: 807e81da61988144
  edit-a-default-template: ed92180edfc27e16
  configure-the-template: 915eeca234e180d2
  template-title-subtitle-and-help: be75a1a0fbeec46a
  voting-method: 0d0db2afb4a53d3d
  example-title-details-and-tags: 1141b94f40ac8413
  response-options: 9abc6225804f64de
  duration-and-settings: c3f75142f99efbc4
  manage-the-template-list: f2126181483987de
  who-can-manage-templates: 609e93f22ec97b06
title: Aptauju veidnes
title_source: 114cca246e357304
title_generated: 1d19fd2fc589bb4e
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Aptauju veidnes

Aptauju veidnes ir atkārtoti izmantojami sākumpunkti, kas parādās, kad kāds izvēlas **Sākt balsošanu** vai **Jauna aptauja**. Veidne apvieno balsošanas metodi ar iepriekš iestatītām norādēm, atbilžu variantiem un iestatījumiem.

Izmanto šo lapu, lai konfigurētu, kuras veidnes ir pieejamas grupai, vai izveidotu veidni savam procesam. Lai izvēlētos veidni konkrētam balsojumam, skati [Priekšlikumi](../proposals/) vai [Aptaujas](../proposal_types/). Lai vadītu pilnu lēmumu pieņemšanas procesu, skati [Lēmumu pieņemšana](/guides/making-decisions/).

Sākot balsošanu, izvēlies cilni **Priekšlikums** vai **Aptauja** un izvēlies grupai pieejamo veidni.

Veidne aizpilda ievadu, piemēra saturu, variantus un iestatījumus. Pirms balsošanas sākšanas pārskati un rediģē tos savam lēmumam. Jauna balsojuma rediģēšana nemaina veidni.

<!-- translation-section: create-a-poll-template -->

## Izveidot aptaujas veidni

<!-- translation-section: save-a-poll-as-a-template -->

### Saglabāt kā veidni

Lai atkārtoti izmantotu esošu priekšlikumu vai aptauju, atver tā darbību izvēlni un izvēlies **Saglabāt kā veidni**.

![Priekšlikums ar atvērtu darbību izvēlni un izceltu opciju Saglabāt kā veidni](save_as_template.png)

Balsošanas datumi, balsotāji, balsis, rezultāti un aptaujas secinājums veidnē netiek saglabāti.

<!-- translation-section: start-a-new-template -->

### Sākt jaunu veidni

Atver veidņu sarakstu un izvēlies **Jauna veidne**. Sāc ar piemēru vai tukšu veidni, pēc tam izvēlies grupu, kas to izmantos.

![](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Rediģēt noklusējuma veidni

Lai pielāgotu noklusējuma veidni, piemēram, **Piekrišana**, atver tās darbību izvēlni un izvēlies **Rediģēt veidni**. Šī opcija ir pieejama grupas administratoriem. Saglabājot tiek izveidota pielāgota veidne tavai grupai, un noklusējuma versija tiek paslēpta no grupas veidņu saraksta.

![Noklusējuma veidne Piekrišana ar redzamu darbību Rediģēt veidni](edit_default_template.png)

<!-- translation-section: configure-the-template -->

## Veidnes iestatījumi

Piešķir veidnei nosaukumu un apakšvirsrakstu, kas apraksta, kad to izmantot. Pielāgo visus pārējos laukus, lai veidne būtu gatava atkārtotai izmantošanai, pēc tam izvēlies **Saglabāt veidni**. Veidne tad parādīsies, kad cilvēki sāks jaunu priekšlikumu vai aptauju.

[![Pilna politikas maiņas piekrišanas procesa veidnes forma](poll_template_new.png)](poll_template_new.png)

Atsevišķām aptaujām iestatījums **Tikai administratori var pievienot pielikumus** ierobežo jaunu failu un iekļauto attēlu pievienošanu (tostarp atbildēs un komentāros) tikai pavediena administratoriem un grupas administratoriem. Aptaujas esošā pavedienā ievēro šī pavediena pielikumu iestatījumu. Veidnes maiņa ietekmē tikai turpmākās aptaujas.

<!-- translation-section: template-title-subtitle-and-help -->

### Veidnes nosaukums, apakšvirsraksts un palīdzība

Izmanto nosaukumu un apakšvirsrakstu, lai paskaidrotu, kad izvēlēties šo veidni. Ievieto procesa norādes, lēmumu pieņemšanas noteikumus un saites uz resursiem laukā **Veidnes palīdzība**.

<!-- translation-section: voting-method -->

### Balsošanas metode

Izvēlies, kas dalībniekiem jāpauž un kā jāaprēķina rezultāts:

- **Priekšlikums**: atbildēt uz apgalvojumu, izmantojot definētas nostājas;
- **Izvēle**: izvēlēties vienu vai vairākus variantus;
- **Vērtējums**: novērtēt katru variantu skalā;
- **Sadale**: sadalīt ierobežotu punktu budžetu;
- **Sarindošana**: sakārtot variantus priekšrokas secībā;
- **Laika aptauja**: norādīt pieejamību; un
- **STV**: sarindot kandidātus proporcionālās vairāku uzvarētāju vēlēšanās.

Mainot balsošanas metodi, mainās veidnei pieejamie lauki un rezultātu aprēķins.

<!-- translation-section: example-title-details-and-tags -->

### Piemēra nosaukums, informācija un birkas

Izmanto uzvednes piemēra nosaukumam un informācijai, ja katram balsojumam nepieciešams atšķirīgs saturs. Pievieno noklusējuma kategoriju birkas tikai tad, ja tās attiecas uz katru reizi, kad veidne tiek izmantota.

<!-- translation-section: response-options -->

### Atbilžu varianti

Tādas metodes kā Priekšlikums un Izvēle ļauj konfigurēt atbilžu variantus. Izvēlies zīmuļa ikonu blakus variantam, lai rediģētu:

- **Varianta nosaukums**: īsa atbildes etiķete;
- **Ikona**: tā vizuālais marķieris;
- **Nozīme**: ko pauž šī varianta izvēle; un
- **Pamatojuma jautājums**: jautājums, kas tiek parādīts, kad kāds paskaidro savu balsi.

![](poll_type_edit_option.png)

Definē variantus tā, lai dalībnieki tos varētu atšķirt bez minēšanas. Nozīmēm jāatbilst lēmumu pieņemšanas noteikumiem, ko tava grupa patiesībā izmanto.

<!-- translation-section: duration-and-settings -->

### Ilgums un iestatījumi

Iestati noklusējuma ilgumu, kas atbilst lielākajai daļai veidnes lietojumu. Autors var mainīt slēgšanas laiku atsevišķam balsojumam.

Citi noklusējuma iestatījumi kontrolē rezultātu redzamību, anonīmu balsošanu, [svērto balsošanu](../weighted_voting/), balss pamatojuma prasības, atgādinājumus, kvorumu un metodei specifisku darbību. Plašāku informāciju skati [Priekšlikumu un aptauju iestatījumi](../settings/).

<!-- translation-section: manage-the-template-list -->

## Veidņu pārvaldība

Izmanto darbību izvēlni blakus veidnei, lai:

- **Rediģēt** tās atkārtoti izmantojamo saturu un noklusējuma iestatījumus;
- **Pārvietot** to uz citu vietu sarakstā;
- **Paslēpt** to no cilvēkiem, kuri sāk balsošanu; vai
- **Dzēst** pielāgotu veidni, kas vairs nav nepieciešama.

![Grupas veidņu saraksts ar atvērtu politikas maiņas piekrišanas procesa darbību izvēlni](template_manage.png)

Izvēlies **Rādīt slēptās veidnes**, lai pārskatītu vai atjaunotu paslēptās veidnes. Tu vari paslēpt vai pielāgot noklusējuma veidnes savai grupai, bet tās nevar dzēst.

Veidnes maiņa nemaina priekšlikumus vai aptaujas, kas jau ir sāktas no tās.

<!-- translation-section: who-can-manage-templates -->

### Kas var pārvaldīt veidnes

Grupas administratori var izveidot un pārvaldīt visas savas grupas aptauju veidnes. Viņi var iespējot iestatījumu **Dalībnieki var izveidot veidnes** sadaļā **Grupas iestatījumi** → **Atļaujas**. Kad tas ir iespējots, dalībnieki var izveidot veidnes un pārvaldīt pašu izveidotās veidnes.
