---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: f278c097e2b939d7
  add-a-checklist: 721db1a2baea11e8
  checklists-views: 8c36b6bc7c9ab0fd
  working-with-items: 20a4f09b354b175b
  intended-limits: caefdb2dd2e39060
title: Kontrolsaraksti
title_source: 4d03ed9d62c879a9
title_generated: ab7edff699785836
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Kontrolsaraksti

Kontrolsaraksti ļauj pievienot interaktīvas izvēles rūtiņas diskusijās, komentāros, aptaujās un secinājumos, un pēc tam skatīt nepabeigtos vienumus visā grupā vai sev piešķirtos vienumus.

Kontrolsaraksti atrodas tieši tavos ierakstos, nevis atsevišķā uzdevumu pārvaldniekā. To galvenā priekšrocība ir saskaņoto nākamo soļu glabāšana blakus kontekstam, kurā par tiem tika lemts — piemēram, sanāksmju protokolos, nākamajos soļos aptaujas secinājumā, pasākumu sagatavošanas sarakstos vai pierakstot, kurš pieteicies kādai darbībai.

<!-- translation-section: add-a-checklist -->

## Kontrolsaraksta pievienošana

Rakstot diskusiju, aptauju, secinājumu vai komentāru, izvērs formatēšanas rīkjoslu un izvēlies **Kontrolsaraksts**, pēc tam blakus katrai izvēles rūtiņai ieraksti attiecīgo vienumu.

![](tasklist1.png)

Ja raksti Markdown formātā, vari izveidot kontrolsarakstus tieši, izmantojot standarta izvēles rūtiņu sintaksi:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Piemini grupas dalībnieku ar **@** kontrolsaraksta vienumā, lai to viņam piešķirtu. Pieminēšana nosūta dalībniekam paziņojumu kā parasti un pievieno vienumu viņa personīgajam skatam **Kontrolsaraksti**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Kontrolsarakstu skati

Loomio apkopo kontrolsarakstu vienumus no neaizslēgtiem pavedieniem divos skatos, grupējot tos pēc pavediena, aptaujas vai komentāra, kuram tie pieder:

- **Visas grupas → Kontrolsaraksti** rāda kontrolsarakstu vienumus visās tavās grupās, kuros tu esi **@pieminēts**.
- **Grupas lapa → Kontrolsaraksti** rāda kontrolsarakstu vienumus visā grupā (un pēc izvēles apakšgrupās) ar filtriem pēc statusa (**Darāms**, **Izpildīts**, **Noraidīts** vai **Visi**), personas, apakšgrupas, kategorijas birkas un meklēšanas.

Katrs vienums ved tieši atpakaļ uz avota ierakstu, lai vari izlasīt apkārtējo kontekstu. Kad pavediens tiek aizslēgts, tā kontrolsaraksta vienumi automātiski pazūd no aktīvajiem Kontrolsarakstu skatiem, taču paliek neskarti pašā pavedienā.

Grupas administratori var ieslēgt vai izslēgt cilni Kontrolsaraksti sadaļā **Iestatījumi → Funkcijas**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Vienumu izpilde, noraidīšana un rediģēšana

![](taskdone.png)

Kontrolsaraksta vienumiem ir trīs stāvokļi, un tie visi tiek glabāti tieši ieraksta saturā:

- **Nepabeigts (`[ ]`):** parādās sadaļā **Darāms** un tiek ieskaitīts nepabeigto vienumu skaitītājā.
- **Izpildīts (`[x]`):** atzīmē izvēles rūtiņu blakus vienumam rediģēšanas laikā, lasot ierakstu vai skatā **Kontrolsaraksti**. Atzīmē to vēlreiz, lai atvērtu vienumu no jauna.
- **Noraidīts (`[-]`):** izvēlies **Noraidīt** nepabeigtam vienumam skatā **Kontrolsaraksti**, kad tas vairs nav nepieciešams. Vienums paliek redzams ierakstā kā pārsvītrots, nevis tiek izdzēsts no sanāksmes piezīmēm, un vairs netiek skaitīts kā nepabeigts. Izvēlies **Atjaunot** skatā **Kontrolsaraksti** (vai noklikšķini uz tā noraidītās rūtiņas ierakstā), lai to atvērtu no jauna.

### Atļaujas un vēsture

- **Atzīmēšana vai noraidīšana:** Ikviens, kurš var rediģēt ierakstu — vai ikviens, kurš ir **@pieminēts** attiecīgajā kontrolsaraksta vienumā — var atzīmēt to kā izpildītu, atvērt no jauna vai noraidīt. Tas nozīmē, ka dalībnieks, kuram piešķirts vienums cita dalībnieka komentārā, var to izpildīt vai noraidīt bez atļaujas rediģēt pašu komentāru.
- **Rediģēšana vai dzēšana:** Skatā **Kontrolsaraksti** izvēlies **Rediģēt** uz kartītes, lai mainītu vai dzēstu kontrolsaraksta vienumus avota diskusijā, aptaujā vai komentārā. Poga **Rediģēt** parādās tikai tad, ja tev ir atļauja rediģēt attiecīgo ierakstu.
- **Labojumu vēsture:** Tā kā kontrolsaraksta stāvokļi tiek glabāti ieraksta saturā, vienuma atzīmēšana, noraidīšana, rediģēšana vai dzēšana tiek reģistrēta ieraksta labojumu vēsturē.

Kontrolsaraksti tiek saglabāti arī e-pasta paziņojumos (`☐`, `☑`, `⊘`), tērzēšanas integrācijās un Markdown eksportos.

<!-- translation-section: intended-limits -->

## Paredzētie ierobežojumi

Kontrolsaraksti ir apzināti vienkārši, lai Loomio saglabātu fokusu uz diskusijām un lēmumu pieņemšanu, nevis kļūtu par projektu pārvaldības sistēmu.

- Nav paredzēti termiņi, automātiski atgādinājuma e-pasti, prioritātes, atkarības, Kanban dēļi vai atkārtotu uzdevumu darbplūsmas.
- Kontrolsaraksti vislabāk der īsiem konkrētu nākamo soļu sarakstiem, kas saistīti ar pavedienu vai lēmumu.
- Ja tavai komandai nepieciešama projektu vai sprintu izsekošana, saglabā lēmumu un vispārējo secinājumu Loomio un pievieno saiti uz specializētu projektu pārvaldības rīku. Skati sadaļu [Integrācijas](/en/user_manual/integrations), lai uzzinātu, kā Loomio darbojas kopā ar citiem rīkiem.
