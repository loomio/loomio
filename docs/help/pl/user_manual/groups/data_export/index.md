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
  introduction: afccd38a9e9902bd
  export-data: 2703fdf4235622bf
  export-group-data-as-csv: 98f39fd7665d1167
  export-group-data-as-html: 44e480f224fe895b
  export-group-data-as-json: 594929000d7cb6ca
  import-your-group-data-on-another-loomio-server: 84ea6561381d1838
  export-members-as-csv: d4ea486ffabf399b
  export-polls-as-csv: b043d0d21d056d8b
  export-group-data-as-xlsx: 9a62cd17318edc62
  what-group-exports-exclude: ca411faf1f672cc8
  export-individual-poll: 2df18171c70a9734
title: Eksport danych
title_source: 29049648f87b87f5
title_generated: 324b87606f54606c
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Kopia zapasowa lub eksport danych grupy

<!-- seo-description: Eksportuj członków grupy Loomio, ankiety, pełne archiwa XLSX i CSV, archiwa HTML, kopie zapasowe JSON oraz wyniki pojedynczych ankiet. -->

Eksport danych grupy pozwala ci:

- Zweryfikować w arkuszu kalkulacyjnym listę członków grupy, ich role, tytuły, status delegata oraz wagi głosów.
- Wyeksportować rejestr decyzji zawierający wszystkie ankiety i konkluzje z grupy oraz podgrup.
- Archiwizować lub analizować wątki, komentarze, ankiety i głosy grupy jako skoroszyt XLSX, osobne tabele CSV lub archiwum HTML.
- Eksportować wyniki pojedynczej ankiety w formacie XLSX, CSV lub BLT.
- [Drukować wątek lub zapisywać go jako PDF albo Markdown](/en/user_manual/discussions/using_discussions#print) do swojej dokumentacji.
- Przenieść grupę wraz z jej użytkownikami, wątkami, ankietami i plikami na inny serwer Loomio.

Możesz użyć tej funkcji, aby przenieść grupę z hostowanej usługi Loomio na [samodzielnie hostowany serwer](https://github.com/loomio/loomio). Jeśli prowadzisz własny serwer i chcesz przejść na hosting zarządzany przez Loomio w USA, UE lub Australii, [skontaktuj się z nami](/contact).

[Skontaktuj się z nami](/contact), jeśli chcesz przenieść grupę z loomio.com do usługi regionalnej (loomio.eu dla Europy lub loomio.nz dla Australii i Nowej Zelandii).

<!-- translation-section: export-data -->

## Eksport danych grupy

Tylko administrator grupy może eksportować dane grupy. Otwórz **Ustawienia** na stronie grupy i wybierz **Eksportuj dane grupy**.

![Strona eksportu danych grupy pokazująca opcje pobierania w formatach CSV, XLSX, HTML i JSON](group_export_group_data.png)

Loomio przygotowuje eksporty grupy w tle i wysyła ci e-mailem link do pobrania, gdy plik jest gotowy. Linki pozostają aktywne przez tydzień.

| Format | Dane wyjściowe | Najlepszy do |
| --- | --- | --- |
| **Członkowie (CSV)** | Pojedynczy plik `.csv` | Sprawdzanie członków, ról, tytułów, delegatów i wag głosów przed głosowaniem lub walnym zgromadzeniem |
| **Ankiety (CSV)** | Pojedynczy plik `.csv` | Przeglądanie rejestru decyzji zawierającego ankiety, frekwencję, ustawienia i konkluzje |
| **Wszystkie dane grupy (XLSX)** | Pojedynczy skoroszyt `.xlsx` (7 arkuszy) | Otwieranie wszystkich tabel grupy w LibreOffice, Arkuszach Google, Numbers lub Excelu bez rozpakowywania |
| **Wszystkie dane grupy (CSV zip)** | Archiwum `.zip` z jednym plikiem `.csv` na tabelę | Analizowanie pełnej historii grupy w skryptach lub arkuszach kalkulacyjnych bez limitu długości komórki |
| **HTML (zip)** | Archiwum `.zip` z połączonymi stronami `.html` | Przeglądanie grupy, podgrup, wątków, ankiet i członków offline w przeglądarce internetowej lub drukowanie stron |
| **JSON** | Pojedynczy plik `.json` | Przenoszenie grupy na samodzielnie hostowany serwer Loomio lub tworzenie pełnej kopii zapasowej |

<!-- translation-section: export-members-as-csv -->

### Eksportuj członków jako CSV

Wybierz **Eksportuj członków jako CSV**, aby wygenerować pojedynczy plik `.csv` zawierający wszystkie aktywne członkostwa w grupie oraz uwzględnionych podgrupach, po jednym wierszu na członka w każdej grupie. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

Uwzględnione kolumny:

- `Group ID` i `Group name`
- `User ID`, `User name` i `User email`
- `Admin` i `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` i `Accepted at`

Jest to przydatne podczas przygotowań do wyborów lub [głosowania ważonego](/en/user_manual/polls/weighted_voting), gdy chcesz sprawdzić w arkuszu kalkulacyjnym status delegata, rolę i wagę głosu każdej osoby przed otwarciem ankiety.

<!-- translation-section: export-polls-as-csv -->

### Eksportuj ankiety jako CSV

Wybierz **Eksportuj ankiety jako CSV**, aby wygenerować pojedynczy rejestr decyzji w formacie `.csv` obejmujący każdą możliwą do wyeksportowania ankietę w grupie i uwzględnionych podgrupach. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

Uwzględnione kolumny:

- `ID`, `Key`, `Group ID`, `Group name` i `Topic ID`
- `Title`, `Poll type`, `Author ID` i `Author name`
- `Opened at`, `Closing at` i `Closed at`
- `Vote count cast` i `Vote count eligible`
- `Weighted voting`, `Anonymous` i `Hide results`
- `Outcome statement` i `Poll URL`

Jeśli ankieta ukrywa wyniki do czasu zamknięcia i jest nadal otwarta, kolumna `Outcome statement` pozostaje pusta do momentu jej zamknięcia. Otwarte ankiety anonimowe są pomijane do czasu ich zamknięcia.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksportuj wszystkie dane grupy jako XLSX

Wybierz **Eksportuj wszystkie dane grupy jako XLSX**, aby wygenerować w tle pojedynczy skoroszyt `.xlsx`. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

Skoroszyt zawiera siedem kart (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` i `Outcomes`) z takimi samymi kolumnami jak eksport CSV (zip), zablokowane i pogrubione wiersze nagłówków oraz bezpiecznie zapisane komórki tekstowe, dzięki czemu tekst użytkowników nigdy nie jest interpretowany jako formuła. Ponieważ format XLSX ogranicza długość pojedynczej komórki do 32 767 znaków, bardzo długie wpisy są w pliku `.xlsx` skracane; jeśli potrzebujesz pełnego, nieskróconego tekstu, użyj eksportu CSV (zip) lub JSON.

<!-- translation-section: export-group-data-as-csv -->

### Eksportuj wszystkie dane grupy jako CSV (zip)

Wybierz **Eksportuj wszystkie dane grupy jako CSV (zip)**, aby przygotować eksport w tle. Po zakończeniu Loomio wyśle ci e-mailem link (ważny przez tydzień) do pobrania archiwum `.zip` zawierającego osobny plik `.csv` dla każdej tabeli:

- `groups.csv` — grupa i uwzględnione podgrupy (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktywne członkostwa w uwzględnionych grupach, z takimi samymi kolumnami jak **Eksportuj członków jako CSV**
- `discussions.csv` — zachowane wątki dyskusji (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); samodzielne ankiety znajdują się w `polls.csv`, a nie tutaj
- `comments.csv` — zachowane komentarze (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — ankiety możliwe do wyeksportowania (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — poszczególne głosy (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — zapisane konkluzje ankiet (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` łączy wiersze należące do tego samego wątku w plikach `discussions.csv`, `polls.csv` i `comments.csv`. Ponieważ każda tabela znajduje się w osobnym pliku CSV z jednym wierszem nagłówka, możesz otworzyć dowolny plik bezpośrednio w LibreOffice, Arkuszach Google, Numbers, Excelu lub skrypcie do analizy danych i sortować go albo filtrować bez ręcznego czyszczenia.

<!-- translation-section: export-group-data-as-html -->

### Eksportuj dane grupy jako HTML

Wybierz **Eksportuj dane grupy jako HTML**, aby wygenerować w tle archiwum HTML swojej grupy do przeglądania offline. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

Rozpakuj pobrany plik i otwórz `index.html` w dowolnej przeglądarce internetowej. Archiwum odzwierciedla układ twojej grupy i zawiera połączone strony dla:

- Głównej grupy i każdej uwzględnionej podgrupy, z kartami i filtrowaniem na żywo dla sekcji **Wątki**, **Ankiety**, **Członkowie** oraz **Podgrupy**
- Każdego zachowanego wątku dyskusji (`threads/`), w tym jego pełnej, niestronicowanej historii aktywności, komentarzy, osadzonych wyników ankiet oraz linków do każdej ankiety
- Każdej ankiety dostępnej do eksportu (`polls/`), pokazującej zasady głosowania, wyniki, konkluzje, poszczególne głosy i powody (w przypadku ankiet nieanonimowych) oraz komentarze w samodzielnych ankietach

Strony w archiwum korzystają z tego samego układu do druku, który otrzymujesz po wybraniu opcji **Drukuj** w wątku lub ankiecie w Loomio. Adresy e-mail członków są pomijane w katalogu członków.

<!-- translation-section: export-group-data-as-json -->

### Eksport danych grupy w formacie JSON

Użyj formatu JSON, aby wykonać pełną kopię zapasową lub przenieść dane grupy na samodzielnie hostowany serwer Loomio. Loomio przygotowuje eksport w tle i wysyła ci e-mailem link do pobrania ważny przez tydzień.

Eksport JSON obejmuje:

- Grupę, jej członków i prośby o dołączenie
- Wątki, komentarze, reakcje, tagi, szablony, powiadomienia i powiązane rekordy z uwzględnionych grup
- Ankiety, opcje, głosy i konkluzje; anonimowa ankieta jest uwzględniana dopiero po jej zamknięciu
- Podgrupy, do których należysz
- Podgrupy otwarte, zamknięte i widoczne dla grupy nadrzędnej, gdy eksportujesz ich grupę nadrzędną jako jej administrator, nawet jeśli nie należysz do tych podgrup
- Odwołania do plików i obrazów dołączonych do uwzględnionych treści

<!-- translation-section: what-group-exports-exclude -->

### Czego nie obejmują eksporty danych grupy

Aby chronić prywatność członków i rzetelność głosowań, eksporty danych grupy (CSV, XLSX, HTML i JSON) nie obejmują:

- Tajnych podgrup, do których nie należysz, w tym ich członków i treści
- Podgrup ani rekordów, które zostały usunięte lub oczekują na usunięcie
- Anonimowych ankiet, które nie zostały zamknięte
- Głosów ani konkluzji z otwartych ankiet skonfigurowanych tak, aby ukrywać wyniki do czasu zamknięcia (w eksportach CSV, XLSX i HTML)
- Zredagowanych powodów głosów
- Bezpośrednich wątków i ankiet, które nie należą do grupy

<!-- translation-section: export-individual-poll -->

## Eksport pojedynczej ankiety

Aby wyeksportować szczegółowe wyniki i wszystkie głosy dla pojedynczej ankiety, otwórz menu akcji ankiety (`...`) i wybierz **Drukuj**, **Eksportuj wyniki (XLSX)** lub **Eksportuj wyniki (CSV)**. Każda osoba, która może wyświetlać ankietę, może ją wydrukować, a także wyeksportować plik XLSX lub CSV, gdy jej wyniki są dostępne; ankiety z ustawieniem ukrywania wyników do czasu zamknięcia głosowania ukrywają wyniki i głosy do momentu zamknięcia.

**Eksportuj wyniki (XLSX)** natychmiast pobiera pojedynczy skoroszyt `.xlsx` z trzema przejrzystymi kartami:

- `Poll` — podsumowanie klucz-wartość metadanych ankiety, liczby uczestników, kontekstu grupy i wątku, konkluzji oraz adresu URL
- `Options` — pozycja każdej opcji, liczba głosów, wynik nieważony, wynik ważony, wartości procentowe i średnia
- `Votes` — wiersz dla każdego głosującego zawierający `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` oraz po jednej kolumnie na każdą opcję ankiety (`cast_at` jest puste w przypadku osób zaproszonych do głosowania, które nie oddały głosu; w ankietach anonimowych pomijane są identyfikujące znaczniki czasu oraz wagi głosów)

**Eksportuj wyniki (CSV)** pobiera te same trzy sekcje (`poll`, `poll_options`, `votes`) w jednym pliku `.csv`.

W przypadku wyborów metodą pojedynczego głosu przechodniego (STV) możesz również wybrać **Karty do głosowania eksportowego (BLT)** z menu akcji ankiety, aby pobrać karty do głosowania w formacie OpenSTV `.blt` do niezależnej weryfikacji.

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
