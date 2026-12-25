---
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: 64fe3247bef66674
  export-data: b59857dd157c467c
  export-group-data-as-csv: 4d7e122760cbfd8f
  export-group-data-as-html: 12af31334f4bd740
  export-group-data-as-json: 64e6654348abb192
  import-your-group-data-on-another-loomio-server: 348f14a1d49a4307
  export-members-as-csv: 32a30ffecff56abc
  export-polls-as-csv: 9ad1b504bf898b65
  export-group-data-as-xlsx: 770c5a0f4d5d19a4
  what-group-exports-exclude: 7e47d9695463cdfe
  export-individual-poll: a4d650da7415de3f
title: Datu eksports
title_source: 29049648f87b87f5
title_generated: 0ba86ce9b84c529d
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Grupas datu dublēšana vai eksportēšana

<!-- seo-description: Eksportē Loomio grupas dalībniekus, aptaujas, pilnus XLSX un CSV arhīvus, HTML arhīvus, JSON dublējumkopijas un atsevišķu aptauju rezultātus. -->

Ar grupas datu eksportēšanu tu vari:

- Pārbaudīt savas grupas dalībnieku sarakstu, lomas, amatus, delegāta statusu un balss svaru izklājlapā.
- Eksportēt lēmumu reģistru ar visām aptaujām un secinājumiem savā grupā un apakšgrupās.
- Arhivēt vai analizēt savas grupas pavedienus, komentārus, aptaujas un balsis kā XLSX darbgrāmatu, atsevišķas CSV tabulas vai HTML arhīvu.
- Eksportēt atsevišķas aptaujas rezultātus XLSX, CSV vai BLT formātā.
- [Drukāt vai saglabāt pavedienu PDF vai Markdown formātā](/en/user_manual/discussions/using_discussions#print) savam arhīvam.
- Pārcelt savu grupu, tostarp tās lietotājus, pavedienus, aptaujas un failus, uz citu Loomio serveri.

Šo funkciju vari izmantot, lai pārietu no Loomio mitinātā pakalpojuma uz [pašmitinātu serveri](https://github.com/loomio/loomio). Ja uzturi savu serveri un vēlies pāriet uz Loomio pārvaldīto mitināšanu ASV, ES vai Austrālijā, [sazinies ar mums](/contact).

[Sazinies ar mums](/contact), ja vēlies pārcelt grupu no loomio.com uz reģionālu pakalpojumu (loomio.eu Eiropai vai loomio.nz Austrālijai un Jaunzēlandei).

<!-- translation-section: export-data -->

## Eksportēt grupas datus

Grupas datus var eksportēt tikai grupas administrators. Grupas lapā atver sadaļu **Iestatījumi** un izvēlies **Eksportēt grupas datus**.

![Lapa “Eksportēt grupas datus” ar CSV, XLSX, HTML un JSON lejupielādes iespējām](group_export_group_data.png)

Loomio sagatavo grupas eksportus fonā un, kad fails ir gatavs, nosūta tev e-pastā lejupielādes saiti. Saites ir aktīvas vienu nedēļu.

| Formāts | Izvade | Piemērotākais lietojums |
| --- | --- | --- |
| **Dalībnieki (CSV)** | Viens `.csv` fails | Dalībnieku, lomu, amatu, delegātu un balss svara pārbaudei pirms balsojuma vai kopsapulces |
| **Aptaujas (CSV)** | Viens `.csv` fails | Aptauju, dalības skaitu, iestatījumu un secinājumu lēmumu reģistra pārskatīšanai |
| **Visi grupas dati (XLSX)** | Viena `.xlsx` darbgrāmata (7 cilnes) | Visu grupas tabulu atvēršanai LibreOffice, Google Sheets, Numbers vai Excel bez atarhivēšanas |
| **Visi grupas dati (CSV zip)** | `.zip` arhīvs ar vienu `.csv` katrai tabulai | Pilnas grupas vēstures analīzei skriptos vai izklājlapās bez šūnu garuma ierobežojuma |
| **HTML (zip)** | `.zip` arhīvs ar saistītām `.html` lapām | Tavas grupas, apakšgrupu, pavedienu, aptauju un dalībnieku pārlūkošanai bezsaistē tīmekļa pārlūkprogrammā vai lapu drukāšanai |
| **JSON** | Viens `.json` fails | Grupas pārcelšanai uz pašmitinātu Loomio serveri vai pilnas dublējumkopijas izveidei |

<!-- translation-section: export-members-as-csv -->

### Eksportēt dalībniekus CSV formātā

Izvēlies **Eksportēt dalībniekus CSV formātā**, lai izveidotu vienu `.csv` failu, kurā uzskaitīta katra aktīvā dalība grupā un iekļautajās apakšgrupās, ar vienu dalībnieka rindu katrai grupai. Kad fails ir gatavs, Loomio nosūta tev e-pastā lejupielādes saiti, kas derīga vienu nedēļu.

Iekļautās kolonnas:

- `Group ID` un `Group name`
- `User ID`, `User name` un `User email`
- `Admin` un `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` un `Accepted at`

Tas ir noderīgi, gatavojoties vēlēšanām vai [svērtajai balsošanai](/en/user_manual/polls/weighted_voting), kad pirms aptaujas atvēršanas vēlies izklājlapā pārbaudīt katra dalībnieka delegāta statusu, lomu un balss svaru.

<!-- translation-section: export-polls-as-csv -->

### Eksportēt aptaujas CSV formātā

Izvēlies **Eksportēt aptaujas CSV formātā**, lai izveidotu vienu `.csv` lēmumu reģistru ar katru eksportējamo aptauju grupā un iekļautajās apakšgrupās. Kad fails ir gatavs, Loomio nosūta tev e-pastā lejupielādes saiti, kas derīga vienu nedēļu.

Iekļautās kolonnas:

- `ID`, `Key`, `Group ID`, `Group name` un `Topic ID`
- `Title`, `Poll type`, `Author ID` un `Author name`
- `Opened at`, `Closing at` un `Closed at`
- `Vote count cast` un `Vote count eligible`
- `Weighted voting`, `Anonymous` un `Hide results`
- `Outcome statement` un `Poll URL`

Ja aptauja slēpj rezultātus līdz balsošanas beigām un joprojām ir atvērta, `Outcome statement` paliek tukšs līdz aptaujas slēgšanai. Atvērtas anonīmas aptaujas tiek izlaistas, līdz tās tiek slēgtas.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksportēt visus grupas datus XLSX formātā

Izvēlies **Eksportēt visus grupas datus XLSX formātā**, lai fonā izveidotu vienu `.xlsx` izklājlapas darbgrāmatu. Kad fails ir gatavs, Loomio nosūta tev e-pastā lejupielādes saiti, kas derīga vienu nedēļu.

Darbgrāmata satur septiņas cilnes (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` un `Outcomes`) ar tām pašām kolonnām kā CSV zip eksportā, iesaldētām treknraksta galvenes rindām un droši ierakstītām teksta šūnām, lai lietotāju teksts nekad netiktu izpildīts kā formula. Tā kā XLSX formāts ierobežo atsevišķas šūnas līdz 32 767 rakstzīmēm, ļoti gari ieraksti `.xlsx` failā tiek saīsināti; izmanto CSV zip vai JSON eksportu, ja tev nepieciešams pilns, nesaīsināts teksts.

<!-- translation-section: export-group-data-as-csv -->

### Eksportēt visus grupas datus CSV (zip) formātā

Izvēlies **Eksportēt visus grupas datus CSV (zip) formātā**, lai sagatavotu eksportu fonā. Kad tas ir pabeigts, Loomio nosūta tev e-pastā saiti (derīgu vienu nedēļu) `.zip` arhīva lejupielādei, kurā katrai tabulai ir atsevišķs `.csv` fails:

- `groups.csv` — grupa un iekļautās apakšgrupas (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktīvās dalības iekļautajās grupās ar tām pašām kolonnām kā sadaļā **Eksportēt dalībniekus CSV formātā**
- `discussions.csv` — saglabātie diskusiju pavedieni (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); atsevišķas aptaujas tiek iekļautas `polls.csv`, nevis šeit
- `comments.csv` — saglabātie komentāri (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksportējamās aptaujas (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — atsevišķās balsis (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — ierakstītie aptauju secinājumi (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` sasaista rindas, kas pieder tam pašam pavedienam starp `discussions.csv`, `polls.csv` un `comments.csv`. Tā kā katra tabula atrodas savā CSV failā ar vienu galvenes rindu, vari atvērt jebkuru failu tieši LibreOffice, Google Sheets, Numbers, Excel vai datu skriptā un kārtot vai filtrēt to bez manuālas apstrādes.

<!-- translation-section: export-group-data-as-html -->

### Eksportēt grupas datus HTML formātā

Izvēlies **Eksportēt grupas datus HTML formātā**, lai fonā izveidotu pārlūkojamu bezsaistes HTML arhīvu tavai grupai. Kad fails ir gatavs, Loomio nosūta tev e-pastā lejupielādes saiti, kas derīga vienu nedēļu.

Atarhivē lejupielādēto failu un atver `index.html` jebkurā tīmekļa pārlūkprogrammā. Arhīvs atspoguļo tavas grupas izkārtojumu ar saistītām lapām:

- Galvenajai grupai un katrai iekļautajai apakšgrupai ar cilnēm un tiešo filtrēšanu sadaļām **Pavedieni**, **Aptaujas**, **Dalībnieki** un **Apakšgrupas**
- Katram saglabātajam diskusijas pavedienam (`threads/`), ieskaitot tā pilno aktivitāšu plūsmu bez lappušu dalījuma, komentārus, iegultos aptauju rezultātus un saites uz katru aptauju
- Katrai eksportējamajai aptaujai (`polls/`), parādot balsošanas noteikumus, rezultātus, secinājumus, atsevišķās balsis un pamatojumus (neanonīmām aptaujām), kā arī komentārus patstāvīgajās aptaujās

Arhīva lapās tiek izmantots tas pats drukājamais izkārtojums, ko iegūsti, izvēloties **Drukāt** pavedienā vai aptaujā Loomio. Dalībnieku e-pasta adreses dalībnieku sarakstā nav iekļautas.

<!-- translation-section: export-group-data-as-json -->

### Eksportēt grupas datus JSON formātā

Izmanto JSON, lai izveidotu pilnu dublējumkopiju vai pārceltu savas grupas datus uz pašmitinātu Loomio serveri. Loomio sagatavo eksportu fonā un nosūta tev e-pastā lejupielādes saiti, kas derīga vienu nedēļu.

JSON eksports ietver:

- Grupu, tās dalībniekus un dalības pieprasījumus
- Pavedienus, komentārus, reakcijas, birkas, veidnes, paziņojumus un saistītos ierakstus no iekļautajām grupām
- Aptaujas, variantus, balsis un secinājumus; anonīma aptauja tiek iekļauta tikai pēc tam, kad tā ir slēgta
- Apakšgrupas, kurām tu piederi
- Atvērtas, slēgtas un pamatgrupai redzamas apakšgrupas, kad eksportē to pamatgrupu kā pamatgrupas administrators, pat ja tu nepiederi šīm apakšgrupām
- Atsauces uz failiem un attēliem, kas pievienoti iekļautajam saturam

<!-- translation-section: what-group-exports-exclude -->

### Ko grupas eksporti neietver

Lai aizsargātu dalībnieku privātumu un balsošanas integritāti, grupas eksporti (CSV, XLSX, HTML un JSON) neietver:

- Slepenas apakšgrupas, kurām tu nepiederi, tostarp to dalībniekus un saturu
- Apakšgrupas vai ierakstus, kas ir dzēsti vai gaida dzēšanu
- Anonīmas aptaujas, kas nav slēgtas
- Balsis vai secinājumus no atvērtām aptaujām, kurām iestatīts slēpt rezultātus līdz balsošanas beigām (CSV, XLSX un HTML eksportos)
- Dzēstus balsojuma pamatojumus
- Tiešos pavedienus un aptaujas, kas nepieder grupai

<!-- translation-section: export-individual-poll -->

## Atsevišķas aptaujas eksportēšana

Lai eksportētu detalizētus rezultātus un katru balsi vienai aptaujai, atver aptaujas darbību izvēlni (`...`) un izvēlies **Drukāt**, **Eksportēt rezultātus (XLSX)** vai **Eksportēt rezultātus (CSV)**. Ikviens, kurš var skatīt aptauju, var to izdrukāt, un ikviens, kurš to var skatīt, var eksportēt XLSX vai CSV, tiklīdz ir pieejami tās rezultāti; aptaujās, kurām iestatīts slēpt rezultātus līdz balsošanas slēgšanai, rezultāti un balsis tiek slēpti līdz slēgšanai.

**Eksportēt rezultātus (XLSX)** uzreiz lejupielādē vienu `.xlsx` darbgrāmatu ar trim pārskatāmām cilnēm:

- `Poll` — atslēgas–vērtības kopsavilkums ar aptaujas metadatiem, dalības skaitiem, grupas un pavediena kontekstu, secinājumu un URL
- `Options` — katra varianta rangs, balsu skaits, nesvērtais punktu skaits, svērtais punktu skaits, procenti un vidējā vērtība
- `Votes` — katra balsotāja rinda ar `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` un vienu kolonnu katram aptaujas variantam (`cast_at` ir tukšs cilvēkiem, kuri tika uzaicināti balsot, bet nav nobalsojuši; anonīmās aptaujās identificējošie laika zīmogi un balss svars tiek izlaisti)

**Eksportēt rezultātus (CSV)** lejupielādē tās pašas trīs sadaļas (`poll`, `poll_options`, `votes`) vienā `.csv` failā.

Vienas nododamās balss (STV) vēlēšanām aptaujas darbību izvēlnē vari izvēlēties arī **Eksportēt biļetenus (BLT)**, lai neatkarīgai pārbaudei lejupielādētu biļetenu datus OpenSTV `.blt` formātā.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importēt grupas datus citā Loomio serverī

Šī sadaļa ir paredzēta administratoriem, kuri uztur pašmitinātu Loomio serveri. Iestatīšanas instrukcijas skati [Loomio repozitorijā](https://github.com/loomio/loomio).

1. Nokopē `.json` failu konteinera mapē `import`:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Atver Rails konsoli darbojošajā konteinerā:

```sh
docker exec -ti loomio-app rails console
```

3. Palaid importēšanas servisu:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
