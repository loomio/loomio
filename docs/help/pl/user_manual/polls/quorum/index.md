---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: 9fd25bb46f9431e5
  example-scenario: 289300a4ee0af622
title: Kworum
title_source: 18ed8b6c5ab90343
title_generated: 957ba9f29e2e5aa4
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Kworum

Kworum to minimalny odsetek uprawnionych głosujących, którzy muszą wziąć udział, aby ankieta była ważna. Użyj go, gdy twój proces decyzyjny wymaga minimalnej frekwencji.

Przy [głosowaniu ważonym](/en/user_manual/polls/weighted_voting) kworum uwzględnia wagi głosów. Na przykład Jamie ma wagę `2`, Samira ma wagę `1`, a Alex ma wagę `1`. Jeśli głos odda tylko Jamie, udział wynosi połowę łącznej wagi głosów uprawnionych osób. Jeśli Samira również odda głos, udział osiągnie 75 procent, co spełnia wymóg kworum wynoszącego 60 procent.

Podczas tworzenia ankiety otwórz **Więcej ustawień** i wpisz wymagany procent w polu **Kworum**. Pozostaw pole puste, jeśli kworum nie jest wymagane.

![Ustawienie Kworum z wymaganym udziałem wynoszącym 60 procent](./quorum-section.png)

Możesz też ustawić kworum w [szablonie ankiety](/en/user_manual/polls/poll_templates/), aby ankiety tworzone na jego podstawie domyślnie z niego korzystały.

Jeśli ankieta zostanie zamknięta bez osiągnięcia kworum, Loomio pokaże informację, że kworum nie zostało osiągnięte. Ankieta nie zostanie automatycznie przedłużona ani anulowana — administrator wątku może wznowić głosowanie w ankiecie (jeśli jest to dozwolone) lub udostępnić konkluzję wyjaśniającą, co stanie się dalej.

<!-- translation-section: example-scenario -->

## Przykładowy scenariusz

Spółdzielnia Oatmilk omawia sześciotygodniowy test butelek zwrotnych i musi zatwierdzić budżet testu.

Jamie wybiera **Rozpocznij głosowanie**, wybiera szablon propozycji i uzupełnia tytuł, szczegóły, opcje, czas trwania oraz ustawienia głosujących.

![Tytuł, szczegóły, opcje, czas trwania i ustawienia głosujących w propozycji](proposal-options.png)

Jamie ogranicza grono głosujących do pięciu osób odpowiedzialnych za budżet testu. Ponieważ spółdzielnia wymaga 60-procentowego udziału przy ważnych decyzjach, Jamie wpisuje **60** w polu **Kworum** i rozpoczyna propozycję.

Zanim ktokolwiek odda głos, panel wyników pokazuje, że kworum nie zostało osiągnięte.

![Brak oddanych głosów i nieosiągnięte kworum wynoszące 60 procent](pie-chart-0.png)

Jamie wybiera „Zgadzam się”, a Samira „Nie zgadzam się”. Wykres się aktualizuje, ale dwie z pięciu uprawnionych osób to tylko 40 procent udziału, więc kworum nadal nie zostało osiągnięte.

![Dwa z pięciu głosów oddane i nieosiągnięte kworum](pie-chart-40.png)

Następnie Alex wybiera „Zgadzam się”. Udział wzięły trzy z pięciu uprawnionych osób, co oznacza osiągnięcie kworum wynoszącego 60 procent. Przy wymogu pojawia się teraz zielony znacznik wyboru. Jamie może zamknąć ankietę wcześniej lub poczekać na pozostałych głosujących.

![Trzy z pięciu głosów oddane i osiągnięte kworum wynoszące 60 procent](pie-chart-60.png)
