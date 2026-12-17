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
  introduction: 0a11e41dbcb2e4a1
  export-data: e34ecd43c6e7e784
  export-group-data-as-csv: b3c380b4ae66bf9a
  export-group-data-as-html: cdff3b94d42a7804
  export-group-data-as-json: 669fd258e1aed238
  print-thread-to-pdf: dff66d3b9ea90785
  import-your-group-data-on-another-loomio-server: 348f14a1d49a4307
  export-members-as-csv: fad2534e4c8c4388
  export-polls-as-csv: 135d9f5662702d81
  export-group-data-as-xlsx: bd34a73d373d7d6c
  what-group-exports-exclude: dab305b10a29baf8
  export-individual-poll: 2cf4580d958730d7
title: Datu eksports
title_source: 29049648f87b87f5
title_generated: 0ba86ce9b84c529d
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Grupas datu dublēšana vai eksportēšana

<!-- seo-description: Eksportē Loomio grupas dalībniekus, aptaujas, pilnus XLSX un CSV arhīvus, HTML arhīvus, JSON dublējumkopijas un atsevišķu aptauju rezultātus. -->

Ar grupas datu eksportēšanu tu vari:

- Pārbaudīt savas grupas dalībnieku sarakstu, lomas, amatus, delegāta statusu un balss svaru izklājlapā.
- Eksportēt lēmumu reģistru ar visām aptaujām un secinājumiem savā grupā un apakšgrupās.
- Arhivēt vai analizēt savas grupas pavedienus, komentārus, aptaujas un balsis kā XLSX darbgrāmatu, atsevišķas CSV tabulas vai HTML arhīvu.
- Eksportēt atsevišķas aptaujas rezultātus XLSX, CSV vai BLT formātā.
- [Drukāt vai saglabāt pavediena vai aptaujas PDF failus savam arhīvam.](#print-thread-to-pdf)
- Pārcelt savu grupu, tostarp tās lietotājus, pavedienus, aptaujas un failus, uz citu Loomio serveri.

Šo funkciju vari izmantot, lai pārietu no Loomio mitinātā pakalpojuma uz [pašmitinātu serveri](https://github.com/loomio/loomio). Ja uzturi savu serveri un vēlies pāriet uz Loomio pārvaldīto mitināšanu ASV, ES vai Austrālijā, [sazinies ar mums](/contact).

[Sazinies ar mums](/contact), ja vēlies pārcelt grupu no loomio.com uz reģionālu pakalpojumu (loomio.eu Eiropai vai loomio.nz Austrālijai un Jaunzēlandei).

<!-- translation-section: export-data -->

## Grupas datu eksportēšana

Grupas datus var eksportēt tikai grupas administrators. Grupas lapā atver sadaļu **Iestatījumi** un izvēlies **Eksportēt grupas datus**.

![Darbība “Eksportēt grupas datus” Oatmilk Cooperative iestatījumu lapā](group_export_group_data.png)

Loomio sagatavo grupas eksportus fonā un, kad fails ir gatavs, nosūta tev e-pastā lejupielādes saiti. Saites ir aktīvas vienu nedēļu.

| Formāts | Izvade | Vispiemērotākais |
| --- | --- | --- |
| **Dalībnieki (CSV)** | Viens `.csv` fails | Dalībnieku, lomu, amatu, delegātu un balss svaru pārbaudei pirms balsojuma vai kopsapulces |
| **Aptaujas (CSV)** | Viens `.csv` fails | Lēmumu reģistra pārskatīšanai ar aptaujām, dalības skaitu, iestatījumiem un secinājumiem |
| **Visi grupas dati (XLSX)** | Viena `.xlsx` darbgrāmata (7 cilnes) | Visu grupas tabulu atvēršanai programmās LibreOffice, Google Sheets, Numbers vai Excel bez atarhivēšanas |
| **Visi grupas dati (CSV zip)** | `.zip` arhīvs ar vienu `.csv` failu katrai tabulai | Pilnas grupas vēstures analizēšanai skriptos vai izklājlapās bez šūnas garuma ierobežojuma |
| **HTML** | Viens `.html` fails | Lasāma pārlūkprogrammas arhīva saglabāšanai ar savas grupas diskusijām un aptaujām |
| **JSON** | Viens `.json` fails | Grupas pārcelšanai uz pašmitinātu Loomio serveri vai pilnas dublējumkopijas izveidei |

<!-- translation-section: export-members-as-csv -->

### Eksportēt dalībniekus CSV formātā

Izvēlies **Eksportēt dalībniekus CSV formātā**, lai izveidotu vienu `.csv` failu, kurā uzskaitīta katra aktīvā dalība grupā un visās iekļautajās apakšgrupās, ar vienu dalībnieka rindu katrai grupai. Kad fails būs gatavs, Loomio nosūtīs tev e-pastā lejupielādes saiti, kas būs derīga vienu nedēļu.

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

Izvēlies **Eksportēt aptaujas CSV formātā**, lai izveidotu vienu `.csv` lēmumu reģistru, kas aptver visas eksportējamās aptaujas grupā un visās iekļautajās apakšgrupās. Kad fails būs gatavs, Loomio nosūtīs tev e-pastā lejupielādes saiti, kas būs derīga vienu nedēļu.

Iekļautās kolonnas:

- `ID`, `Key`, `Group ID`, `Group name` un `Topic ID`
- `Title`, `Poll type`, `Author ID` un `Author name`
- `Opened at`, `Closing at` un `Closed at`
- `Vote count cast` un `Vote count eligible`
- `Weighted voting`, `Anonymous` un `Hide results`
- `Outcome statement` un `Poll URL`

Ja aptaujā rezultāti tiek slēpti līdz balsošanas beigām un tā joprojām ir atvērta, `Outcome statement` paliek tukšs līdz aptaujas slēgšanai. Atvērtas anonīmas aptaujas tiek izlaistas, līdz tās tiek slēgtas.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksportēt visus grupas datus XLSX formātā

Izvēlies **Eksportēt visus grupas datus XLSX formātā**, lai fonā izveidotu vienu `.xlsx` izklājlapas darbgrāmatu. Kad fails būs gatavs, Loomio nosūtīs tev e-pastā lejupielādes saiti, kas būs derīga vienu nedēļu.

Darbgrāmatā ir septiņas cilnes (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` un `Outcomes`) ar tām pašām kolonnām kā CSV zip eksportā, iesaldētām treknraksta galvenes rindām un droši ierakstītām teksta šūnām, lai lietotāju teksts nekad netiktu izpildīts kā formula. Tā kā XLSX formāts ierobežo atsevišķas šūnas līdz 32 767 rakstzīmēm, ļoti gari ieraksti `.xlsx` failā tiek saīsināti; izmanto CSV zip vai JSON eksportu, ja tev nepieciešams pilns nesaīsināts teksts.

<!-- translation-section: export-group-data-as-csv -->

### Eksportēt visus grupas datus CSV (zip) formātā

Izvēlies **Eksportēt visus grupas datus CSV (zip) formātā**, lai sagatavotu eksportu fonā. Kad tas būs pabeigts, Loomio nosūtīs tev e-pastā saiti (derīgu vienu nedēļu) `.zip` arhīva lejupielādei, kurā ir viens atsevišķs `.csv` fails katrai tabulai:

- `groups.csv` — grupa un iekļautās apakšgrupas (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktīvās dalības iekļautajās grupās ar tām pašām kolonnām kā **Eksportēt dalībniekus CSV formātā**
- `discussions.csv` — saglabātie diskusiju pavedieni (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); atsevišķas aptaujas tiek iekļautas `polls.csv`, nevis šeit
- `comments.csv` — saglabātie komentāri (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksportējamās aptaujas (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — atsevišķās balsis (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — reģistrētie aptauju secinājumi (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` sasaista rindas, kas pieder tam pašam pavedienam starp `discussions.csv`, `polls.csv` un `comments.csv`. Tā kā katra tabula atrodas savā CSV failā ar vienu galvenes rindu, jebkuru failu vari atvērt tieši LibreOffice, Google Sheets, Numbers, Excel vai datu skriptā un kārtot vai filtrēt bez manuālas sakopšanas.

<!-- translation-section: export-group-data-as-html -->

### Eksportēt grupas datus HTML formātā

Izvēlies **Eksportēt grupas datus HTML formātā**, lai fonā izveidotu vienu lasāmu HTML arhīvu. Kad fails būs gatavs, Loomio nosūtīs tev e-pastā lejupielādes saiti, kas būs derīga vienu nedēļu. Failu vari atvērt bezsaistē jebkurā tīmekļa pārlūkprogrammā.

<!-- translation-section: export-group-data-as-json -->

### Eksportēt grupas datus JSON formātā

Izmanto JSON, lai izveidotu pilnu dublējumkopiju vai pārceltu savas grupas datus uz pašmitinātu Loomio serveri. Loomio sagatavo eksportu fonā un nosūta tev e-pastā lejupielādes saiti, kas ir derīga vienu nedēļu.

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
- Rediģētus vai dzēstus balsošanas pamatojumus
- Tiešos pavedienus un aptaujas, kas nepieder grupai

<!-- translation-section: export-individual-poll -->

## Eksportēt atsevišķu aptauju

Lai eksportētu detalizētus rezultātus un katru balsi vienai aptaujai, atver aptaujas darbību izvēlni (`...`) un izvēlies **Eksportēt rezultātus (XLSX)** vai **Eksportēt rezultātus (CSV)**. Ikviens, kurš var skatīt aptauju, var to eksportēt, tiklīdz ir pieejami rezultāti; aptaujas, kurām iestatīts slēpt rezultātus līdz balsošanas beigām, var eksportēt tikai pēc slēgšanas.

**Eksportēt rezultātus (XLSX)** uzreiz lejupielādē vienu `.xlsx` darbgrāmatu ar trim pārskatāmām cilnēm:

- `Poll` — atslēgas–vērtības kopsavilkums par aptaujas metadatiem, dalības skaitu, grupas un pavediena kontekstu, secinājumu un URL
- `Options` — katra varianta rangs, balsu skaits, nesvērtais punktu skaits, svērtais punktu skaits, procenti un vidējā vērtība
- `Votes` — katra balsotāja rinda ar `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` un vienu kolonnu katram aptaujas variantam (`cast_at` ir tukšs personām, kuras tika uzaicinātas balsot, bet nav nobalsojušas; anonīmās aptaujās identificējošie laika zīmogi un balss svars tiek izlaisti)

**Eksportēt rezultātus (CSV)** lejupielādē tās pašas trīs sadaļas (`poll`, `poll_options`, `votes`) vienā `.csv` failā.

Vienotās pārnesamās balss (STV) vēlēšanām aptaujas darbību izvēlnē vari izvēlēties arī **Eksportēt biļetenus (BLT)**, lai lejupielādētu biļetenu modeļus OpenSTV `.blt` formātā neatkarīgai pārbaudei.

<!-- translation-section: print-thread-to-pdf -->

## Drukāt pavedienu PDF formātā

Lai saglabātu atsevišķu pavedienu savam arhīvam, atver tā darbību izvēlni un izvēlies **Drukāt**. Loomio izveido HTML lapu ar pavediena komentāriem, aptaujām, balsīm, secinājumiem un formatējumu. Izmanto pārlūkprogrammas drukāšanas rīku, lai to izdrukātu vai saglabātu kā PDF, vai nokopē saturu citā dokumentā.

![Darbība Drukāt diskusijai par atkārtoti lietojamām pudelēm](discussion_print_discussion.png#width-90)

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
