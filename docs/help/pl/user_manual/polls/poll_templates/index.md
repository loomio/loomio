---
sections:
  introduction: c2a55b2c0f589e31
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: f7ef585046189deb
  start-a-new-template: 2befd7a648b200f3
  edit-a-default-template: 1b5ee9581264bcc9
  configure-the-template: 3c475f5b34fb061d
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: ebecce52dbc94749
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: 23c2535aeeb6fe69
  duration-and-settings: 97c3efd93eddffa0
  manage-the-template-list: 6cf67eb9842fc1b3
  who-can-manage-templates: 2f0ab3bdaf9d093a
generated:
  introduction: 4bb056e7df8cebdb
  create-a-poll-template: 675ac034e20b17a2
  save-a-poll-as-a-template: 2032ab336b26521a
  start-a-new-template: d2c7e117b1f57715
  edit-a-default-template: ac8780799f71a5a4
  configure-the-template: 052c149ec50bb750
  template-title-subtitle-and-help: 7cd52f7a5b94db05
  voting-method: 71a945430def8957
  example-title-details-and-tags: f2decdd10b7a41d4
  response-options: fb45ece552364aa9
  duration-and-settings: f7176e8b857bc657
  manage-the-template-list: c60cc51770ade559
  who-can-manage-templates: 6cbf7985b01aef8b
title: Szablony ankiet
title_source: 114cca246e357304
title_generated: fa0b655389efd447
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Szablony ankiet

Szablony ankiet to punkty wyjścia wielokrotnego użytku, które pojawiają się po wybraniu **Rozpocznij głosowanie** lub **Nowe głosowanie**. Szablon łączy metodę głosowania z gotowymi wskazówkami, opcjami odpowiedzi i ustawieniami.

Na tej stronie dowiesz się, jak określić, które szablony są dostępne dla grupy, lub utworzyć szablon do własnego procesu. Aby wybrać szablon do konkretnego głosowania, zobacz [Propozycje](../proposals/) lub [Ankiety](../proposal_types/). Aby przeprowadzić cały proces decyzyjny, zobacz [Podejmowanie decyzji](/guides/making-decisions/).

Rozpoczynając głosowanie, wybierz szablon z sekcji **Propozycje** lub **Ankiety**.

Szablon uzupełnia wprowadzenie, przykładową treść, opcje i ustawienia. Przed rozpoczęciem głosowania przejrzyj je i dostosuj do podejmowanej decyzji. Edycja nowego głosowania nie zmienia szablonu.

<!-- translation-section: create-a-poll-template -->

## Utwórz szablon ankiety

<!-- translation-section: save-a-poll-as-a-template -->

### Zapisz jako szablon

Aby ponownie wykorzystać istniejącą propozycję lub ankietę, otwórz jej menu działań i wybierz **Zapisz jako szablon**.

Terminy głosowania, głosujący, głosy, wyniki i konkluzja ankiety nie są zapisywane w szablonie.

<!-- translation-section: start-a-new-template -->

### Utwórz nowy szablon

Otwórz listę szablonów i wybierz **Nowy szablon**. Zacznij od przykładu lub pustego szablonu, a następnie wybierz grupę, która będzie go używać.

![Lista szablonów ankiet z wyróżnionym przyciskiem Nowy szablon](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Edytuj domyślny szablon

Aby dostosować domyślny szablon, taki jak **Zgoda**, otwórz jego menu działań i wybierz **Edytuj szablon**. Ta opcja jest dostępna dla administratorów grupy. Zapisanie tworzy własny szablon dla twojej grupy i ukrywa domyślną wersję na jej liście szablonów.

<!-- translation-section: configure-the-template -->

## Ustawienia szablonu

Nadaj szablonowi nazwę i podtytuł opisujące, kiedy go używać. Dostosuj pozostałe pola, aby szablon był gotowy do ponownego użycia, a następnie wybierz **Zapisz szablon**. Szablon będzie się pojawiać przy rozpoczynaniu nowej propozycji lub ankiety.

![Formularz szablonu ankiety wniosku o finansowanie regat pokazujący tytuł, podtytuł, tekst pomocy i metodę głosowania](poll_template_new.png)

W samodzielnych ankietach ustawienie **Tylko administratorzy mogą dodawać załączniki** pozwala dodawać nowe pliki i obrazy w treści (również w odpowiedziach) wyłącznie administratorom wątku i administratorom grupy. Ankiety w istniejącym wątku korzystają z ustawienia załączników tego wątku. Zmiana szablonu wpływa tylko na przyszłe ankiety.

<!-- translation-section: template-title-subtitle-and-help -->

### Tytuł, podtytuł i pomoc szablonu

Użyj tytułu i podtytułu, aby wyjaśnić, kiedy wybrać szablon. W polu **Pomoc dotycząca szablonu** umieść wskazówki dotyczące procesu, zasady podejmowania decyzji i linki do materiałów.

<!-- translation-section: voting-method -->

### Metoda głosowania

Wybierz, co uczestnicy mają wyrazić i jak mają być obliczane wyniki:

- **Propozycja**: odpowiedź na stwierdzenie za pomocą określonych stanowisk;
- **Wielokrotny wybór**: wybór jednej lub kilku opcji;
- **Wybór terminu**: wskazanie dostępności;
- **Potwierdzenie obecności**: zaplanowanie wydarzenia i potwierdzenie, kto przyjdzie;
- **Podział punktów**: rozdzielenie ograniczonej puli punktów;
- **Ankieta ocen**: ocena każdej opcji na skali;
- **Ranking**: uporządkowanie opcji według preferencji; oraz
- **Wybory**: uporządkowanie kandydatów według preferencji w wyborach metodą pojedynczego głosu przechodniego (STV).

Zmiana metody głosowania zmienia pola dostępne w szablonie oraz sposób obliczania wyników.

<!-- translation-section: example-title-details-and-tags -->

### Przykładowy tytuł, szczegóły i tagi

Jeśli każde głosowanie wymaga innej treści, wpisz wskazówki w przykładowym tytule i szczegółach. Dodawaj domyślne tagi kategorii tylko wtedy, gdy pasują do każdego użycia szablonu.

<!-- translation-section: response-options -->

### Opcje odpowiedzi

Metody takie jak Propozycja i Wielokrotny wybór pozwalają skonfigurować opcje odpowiedzi. Wybierz ikonę ołówka obok opcji, aby edytować:

- **Nazwa opcji**: krótka nazwa odpowiedzi;
- **Ikona**: jej oznaczenie graficzne;
- **Oznaczający**: co wyraża wybór tej opcji; oraz
- **Monit o podanie powodu**: pytanie wyświetlane, gdy ktoś wyjaśnia swój głos.

Zdefiniuj opcje tak, aby uczestnicy mogli je rozróżnić bez zgadywania. Ich znaczenia powinny odpowiadać zasadom podejmowania decyzji faktycznie stosowanym w twojej grupie.

<!-- translation-section: duration-and-settings -->

### Czas trwania i ustawienia

Ustaw domyślny czas trwania odpowiedni dla większości zastosowań szablonu. Osoba tworząca ankietę może zmienić termin zakończenia konkretnego głosowania.

Użyj opcji **Kto może głosować?**, aby wybrać, kto będzie wstępnie zaznaczony w kroku 2 (**Głosujący**) za każdym razem, gdy ktoś rozpocznie głosowanie z tego szablonu: **Wszyscy w grupie**, **Delegaci** lub **Tylko wybrane osoby**. Zobacz [Zarządzanie głosującymi](../manage_voters/).

Pozostałe ustawienia domyślne określają widoczność wyników, anonimowe głosowanie, [głosowanie ważone](../weighted_voting/), wymagania dotyczące powodów oddania głosu, przypomnienia, [kworum](../quorum/), [wymagania dotyczące udziału głosów](../vote_share_requirements/) i działanie poszczególnych metod. Szczegóły znajdziesz w [Ustawieniach propozycji i ankiet](../settings/).

<!-- translation-section: manage-the-template-list -->

## Zarządzanie szablonami

Użyj menu działań obok szablonu, aby:

- **Edytuj** — zmienić jego treść wielokrotnego użytku i ustawienia domyślne;
- **Przenieś** — zmienić jego pozycję na liście;
- **Ukrywać** — ukryć go przed osobami rozpoczynającymi głosowania; lub
- **Usuń** — usunąć własny szablon, który nie jest już potrzebny.

![Lista szablonów grupy z otwartym menu działań szablonu wniosku o finansowanie regat](template_manage.png)

Wybierz **Pokaż ukryte szablony**, aby przejrzeć lub przywrócić ukryte szablony. Możesz ukrywać lub dostosowywać domyślne szablony dla swojej grupy, ale nie możesz ich usuwać.

Zmiana szablonu nie zmienia propozycji ani ankiet, które zostały już utworzone na jego podstawie.

<!-- translation-section: who-can-manage-templates -->

### Kto może zarządzać szablonami

Administratorzy grupy mogą tworzyć wszystkie szablony ankiet w swojej grupie i nimi zarządzać. Mogą włączyć opcję **Członkowie mogą tworzyć szablony** w sekcji **Ustawienia grupy** → **Uprawnienia**. Po jej włączeniu członkowie mogą tworzyć szablony i zarządzać własnymi szablonami.
