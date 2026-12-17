---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 2557c705d38e1f7d
  add-a-checklist: ae41b893c4f9a0d1
  checklists-views: 9211992ee7ad971e
  working-with-items: 3dc6002e7b790224
  intended-limits: 5293ce9a05f873d2
title: Kontroliniai sąrašai
title_source: 4d03ed9d62c879a9
title_generated: 47208e56afa3ad20
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Kontroliniai sąrašai

Kontroliniai sąrašai leidžia pridėti interaktyvius žymimuosius langelius diskusijose, komentaruose, apklausose ir išvadose, o paskui peržiūrėti atvirus punktus visoje grupėje arba priskirtus tau.

Kontroliniai sąrašai yra pačiuose tavo įrašuose, o ne atskiroje užduočių tvarkyklėje. Jų stiprybė – sutartus tolesnius veiksmus laikyti šalia konteksto, kuriame jie buvo nuspręsti, pavyzdžiui, susitikimų protokoluose, apklausos išvados tolesniuose žingsniuose, renginių pasiruošimo sąrašuose arba fiksuojant, kas pasisiūlė atlikti veiksmą.

<!-- translation-section: add-a-checklist -->

## Pridėk kontrolinį sąrašą

Rašant diskusiją, apklausą, išvadą ar komentarą, išskleisk formatavimo įrankių juostą ir pasirink **Kontrolinis sąrašas**, tada šalia kiekvieno žymimojo langelio įrašyk punktą.

![](tasklist1.png)

Jei rašai „Markdown“ formatu, kontrolinius sąrašus gali kurti tiesiogiai pagal įprastą žymimųjų langelių sintaksę:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Paminėk grupės narį su **@** kontrolinio sąrašo punkte, kad priskirtum jį tam asmeniui. Paminėjus narį, jis kaip įprasta gauna pranešimą, o punktas pridedamas į jo asmeninį rodinį **Kontroliniai sąrašai**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Kontrolinių sąrašų rodiniai

„Loomio“ surenka kontrolinių sąrašų punktus iš neužrakintų gijų į du rodinius, sugrupuotus pagal giją, apklausą ar komentarą, kuriam jie priklauso:

- **Visos grupės → Kontroliniai sąrašai** rodo kontrolinių sąrašų punktus visose tavo grupėse, kuriuose tave **@paminėjo**.
- **Grupės puslapis → Kontroliniai sąrašai** rodo kontrolinių sąrašų punktus visoje grupėje (ir pasirinktinai pogrupiuose) su filtrais pagal būseną (**Atlikti**, **Atlikta**, **Atmesta** arba **Visi**), asmenį, pogrupį, kategorijos žymą ir paiešką.

Kiekvienas punktas turi tiesioginę nuorodą atgal į pradinį įrašą, kad galėtum perskaityti jį supantį kontekstą. Kai gija užrakinama, jos kontrolinių sąrašų punktai automatiškai išnyksta iš aktyvių kontrolinių sąrašų rodinių, bet išlieka pačioje gijoje.

Grupės administratoriai gali įjungti arba išjungti skirtuką „Kontroliniai sąrašai“ skiltyje **Nustatymai → Funkcijos**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Punktų užbaigimas, atmetimas ir redagavimas

![](taskdone.png)

Kontrolinio sąrašo punktai turi tris būsenas, kurios visos saugomos tiesiogiai įrašo turinyje:

- **Atviras (`[ ]`):** rodomas skiltyje **Atlikti** ir įskaičiuojamas į atvirų punktų ženkliuką.
- **Atlikta (`[x]`):** pažymėk žymimąjį langelį šalia punkto redaguojant, skaitant įrašą arba rodinyje **Kontroliniai sąrašai**. Pasirink jį dar kartą, kad vėl atidarytum punktą.
- **Atmesta (`[-]`):** pasirink **Atmesti** ties atviru punktu rodinyje **Kontroliniai sąrašai**, kai punktas nebereikalingas. Punktas lieka matomas įraše kaip perbrauktas, o ne ištrinamas iš susitikimo užrašų, ir nebelaikomas atviru. Pasirink **Atkurti** rodinyje **Kontroliniai sąrašai** (arba pasirink jo atmestą langelį įraše), kad jį vėl atidarytum.

### Leidimai ir istorija

- **Pažymėjimas arba atmetimas:** kiekvienas, kas gali redaguoti įrašą, arba kiekvienas, kas yra **@paminėtas** tame kontrolinio sąrašo punkte, gali pažymėti jį kaip atliktą, vėl atidaryti arba atmesti. Tai reiškia, kad asmuo, kuriam priskirtas punktas kito nario komentare, gali jį užbaigti arba atmesti neturėdamas leidimo redaguoti tą komentarą.
- **Redagavimas arba ištrynimas:** rodinyje **Kontroliniai sąrašai** kortelėje pasirink **Redaguoti**, kad pakeistum arba ištrintum kontrolinio sąrašo punktus pradinėje diskusijoje, apklausoje ar komentare. Mygtukas **Redaguoti** rodomas tik tada, kai turi leidimą redaguoti tą įrašą.
- **Keitimų istorija:** kadangi kontrolinio sąrašo būsenos saugomos įrašo turinyje, punkto pažymėjimas, atmetimas, redagavimas ar ištrynimas įrašomas į įrašo keitimų istoriją.

Kontroliniai sąrašai taip pat perduodami į el. pašto pranešimus (`☐`, `☑`, `⊘`), pokalbių integracijas ir „Markdown“ eksportus.

<!-- translation-section: intended-limits -->

## Numatytos ribos

Kontroliniai sąrašai sąmoningai sukurti paprasti, kad „Loomio“ išliktų sutelktas į diskusijas ir sprendimų priėmimą, o ne taptų projektų valdymo sistema.

- Nėra terminų, automatinių priminimų el. paštu, prioritetų, priklausomybių, „Kanban“ lentų ar pasikartojančių užduočių darbo eigų.
- Kontroliniai sąrašai geriausiai tinka trumpiems konkrečių tolesnių veiksmų sąrašams, susietiems su gija ar sprendimu.
- Jei tavo komandai reikia projektų ar sprintų sekimo, sprendimą ir aukšto lygio išvadą laikyk „Loomio“ ir pridėk nuorodą į savo specializuotą projektų valdymo įrankį. Kaip „Loomio“ dera su kitais įrankiais, žr. [Integracijos](/en/user_manual/integrations).
