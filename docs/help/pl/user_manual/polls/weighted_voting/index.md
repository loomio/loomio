---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 9abf3f7f04756c33
  set-members-vote-weights: 2c31af501c108437
  use-weighted-voting-in-a-poll: 9cd23ffc0b4ed090
  results: 9f2609ae9d5cf1a8
title: Głosowanie ważone
title_source: 0b971991dfcacbab
title_generated: 1437e8c9ffd70664
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Głosowanie ważone

Głosowanie ważone pozwala niektórym głosom liczyć się bardziej niż innym przez przypisanie każdemu głosującemu wagi głosu. Na przykład:

- Wspólnota mieszkaniowa przyznaje każdej nieruchomości jeden głos. Członek reprezentujący trzy nieruchomości ma wagę głosu `3`.
- Spółdzielnia pracownicza przyznaje prawo głosu po określonym okresie członkostwa. Nowi członkowie otrzymują wagę głosu `0`, dzięki czemu mogą dołączyć do dyskusji i wypróbować oddawanie głosów bez wpływu na wynik.
- Firma przyznaje akcjonariuszom głosy proporcjonalnie do posiadanych akcji. Osoba posiadająca 12,5% akcji ma wagę głosu `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Ustaw wagi głosów członków

Administrator grupy może otworzyć kartę **Członkowie** w grupie, wybrać **Akcje**, a następnie **Edytuj wagi głosów**. Wprowadź wagi (`0` lub więcej, do trzech miejsc po przecinku) obok każdego członka i wybierz **Zapisz wagi głosów**. Możesz wyszukać kogoś po imieniu i nazwisku lub adresie e-mail albo wybrać **Ustaw wszystkie wagi głosów**, aby ustawić domyślną wagę głosu dla wszystkich w grupie.

![Wagi głosów członków grupy](member-weights.png)

Waga głosu członka jest kopiowana do każdej ankiety w momencie dodania go do niej. Późniejsza zmiana tej wagi nie wpływa na istniejące ankiety.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Użyj głosowania ważonego w ankiecie

W formularzu ankiety wybierz **Użyj głosowania ważonego**. W ankietach jawnych możesz włączyć lub wyłączyć głosowanie ważone po rozpoczęciu głosowania (w ankietach anonimowych ustawienie to zostaje zablokowane po rozpoczęciu głosowania). Wyłączenie go resetuje wszystkie wagi głosów w ankiecie do `1`, a wszelkie niestandardowe wagi w tej ankiecie zostają utracone.

Jeśli twoja grupa korzysta z głosowania ważonego w regularnym procesie, włącz **Użyj głosowania ważonego** w [szablonie ankiety](/en/user_manual/polls/poll_templates). Ankiety tworzone na podstawie tego szablonu będą domyślnie korzystać z głosowania ważonego.

![Ustawienie Użyj głosowania ważonego w ankiecie](poll-setting.png)

Głosowanie ważone działa w następujących typach ankiet: [Propozycja](/en/user_manual/polls/proposals), [Wielokrotny wybór](/en/user_manual/polls/choose), [Podział punktów](/en/user_manual/polls/allocate), [Ocena](/en/user_manual/polls/score) i [Ranking](/en/user_manual/polls/rank).

Możesz łączyć głosowanie ważone z [głosowaniem anonimowym](/en/user_manual/polls/anonymous_voting) w tych samych typach ankiet. Gdy oba ustawienia są włączone, skonfiguruj ankietę w następujący sposób:

1. W kroku 1 (**Szczegóły**) włącz jednocześnie **Głosy są anonimowe** i **Użyj głosowania ważonego**.
2. W kroku 2 (**Głosujący**) wybierz osoby, które będą głosować.
3. W kroku 3 (**Otwarcie i zamknięcie**) wybierz **Zapisz jako szkic (otwórz później)**, jeśli musisz dostosować indywidualne wagi głosów poza domyślnymi wartościami grupy.
4. Otwórz **Zarządzaj wyborcami** w szkicu ankiety, aby dostosować indywidualne wagi, usunąć głosujących lub wyeksportować listę głosujących do wglądu przed rozpoczęciem głosowania, a następnie wybierz **Otwórz głosowanie**.

Po rozpoczęciu głosowania wagi głosów zostają na stałe zablokowane, a każdy głos jest doliczany bezpośrednio do sum ważonych, zamiast być zapisywanym jako pojedynczy głos. Wyniki pokazują wyłącznie sumy ważone, bez liczby głosujących dla poszczególnych opcji.

Nadal możesz dodawać głosujących w sekcji **Zarządzaj wyborcami**, gdy anonimowa ankieta z głosowaniem ważonym jest otwarta. Każdy głosujący dodany po otwarciu otrzymuje swoją aktualną wagę głosu w grupie (lub `1`, jeśli nie jest członkiem grupy), a wagi tej nie można później zmienić w ankiecie. Jeśli ktoś dołączy do grupy po rozpoczęciu głosowania i potrzebuje niestandardowej wagi, ustaw wagę tej osoby na stronie **Członkowie** grupy przed dodaniem jej do ankiety i pozostaw opcję **Przyznaj głosy również osobom, które dołączą do tej grupy później** niezaznaczoną, aby nie została automatycznie dodana z wagą `1`.

Wybierz **Zarządzaj wyborcami**, a następnie wybierz wagę obok imienia i nazwiska danej osoby, aby zmienić wagę głosu jednego głosującego, lub wybierz **Ustaw wszystkie wagi głosów**, aby zmienić wagi wszystkich. Możesz skopiować wagę każdego członka z grupy lub nadać wszystkim tę samą wartość. Głosujący, którzy nie są członkami grupy, otrzymują wagę `1`. W anonimowych ankietach z głosowaniem ważonym wagi głosów można zmieniać wyłącznie przed rozpoczęciem głosowania.

![Głosujący w ankiecie z indywidualnymi wagami głosów](poll-voter-weights.png)

<!-- translation-section: results -->

## Wyniki

W ankietach jawnych wyniki pokazują obok siebie zwykłe sumy i sumy ważone:

- Ankiety typu Propozycja i Wielokrotny wybór pokazują **Głosy** i **Głosy ważone**.
- Ankiety typu Podział punktów, Ocena i Ranking pokazują **Punkty** i **Punkty ważone**.

W anonimowych ankietach ważonych wyniki pokazują wyłącznie sumy ważone i wartości procentowe, dzięki czemu liczby głosujących dla poszczególnych opcji nie można połączyć z sumami ważonymi w celu zidentyfikowania pojedynczych głosujących. Ankiety typu Podział punktów i Ranking pomijają również średnie dla poszczególnych opcji; ankiety typu Ocena zachowują średnie ważone.

Wykres przedstawia wynik ważony. Wybierz nagłówek kolumny, aby zamiast niego przedstawić na wykresie dane z tej kolumny. W ankietach jawnych każdy, kto widzi głosy, może zobaczyć wagę głosu każdego głosującego. W zamkniętych anonimowych ankietach ważonych, gdy zagłosuje wystarczająca liczba różnych głosujących, każdy członek grupy, głosujący w ankiecie i administrator ankiety widzi zablokowaną wagę głosu każdego głosującego, dzięki czemu każdy może zweryfikować sumy; poniżej tego progu każdy głosujący widzi wyłącznie własną wagę. Zobacz [Weryfikacja wyników ankiety](/en/user_manual/polls/auditing_results), aby dowiedzieć się, jak sprawdzić przyznane, oddane i nieoddane wagi głosów.

W ankietach typu Propozycja i Wielokrotny wybór wiersz **Nie zagłosował(a)** pokazuje liczbę osób, które jeszcze nie głosowały, w kolumnie **Głosy**, a sumę wag ich głosów w kolumnie **Głosy ważone**. Te kolumny oraz **% wagi głosów uprawnionych głosujących** uwzględniają na wykresie osoby, które jeszcze nie głosowały. Kolumna **% wagi oddanych głosów** pozostawia wiersz **Nie zagłosował(a)** pusty i pomija go na wykresie.

Wagi głosów mają również zastosowanie do [kworum](/en/user_manual/polls/quorum) i [wymagań dotyczących udziału głosów](/en/user_manual/polls/vote_share_requirements).

W poniższym przykładzie Mateo oddaje głos **Zgoda** z wagą `2`. Trzy osoby oddają głos **Nie zgadzam się**, z wagami `1`, `0` i `0`. Dwie osoby, z wagami `2` i `1`, jeszcze nie głosowały.

Na opcję Zgadzam się przypada jeden z czterech oddanych głosów, ale dwie trzecie sumy wag oddanych głosów. Oddane głosy stanowią połowę sumy wag głosów wszystkich uprawnionych głosujących, więc kworum wynoszące 60 procent nie zostało osiągnięte.

![Wynik propozycji z głosami i głosami ważonymi](weighted-proposal-result.png)
