---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: a0415e2869fcc9a1
  add-a-checklist: af0c1f08ec59a115
  checklists-views: 670bcdaeb6b91415
  working-with-items: b51087a01ad96cb0
  intended-limits: 032a96aa9c31ab67
title: Listy kontrolne
title_source: 4d03ed9d62c879a9
title_generated: 86588da609236acd
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Listy kontrolne

Listy kontrolne pozwalają dodawać interaktywne pola wyboru w dyskusjach, komentarzach, ankietach i konkluzjach, a następnie przeglądać otwarte pozycje w całej grupie lub przypisane do Ciebie.

Listy kontrolne znajdują się bezpośrednio w Twoich wpisach, a nie w osobnym menedżerze zadań. Najlepiej sprawdzają się tam, gdzie uzgodnione działania warto trzymać obok kontekstu, w którym podjęto decyzję — na przykład w notatkach ze spotkań, kolejnych krokach w konkluzji ankiety, listach przygotowań do wydarzeń czy przy zapisywaniu, kto zgłosił się do danego działania.

<!-- translation-section: add-a-checklist -->

## Dodawanie listy kontrolnej

Podczas pisania dyskusji, ankiety, konkluzji lub komentarza rozwiń pasek narzędzi formatowania i wybierz **Lista kontrolna**, a następnie wpisz każdą pozycję obok jej pola wyboru.

![](tasklist1.png)

Jeśli piszesz w Markdown, możesz tworzyć listy kontrolne bezpośrednio, używając standardowej składni pól wyboru:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Wspomnij członka grupy za pomocą **@** w pozycji listy kontrolnej, aby przypisać mu to zadanie. Wzmianka powiadomi tę osobę jak zwykle i doda pozycję do jej osobistego widoku **Listy kontrolne**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Widoki list kontrolnych

Loomio zbiera pozycje list kontrolnych z niezablokowanych wątków w dwóch widokach, pogrupowane według wątku, ankiety lub komentarza, do którego należą:

- **Wszystkie grupy → Listy kontrolne** wyświetla pozycje list kontrolnych ze wszystkich Twoich grup, w których dodano o Tobie **@wzmiankę**.
- **Strona grupy → Listy kontrolne** wyświetla pozycje list kontrolnych z całej grupy (oraz opcjonalnie podgrup), z filtrami według statusu (**Do zrobienia**, **Wykonane**, **Odrzucone** lub **Wszystko**), osoby, podgrupy, tagu kategorii i wyszukiwania.

Każda pozycja prowadzi bezpośrednio z powrotem do źródłowego wpisu, dzięki czemu możesz przeczytać otaczający kontekst. Gdy wątek zostanie zablokowany, jego pozycje list kontrolnych automatycznie znikają z aktywnych widoków list kontrolnych, pozostając nienaruszone w wątku.

Administratorzy grupy mogą włączyć lub wyłączyć kartę Listy kontrolne w **Ustawienia → Funkcje**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Wykonywanie, odrzucanie i edytowanie pozycji

![](taskdone.png)

Pozycje listy kontrolnej mają trzy stany, wszystkie zapisywane bezpośrednio w treści wpisu:

- **Otwarte (`[ ]`):** pojawia się w **Do zrobienia** i wlicza się do licznika otwartych pozycji.
- **Wykonane (`[x]`):** zaznacz pole wyboru obok pozycji podczas edytowania, czytania wpisu lub z widoku **Listy kontrolne**. Zaznacz je ponownie, aby otworzyć pozycję z powrotem.
- **Odrzucone (`[-]`):** wybierz **Odrzuć** przy otwartej pozycji w widoku **Listy kontrolne**, gdy pozycja nie jest już potrzebna. Pozycja pozostaje widoczna we wpisie jako przekreślona, zamiast usuwać notatki ze spotkania, i nie liczy się już jako otwarta. Wybierz **Przywrócić** w widoku **Listy kontrolne** (lub kliknij jej odrzucone pole we wpisie), aby otworzyć ją ponownie.

### Uprawnienia i historia

- **Zaznaczanie lub odrzucanie:** Każdy, kto może edytować wpis — lub każda osoba ze **@wzmianką** w danej pozycji listy kontrolnej — może oznaczyć ją jako wykonaną, otworzyć ponownie lub odrzucić. Oznacza to, że osoba przypisana do pozycji w komentarzu innego członka może ją wykonać lub odrzucić bez konieczności posiadania uprawnień do edytowania tego komentarza.
- **Edytowanie lub usuwanie:** W widoku **Listy kontrolne** wybierz **Edytuj** na karcie, aby zmienić lub usunąć pozycje listy kontrolnej w źródłowej dyskusji, ankiecie lub komentarzu. Przycisk **Edytuj** pojawia się tylko wtedy, gdy masz uprawnienia do edytowania tego wpisu.
- **Historia zmian:** Ponieważ stany listy kontrolnej znajdują się w treści wpisu, zaznaczenie, odrzucenie, edytowanie lub usunięcie pozycji jest zapisywane w historii zmian wpisu.

Listy kontrolne są również przenoszone do powiadomień e-mail (`☐`, `☑`, `⊘`), integracji z czatami oraz eksportów do Markdown.

<!-- translation-section: intended-limits -->

## Zamierzone ograniczenia

Listy kontrolne są celowo lekkie, aby Loomio pozostało skupione na dyskusji i podejmowaniu decyzji, zamiast stawać się systemem do zarządzania projektami.

- Nie ma terminów realizacji, automatycznych e-maili z przypomnieniami, priorytetów, zależności, tablic Kanban ani cyklicznych przepływów zadań.
- Listy kontrolne najlepiej sprawdzają się w przypadku krótkich list konkretnych działań powiązanych z wątkiem lub decyzją.
- Jeśli Twój zespół potrzebuje śledzenia projektów lub sprintów, zachowaj decyzję i ogólną konkluzję w Loomio i dodaj link do dedykowanego narzędzia do zarządzania projektami. Zobacz [Integracje](/en/user_manual/integrations), aby dowiedzieć się, jak Loomio współpracuje z innymi narzędziami.
