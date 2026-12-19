---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 490f55509159dd7e
  add-a-checklist: 52f4687d9590d102
  checklists-views: a21860b236f5e302
  working-with-items: 33c4660ae769ac43
  intended-limits: 9078940c78084dde
title: Kontrolsaraksti
title_source: 4d03ed9d62c879a9
title_generated: ab7edff699785836
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Kontrolsaraksti

Kontrolsaraksti ļauj pievienot interaktīvas izvēles rūtiņas diskusijās, komentāros, aptaujās un secinājumos, un pēc tam skatīt atvērtos vienumus visā grupā vai sev piešķirtos vienumus.

Kontrolsaraksti atrodas tavos ierakstos, nevis atsevišķā uzdevumu pārvaldniekā. To galvenā priekšrocība ir saskaņoto nākamo soļu glabāšana tieši blakus kontekstam, kurā par tiem tika lemts — piemēram, sanāksmju protokolos, nākamajos soļos aptaujas secinājumā, pasākumu sagatavošanas sarakstos vai pierakstot, kurš pieteicies kādai darbībai.

<!-- translation-section: add-a-checklist -->

## Kontrolsaraksta pievienošana

Rakstot diskusiju, aptauju, secinājumu vai komentāru, izvērs formatēšanas rīkjoslu un izvēlies **Kontrolsaraksts**, pēc tam blakus katrai izvēles rūtiņai ieraksti attiecīgo vienumu.

Ja raksti Markdown formātā, vari izveidot kontrolsarakstus tieši, izmantojot standarta izvēles rūtiņu sintaksi:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Piemini grupas dalībnieku ar **@** kontrolsaraksta vienumā, lai to viņam piešķirtu. Kāda pieminēšana nosūta viņam paziņojumu kā parasti un pievieno vienumu viņa personīgajam skatam **Kontrolsaraksti**.

Iekļauj vienu vai vairākus datumus formātā `YYYY-MM-DD` (piemēram, `2026-12-18` vai gan atgādinājuma datumu, gan izpildes termiņu) piešķirtā kontrolsaraksta vienumā, lai ieplānotu paziņojumu plkst. 7.00 katrā no šiem datumiem piešķirtā lietotāja laika joslā, ja vien vienums nav atzīmēts kā izpildīts vai noraidīts. Paziņojumi ievēro lietotāja pavediena, grupas un konta paziņojumu preferences, citos formātos (piemēram, `Dec 18`) rakstīti datumi neieplāno atgādinājumus, un grupas, kurās Kontrolsaraksti ir izslēgti, ignorē datumu atgādinājumus.

![Redaktora rīkjosla, kurā izcelts Kontrolsaraksts ar piešķirtu regates kontrolsaraksta vienumu](tasklist2.png)

<!-- translation-section: checklists-views -->

## Kontrolsarakstu skati

Loomio apkopo kontrolsarakstu vienumus no neaizslēgtiem pavedieniem divos skatos, grupējot tos pēc pavediena, aptaujas vai komentāra, kuram tie pieder:

- **Visas grupas → Kontrolsaraksti** pēc noklusējuma rāda kontrolsarakstu vienumus visās tavās grupās, kuros tu esi **@pieminēts**, ar filtru pārslēgšanai uz **No maniem ierakstiem** vai **Piešķirti vai no maniem ierakstiem**.
- **Grupas lapa → Kontrolsaraksti** parāda kontrolsarakstu vienumus visā grupā (un pēc izvēles apakšgrupās) ar filtriem pēc statusa (**Darāms**, **Izpildīts**, **Noraidīts** vai **Visi**), personas, apakšgrupas, kategorijas birkas un meklēšanas.

Katrs vienums ved tieši atpakaļ uz avota ierakstu, lai tu varētu izlasīt apkārtējo kontekstu. Pavedieni un ieraksti ar kontrolsarakstiem rāda arī kompaktu izpildes skaitītāju (piemēram, **2/5**) pavedienu priekšskatījumos, vienumu galvenēs un Kontrolsarakstu kartītēs, skaitot atvērtos un izpildītos vienumus, bet izslēdzot noraidītos. Kad pavediens tiek aizslēgts, tā kontrolsaraksta vienumi automātiski pazūd no aktīvajiem Kontrolsarakstu skatiem, taču paliek neskarti pašā pavedienā.

Grupas administratori var ieslēgt vai izslēgt cilni Kontrolsaraksti sadaļā **Iestatījumi → Funkcijas**.

![Pārskata Kontrolsarakstu lapa, kurā redzami atvērti un izpildīti regates vienumi ar filtriem](task_list.png)

<!-- translation-section: working-with-items -->

## Vienumu izpildīšana, noraidīšana un rediģēšana

![Attēlots pavediena konteksts, kurā redzams atzīmēts izpildīts kontrolsaraksta vienums](taskdone.png)

Kontrolsaraksta vienumiem ir trīs stāvokļi, un tie visi tiek glabāti tieši ieraksta saturā:

- **Atvērts (`[ ]`):** parādās sadaļā **Darāms** un tiek ieskaitīts atvērto vienumu skaitītājā.
- **Izpildīts (`[x]`):** atzīmē izvēles rūtiņu blakus vienumam rediģēšanas laikā, lasot ierakstu vai skatā **Kontrolsaraksti**. Atzīmē to vēlreiz, lai atvērtu vienumu no jauna.
- **Noraidīts (`[-]`):** izvēlies **Noraidīt** atvērtam vienumam skatā **Kontrolsaraksti**, kad vienums vairs nav nepieciešams. Vienums paliek redzams ierakstā pārsvītrots, nevis izdzēš sanāksmes piezīmes, un vairs netiek skaitīts kā atvērts. Izvēlies **Atjaunot** skatā **Kontrolsaraksti** (vai noklikšķini uz tā noraidītās rūtiņas ierakstā), lai to atvērtu no jauna.

### Atļaujas un vēsture

- **Atzīmēšana vai noraidīšana:** Ikviens, kurš var rediģēt ierakstu — vai ikviens, kurš ir **@pieminēts** attiecīgajā kontrolsaraksta vienumā — var to atzīmēt kā izpildītu, atvērt no jauna vai noraidīt. Tas nozīmē, ka persona, kurai piešķirts vienums cita dalībnieka komentārā, var to izpildīt vai noraidīt bez atļaujas rediģēt šo komentāru.
- **Rediģēšana vai dzēšana:** Skatā **Kontrolsaraksti** izvēlies **Rediģēt** uz kartītes, lai mainītu vai dzēstu kontrolsaraksta vienumus avota diskusijā, aptaujā vai komentārā. Poga **Rediģēt** parādās tikai tad, ja tev ir atļauja rediģēt šo ierakstu.
- **Labojumu vēsture:** Tā kā kontrolsaraksta stāvokļi glabājas ieraksta saturā, vienuma atzīmēšana, noraidīšana, rediģēšana vai dzēšana tiek fiksēta ieraksta labojumu vēsturē.

Kontrolsaraksti tiek pārnesti arī uz e-pasta paziņojumiem (`☐`, `☑`, `⊘`), tērzēšanas integrācijām un Markdown eksportiem.

<!-- translation-section: intended-limits -->

## Paredzētie ierobežojumi

Kontrolsaraksti ir apzināti vienkārši, lai Loomio saglabātu fokusu uz diskusijām un lēmumu pieņemšanu, nevis kļūtu par projektu pārvaldības sistēmu.

- Nav datumu atlasītāju, pielāgotu atgādinājumu grafiku, prioritāšu, atkarību, Kanban tāfeļu vai atkārtotu uzdevumu darbplūsmu.
- Kontrolsaraksti vislabāk darbojas īsiem konkrētu nākamo soļu sarakstiem, kas saistīti ar pavedienu vai lēmumu.
- Ja tavai komandai nepieciešama projektu vai sprintu izsekošana, saglabā lēmumu un vispārējo secinājumu Loomio un pievieno saiti uz savu specializēto projektu pārvaldības rīku. Skati [Integrācijas](/en/user_manual/integrations), lai uzzinātu, kā Loomio darbojas kopā ar citiem rīkiem.
