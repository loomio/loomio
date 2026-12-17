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
  introduction: 93e53f107eb424cc
  export-data: 6f4a4f9a471f817c
  export-group-data-as-csv: c8a343b5550e609d
  export-group-data-as-html: d881c0ad636a2517
  export-group-data-as-json: 9849a2d88d0d7c0b
  print-thread-to-pdf: 495d7da0ede55a42
  import-your-group-data-on-another-loomio-server: 84ea6561381d1838
  export-members-as-csv: 0e4a2727b24f0af8
  export-polls-as-csv: c43be1f1465ebc7b
  export-group-data-as-xlsx: 0a2dea4e142a107d
  what-group-exports-exclude: db2297e93a02b0b5
  export-individual-poll: 6b59e4f745747380
title: Eksport danych
title_source: 29049648f87b87f5
title_generated: 324b87606f54606c
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Kopia zapasowa lub eksport danych grupy

<!-- seo-description: Eksportuj członków grupy Loomio, ankiety, pełne archiwa XLSX i CSV, archiwa HTML, kopie zapasowe JSON oraz wyniki poszczególnych ankiet. -->

Eksport danych grupy pozwala ci:

- Sprawdzić w arkuszu kalkulacyjnym listę członków grupy, ich role, tytuły, status delegata i wagi głosów.
- Wyeksportować rejestr decyzji ze wszystkimi ankietami i konkluzjami z grupy oraz podgrup.
- Zarchiwizować lub przeanalizować wątki, komentarze, ankiety i głosy grupy jako skoroszyt XLSX, osobne tabele CSV lub archiwum HTML.
- Wyeksportować wyniki pojedynczej ankiety w formacie XLSX, CSV lub BLT.
- [Drukować wątki lub ankiety albo zapisywać je jako pliki PDF do swojej dokumentacji.](#print-thread-to-pdf)
- Przenieść grupę wraz z jej użytkownikami, wątkami, ankietami i plikami na inny serwer Loomio.

Możesz użyć tej funkcji, aby przenieść grupę z hostowanej usługi Loomio na [samodzielnie hostowany serwer](https://github.com/loomio/loomio). Jeśli prowadzisz własny serwer i chcesz przejść na hosting zarządzany przez Loomio w USA, UE lub Australii, [skontaktuj się z nami](/contact).

[Skontaktuj się z nami](/contact), jeśli chcesz przenieść grupę z loomio.com do usługi regionalnej (loomio.eu dla Europy lub loomio.nz dla Australii i Nowej Zelandii).

<!-- translation-section: export-data -->

## Eksport danych grupy

Tylko administrator grupy może eksportować jej dane. Otwórz **Ustawienia** na stronie grupy i wybierz **Eksportuj dane grupy**.

![Opcja eksportu danych grupy na stronie ustawień Oatmilk Cooperative](group_export_group_data.png)

Loomio przygotowuje eksporty grupy w tle i wysyła ci e-mailem link do pobrania, gdy plik jest gotowy. Linki pozostają aktywne przez tydzień.

| Format | Wynikowy plik | Najlepszy do |
| --- | --- | --- |
| **Członkowie (CSV)** | Pojedynczy plik `.csv` | Sprawdzania członków, ról, tytułów, delegatów i wag głosów przed głosowaniem lub walnym zgromadzeniem |
| **Ankiety (CSV)** | Pojedynczy plik `.csv` | Przeglądania rejestru decyzji zawierającego ankiety, liczbę głosujących, ustawienia i konkluzje |
| **Wszystkie dane grupy (XLSX)** | Pojedynczy skoroszyt `.xlsx` (7 arkuszy) | Otwierania wszystkich tabel grupy w LibreOffice, Arkuszach Google, Numbers lub Excelu bez rozpakowywania |
| **Wszystkie dane grupy (CSV zip)** | Archiwum `.zip` z jednym plikiem `.csv` na tabelę | Analizowania pełnej historii grupy w skryptach lub arkuszach kalkulacyjnych bez limitu długości komórki |
| **HTML** | Pojedynczy plik `.html` | Zapisania czytelnego archiwum dyskusji i ankiet grupy do przeglądania w przeglądarce |
| **JSON** | Pojedynczy plik `.json` | Przeniesienia grupy na samodzielnie hostowany serwer Loomio lub wykonania pełnej kopii zapasowej |

<!-- translation-section: export-members-as-csv -->

### Eksport członków w formacie CSV

Wybierz **Eksportuj członków jako CSV**, aby wygenerować pojedynczy plik `.csv` zawierający wszystkie aktywne członkostwa w grupie i uwzględnionych podgrupach, po jednym wierszu na członka w każdej grupie. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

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

### Eksport ankiet w formacie CSV

Wybierz **Eksportuj ankiety jako CSV**, aby wygenerować pojedynczy plik `.csv` z rejestrem decyzji obejmującym każdą nadającą się do eksportu ankietę w grupie i uwzględnionych podgrupach. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

Uwzględnione kolumny:

- `ID`, `Key`, `Group ID`, `Group name` i `Topic ID`
- `Title`, `Poll type`, `Author ID` i `Author name`
- `Opened at`, `Closing at` i `Closed at`
- `Vote count cast` i `Vote count eligible`
- `Weighted voting`, `Anonymous` i `Hide results`
- `Outcome statement` i `Poll URL`

Jeśli ankieta ukrywa wyniki do czasu zamknięcia głosowania i nadal jest otwarta, pole `Outcome statement` pozostaje puste do momentu jej zamknięcia. Otwarte ankiety anonimowe są pomijane do czasu ich zamknięcia.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksport wszystkich danych grupy w formacie XLSX

Wybierz **Eksportuj wszystkie dane grupy jako XLSX**, aby wygenerować w tle pojedynczy skoroszyt arkusza kalkulacyjnego `.xlsx`. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień.

Skoroszyt zawiera siedem arkuszy (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` i `Outcomes`) z takimi samymi kolumnami jak eksport CSV zip, zablokowanymi pogrubionymi wierszami nagłówków oraz bezpiecznie zapisanymi komórkami tekstowymi, dzięki czemu tekst użytkowników nigdy nie jest interpretowany jako formuła. Ponieważ format XLSX ogranicza długość pojedynczej komórki do 32 767 znaków, bardzo długie wpisy są w pliku `.xlsx` skracane; jeśli potrzebujesz pełnego, nieskróconego tekstu, użyj eksportu CSV zip lub JSON.

<!-- translation-section: export-group-data-as-csv -->

### Eksport wszystkich danych grupy w formacie CSV (zip)

Wybierz **Eksportuj wszystkie dane grupy jako CSV (zip)**, aby przygotować eksport w tle. Po jego zakończeniu Loomio wyśle ci e-mailem link (ważny przez tydzień) do pobrania archiwum `.zip` zawierającego osobny plik `.csv` dla każdej tabeli:

- `groups.csv` — grupa i uwzględnione podgrupy (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktywne członkostwa w uwzględnionych grupach, z takimi samymi kolumnami jak w **Eksportuj członków jako CSV**
- `discussions.csv` — zachowane wątki dyskusji (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); samodzielne ankiety znajdują się w `polls.csv`, a nie tutaj
- `comments.csv` — zachowane komentarze (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — ankiety nadające się do eksportu (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — poszczególne głosy (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — zapisane konkluzje ankiet (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` łączy wiersze należące do tego samego wątku w plikach `discussions.csv`, `polls.csv` i `comments.csv`. Ponieważ każda tabela znajduje się w osobnym pliku CSV z jednym wierszem nagłówka, możesz otworzyć dowolny plik bezpośrednio w LibreOffice, Arkuszach Google, Numbers, Excelu lub skrypcie do przetwarzania danych i sortować go lub filtrować bez ręcznego czyszczenia.

<!-- translation-section: export-group-data-as-html -->

### Eksport danych grupy w formacie HTML

Wybierz **Eksportuj dane grupy jako HTML**, aby wygenerować w tle pojedyncze, czytelne archiwum HTML. Gdy plik będzie gotowy, Loomio wyśle ci e-mailem link do pobrania ważny przez tydzień. Plik możesz otworzyć offline w dowolnej przeglądarce internetowej.

<!-- translation-section: export-group-data-as-json -->

### Eksport danych grupy w formacie JSON

Użyj formatu JSON, aby utworzyć pełną kopię zapasową lub przenieść dane grupy na samodzielnie hostowany serwer Loomio. Loomio przygotowuje eksport w tle i wysyła ci e-mailem link do pobrania ważny przez tydzień.

Eksport JSON obejmuje:

- Grupę, jej członków i prośby o dołączenie
- Wątki, komentarze, reakcje, tagi, szablony, powiadomienia i powiązane rekordy z uwzględnionych grup
- Ankiety, opcje, głosy i konkluzje; anonimowa ankieta jest uwzględniana dopiero po jej zamknięciu
- Podgrupy, do których należysz
- Podgrupy otwarte, zamknięte i widoczne dla grupy nadrzędnej, gdy eksportujesz ich grupę nadrzędną jako jej administrator, nawet jeśli nie należysz do tych podgrup
- Odwołania do plików i obrazów dołączonych do uwzględnionych treści

<!-- translation-section: what-group-exports-exclude -->

### Czego nie obejmują eksporty grupy

Aby chronić prywatność członków i uczciwość głosowania, eksporty grupy (CSV, XLSX, HTML i JSON) nie obejmują:

- Tajnych podgrup, do których nie należysz, w tym ich członków i treści
- Podgrup lub rekordów, które zostały usunięte lub oczekują na usunięcie
- Anonimowych ankiet, które nie zostały jeszcze zamknięte
- Głosów ani konkluzji z otwartych ankiet skonfigurowanych tak, aby ukrywać wyniki do czasu zamknięcia głosowania (w eksportach CSV, XLSX i HTML)
- Usuniętych powodów głosów
- Bezpośrednich wątków i ankiet, które nie należą do grupy

<!-- translation-section: export-individual-poll -->

## Eksport pojedynczej ankiety

Aby wyeksportować szczegółowe wyniki i wszystkie głosy dla pojedynczej ankiety, otwórz menu działań ankiety (`...`) i wybierz **Eksportuj wyniki (XLSX)** lub **Eksportuj wyniki (CSV)**. Każda osoba mająca dostęp do ankiety może ją wyeksportować, gdy jej wyniki są dostępne; ankiety z ustawieniem ukrywania wyników do zamknięcia głosowania można wyeksportować dopiero po ich zamknięciu.

**Eksportuj wyniki (XLSX)** natychmiast pobiera pojedynczy skoroszyt `.xlsx` z trzema przejrzystymi arkuszami:

- `Poll` — zestawienie klucz–wartość z metadanymi ankiety, liczbą głosujących, kontekstem grupy i wątku, konkluzją oraz adresem URL
- `Options` — pozycja każdej opcji w rankingu, liczba głosów, wynik nieważony, wynik ważony, wartości procentowe i średnia
- `Votes` — wiersz dla każdego głosującego z polami `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` oraz jedną kolumną na każdą opcję ankiety (`cast_at` jest puste w przypadku osób zaproszonych do głosowania, które nie oddały głosu; w ankietach anonimowych pomijane są identyfikujące znaczniki czasu oraz wagi głosów)

**Eksportuj wyniki (CSV)** pobiera te same trzy sekcje (`poll`, `poll_options`, `votes`) w pojedynczym pliku `.csv`.

W przypadku wyborów metodą pojedynczego głosu przechodniego (STV) możesz też wybrać **Karty do głosowania eksportowego (BLT)** z menu działań ankiety, aby pobrać wzorce kart do głosowania w formacie OpenSTV `.blt` do niezależnej weryfikacji.

<!-- translation-section: print-thread-to-pdf -->

## Drukowanie wątku do pliku PDF

Aby zapisać pojedynczy wątek do swojej dokumentacji, otwórz jego menu działań i wybierz **Drukuj**. Loomio generuje stronę HTML z komentarzami, ankietami, głosami, konkluzjami i formatowaniem wątku. Użyj funkcji drukowania w przeglądarce, aby ją wydrukować lub zapisać jako plik PDF, albo skopiuj treść do innego dokumentu.

![Opcja drukowania dyskusji o butelkach zwrotnych](discussion_print_discussion.png#width-90)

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
