---
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: b4e2f998a288e3d6
  export-data: a80c9557f4151119
  export-group-data-as-csv: df6c4a7f3dcb0d7c
  export-group-data-as-html: a69e9488eb2c2488
  export-group-data-as-json: 04d9e117b8625724
  print-thread-to-pdf: 327fef39b55d200f
  import-your-group-data-on-another-loomio-server: 2fba48b84ed4348a
  export-members-as-csv: 5b04876dd80b7a3a
  export-polls-as-csv: 2f26ddc623abbfa9
  export-group-data-as-xlsx: ef8367fe4fdeca4d
  what-group-exports-exclude: e541c492c6a2da33
  export-individual-poll: af58ccc84bfd2e1e
title: Duomenų eksportavimas
title_source: 29049648f87b87f5
title_generated: c03ec434135ec44c
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Grupės duomenų atsarginė kopija arba eksportavimas

<!-- seo-description: Eksportuok „Loomio“ grupės narius, apklausas, pilnus XLSX ir CSV archyvus, HTML archyvus, JSON atsargines kopijas ir atskirų apklausų rezultatus. -->

Su grupės duomenų eksportavimu gali:

- Patikrinti savo grupės narių sąrašą, vaidmenis, pareigas, delegato statusą ir balsų svorius skaičiuoklėje.
- Eksportuoti visų savo grupės ir pogrupių apklausų bei išvadų sprendimų registrą.
- Archyvuoti arba analizuoti savo grupės gijas, komentarus, apklausas ir balsus kaip XLSX darbaknygę, atskiras CSV lenteles arba HTML archyvą.
- Eksportuoti atskiros apklausos rezultatus XLSX, CSV arba BLT formatu.
- [Atsispausdinti arba išsaugoti gijos ar apklausos PDF failus savo įrašams.](#print-thread-to-pdf)
- Perkelti savo grupę, įskaitant jos naudotojus, gijas, apklausas ir failus, į kitą „Loomio“ serverį.

Šią funkciją gali naudoti, kad pereitum iš „Loomio“ prieglobos paslaugos į [savarankiškai prižiūrimą serverį](https://github.com/loomio/loomio). Jei turi savo serverį ir nori pereiti prie „Loomio“ valdomos prieglobos JAV, ES arba Australijoje, [susisiek su mumis](/contact).

[Susisiek su mumis](/contact), jei nori perkelti grupę iš loomio.com į regioninę paslaugą (loomio.eu Europai arba loomio.nz Australijai ir Naujajai Zelandijai).

<!-- translation-section: export-data -->

## Eksportuoti grupės duomenis

Grupės duomenis gali eksportuoti tik grupės administratorius. Grupės puslapyje atidaryk **Nustatymai** ir pasirink **Eksportuoti grupės duomenis**.

![Grupės duomenų eksportavimo veiksmas „Oatmilk Cooperative“ nustatymų puslapyje](group_export_group_data.png)

„Loomio“ paruošia grupės eksportus fone ir el. paštu atsiunčia tau atsisiuntimo nuorodą, kai failas būna paruoštas. Nuorodos galioja vieną savaitę.

| Formatas | Išvestis | Geriausiai tinka |
| --- | --- | --- |
| **Nariai (CSV)** | Vienas `.csv` failas | Narių, vaidmenų, pareigų, delegatų ir balsų svorių patikrai prieš balsavimą arba visuotinį susirinkimą |
| **Apklausos (CSV)** | Vienas `.csv` failas | Apklausų, dalyvavimo skaičių, nustatymų ir išvadų sprendimų registro peržiūrai |
| **Visi grupės duomenys (XLSX)** | Viena `.xlsx` darbaknygė (7 skirtukai) | Visų grupės lentelių atidarymui „LibreOffice“, „Google Sheets“, „Numbers“ arba „Excel“ neišskleidžiant archyvo |
| **Visi grupės duomenys (CSV zip)** | `.zip` archyvas su vienu `.csv` failu kiekvienai lentelei | Visos grupės istorijos analizei scenarijuose arba skaičiuoklėse be langelio ilgio apribojimo |
| **HTML** | Vienas `.html` failas | Skaitomo grupės diskusijų ir apklausų archyvo išsaugojimui naršyklėje |
| **JSON** | Vienas `.json` failas | Grupės perkėlimui į savarankiškai prižiūrimą „Loomio“ serverį arba pilnai atsarginei kopijai |

<!-- translation-section: export-members-as-csv -->

### Eksportuoti narius CSV formatu

Pasirink **Eksportuoti narius CSV formatu**, kad sugeneruotum vieną `.csv` failą su visomis aktyviomis narystėmis grupėje ir visuose įtrauktuose pogrupiuose (viena nario eilutė kiekvienai grupei). Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą.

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

Pasirink **Eksportuoti apklausas CSV formatu**, kad sugeneruotum vieną `.csv` sprendimų registrą, apimantį visas eksportuojamas grupės ir visų įtrauktų pogrupių apklausas. Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą.

Įtraukti stulpeliai:

- `ID`, `Key`, `Group ID`, `Group name` ir `Topic ID`
- `Title`, `Poll type`, `Author ID` ir `Author name`
- `Opened at`, `Closing at` ir `Closed at`
- `Vote count cast` ir `Vote count eligible`
- `Weighted voting`, `Anonymous` ir `Hide results`
- `Outcome statement` ir `Poll URL`

Jei apklausoje rezultatai slepiami iki balsavimo pabaigos ir ji vis dar atvira, `Outcome statement` paliekamas tuščias, kol apklausa bus uždaryta. Atviros anoniminės apklausos neįtraukiamos, kol jos neuždarytos.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksportuoti visus grupės duomenis XLSX formatu

Pasirink **Eksportuoti visus grupės duomenis XLSX formatu**, kad fone būtų sugeneruota viena `.xlsx` skaičiuoklės darbaknygė. Kai failas bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą.

Darbaknygėje yra septyni skirtukai (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ir `Outcomes`) su tais pačiais stulpeliais kaip CSV zip eksporte, užfiksuotomis paryškintomis antraščių eilutėmis ir saugiai įrašytais teksto langeliais, kad naudotojų tekstas niekada nebūtų vykdomas kaip formulė. Kadangi XLSX formatas riboja atskirus langelius iki 32 767 simbolių, labai ilgi įrašai `.xlsx` faile sutrumpinami; naudok CSV zip arba JSON eksportą, kai reikia viso nesutrumpinto teksto.

<!-- translation-section: export-group-data-as-csv -->

### Eksportuoti visus grupės duomenis CSV formatu (zip)

Pasirink **Eksportuoti visus grupės duomenis CSV formatu (zip)**, kad paruoštum eksportą fone. Kai jis bus baigtas, „Loomio“ el. paštu atsiųs tau nuorodą (galiojančią vieną savaitę), skirtą atsisiųsti `.zip` archyvą su atskiru `.csv` failu kiekvienai lentelei:

- `groups.csv` — grupė ir įtraukti pogrupiai (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktyvios narystės įtrauktose grupėse su tais pačiais stulpeliais kaip **Eksportuoti narius CSV formatu**
- `discussions.csv` — išsaugotos diskusijų gijos (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); atskiros apklausos pateikiamos faile `polls.csv`, o ne čia
- `comments.csv` — išsaugoti komentarai (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksportuojamos apklausos (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — atskiri balsai (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — įrašytos apklausų išvados (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` susieja eilutes, priklausančias tai pačiai gijai failuose `discussions.csv`, `polls.csv` ir `comments.csv`. Kadangi kiekviena lentelė yra atskirame CSV faile su viena antraštės eilute, gali bet kurį failą atidaryti tiesiogiai „LibreOffice“, „Google Sheets“, „Numbers“, „Excel“ arba duomenų scenarijuje ir rūšiuoti ar filtruoti be rankinio tvarkymo.

<!-- translation-section: export-group-data-as-html -->

### Eksportuoti grupės duomenis HTML formatu

Pasirink **Eksportuoti grupės duomenis HTML formatu**, kad fone būtų sugeneruotas vienas skaitomas HTML archyvas. Kai jis bus paruoštas, „Loomio“ el. paštu atsiųs tau vieną savaitę galiojančią atsisiuntimo nuorodą. Failą gali atidaryti neprisijungus bet kurioje interneto naršyklėje.

<!-- translation-section: export-group-data-as-json -->

### Eksportuoti grupės duomenis JSON formatu

Naudok JSON, kad padarytum pilną atsarginę kopiją arba perkeltum savo grupės duomenis į savarankiškai prižiūrimą „Loomio“ serverį. „Loomio“ paruošia eksportą fone ir el. paštu atsiunčia tau vieną savaitę galiojančią atsisiuntimo nuorodą.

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
- Balsai arba išvados iš atvirų apklausų, kurių rezultatai slepiami iki balsavimo pabaigos (CSV, XLSX ir HTML eksportuose)
- Pašalintos balsų priežastys
- Tiesioginės gijos ir apklausos, kurios nepriklauso grupei

<!-- translation-section: export-individual-poll -->

## Eksportuoti atskirą apklausą

Norint eksportuoti išsamius vienos apklausos rezultatus ir kiekvieną balsą, atidaryk apklausos veiksmų meniu (`...`) ir pasirink **Eksportuoti rezultatus (XLSX)** arba **Eksportuoti rezultatus (CSV)**. Kiekvienas, kas gali matyti apklausą, gali ją eksportuoti, kai tik rezultatai tampa prieinami; apklausas, kurių rezultatai slepiami iki balsavimo pabaigos, galima eksportuoti tik jas uždarius.

**Eksportuoti rezultatus (XLSX)** iš karto atsisiunčia vieną `.xlsx` darbaknygę su trimis tvarkingais skirtukais:

- `Poll` — raktų ir reikšmių suvestinė su apklausos metaduomenimis, dalyvavimo skaičiais, grupės ir gijos kontekstu, išvada ir URL
- `Options` — kiekvienos parinkties vieta, balsų skaičius, nesvertinis rezultatas, svertinis rezultatas, procentai ir vidurkis
- `Votes` — kiekvieno balsuotojo eilutė su `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` ir po vieną stulpelį kiekvienai apklausos parinkčiai (`cast_at` yra tuščias žmonėms, kurie buvo pakviesti balsuoti, bet nebalsavo; anoniminėse apklausose identifikuojančios laiko žymos ir balsų svoriai neįtraukiami)

**Eksportuoti rezultatus (CSV)** atsisiunčia tas pačias tris dalis (`poll`, `poll_options`, `votes`) viename `.csv` faile.

Vieno perleidžiamo balso (STV) rinkimams apklausos veiksmų meniu taip pat gali pasirinkti **Eksportuoti biuletenius (BLT)**, kad atsisiųstum biuletenių derinius OpenSTV `.blt` formatu nepriklausomam patikrinimui.

<!-- translation-section: print-thread-to-pdf -->

## Spausdinti giją į PDF

Kad išsaugotum vieną giją savo įrašams, atidaryk jos veiksmų meniu ir pasirink **Spausdinti**. „Loomio“ sugeneruoja HTML puslapį su gijos komentarais, apklausomis, balsais, išvadomis ir formatavimu. Naudok naršyklės spausdinimo įrankį, kad jį atsispausdintum arba išsaugotum kaip PDF, arba nukopijuok turinį į kitą dokumentą.

![Spausdinimo veiksmas grąžinamų butelių diskusijai](discussion_print_discussion.png#width-90)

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
