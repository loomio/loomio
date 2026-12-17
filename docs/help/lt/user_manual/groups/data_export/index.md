---
sections:
  introduction: c9b0e9850c4ed11f
  export-data: 321428e867497678
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: f1763714de96ddb5
  export-data: 1652d24547083c6b
  export-group-data-as-csv: ffc5fd456920c1d0
  export-group-data-as-html: 65c0976c16d7895f
  export-group-data-as-json: 507cf0ba914ae86a
  import-your-group-data-on-another-loomio-server: 2fba48b84ed4348a
title: Duomenų eksportavimas
title_source: 29049648f87b87f5
title_generated: c03ec434135ec44c
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Grupės duomenų atsarginė kopija arba eksportavimas

Su grupės duomenų eksportavimu gali:

- Atsisiųsti narių duomenis, kad patikrintum grupės narystę.
- Archyvuoti arba analizuoti savo grupės gijas, komentarus ir apklausas.
- Atidaryti apklausos rezultatus skaičiuoklėje arba scenarijuje.
- [Atsispausdinti arba išsaugoti giją kaip PDF ar Markdown](/en/user_manual/discussions/using_discussions#print) savo įrašams.
- Perkelti savo grupę, įskaitant jos naudotojus, gijas, apklausas ir failus, į kitą „Loomio“ serverį.

Šią funkciją gali naudoti, kad pereitum iš „Loomio“ prieglobos paslaugos į [savarankiškai prižiūrimą serverį](https://github.com/loomio/loomio). Jei turi savo serverį ir nori pereiti prie „Loomio“ valdomos prieglobos JAV, ES arba Australijoje, [susisiek su mumis](/contact).

[Susisiek su mumis](/contact), jei nori perkelti grupę iš loomio.com į regioninę paslaugą (loomio.eu Europai arba loomio.nz Australijai ir Naujajai Zelandijai).

<!-- translation-section: export-data -->

## Eksportuoti duomenis

Grupės duomenis gali eksportuoti tik grupės administratorius. Grupės puslapyje atidaryk **Nustatymai** ir pasirink **Eksportuoti grupės duomenis**.

![Grupės duomenų eksportavimo puslapis, kuriame rodomos CSV, HTML ir JSON atsisiuntimo parinktys](group_export_group_data.png)

„Loomio“ paruošia eksportą fone ir el. paštu atsiunčia tau atsisiuntimo nuorodą, kai jis būna paruoštas. Nuoroda galioja vieną savaitę.

<!-- translation-section: export-group-data-as-csv -->

### Eksportuoti grupės duomenis CSV formatu

Naudok CSV, kad peržiūrėtum grupės duomenis, įskaitant narių informaciją ir veiklą, skaičiuoklėje, pavyzdžiui, „Microsoft Excel“ arba „Google Sheets“.

<!-- translation-section: export-group-data-as-html -->

### Eksportuoti grupės duomenis HTML formatu

Naudok HTML, kad išsaugotum skaitomą savo grupės diskusijų ir apklausų kopiją archyvavimui.

<!-- translation-section: export-group-data-as-json -->

### Eksportuoti grupės duomenis JSON formatu

Naudok JSON, kad perkeltum savo grupės duomenis į savarankiškai prižiūrimą „Loomio“ serverį.

Į JSON eksportą įtraukiama:

- Grupė, jos nariai ir prašymai prisijungti
- Gijos, komentarai, reakcijos, žymos, šablonai, pranešimai ir susiję įrašai iš įtrauktų grupių
- Apklausos, parinktys, balsai ir išvados; anoniminė apklausa įtraukiama tik ją uždarius
- Pogrupiai, kuriems priklausai
- Atviri, uždari ir pagrindinei grupei matomi pogrupiai, kai eksportuoji jų pagrindinę grupę kaip pagrindinės grupės administratorius, net jei tiems pogrupiams nepriklausai
- Nuorodos į failus ir paveikslėlius, pridėtus prie įtraukto turinio

Į JSON eksportą neįtraukiama:

- Slapti pogrupiai, kuriems nepriklausai, įskaitant jų narystę ir turinį
- Pogrupiai, laukiantys ištrynimo
- Neuždarytos anoniminės apklausos
- Tiesioginės gijos ir apklausos, kurios nepriklauso grupei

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
