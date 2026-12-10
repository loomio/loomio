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
  introduction: 71b5b6839a416818
  create-a-poll-template: e87ada81605def30
  save-a-poll-as-a-template: 902ec97d96d86da4
  start-a-new-template: f8e21abe4936f484
  edit-a-default-template: 805af2362160b7f7
  configure-the-template: 2496131eccf060bb
  template-title-subtitle-and-help: f3b629af192c7394
  voting-method: e132e3eabe725912
  example-title-details-and-tags: 251dcccdf09ad76e
  response-options: f3e9fc74eb26529f
  duration-and-settings: fa23b8df63e7baa3
  manage-the-template-list: a5d18de57f7f6974
  who-can-manage-templates: 6fb6a6a124851069
title: Hääletuse mallid
title_source: 114cca246e357304
title_generated: 33b0b56543b76c9f
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Hääletuse mallid

Hääletuse mallid on korduvkasutatavad lähtepunktid, mida kuvatakse, kui keegi valib **Alusta hääletust** või **Uus hääletus**. Mall ühendab hääletusviisi eelseadistatud juhiste, vastusevalikute ja sätetega.

Kasuta seda lehte, et seadistada, millised mallid on grupile kättesaadavad, või luua mall oma protsessi jaoks. Konkreetse hääletuse jaoks malli valimise kohta vaata [Ettepanekud](../proposals/) või [Hääletused](../proposal_types/). Tervikliku otsustusprotsessi läbiviimise kohta vaata [Otsuste tegemine](/guides/making-decisions/).

Hääletuse alustamisel vali vahekaart **Ettepanek** või **Hääletus** ja vali grupile kättesaadav mall.

Mall täidab eeltäidetud sissejuhatuse, näidissisu, valikud ja sätted. Vaata need enne hääletuse alustamist üle ja kohanda oma otsuse jaoks. Uue hääletuse muutmine ei muuda malli.

<!-- translation-section: create-a-poll-template -->

## Hääletuse malli loomine

<!-- translation-section: save-a-poll-as-a-template -->

### Salvesta mallina

Olemasoleva ettepaneku või hääletuse korduvkasutamiseks ava selle tegevuste menüü ja vali **Salvesta mallina**.

![Ettepanek avatud tegevuste menüüga, kus on esile tõstetud Salvesta mallina](save_as_template.png)

Hääletamise kuupäevi, hääletajaid, hääli, tulemusi ega hääletuse järeldust malli ei salvestata.

<!-- translation-section: start-a-new-template -->

### Alusta uut malli

Ava mallide loend ja vali **Uus mall**. Alusta näidismallist või tühjast mallist ning vali seejärel grupp, kes seda kasutama hakkab.

![](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Muuda vaikemalli

Vaikemalli (nt **Nõusolek**) kohandamiseks ava selle tegevuste menüü ja vali **Muuda malli**. See valik on saadaval grupi administraatoritele. Salvestamisel luuakse sinu grupile kohandatud mall ja vaikemall peidetakse grupi mallide loendist.

![Nõusoleku vaikemall, kus on nähtav tegevus Muuda malli](edit_default_template.png)

<!-- translation-section: configure-the-template -->

## Malli sätted

Anna mallile nimi ja alapealkiri, mis kirjeldavad, millal seda kasutada. Kohanda teised väljad nii, et mall oleks korduvkasutamiseks valmis, ja vali seejärel **Salvesta mall**. Mall ilmub seejärel nähtavale, kui inimesed alustavad uut ettepanekut või hääletust.

[![Täielik poliitikamuudatuse nõusolekuprotsessi malli vorm](poll_template_new.png)](poll_template_new.png)

Eraldiseisvate hääletuste puhul piirab säte **Ainult administraatorid saavad lisada manuseid** uute failide ja tekstisiseste piltide lisamist (sealhulgas vastustes ja kommentaarides) lõime administraatoritele ja grupi administraatoritele. Olemasolevas lõimes olevad hääletused järgivad selle lõime manuste sätet. Malli muutmine mõjutab ainult tulevasi hääletusi.

<!-- translation-section: template-title-subtitle-and-help -->

### Malli pealkiri, alapealkiri ja abi

Kasuta pealkirja ja alapealkirja, et selgitada, millal malli valida. Lisa protsessijuhised, otsustusreeglid ja lingid materjalidele väljale **Malli abi**.

<!-- translation-section: voting-method -->

### Hääletusviis

Vali, mida osalejad peavad väljendama ja kuidas tulemused arvutatakse:

- **Ettepanek**: vasta väitele etteantud seisukohtadega;
- **Valik**: vali üks või mitu valikut;
- **Hindamine**: hinda iga valikut skaalal;
- **Jagamine**: jaga piiratud punktieelarve valikute vahel;
- **Järjestamine**: sea valikud eelistusjärjekorda;
- **Ajahääletus**: märgi oma sobivad ajad; ja
- **STV**: järjesta kandidaadid proportsionaalsel mitme võitjaga valimisel.

Hääletusviisi muutmine muudab mallis saadaolevaid välju ja tulemuste arvutamist.

<!-- translation-section: example-title-details-and-tags -->

### Näidispealkiri, üksikasjad ja sildid

Kasuta näidispealkirja ja üksikasjade jaoks juhistekste, kui iga hääletus vajab erinevat sisu. Lisa vaikekategooria sildid ainult siis, kui need kehtivad iga kord malli kasutamisel.

<!-- translation-section: response-options -->

### Vastusevalikud

Sellised hääletusviisid nagu Ettepanek ja Valik võimaldavad sul vastusevalikuid seadistada. Vali valiku kõrval olev pliiatsiikoon, et muuta:

- **Valiku nimi**: lühike vastusesilt;
- **Ikoon**: selle visuaalne tähis;
- **Tähendus**: mida selle valiku tegemine väljendab; ja
- **Põhjenduse küsimus**: küsimus, mida kuvatakse, kui keegi oma häält põhjendab.

![](poll_type_edit_option.png)

Määratle valikud nii, et osalejad saaksid neid oletamata eristada. Tähendused peaksid vastama otsustusreeglitele, mida sinu grupp tegelikult kasutab.

<!-- translation-section: duration-and-settings -->

### Kestus ja sätted

Määra vaikekestus, mis sobib enamiku selle malli kasutusjuhtude jaoks. Autor saab üksiku hääletuse sulgemisaega muuta.

Teised vaikesätted juhivad tulemuste nähtavust, anonüümset hääletamist, [kaalutud hääletamist](../weighted_voting/), hääle põhjendamise nõudeid, meeldetuletusi, kvoorumit ja hääletusviisipõhist käitumist. Üksikasju vaata lehelt [Ettepaneku ja hääletuse sätted](../settings/).

<!-- translation-section: manage-the-template-list -->

## Mallide haldamine

Kasuta malli kõrval olevat tegevuste menüüd, et:

- **Muuda** selle korduvkasutatavat sisu ja vaikesätteid;
- **Teisalda** see loendis teise kohta;
- **Peida** see hääletuse alustajate eest; või
- **Kustuta** kohandatud mall, mida enam vaja ei ole.

![Grupi mallide loend, kus on avatud poliitikamuudatuse nõusolekuprotsessi tegevuste menüü](template_manage.png)

Vali **Kuva peidetud mallid**, et peidetud malle üle vaadata või taastada. Saad vaikemalle oma grupi jaoks peita või kohandada, kuid sa ei saa neid kustutada.

Malli muutmine ei muuda sellest juba alustatud ettepanekuid ega hääletusi.

<!-- translation-section: who-can-manage-templates -->

### Kes saavad malle hallata

Grupi administraatorid saavad luua ja hallata kõiki oma grupi hääletuste malle. Nad saavad lubada valiku **Liikmed saavad malle luua** jaotises **Grupi seaded** → **Õigused**. Kui see on lubatud, saavad liikmed luua malle ja hallata enda loodud malle.
