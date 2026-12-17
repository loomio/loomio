---
sections:
  introduction: c9b0e9850c4ed11f
  export-data: 321428e867497678
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: 5af1faeee6367384
  export-data: 6fc1929d3789cad1
  export-group-data-as-csv: e809979d39ce6ccd
  export-group-data-as-html: d37e2bb42aff7080
  export-group-data-as-json: '084f6764437eb425'
  import-your-group-data-on-another-loomio-server: 84ea6561381d1838
title: Eksport danych
title_source: 29049648f87b87f5
title_generated: 324b87606f54606c
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Kopia zapasowa lub eksport danych grupy

Eksport danych grupy pozwala ci:

- Pobrać dane członków, aby sprawdzić skład grupy.
- Archiwizować lub analizować wątki, komentarze i ankiety grupy.
- Otwierać wyniki ankiet w arkuszu kalkulacyjnym lub skrypcie.
- [Drukować wątek lub zapisywać go jako PDF albo Markdown](/en/user_manual/discussions/using_discussions#print) do swojej dokumentacji.
- Przenieść grupę wraz z jej użytkownikami, wątkami, ankietami i plikami na inny serwer Loomio.

Możesz użyć tej funkcji, aby przenieść grupę z hostowanej usługi Loomio na [samodzielnie hostowany serwer](https://github.com/loomio/loomio). Jeśli prowadzisz własny serwer i chcesz przejść na hosting zarządzany przez Loomio w USA, UE lub Australii, [skontaktuj się z nami](/contact).

[Skontaktuj się z nami](/contact), jeśli chcesz przenieść grupę z loomio.com do usługi regionalnej (loomio.eu dla Europy lub loomio.nz dla Australii i Nowej Zelandii).

<!-- translation-section: export-data -->

## Eksport danych

Tylko administrator grupy może eksportować jej dane. Otwórz **Ustawienia** na stronie grupy i wybierz **Eksportuj dane grupy**.

![Strona eksportu danych grupy pokazująca opcje pobierania w formatach CSV, HTML i JSON](group_export_group_data.png)

Loomio przygotowuje eksport w tle i wysyła ci e-mailem link do pobrania, gdy eksport jest gotowy. Link pozostaje aktywny przez tydzień.

<!-- translation-section: export-group-data-as-csv -->

### Eksport danych grupy w formacie CSV

Użyj formatu CSV, aby przeglądać dane grupy, w tym dane członków i ich aktywność, w arkuszu kalkulacyjnym, takim jak Microsoft Excel lub Arkusze Google.

<!-- translation-section: export-group-data-as-html -->

### Eksport danych grupy w formacie HTML

Użyj formatu HTML, aby zapisać czytelną kopię dyskusji i ankiet grupy do celów archiwalnych.

<!-- translation-section: export-group-data-as-json -->

### Eksport danych grupy w formacie JSON

Użyj formatu JSON, aby przenieść dane grupy na samodzielnie hostowany serwer Loomio.

Eksport JSON obejmuje:

- Grupę, jej członków i prośby o dołączenie
- Wątki, komentarze, reakcje, tagi, szablony, powiadomienia i powiązane rekordy z uwzględnionych grup
- Ankiety, opcje, głosy i konkluzje; anonimowa ankieta jest uwzględniana dopiero po jej zamknięciu
- Podgrupy, do których należysz
- Podgrupy otwarte, zamknięte i widoczne dla grupy nadrzędnej, gdy eksportujesz ich grupę nadrzędną jako jej administrator, nawet jeśli nie należysz do tych podgrup
- Odwołania do plików i obrazów dołączonych do uwzględnionych treści

Eksport JSON nie obejmuje:

- Tajnych podgrup, do których nie należysz, w tym ich członków i treści
- Podgrup oczekujących na usunięcie
- Anonimowych ankiet, które nie zostały zamknięte
- Bezpośrednich wątków i ankiet, które nie należą do grupy

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Import danych grupy na innym serwerze Loomio

Ta sekcja jest przeznaczona dla administratorów prowadzących samodzielnie hostowany serwer Loomio. Instrukcje konfiguracji znajdziesz w [repozytorium Loomio](https://github.com/loomio/loomio).

1. Skopiuj plik `.json` do folderu `import` kontenera:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Otwórz konsolę Rails w uruchomionym kontenerze:

```sh
docker exec -ti loomio-app rails console
```

3. Uruchom usługę importu:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
