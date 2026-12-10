---
sections:
  introduction: 988679ffd3d29834
  export-data: '024783a0614721d2'
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: 2d0a1dad4d9edd75
  export-data: b685b8df50d29b32
  export-group-data-as-csv: 8ab05d5d71a41ffe
  export-group-data-as-html: 563869391e49f55f
  export-group-data-as-json: 5a617986bb3060b7
  print-thread-to-pdf: dff66d3b9ea90785
  import-your-group-data-on-another-loomio-server: 348f14a1d49a4307
title: Datu eksports
title_source: 29049648f87b87f5
title_generated: 0ba86ce9b84c529d
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Grupas datu dublēšana vai eksportēšana

Ar grupas datu eksportēšanu tu vari:

- Lejupielādēt dalībnieku datus, lai pārbaudītu dalību grupā.
- Arhivēt vai analizēt savas grupas pavedienus, komentārus un aptaujas.
- Atvērt aptaujas rezultātus izklājlapā vai skriptā.
- [Drukāt vai saglabāt pavediena vai aptaujas PDF failus savam arhīvam.](#print-thread-to-pdf)
- Pārcelt savu grupu, tostarp tās lietotājus, pavedienus, aptaujas un failus, uz citu Loomio serveri.

Šo funkciju vari izmantot, lai pārietu no Loomio mitinātā pakalpojuma uz [pašmitinātu serveri](https://github.com/loomio/loomio). Ja uzturi savu serveri un vēlies pāriet uz Loomio pārvaldīto mitināšanu ASV, ES vai Austrālijā, [sazinies ar mums](/contact).

[Sazinies ar mums](/contact), ja vēlies pārcelt grupu no loomio.com uz reģionālu pakalpojumu (loomio.eu Eiropai vai loomio.nz Austrālijai un Jaunzēlandei).

<!-- translation-section: export-data -->

## Datu eksportēšana

Grupas datus var eksportēt tikai grupas administrators. Grupas lapā atver sadaļu **Iestatījumi** un izvēlies **Eksportēt grupas datus**.

![Darbība “Eksportēt grupas datus” Oatmilk Cooperative iestatījumu lapā](group_export_group_data.png)

Loomio sagatavo eksportu fonā un, kad tas ir gatavs, nosūta tev e-pastā lejupielādes saiti. Saite ir aktīva vienu nedēļu.

<!-- translation-section: export-group-data-as-csv -->

### Eksportēt grupas datus CSV formātā

Izmanto CSV, lai skatītu grupas datus, tostarp informāciju par dalībniekiem un aktivitāti, izklājlapā, piemēram, Microsoft Excel vai Google Sheets.

<!-- translation-section: export-group-data-as-html -->

### Eksportēt grupas datus HTML formātā

Izmanto HTML, lai arhivēšanas nolūkos saglabātu lasāmu savas grupas diskusiju un aptauju kopiju.

<!-- translation-section: export-group-data-as-json -->

### Eksportēt grupas datus JSON formātā

Izmanto JSON, lai pārceltu savas grupas datus uz pašmitinātu Loomio serveri.

JSON eksports ietver:

- Grupu, tās dalībniekus un dalības pieprasījumus
- Pavedienus, komentārus, reakcijas, birkas, veidnes, paziņojumus un saistītos ierakstus no iekļautajām grupām
- Aptaujas, variantus, balsis un secinājumus; anonīma aptauja tiek iekļauta tikai pēc tam, kad tā ir slēgta
- Apakšgrupas, kurām tu piederi
- Atvērtas, slēgtas un pamatgrupai redzamas apakšgrupas, kad eksportē to pamatgrupu kā pamatgrupas administrators, pat ja tu nepiederi šīm apakšgrupām
- Atsauces uz failiem un attēliem, kas pievienoti iekļautajam saturam

JSON eksports neietver:

- Slepenas apakšgrupas, kurām tu nepiederi, tostarp to dalībniekus un saturu
- Apakšgrupas, kas gaida dzēšanu
- Anonīmas aptaujas, kas nav slēgtas
- Tiešos pavedienus un aptaujas, kas nepieder grupai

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
