---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 6ff832269c09430c
  add-a-checklist: 83d4fe7a0dd7347d
  checklists-views: a5b130ca9d57007a
  working-with-items: 4d41f9aee0748982
  intended-limits: f8b2ca558d2e9a28
title: Kontroliniai sąrašai
title_source: 4d03ed9d62c879a9
title_generated: 47208e56afa3ad20
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Kontroliniai sąrašai

Kontroliniai sąrašai leidžia pridėti interaktyvius žymimuosius langelius diskusijose, komentaruose, apklausose ir išvadose, o tada peržiūrėti nebaigtus punktus visoje grupėje arba priskirtus tau.

Kontroliniai sąrašai gyvena tavo įrašuose, o ne atskiroje užduočių tvarkyklėje. Jų stiprybė – laikyti sutartus tolesnius veiksmus šalia konteksto, kuriame jie buvo nuspręsti, pavyzdžiui, susitikimų protokoluose, apklausos išvados kituose žingsniuose, renginių pasiruošimo sąrašuose arba fiksuojant, kas pasisiūlė atlikti veiksmą.

<!-- translation-section: add-a-checklist -->

## Pridėk kontrolinį sąrašą

Kai rašai diskusiją, apklausą, išvadą ar komentarą, išskleisk formatavimo įrankių juostą ir pasirink **Kontrolinis sąrašas**, tada šalia kiekvieno žymimojo langelio įrašyk punktą.

Jei rašai Markdown formatu, kontrolinius sąrašus gali kurti tiesiogiai su standartine žymimųjų langelių sintakse:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Paminėk grupės narį su **@** kontrolinio sąrašo punkte, kad priskirtum jį tam asmeniui. Paminėtas asmuo kaip įprasta gauna pranešimą, o punktas atsiranda jo asmeniniame **Kontroliniai sąrašai** rodinyje.

Priskirtame kontrolinio sąrašo punkte įrašyk vieną ar daugiau datų formatu `YYYY-MM-DD` (pavyzdžiui, `2026-12-18` arba ir priminimo, ir termino datą), kad kiekvieną iš tų dienų 7:00 ryto priskirto naudotojo laiko juostoje būtų suplanuotas pranešimas, tik jei punktas nėra pažymėtas kaip atliktas arba atmestas. Pranešimai atitinka naudotojo gijos, grupės ir paskyros pranešimų nuostatas, kitais formatais parašytos datos (pavyzdžiui, `Dec 18`) priminimų nesuplanuoja, o grupės, kuriose Kontroliniai sąrašai išjungti, datų priminimų nepaiso.

![Redaktoriaus įrankių juosta, kurioje paryškintas Kontrolinis sąrašas su priskirtu regatos kontrolinio sąrašo punktu](tasklist2.png)

<!-- translation-section: checklists-views -->

## Kontrolinių sąrašų rodiniai

Loomio surenka kontrolinių sąrašų punktus iš neužrakintų gijų į du rodinius, sugrupuotus pagal giją, apklausą ar komentarą, kuriam jie priklauso:

- **Visos grupės → Kontroliniai sąrašai** pagal numatytuosius nustatymus rodo kontrolinių sąrašų punktus visose tavo grupėse, kuriuose yra tavo **@paminėjimas**, su filtru, leidžiančiu perjungti į **Iš mano įrašų** arba **Priskirta arba iš mano įrašų**.
- **Grupės puslapis → Kontroliniai sąrašai** rodo kontrolinių sąrašų punktus visoje grupėje (ir pasirinktinai pogrupiuose) su filtrais pagal būseną (**Atlikti**, **Atlikta**, **Atmesta** arba **Visi**), asmenį, pogrupį, kategorijos žymą ir paiešką.

Kiekvienas punktas turi tiesioginę nuorodą į pradinį įrašą, kad galėtum perskaityti aplinkinį kontekstą. Gijose ir įrašuose su kontroliniais sąrašais gijų peržiūrose, punktų antraštėse ir Kontrolinių sąrašų kortelėse taip pat rodomas kompaktiškas atlikimo skaitiklis (pavyzdžiui, **2/5**), kuris skaičiuoja nebaigtus ir atliktus punktus, neįtraukdamas atmestų. Kai gija užrakinama, jos kontrolinių sąrašų punktai automatiškai pašalinami iš aktyvių Kontrolinių sąrašų rodinių, bet lieka nepakitę pačioje gijoje.

Grupės administratoriai gali įjungti arba išjungti Kontrolinių sąrašų skirtuką skiltyje **Nustatymai → Funkcijos**.

![Suvestinės Kontrolinių sąrašų puslapis, kuriame rodomi nebaigti ir atlikti regatos punktai su filtrais](task_list.png)

<!-- translation-section: working-with-items -->

## Punktų atlikimas, atmetimas ir redagavimas

![Atvaizduotas gijos kontekstas, kuriame rodomas pažymėtas atliktas kontrolinio sąrašo punktas](taskdone.png)

Kontrolinio sąrašo punktai turi tris būsenas, ir visos jos saugomos tiesiogiai įrašo turinyje:

- **Nebaigtas (`[ ]`):** rodomas skiltyje **Atlikti** ir įskaičiuojamas į nebaigtų punktų ženklelį.
- **Atlikta (`[x]`):** pažymėk žymimąjį langelį šalia punkto redaguojant, skaitant įrašą arba **Kontroliniai sąrašai** rodinyje. Pažymėk jį dar kartą, kad vėl atidarytum punktą.
- **Atmesta (`[-]`):** **Kontroliniai sąrašai** rodinyje pasirink **Atmesti** prie nebaigto punkto, kai jis nebėra reikalingas. Punktas lieka matomas įraše kaip perbrauktas, užuot ištrynus susitikimo užrašus, ir nebėra skaičiuojamas kaip nebaigtas. Pasirink **Atkurti** **Kontroliniai sąrašai** rodinyje (arba pasirink jo atmestą langelį įraše), kad vėl jį atidarytum.

### Teisės ir istorija

- **Pažymėjimas arba atmetimas:** Kiekvienas, kas gali redaguoti įrašą — arba bet kuris tame kontrolinio sąrašo punkte **@paminėtas** asmuo — gali pažymėti jį kaip atliktą, vėl atidaryti arba atmesti. Tai reiškia, kad asmuo, kuriam punktas priskirtas kito nario komentare, gali jį atlikti arba atmesti neturėdamas teisės redaguoti to komentaro.
- **Redagavimas arba ištrynimas:** **Kontroliniai sąrašai** rodinyje pasirink **Redaguoti** kortelėje, kad pakeistum arba ištrintum kontrolinio sąrašo punktus pradinėje diskusijoje, apklausoje ar komentare. Mygtukas **Redaguoti** rodomas tik tada, kai turi teisę redaguoti tą įrašą.
- **Pakeitimų istorija:** Kadangi kontrolinio sąrašo būsenos saugomos įrašo turinyje, punkto pažymėjimas, atmetimas, redagavimas ar ištrynimas įrašomas įrašo pakeitimų istorijoje.

Kontroliniai sąrašai taip pat perkeliami į el. pašto pranešimus (`☐`, `☑`, `⊘`), pokalbių integracijas ir Markdown eksportus.

<!-- translation-section: intended-limits -->

## Numatyti apribojimai

Kontroliniai sąrašai yra sąmoningai paprasti, kad Loomio išliktų sutelktas į diskusijas ir sprendimų priėmimą, o ne taptų projektų valdymo sistema.

- Nėra datų parinkiklių, tinkintų priminimų tvarkaraščių, prioritetų, priklausomybių, Kanban lentų ar pasikartojančių užduočių darbo eigų.
- Kontroliniai sąrašai geriausiai tinka trumpiems konkrečių tolesnių veiksmų sąrašams, susietiems su gija ar sprendimu.
- Jei tavo komandai reikia projektų ar sprintų sekimo, laikyk sprendimą ir aukšto lygio išvadą Loomio ir pridėk nuorodą į specializuotą projektų valdymo įrankį. Žr. [Integracijos](/en/user_manual/integrations), kad sužinotum, kaip Loomio dera su kitais įrankiais.
