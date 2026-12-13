---
sections:
  introduction: 6faf3959a24d633a
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: 36dc7b5d410d0eea
  start-a-new-template: 4f14910d88b22de8
  edit-a-default-template: 6f1e7050d20ed373
  configure-the-template: 5fdb36299dd771b8
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: 3ad5838dfcb67da0
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: e6ef2fb08eb66840
  duration-and-settings: 9b3c78d3c0d4986a
  manage-the-template-list: a58617ec50baf468
  who-can-manage-templates: 2f0ab3bdaf9d093a
generated:
  introduction: 7d419388c20bacca
  create-a-poll-template: 675ac034e20b17a2
  save-a-poll-as-a-template: 4a1a93e4509a4add
  start-a-new-template: add5095f25f4db36
  edit-a-default-template: 684cd25f45fa40db
  configure-the-template: a4ab4607fb99b0ae
  template-title-subtitle-and-help: 7cd52f7a5b94db05
  voting-method: 78fd8675691c8bef
  example-title-details-and-tags: f2decdd10b7a41d4
  response-options: 4a60428a7b862ae0
  duration-and-settings: 37f9e135e5be8ae7
  manage-the-template-list: 6891dd1ac775c888
  who-can-manage-templates: 6cbf7985b01aef8b
title: Szablony ankiet
title_source: 114cca246e357304
title_generated: fa0b655389efd447
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Szablony ankiet

Szablony ankiet to punkty wyjścia wielokrotnego użytku, które pojawiają się po wybraniu **Rozpocznij głosowanie** lub **Nowe głosowanie**. Szablon łączy metodę głosowania z gotowymi wskazówkami, opcjami odpowiedzi i ustawieniami.

Na tej stronie dowiesz się, jak określić, które szablony są dostępne dla grupy, lub utworzyć szablon do własnego procesu. Aby wybrać szablon do konkretnego głosowania, zobacz [Propozycje](../proposals/) lub [Ankiety](../proposal_types/). Aby przeprowadzić cały proces decyzyjny, zobacz [Podejmowanie decyzji](/guides/making-decisions/).

Rozpoczynając głosowanie, wybierz kartę **Propozycja** lub **Ankieta** i wybierz szablon dostępny dla grupy.

Szablon uzupełnia wprowadzenie, przykładową treść, opcje i ustawienia. Przed rozpoczęciem głosowania przejrzyj je i dostosuj do podejmowanej decyzji. Edycja nowego głosowania nie zmienia szablonu.

<!-- translation-section: create-a-poll-template -->

## Utwórz szablon ankiety

<!-- translation-section: save-a-poll-as-a-template -->

### Zapisz jako szablon

Aby ponownie wykorzystać istniejącą propozycję lub ankietę, otwórz jej menu działań i wybierz **Zapisz jako szablon**.

![Propozycja z otwartym menu działań i wyróżnioną opcją Zapisz jako szablon](save_as_template.png)

Terminy głosowania, głosujący, głosy, wyniki i konkluzja ankiety nie są zapisywane w szablonie.

<!-- translation-section: start-a-new-template -->

### Utwórz nowy szablon

Otwórz listę szablonów i wybierz **Nowy szablon**. Zacznij od przykładu lub pustego szablonu, a następnie wybierz grupę, która będzie go używać.

![](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Edytuj domyślny szablon

Aby dostosować domyślny szablon, taki jak **Zgoda**, otwórz jego menu działań i wybierz **Edytuj szablon**. Ta opcja jest dostępna dla administratorów grupy. Zapisanie tworzy własny szablon dla twojej grupy i ukrywa domyślną wersję na jej liście szablonów.

![Domyślny szablon Zgoda z widoczną opcją Edytuj szablon](edit_default_template.png)

<!-- translation-section: configure-the-template -->

## Ustawienia szablonu

Nadaj szablonowi nazwę i podtytuł opisujące, kiedy go używać. Dostosuj pozostałe pola, aby szablon był gotowy do ponownego użycia, a następnie wybierz **Zapisz szablon**. Szablon będzie się pojawiać przy rozpoczynaniu nowej propozycji lub ankiety.

[![Pełny formularz szablonu procesu zgody na zmianę zasad](poll_template_new.png)](poll_template_new.png)

W samodzielnych ankietach ustawienie **Tylko administratorzy mogą dodawać załączniki** pozwala dodawać nowe pliki i obrazy w treści (również w odpowiedziach) wyłącznie administratorom wątku i administratorom grupy. Ankiety w istniejącym wątku korzystają z ustawienia załączników tego wątku. Zmiana szablonu wpływa tylko na przyszłe ankiety.

<!-- translation-section: template-title-subtitle-and-help -->

### Tytuł, podtytuł i pomoc szablonu

Użyj tytułu i podtytułu, aby wyjaśnić, kiedy wybrać szablon. W polu **Pomoc dotycząca szablonu** umieść wskazówki dotyczące procesu, zasady podejmowania decyzji i linki do materiałów.

<!-- translation-section: voting-method -->

### Metoda głosowania

Wybierz, co uczestnicy mają wyrazić i jak mają być obliczane wyniki:

- **Propozycja**: odpowiedź na stwierdzenie za pomocą określonych stanowisk;
- **Wybór**: wybór jednej lub kilku opcji;
- **Ocena**: ocena każdej opcji na skali;
- **Podział**: rozdzielenie ograniczonej puli punktów;
- **Ranking**: uporządkowanie opcji według preferencji;
- **Wybór terminu**: wskazanie dostępności; oraz
- **STV**: uporządkowanie kandydatów według preferencji w wyborach proporcjonalnych z wieloma zwycięzcami.

Zmiana metody głosowania zmienia pola dostępne w szablonie oraz sposób obliczania wyników.

<!-- translation-section: example-title-details-and-tags -->

### Przykładowy tytuł, szczegóły i tagi

Jeśli każde głosowanie wymaga innej treści, wpisz wskazówki w przykładowym tytule i szczegółach. Dodawaj domyślne tagi kategorii tylko wtedy, gdy pasują do każdego użycia szablonu.

<!-- translation-section: response-options -->

### Opcje odpowiedzi

Metody takie jak Propozycja i Wybór pozwalają skonfigurować opcje odpowiedzi. Wybierz ikonę ołówka obok opcji, aby edytować:

- **Nazwa opcji**: krótka nazwa odpowiedzi;
- **Ikona**: jej oznaczenie graficzne;
- **Oznaczający**: co wyraża wybór tej opcji; oraz
- **Monit o podanie powodu**: pytanie wyświetlane, gdy ktoś wyjaśnia swój głos.

![](poll_type_edit_option.png)

Zdefiniuj opcje tak, aby uczestnicy mogli je rozróżnić bez zgadywania. Ich znaczenia powinny odpowiadać zasadom podejmowania decyzji faktycznie stosowanym w twojej grupie.

<!-- translation-section: duration-and-settings -->

### Czas trwania i ustawienia

Ustaw domyślny czas trwania odpowiedni dla większości zastosowań szablonu. Osoba tworząca ankietę może zmienić termin zakończenia konkretnego głosowania.

Pozostałe ustawienia domyślne określają widoczność wyników, anonimowe głosowanie, [głosowanie ważone](../weighted_voting/), wymagania dotyczące powodów oddania głosu, przypomnienia, kworum i działanie poszczególnych metod. Szczegóły znajdziesz w [Ustawieniach propozycji i ankiet](../settings/).

<!-- translation-section: manage-the-template-list -->

## Zarządzanie szablonami

Użyj menu działań obok szablonu, aby:

- **Edytuj** — zmienić jego treść wielokrotnego użytku i ustawienia domyślne;
- **Przenieś** — zmienić jego pozycję na liście;
- **Ukrywać** — ukryć go przed osobami rozpoczynającymi głosowania; lub
- **Usuń** — usunąć własny szablon, który nie jest już potrzebny.

![Lista szablonów grupy z otwartym menu działań szablonu procesu zgody na zmianę zasad](template_manage.png)

Wybierz **Pokaż ukryte szablony**, aby przejrzeć lub przywrócić ukryte szablony. Możesz ukrywać lub dostosowywać domyślne szablony dla swojej grupy, ale nie możesz ich usuwać.

Zmiana szablonu nie zmienia propozycji ani ankiet, które zostały już utworzone na jego podstawie.

<!-- translation-section: who-can-manage-templates -->

### Kto może zarządzać szablonami

Administratorzy grupy mogą tworzyć wszystkie szablony ankiet w swojej grupie i nimi zarządzać. Mogą włączyć opcję **Członkowie mogą tworzyć szablony** w sekcji **Ustawienia grupy** → **Uprawnienia**. Po jej włączeniu członkowie mogą tworzyć szablony i zarządzać własnymi szablonami.
