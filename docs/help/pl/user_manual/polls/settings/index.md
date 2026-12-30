---
sections:
  introduction: 9115902e6fca447b
  add-content: e3c7c62bb0425b9d
  voting-options: 21a5a182cf6ae979
  edit-voting-options: a72bf7042ff1898c
  reminder: be3d4e7f9c1e3e29
  anonymous-voting: e95c834d072182a3
  vote-reason: b5e9bad6c0539705
  hide-results: 70edb487a1a04223
  editing-settings-before-voting-opens: 7dcdb6a4c3f2fd78
  managing-polls: ba0aa9f0f1421ef5
  edit-poll: c3ad4afdb94744ec
  save-as-template: 324025a4cf6ef89d
  notification-history: d74b1b46e1d493c9
  export-poll: 9fbe3cf82d6ad8fe
  print: 2da2e01156057ab4
  delete: a5b07b52a329787f
  save-bookmark: 5415dd146c0190c1
  step-1-details: a787b535329cc1a7
  poll-settings: 232775bd14deff83
  weighted-voting: e58747a73ac730f0
  quorum: 4a03e782f0049b22
  shuffle-options: 4384f5e093ba1536
  step-2-voters: 8a64396289cdeed7
  step-3-open-and-close: c89120bde7b824b4
  open-change-closing-time-close-and-reopen: a12679ecceeceae5
generated:
  introduction: aa1f770b28d9e9a1
  add-content: fcdf159f6e83c43a
  voting-options: b5639b12cc3c6dbc
  edit-voting-options: '013992eacab2d1ef'
  reminder: 875f87a2575a979d
  anonymous-voting: a69d640dbc40926f
  vote-reason: 99385c1fb91fe1e0
  hide-results: d8884c05afe99cf0
  editing-settings-before-voting-opens: 1a18196e8abd5554
  managing-polls: 96120462979138e2
  edit-poll: f48bc3d44d6f1686
  save-as-template: 4cd4c504947e32ab
  notification-history: a231737fb0070c0b
  export-poll: 86aa11741f9d34a9
  print: 12ddcd6c6be4cef0
  delete: 2ea043a32e4024db
  save-bookmark: cd3309148767c7cf
  step-1-details: 5129df7d30d7bcba
  poll-settings: 3f915b71515bec51
  weighted-voting: ccda06b44cce1ae6
  quorum: 67eaf9473f59e602
  shuffle-options: 9d568ac9eaebf20e
  step-2-voters: 2d81f719850b19bc
  step-3-open-and-close: 043d40249a1620e3
  open-change-closing-time-close-and-reopen: c92ffad037da11d9
title: Ustawienia
title_source: 74a883a037bc227f
title_generated: cbe8870c0411fa6c
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Ustawienia propozycji i ankiet

Tworzenie propozycji lub ankiety składa się z trzech kroków:

1. **Szczegóły** — tytuł, szczegóły, opcje głosowania i ustawienia ankiety.
2. **Głosujący** — kto może głosować.
3. **Otwarcie i zamknięcie** — kiedy głosowanie się otwiera i zamyka oraz czy powiadomić głosujących.

Nic nie jest zapisywane ani wysyłane do momentu zakończenia kroku 3, więc możesz swobodnie wracać i przechodzić dalej podczas konfigurowania głosowania.

Po zapisaniu ankiety administratorzy wątku mogą ponownie otworzyć jej szczegóły, zarządzać głosującymi lub zmienić harmonogram jej otwarcia i zamknięcia z poziomu karty ankiety.

<!-- translation-section: step-1-details -->

## Krok 1: Szczegóły

Zacznij od wybrania szablonu propozycji lub ankiety, a następnie przejrzyj tytuł, szczegóły, opcje głosu i ustawienia ankiety.

![Formularz propozycji — od tytułu i szczegółów po opcje głosu i ustawienia](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Tytuł i szczegóły

- **Grupa:** Sprawdź, czy podczas tworzenia samodzielnej ankiety wybrana jest właściwa grupa.
- **Tytuł:** Nadaj propozycji lub ankiecie krótki, jasny tytuł.
- **Szczegóły:** Wyjaśnij, o czym mają zdecydować uczestnicy i co się stanie, jeśli propozycja zostanie przyjęta.

Szablony zawierają wstępne podpowiedzi, które możesz wykorzystać lub zastąpić. Możesz dołączać pliki, wstawiać obrazy i tabele oraz dodawać nagłówki i listy za pomocą [narzędzi formatowania](/en/user_manual/discussions/formatting), aby udostępnić dodatkowe informacje i ułatwić czytanie dłuższych propozycji.

<!-- translation-section: voting-options -->

### Opcje głosu

Każdy szablon zawiera domyślne opcje głosu. W zależności od szablonu możesz edytować, usuwać, przestawiać lub dodawać opcje, aby dopasować je do procesu podejmowania decyzji:

- Wybierz ikonę ołówka, aby edytować opcję głosu.
- Wybierz ikonę kosza, aby usunąć opcję głosu.
- Przeciągnij uchwyt, aby zmienić kolejność opcji głosu.
- Wybierz **Dodaj opcję**, aby dodać opcję głosu, jeśli szablon pozwala na własne opcje.

<!-- translation-section: edit-voting-options -->

### Edytuj opcje głosu

Wybierz ikonę ołówka obok opcji głosu, aby ją edytować:

- **Nazwa opcji:** Krótka nazwa opcji.
- **Ikona:** Ikona opcji, na przykład kciuk w górę, kciuk w dół, Wstrzymuję się lub Blokuję.
- **Znaczenie:** Zdanie wyjaśniające, co oznacza wybór tej opcji.
- **Pytanie o powód:** Pytanie zachęcające głosujących do wyjaśnienia swojego wyboru.
- **Wymagania dotyczące udziału w głosowaniu** i **Wliczaj tylko do kworum:** Dostępne w propozycjach, aby ustawić progi przyjęcia lub odrzucenia albo sprawić, by opcja taka jak **Wstrzymuję się** wliczała się do kworum bez obniżania udziałów procentowych pozostałych opcji. Zobacz [Wymagania dotyczące udziału w głosowaniu](/en/user_manual/polls/vote_share_requirements/).

![Okno Edytuj opcję głosu pokazujące Nazwę opcji, Ikonę, Znaczenie i Pytanie o powód](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Ustawienia ankiety

Skonfiguruj sposób rejestrowania, liczenia i wyświetlania głosów bezpośrednio pod opcjami głosu w kroku 1.

![Ustawienia ankiety przedstawiające anonimowe głosowanie, głosowanie ważone, kworum, przypomnienia, widoczność wyników i powody głosów](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Anonimowe głosowanie

Po włączeniu tej opcji Loomio przechowuje głosy oddzielnie od tożsamości głosujących. Wyniki pozostają ukryte do zakończenia głosowania, a głosujący nie mogą dodawać powodów głosów, sprawdzać oddanego głosu ani go zmieniać.

Zobacz [Anonimowe głosowanie](/en/user_manual/polls/anonymous_voting), aby dowiedzieć się, jak tożsamości są oddzielane od głosów, jakie informacje są zachowywane i jakie są granice tej ochrony.

> [!WARNING]
> Po rozpoczęciu głosowania nie możesz włączyć ani wyłączyć anonimowego głosowania. Po zamknięciu anonimowej ankiety nie możesz wznowić w niej głosowania.

<!-- translation-section: weighted-voting -->

#### Głosowanie ważone

Włącz **Użyj głosowania ważonego**, aby nadać głosującym różne wagi głosu. Wyniki pokazują zarówno zwykłe, jak i ważone sumy (lub tylko ważone sumy w połączeniu z anonimowym głosowaniem). Zobacz [Głosowanie ważone](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Kworum

Ustaw minimalny odsetek uprawnionych głosujących (lub uprawnionej wagi głosu), którzy muszą wziąć udział, aby wynik był ważny. Pozostaw to pole puste, jeśli nie potrzebujesz kworum. Zobacz [Kworum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Przypomnienie

Wyślij powiadomienie „Wkrótce zamknięcie” 24 godziny przed zamknięciem ankiety, aby zachęcić do udziału lub dać uczestnikom możliwość sprawdzenia swojego głosu.

Opcje:

- Nikt
- Autor
- Osoby, które jeszcze nie głosowały (domyślnie)
- Wszyscy głosujący

W przypadku anonimowej ankiety trwającej co najmniej 24 godziny Loomio w ciągu ostatnich 24 godzin automatycznie wysyła przypomnienie osobom uprawnionym do głosowania, które jeszcze nie oddały głosu. Tego przypomnienia nie można zmienić w ustawieniach ankiety.

<!-- translation-section: hide-results -->

#### Ukryj wyniki

Ukryj wyniki ankiety, aby można było głosować bez sprawdzania, jak głosują inni:

- **Nie ukrywaj wyników:** Głosy i powody pojawiają się w miarę głosowania.
- **Do oddania głosu:** Wybory i powody głosów innych osób stają się widoczne po oddaniu własnego głosu.
- **Do zakończenia głosowania:** Wyniki, odpowiedzi na głosy i wzmianki w powodach głosów pozostają ukryte do zamknięcia ankiety. Możesz przedłużyć czas głosowania, dopóki ankieta jest otwarta, ale po jej zamknięciu nie możesz wznowić głosowania.

<!-- translation-section: shuffle-options -->

#### Losowa kolejność opcji

Wybierz **Pokaż opcje w kolejności losowej** (dostępne w ankietach typu Wielokrotny wybór, Podział punktów, Ocena, Ranking i Wybory), aby ograniczyć wpływ kolejności na wybór.

<!-- translation-section: vote-reason -->

#### Powód głosu

Poproś głosujących o wyjaśnienie, dlaczego oddają taki głos. Dostępne ustawienia zależą od szablonu:

- **Opcjonalnie:** Głosujący mogą zdecydować, czy podać powód głosu.
- **Wymagane w przypadku wyrażenia sprzeciwu lub zablokowania:** Głosujący muszą podać powód, gdy wybiorą opcję z ikoną Nie zgadzam się lub Blokuję.
- **Wymagane przy blokowaniu:** Głosujący muszą podać powód, gdy wybiorą opcję z ikoną Blokuję.
- **Wymagane:** Każdy głosujący musi podać powód.
- **Wyłączone:** Usuwa pole powodu głosu.

Ustawienia warunkowe zależą od ikony głosu, a nie od nazwy opcji, więc nadal obowiązują, jeśli zmienisz nazwę Nie zgadzam się na Sprzeciw. Domyślnym ustawieniem szablonu Zgoda jest **Wymagane w przypadku wyrażenia sprzeciwu lub zablokowania**, szablonu Konsensus — **Wymagane przy blokowaniu**, a pozostałych szablonów — **Opcjonalnie**. Autor ankiety może zmienić to ustawienie dla konkretnej ankiety.

**Ogranicz powód do maksymalnie 500 znaków:** Domyślnie zaznaczone, aby powody głosów były zwięzłe. Odznacz tę opcję, aby umożliwić podawanie dłuższych powodów.

Gdy szczegóły i ustawienia będą gotowe, wybierz **Dalej: Głosujący**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Krok 2: Głosujący

Wybierz, kto otrzyma głos. Pole **Znajdź lub zaproś wyborców** jest wstępnie wypełnione domyślną grupą głosujących z szablonu — **Wszyscy w grupie** (lub **Wszyscy w wątku** w bezpośrednim wątku), **Delegaci** albo pozostaje puste dla opcji **Tylko wybrane osoby**.

![Krok 2 tworzenia ankiety pokazujący krok Głosujący z wybraną grupą All Hands Sailing Club](proposal_voters.png)

Możesz dostosować odbiorców, rozwinąć grupę, aby usunąć poszczególne osoby, lub dodać osoby według nazwy albo adresu e-mail. Gdy wybrana jest własna grupa lub wątek ankiety, opcja **Przyznaj głosy również osobom, które dołączą do tej grupy później** (lub **do tego wątku później**) jest domyślnie zaznaczona; odznacz ją, aby ustalić stałą listę głosujących.

Zobacz [Zarządzanie głosującymi](/en/user_manual/polls/manage_voters), aby uzyskać pełne informacje na temat wyboru odbiorców, zapraszania gości i dostosowywania indywidualnych wag głosów.

Wybierz **Dalej: Otwarcie i zamknięcie**, gdy wszystko będzie gotowe do ustawienia terminów i powiadomień.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Krok 3: Otwarcie i zamknięcie

Zdecyduj, kiedy głosowanie się otworzy, kiedy się zamknie i czy powiadomić głosujących.

![Krok 3 tworzenia ankiety pokazujący ustawienia czasu otwarcia i zamknięcia oraz powiadomień](proposal_open_and_close.png)

- **Kiedy otworzyć głosowanie?**
  - **Otwórz głosowanie teraz:** Zapisuje ankietę i natychmiast otwiera głosowanie.
  - **Zaplanuj czas otwarcia:** Zapisuje ankietę i automatycznie otwiera głosowanie o wybranej dacie i godzinie. Pozostaw zaznaczoną opcję **Powiadom wyborców o otwarciu głosowania**, aby powiadomić ich automatycznie w momencie otwarcia, lub odznacz ją, aby otworzyć głosowanie bez powiadomień.
  - **Zapisz jako wersję roboczą (otwórz później):** Zapisuje ankietę jako nieotwartą bez ustawionego czasu otwarcia. Użyj tej opcji, gdy chcesz wspólnie dopracować szczegóły, stopniowo zapraszać głosujących lub dostosować indywidualne wagi głosów przed otwarciem głosowania.
- **Kiedy zamknąć głosowanie?** Wstępnie wypełnione na podstawie domyślnego czasu trwania z szablonu i wyświetlane w Twojej lokalnej strefie czasowej. Zapewnij wystarczająco dużo czasu na głosowanie — na przykład ustaw zamknięcie przed spotkaniem lub unikaj weekendów, aby powiadomienia z przypomnieniem docierały w dogodnym czasie.
- **Wysyłaj powiadomienia:** Gdy otwierasz głosowanie teraz, pozostaw zaznaczoną opcję **Wysyłaj powiadomienia**, aby powiadomić wybranych głosujących, i opcjonalnie dodaj krótką wiadomość wyjaśniającą, w jakiej sprawie podejmują decyzję. Odznacz tę opcję, aby otworzyć głosowanie bez wysyłania powiadomień.

Przed otwarciem głosowania ankieta musi mieć co najmniej jednego głosującego oraz przyszłą datę zamknięcia.

<!-- translation-section: editing-settings-before-voting-opens -->

### Przed otwarciem głosowania

Osoby, które mogą czytać wątek, widzą wersję roboczą lub zaplanowaną ankietę, ale nie mogą głosować, dopóki głosowanie się nie otworzy. Przed otwarciem głosowania każda osoba z uprawnieniami do edytowania ankiety może nadal zmieniać jej szczegóły, opcje i ustawienia — w tym głosowanie anonimowe i widoczność wyników — a administratorzy wątku mogą dodawać lub usuwać głosujących oraz edytować indywidualne wagi głosów w sekcji [Zarządzanie głosującymi](/en/user_manual/polls/manage_voters).

Po otwarciu głosowania głosowanie anonimowe zostaje zablokowane, wyników ukrytych do zamknięcia nie można ujawnić wcześniej, a w anonimowych ankietach usuwanie głosujących oraz wagi głosów zostają trwale zablokowane.

<!-- translation-section: managing-polls -->

## Zarządzanie ankietą

Użyj przycisków akcji na karcie ankiety lub otwórz jej menu z trzema kropkami (**⋯**) w prawym dolnym rogu.

![Karta ankiety z otwartym menu zarządzania pod trzema kropkami](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Edytuj ankietę

Wybierz **Edytuj** (na pasku akcji w przypadku wersji roboczych ankiet lub w menu z trzema kropkami), aby zmienić tytuł, szczegóły, opcje lub ustawienia ankiety.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Otwieranie, zmiana terminu, zamykanie i wznawianie

- **Otwórz głosowanie / Otwarcie i zamknięcie:** W przypadku wersji roboczej lub zaplanowanej ankiety otwórz głosowanie natychmiast, zaplanuj czas otwarcia albo dostosuj czas zamknięcia i powiadomienia o otwarciu.
- **Zmień czas zamknięcia:** W otwartej ankiecie wydłuż lub przyspiesz datę i godzinę zamknięcia.
- **Zamknij wcześniej:** Natychmiast zakończ głosowanie, gdy wszyscy oddali głos lub ankieta nie musi już pozostawać otwarta.
- **Wznów:** W zamkniętej ankiecie ustaw nową datę i godzinę zamknięcia, aby ponownie umożliwić głosowanie. Ankiet, które ukrywają wyniki do zamknięcia głosowania, w tym ankiet anonimowych, nie można wznowić; możesz wydłużyć ich czas zamknięcia, dopóki są jeszcze otwarte.

<!-- translation-section: save-as-template -->

### Zapisz jako szablon

Wybierz **Zapisz jako szablon**, aby ponownie wykorzystać treść ankiety, opcje głosowania, objaśnienia i ustawienia. Sprawdź wstępnie wypełniony formularz, nadaj szablonowi nazwę i podtytuł, a następnie wybierz **Zapisz szablon**. Członkowie grupy będą mogli wybrać go podczas tworzenia nowej ankiety.

Administratorzy grupy i moderatorzy mogą zapisywać szablony. Członkowie również mogą je zapisywać, gdy włączone jest ustawienie [Członkowie mogą tworzyć szablony](/en/user_manual/groups/settings/permissions#members-can-create-templates). Szczegóły znajdziesz w sekcji [Szablony ankiet](/en/user_manual/polls/poll_templates).

<!-- translation-section: notification-history -->

### Historia powiadomień

**Historia powiadomień** pokazuje, kto otrzymał powiadomienie i czy każde z powiadomień zostało przeczytane.

![Okno Historia powiadomień pokazujące, kto otrzymał powiadomienie o ankiecie i czy każde z powiadomień zostało przeczytane](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Eksportuj wyniki

Wybierz **Eksportuj wyniki (XLSX)** lub **Eksportuj wyniki (CSV)**, aby pobrać status i wyniki ankiety jako arkusz kalkulacyjny do analizy lub archiwizacji. Zamknięte wybory STV można również wyeksportować w formacie BLT w celu ponownego przeliczenia.

<!-- translation-section: print -->

### Drukuj

Otwórz menu z trzema kropkami w wątku i wybierz **Drukuj**, aby otworzyć widok HTML dyskusji i jej ankiet przygotowany do druku. Możesz go wydrukować lub zapisać jako plik PDF do publikacji lub archiwizacji.

![Raport HTML dyskusji i wyników jej ankiet przygotowany do druku](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Usuń

Wybierz **Usuń ankietę** i potwierdź, aby trwale usunąć ankietę. Usuniętych ankiet nie można przywrócić. W wątku pozostaje oznaczenie **Pozycja usunięta**.

<!-- translation-section: save-bookmark -->

### Zapisz zakładkę

Wybierz **Zapisz zakładkę**, aby dodać ankietę do zakładek i mieć do niej szybki dostęp później.
