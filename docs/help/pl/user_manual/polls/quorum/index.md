---
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: a13d467fdeabae52
  example-scenario: 3a5962ab53d76229
title: Kworum
title_source: 18ed8b6c5ab90343
title_generated: 957ba9f29e2e5aa4
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Kworum

Kworum to minimalny odsetek uprawnionych głosujących, którzy muszą wziąć udział, aby ankieta była ważna. Użyj go, gdy twój proces decyzyjny wymaga minimalnej frekwencji.

Przy [głosowaniu ważonym](/en/user_manual/polls/weighted_voting) kworum uwzględnia wagi głosów. Na przykład Mateo ma wagę `2`, Ryan ma wagę `1`, a Jo ma wagę `1`. Jeśli głos odda tylko Mateo, udział wynosi połowę łącznej wagi głosów uprawnionych osób. Jeśli Ryan również odda głos, udział osiągnie 75 procent, co spełnia wymóg kworum wynoszącego 60 procent.

Podczas tworzenia ankiety wybierz **Co najmniej** lub **Więcej niż** w sekcji **Kworum** i wpisz wymagany procent. Wybierz **Co najmniej**, gdy osiągnięcie dokładnie tego progu spełnia wymóg kworum (na przykład 60 procent lub więcej), albo **Więcej niż**, gdy udział musi być ściśle wyższy niż podany procent (na przykład więcej niż 50 procent dla bezwzględnej większości). Pozostaw pole procentowe puste, jeśli kworum nie jest wymagane.

![Ustawienie Kworum z wymaganym udziałem wynoszącym 60 procent](./quorum-section.png)

Możesz też ustawić kworum w [szablonie ankiety](/en/user_manual/polls/poll_templates/), aby ankiety tworzone na jego podstawie domyślnie z niego korzystały.

Jeśli ankieta zostanie zamknięta bez osiągnięcia kworum, Loomio pokaże informację, że kworum nie zostało osiągnięte. Ankieta nie zostanie automatycznie przedłużona ani anulowana — administrator wątku może wznowić głosowanie w ankiecie (jeśli jest to dozwolone) lub udostępnić konkluzję wyjaśniającą, co stanie się dalej.

<!-- translation-section: example-scenario -->

## Przykładowy scenariusz

All Hands Sailing Club głosuje nad przeznaczeniem 2800 USD z klubowej rezerwy regatowej na regionalne mistrzostwa przybrzeżne.

Mateo wybiera **Rozpocznij głosowanie**, wybiera szablon propozycji, uzupełnia tytuł, szczegóły i opcje, wpisuje **60** z opcją **Co najmniej** w sekcji **Kworum**, zaprasza pięciu członków komisji odpowiedzialnych za finansowanie regat w **Zarządzaj wyborcami** i ustawia czas głosowania w sekcji **Otwarcie i zamknięcie**.

Mateo i Ryan wybierają „Zgadzam się”. Wykres się aktualizuje, ale dwie z pięciu uprawnionych osób to tylko 40 procent udziału, więc kworum nie zostało jeszcze osiągnięte.

![Dwa z pięciu głosów oddane i nieosiągnięte kworum](pie-chart-40.png)

Następnie Jo wybiera „Zgadzam się”. Udział wzięły trzy z pięciu uprawnionych osób, co oznacza osiągnięcie kworum wynoszącego 60 procent. Przy wymogu pojawia się teraz zielony znacznik wyboru. Mateo może zamknąć ankietę wcześniej lub poczekać na pozostałych głosujących.

![Trzy z pięciu głosów oddane i osiągnięte kworum wynoszące 60 procent](pie-chart-60.png)
