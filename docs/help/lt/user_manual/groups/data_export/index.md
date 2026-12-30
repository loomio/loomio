---
sections:
  introduction: 812c7e397f7970b1
  export-data: 7e81f4bf0050bfbf
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 0a6154b57c212254
  export-data: 3937c15fd6985ffc
  export-group-data-as-csv: d399694322f69014
  export-group-data-as-html: 291fd7123891e694
  export-group-data-as-json: 79679286272cbcd3
  import-your-group-data-on-another-loomio-server: 2fba48b84ed4348a
  export-members-as-csv: 44c1c3a41be765db
  export-polls-as-csv: 9b2f73c714ca0979
  export-group-data-as-xlsx: 04f7903e86d4a3e9
  what-group-exports-exclude: 2d8762a815038422
  export-individual-poll: 41a3966da29fae2a
title: Duomenų eksportavimas
title_source: 29049648f87b87f5
title_generated: c03ec434135ec44c
source_revision: 91c24b9851f6fb6c8fa8c97c0aadb950becc05ca
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Grupės duomenų atsarginė kopija arba eksportavimas

<!-- seo-description: Eksportuok „Loomio“ grupės narius, apklausas, pilnus XLSX ir CSV archyvus, HTML archyvus, JSON atsargines kopijas ir atskirų apklausų rezultatus. -->

Su grupės duomenų eksportavimu gali:

- Skaičiuoklėje patikrinti savo grupės narių sąrašą, vaidmenis, pareigas, delegato statusą ir balsų svorius.
- Eksportuoti visų savo grupės ir pogrupių apklausų bei išvadų sprendimų registrą.
- Archyvuoti arba analizuoti savo grupės gijas, komentarus, apklausas ir balsus kaip XLSX darbaknygę, atskiras CSV lenteles arba HTML archyvą.
- Eksportuoti atskiros apklausos rezultatus XLSX, CSV arba BLT formatu.
- [Atsispausdinti arba išsaugoti giją kaip PDF ar Markdown](/en/user_manual/discussions/using_discussions#print) savo įrašams.
- Perkelti savo grupę, įskaitant jos naudotojus, gijas, apklausas ir failus, į kitą „Loomio“ serverį.

Šią funkciją gali naudoti, kad perkeltum grupę tarp **loomio.com** (pagrindinės „Loomio“ prieglobos paslaugos, teikiamos Vokietijoje, ES), skirtosios [Private Loomio](/private-host/) sistemos tavo pasirinktame regione arba savo [savarankiškai prižiūrimo serverio](https://github.com/loomio/loomio).

Jei naudoji savarankiškai prižiūrimą serverį ir nori pereiti prie „Loomio“ valdomos prieglobos arba jei tavo organizacijai reikalinga skirtoji „Private Loomio“ sistema ar Naujosios Zelandijos vyriausybės priegloba adresu `loomio.nz`, [susisiek su mumis](/contact).

<!-- translation-section: export-data -->

## Eksportuoti grupės duomenis

Grupės duomenis gali eksportuoti tik grupės administratorius. Grupės puslapyje atidaryk **Nustatymai** ir pasirink **Eksportuoti grupės duomenis**.

![Grupės duomenų eksportavimo puslapis, kuriame rodomos CSV, XLSX, HTML ir JSON atsisiuntimo parinktys](group_export_group_data.png)

„Loomio“ paruošia grupės eksportus fone ir el. paštu atsiunčia tau atsisiuntimo nuorodą, kai failas būna paruoštas. Nuorodos galioja vieną savaitę.

| Formatas | Išvestis | Kam labiausiai tinka |
| --- | --- | --- |
| **Nariai (CSV)** | Vienas `.csv` failas | Patikrinti narius, vaidmenis, pareigas, delegatus ir balsų svorius prieš balsavimą ar visuotinį susirinkimą |
| **Apklausos (CSV)** | Vienas `.csv` failas | Peržiūrėti apklausų, dalyvavimo skaičių, nustatymų ir išvadų sprendimų registrą |
| **Visi grupės duomenys (XLSX)** | Viena `.xlsx` darbaknygė (7 skirtukai) | Atidaryti visas grupės lenteles programose „LibreOffice“, „Google Sheets“, „Numbers“ arba „Excel“ neišskleidžiant archyvo |
| **Visi grupės duomenys (CSV zip)** | `.zip` archyvas su vienu `.csv` failu kiekvienai lentelei | Analizuoti visą grupės istoriją scenarijuose arba skaičiuoklėse be langelio ilgio apribojimo |
| **HTML** | Vienas `.html` failas | Išsaugoti skaitomą naršyklės archyvą su savo grupės diskusijomis ir apklausomis |
| **JSON** | Vienas `.json` failas | Perkelti savo grupę į savarankiškai prižiūrimą „Loomio“ serverį arba pasidaryti pilną atsarginę kopiją |

<!-- translation-section: export-members-as-csv -->

### Eksportuoti narius CSV formatu

Pasirink **Eksportuoti narius CSV formatu**, kad sukurtum vieną `.csv` failą, kuriame išvardyta kiekviena aktyvi narystė grupėje ir įtrauktuose pogrupiuose – po vieną nario eilutę kiekvienai grupei. Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą.

Įtraukti stulpeliai:

- `Group ID` ir `Group name`
- `User ID`, `User name` ir `User email`
- `Admin` ir `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ir `Accepted at`

Tai naudinga ruošiantis rinkimams arba [svertiniam balsavimui](/en/user_manual/polls/weighted_voting), kai prieš atidarant apklausą nori skaičiuoklėje patikrinti kiekvieno žmogaus delegato statusą, vaidmenį ir balso svorį.

<!-- translation-section: export-polls-as-csv -->

### Eksportuoti apklausas CSV formatu

Pasirink **Eksportuoti apklausas CSV formatu**, kad sukurtum vieną `.csv` sprendimų registrą, apimantį visas eksportuojamas apklausas grupėje ir įtrauktuose pogrupiuose. Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą.

Įtraukti stulpeliai:

- `ID`, `Key`, `Group ID`, `Group name` ir `Topic ID`
- `Title`, `Poll type`, `Author ID` ir `Author name`
- `Opened at`, `Closing at` ir `Closed at`
- `Vote count cast` ir `Vote count eligible`
- `Weighted voting`, `Anonymous` ir `Hide results`
- `Outcome statement` ir `Poll URL`

Jei apklausoje rezultatai slepiami iki balsavimo pabaigos ir ji vis dar atvira, `Outcome statement` paliekamas tuščias, kol apklausa uždaroma. Atviros anoniminės apklausos neįtraukiamos, kol jos neuždarytos.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksportuoti visus grupės duomenis XLSX formatu

Pasirink **Eksportuoti visus grupės duomenis XLSX formatu**, kad fone sukurtum vieną `.xlsx` skaičiuoklės darbaknygę. Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą.

Darbaknygėje yra septyni skirtukai (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ir `Outcomes`) su tais pačiais stulpeliais kaip CSV zip eksporte, užfiksuotomis paryškintomis antraščių eilutėmis ir saugiai įrašytais teksto langeliais, kad naudotojų tekstas niekada nebūtų vykdomas kaip formulė. Kadangi XLSX formatas riboja atskirus langelius iki 32 767 simbolių, labai ilgi įrašai `.xlsx` faile sutrumpinami; naudok CSV zip arba JSON eksportą, kai reikia viso nesutrumpinto teksto.

<!-- translation-section: export-group-data-as-csv -->

### Eksportuoti visus grupės duomenis CSV formatu (zip)

Pasirink **Eksportuoti visus grupės duomenis CSV formatu (zip)**, kad paruoštum eksportą fone. Kai jis bus baigtas, „Loomio“ el. paštu atsiųs tau nuorodą (galiojančią vieną savaitę), skirtą atsisiųsti `.zip` archyvą su vienu atskiru `.csv` failu kiekvienai lentelei:

- `groups.csv` — grupė ir įtraukti pogrupiai (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktyvios narystės įtrauktose grupėse su tais pačiais stulpeliais kaip **Eksportuoti narius CSV formatu**
- `discussions.csv` — išsaugotos diskusijų gijos (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); atskiros apklausos rodomos `polls.csv`, o ne čia
- `comments.csv` — išsaugoti komentarai (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksportuojamos apklausos (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — atskiri balsai (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — įrašytos apklausų išvados (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` susieja eilutes, priklausančias tai pačiai gijai failuose `discussions.csv`, `polls.csv` ir `comments.csv`. Kadangi kiekviena lentelė yra atskirame CSV faile su viena antraštės eilute, bet kurį failą gali atidaryti tiesiogiai programose „LibreOffice“, „Google Sheets“, „Numbers“, „Excel“ arba duomenų scenarijuje ir rūšiuoti ar filtruoti be rankinio valymo.

<!-- translation-section: export-group-data-as-html -->

### Eksportuoti grupės duomenis HTML formatu

Pasirink **Eksportuoti grupės duomenis HTML formatu**, kad fone sukurtum vieną skaitomą HTML archyvą. Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą. Failą gali atidaryti neprisijungęs prie interneto bet kurioje žiniatinklio naršyklėje.

<!-- translation-section: export-group-data-as-json -->

### Eksportuoti grupės duomenis JSON formatu

Naudok JSON, kad pasidarytum pilną atsarginę kopiją arba perkeltum savo grupės duomenis į savarankiškai prižiūrimą „Loomio“ serverį. „Loomio“ sukuria eksportą fone ir el. paštu atsiunčia tau vieną savaitę galiojančią atsisiuntimo nuorodą.

Į JSON eksportą įtraukiama:

- Grupė, jos nariai ir prašymai prisijungti
- Gijos, komentarai, reakcijos, žymos, šablonai, pranešimai ir susiję įrašai iš įtrauktų grupių
- Apklausos, parinktys, balsai ir išvados; anoniminė apklausa įtraukiama tik ją uždarius
- Pogrupiai, kuriems priklausai
- Atviri, uždari ir pagrindinei grupei matomi pogrupiai, kai eksportuoji jų pagrindinę grupę kaip pagrindinės grupės administratorius, net jei tiems pogrupiams nepriklausai
- Nuorodos į failus ir paveikslėlius, pridėtus prie įtraukto turinio

<!-- translation-section: what-group-exports-exclude -->

### Kas neįtraukiama į grupės eksportus

Siekiant apsaugoti narių privatumą ir balsavimo sąžiningumą, į grupės eksportus (CSV, XLSX, HTML ir JSON) neįtraukiama:

- Slapti pogrupiai, kuriems nepriklausai, įskaitant jų narystę ir turinį
- Pogrupiai arba įrašai, kurie buvo ištrinti arba laukia ištrynimo
- Neuždarytos anoniminės apklausos
- Balsai arba išvados iš atvirų apklausų, kuriose nustatyta slėpti rezultatus iki balsavimo pabaigos (CSV, XLSX ir HTML eksportuose)
- Paslėptos balsų priežastys
- Tiesioginės gijos ir apklausos, kurios nepriklauso grupei

<!-- translation-section: export-individual-poll -->

## Eksportuoti atskirą apklausą

Norėdamas eksportuoti išsamius vienos apklausos rezultatus ir kiekvieną balsą, atidaryk apklausos veiksmų meniu (`...`) ir pasirink **Eksportuoti rezultatus (XLSX)** arba **Eksportuoti rezultatus (CSV)**. Kiekvienas, kuris gali matyti apklausą, gali ją eksportuoti, kai tik jos rezultatai tampa prieinami; apklausas, kuriose nustatyta slėpti rezultatus iki balsavimo pabaigos, galima eksportuoti tik jas uždarius.

**Eksportuoti rezultatus (XLSX)** iškart atsisiunčia vieną `.xlsx` darbaknygę su trimis aiškiais skirtukais:

- `Poll` — rakto ir reikšmės santrauka su apklausos metaduomenimis, dalyvavimo skaičiais, grupės ir gijos kontekstu, išvada ir URL
- `Options` — kiekvienos parinkties reitingas, balsų skaičius, nesvertinis balas, svertinis balas, procentai ir vidurkis
- `Votes` — kiekvieno balsuotojo eilutė su `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` ir po vieną stulpelį kiekvienai apklausos parinkčiai (`cast_at` yra tuščias žmonėms, kurie buvo pakviesti balsuoti, bet nebalsavo; anoniminėse apklausose identifikuojančios laiko žymos ir balsų svoriai praleidžiami)

**Eksportuoti rezultatus (CSV)** atsisiunčia tas pačias tris dalis (`poll`, `poll_options`, `votes`) viename `.csv` faile.

Vieno perleidžiamo balso (STV) rinkimams iš apklausos veiksmų meniu taip pat gali pasirinkti **Eksportuoti biuletenius (BLT)**, kad atsisiųstum biuletenių šablonus OpenSTV `.blt` formatu nepriklausomam patikrinimui.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importuok savo grupės duomenis kitame „Loomio“ serveryje

Ši skiltis skirta administratoriams, naudojantiems savarankiškai prižiūrimą „Loomio“ serverį. Sąrankos instrukcijas rasi [„Loomio“ saugykloje](https://github.com/loomio/loomio).

1. Nukopijuok `.json` failą į konteinerio `import` aplanką:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Atidaryk „Rails“ konsolę veikiančiame konteineryje:

```sh
docker exec -ti loomio-app rails console
```

3. Paleisk importavimo paslaugą:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
