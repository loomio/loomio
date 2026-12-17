---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: f115b641c3808867
  checklists-views: 1e818eb79103c275
  working-with-items: d74545d03e449a0c
  intended-limits: e493e96ae1ac227d
generated:
  introduction: c1b3915d1578c00e
  add-a-checklist: 9da19e79845808ce
  checklists-views: 966872d70cb4aab0
  working-with-items: 9739850bc20dd87b
  intended-limits: 7e10cb24505a88e3
title: Listy kontrolne
title_source: 4d03ed9d62c879a9
title_generated: 86588da609236acd
source_revision: bcff84cbbb66218abcdfc5cfc1fd59d5f051347c
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Listy kontrolne

Listy kontrolne pozwalają dodawać interaktywne pola wyboru w dyskusjach, komentarzach, ankietach i konkluzjach, a następnie przeglądać otwarte elementy w całej grupie lub przypisane do ciebie.

Listy kontrolne znajdują się bezpośrednio w twoich wpisach, a nie w osobnym menedżerze zadań. Najlepiej sprawdzają się do przechowywania uzgodnionych działań obok kontekstu, w którym podjęto decyzję — na przykład w notatkach ze spotkań, kolejnych krokach w konkluzji ankiety, listach przygotowań do wydarzeń czy zapisach tego, kto zgłosił się do danego działania.

<!-- translation-section: add-a-checklist -->

## Dodawanie listy kontrolnej

Podczas pisania dyskusji, ankiety, konkluzji lub komentarza rozwiń pasek narzędzi formatowania i wybierz **Lista kontrolna**, a następnie wpisz każdy element obok jego pola wyboru.

Jeśli piszesz w Markdownie, możesz tworzyć listy kontrolne bezpośrednio za pomocą standardowej składni pól wyboru:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Wspomnij o członku grupy za pomocą **@** wewnątrz elementu listy kontrolnej, aby przypisać mu to zadanie. Wspomnienie o kimś wysyła powiadomienie jak zwykle i dodaje element do jego osobistego widoku **Listy kontrolne**.

![Pasek narzędzi edytora z wyróżnioną opcją Lista kontrolna i przypisanym elementem listy kontrolnej regat](tasklist2.png)

<!-- translation-section: checklists-views -->

## Widoki list kontrolnych

Loomio zbiera elementy list kontrolnych z odblokowanych wątków w dwóch widokach, pogrupowane według wątku, ankiety lub komentarza, do którego należą:

- **Wszystkie grupy → Listy kontrolne** pokazuje elementy list kontrolnych ze wszystkich twoich grup, w których **wspomniano o tobie za pomocą @**.
- **Strona grupy → Listy kontrolne** pokazuje elementy list kontrolnych z całej grupy (oraz opcjonalnie podgrup), z filtrami według statusu (**Do zrobienia**, **Wykonane**, **Odrzucone** lub **Wszystko**), osoby, podgrupy, tagu kategorii i wyszukiwania.

Każdy element prowadzi bezpośrednio do źródłowego wpisu, dzięki czemu możesz przeczytać otaczający go kontekst. Gdy wątek zostanie zablokowany, jego elementy list kontrolnych automatycznie znikają z aktywnych widoków Listy kontrolne, pozostając nienaruszone w samym wątku.

Administratorzy grupy mogą włączyć lub wyłączyć kartę Listy kontrolne w **Ustawienia → Funkcje**.

![Strona Listy kontrolne w panelu pokazująca otwarte i wykonane elementy regat wraz z filtrami](task_list.png)

<!-- translation-section: working-with-items -->

## Oznaczanie jako wykonane, odrzucanie i edytowanie elementów

![Wyrenderowany kontekst wątku pokazujący odhaczony, wykonany element listy kontrolnej](taskdone.png)

Elementy listy kontrolnej mają trzy stany, wszystkie zapisywane bezpośrednio w treści wpisu:

- **Otwarte (`[ ]`):** pojawia się w zakładce **Do zrobienia** i wlicza się do licznika otwartych elementów.
- **Wykonane (`[x]`):** zaznacz pole wyboru obok elementu podczas edycji, czytania wpisu lub z widoku **Listy kontrolne**. Zaznacz je ponownie, aby z powrotem otworzyć element.
- **Odrzucone (`[-]`):** wybierz **Odrzuć** przy otwartym elemencie w widoku **Listy kontrolne**, gdy element nie jest już potrzebny. Element pozostaje widoczny we wpisie jako przekreślony, zamiast usuwać notatki ze spotkania, i nie liczy się już jako otwarty. Wybierz **Przywrócić** w widoku **Listy kontrolne** (lub kliknij jego odrzucone pole we wpisie), aby ponownie go otworzyć.

### Uprawnienia i historia

- **Zaznaczanie lub odrzucanie:** Każda osoba, która może edytować wpis — lub każda osoba, o której **wspomniano za pomocą @** w danym elemencie listy kontrolnej — może oznaczyć go jako wykonany, ponownie go otworzyć lub odrzucić. Oznacza to, że osoba, której przypisano element w komentarzu innego członka, może go wykonać lub odrzucić bez konieczności posiadania uprawnień do edycji tego komentarza.
- **Edytowanie lub usuwanie:** W widoku **Listy kontrolne** wybierz **Edytuj** na karcie, aby zmodyfikować lub usunąć elementy listy kontrolnej w źródłowej dyskusji, ankiecie lub komentarzu. Przycisk **Edytuj** pojawia się tylko wtedy, gdy masz uprawnienia do edycji tego wpisu.
- **Historia zmian:** Ponieważ stany listy kontrolnej są zapisywane w treści wpisu, zaznaczanie, odrzucanie, edytowanie lub usuwanie elementu jest rejestrowane w historii zmian wpisu.

Listy kontrolne są również przenoszone do powiadomień e-mail (`☐`, `☑`, `⊘`), integracji z czatami oraz eksportów do Markdowna.

<!-- translation-section: intended-limits -->

## Zamierzone ograniczenia

Listy kontrolne są celowo lekkie, aby Loomio pozostało skupione na dyskusji i podejmowaniu decyzji, zamiast stawać się systemem do zarządzania projektami.

- Nie ma terminów realizacji, automatycznych e-maili z przypomnieniami, priorytetów, zależności, tablic Kanban ani cyklicznych przepływów zadań.
- Listy kontrolne najlepiej sprawdzają się w przypadku krótkich list konkretnych działań powiązanych z wątkiem lub decyzją.
- Jeśli twój zespół potrzebuje śledzenia projektów lub sprintów, zachowaj decyzję i ogólną konkluzję w Loomio oraz dodaj link do dedykowanego narzędzia do zarządzania projektami. Zobacz [Integracje](/en/user_manual/integrations), aby dowiedzieć się, jak Loomio współpracuje z innymi narzędziami.
