---
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: 0b94620801bd7fbb
  example-scenario: aed595f0fe838686
title: Kworum
title_source: 18ed8b6c5ab90343
title_generated: 957ba9f29e2e5aa4
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Kworum

Kworum to minimalny odsetek uprawnionych głosujących, którzy muszą wziąć udział, aby ankieta była ważna. Użyj go, gdy twój proces decyzyjny wymaga minimalnej frekwencji.

Przy [głosowaniu ważonym](/en/user_manual/polls/weighted_voting) kworum uwzględnia wagi głosów. Na przykład Mateo ma wagę `2`, Ryan ma wagę `1`, a Jo ma wagę `1`. Jeśli głos odda tylko Mateo, udział wynosi połowę łącznej wagi głosów uprawnionych osób. Jeśli Ryan również odda głos, udział osiągnie 75 procent, co spełnia wymóg kworum wynoszącego 60 procent.

Podczas tworzenia ankiety otwórz **Więcej ustawień**, wybierz **Co najmniej** lub **Więcej niż** w sekcji **Kworum** i wpisz wymagany procent. Wybierz **Co najmniej**, gdy osiągnięcie dokładnie tego progu spełnia wymóg kworum (na przykład 60 procent lub więcej), albo **Więcej niż**, gdy udział musi być ściśle wyższy niż podany procent (na przykład więcej niż 50 procent dla bezwzględnej większości). Pozostaw pole procentowe puste, jeśli kworum nie jest wymagane.

![Ustawienie Kworum z wymaganym udziałem wynoszącym 60 procent](./quorum-section.png)

Możesz też ustawić kworum w [szablonie ankiety](/en/user_manual/polls/poll_templates/), aby ankiety tworzone na jego podstawie domyślnie z niego korzystały.

Jeśli ankieta zostanie zamknięta bez osiągnięcia kworum, Loomio pokaże informację, że kworum nie zostało osiągnięte. Ankieta nie zostanie automatycznie przedłużona ani anulowana — administrator wątku może wznowić głosowanie w ankiecie (jeśli jest to dozwolone) lub udostępnić konkluzję wyjaśniającą, co stanie się dalej.

<!-- translation-section: example-scenario -->

## Przykładowy scenariusz

All Hands Sailing Club głosuje nad przeznaczeniem 2800 USD z klubowej rezerwy regatowej na regionalne mistrzostwa przybrzeżne.

Mateo wybiera **Rozpocznij głosowanie**, wybiera szablon propozycji, uzupełnia tytuł, szczegóły, opcje i czas trwania, wpisuje **60** z opcją **Co najmniej** w sekcji **Kworum** w **Więcej ustawień**, rozpoczyna propozycję i zaprasza pięciu członków komisji odpowiedzialnych za finansowanie regat w **Zarządzaj wyborcami**.

Mateo i Ryan wybierają „Zgadzam się”. Wykres się aktualizuje, ale dwie z pięciu uprawnionych osób to tylko 40 procent udziału, więc kworum nie zostało jeszcze osiągnięte.

![Dwa z pięciu głosów oddane i nieosiągnięte kworum](pie-chart-40.png)

Następnie Jo wybiera „Zgadzam się”. Udział wzięły trzy z pięciu uprawnionych osób, co oznacza osiągnięcie kworum wynoszącego 60 procent. Przy wymogu pojawia się teraz zielony znacznik wyboru. Mateo może zamknąć ankietę wcześniej lub poczekać na pozostałych głosujących.

![Trzy z pięciu głosów oddane i osiągnięte kworum wynoszące 60 procent](pie-chart-60.png)
