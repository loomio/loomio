---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: ead4657773630c75
  results: 17754f60b69c1c35
generated:
  introduction: 9abf3f7f04756c33
  set-members-vote-weights: '001782d09878d8ca'
  use-weighted-voting-in-a-poll: 5cb976e299621739
  results: f6756b7248053c5a
title: Głosowanie ważone
title_source: 0b971991dfcacbab
title_generated: 1437e8c9ffd70664
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Głosowanie ważone

Głosowanie ważone pozwala niektórym głosom liczyć się bardziej niż innym przez przypisanie każdemu głosującemu wagi głosu. Na przykład:

- Wspólnota mieszkaniowa przyznaje każdej nieruchomości jeden głos. Członek reprezentujący trzy nieruchomości ma wagę głosu `3`.
- Spółdzielnia pracownicza przyznaje prawo głosu po określonym okresie członkostwa. Nowi członkowie otrzymują wagę głosu `0`, dzięki czemu mogą dołączyć do dyskusji i wypróbować oddawanie głosów bez wpływu na wynik.
- Firma przyznaje akcjonariuszom głosy proporcjonalnie do posiadanych akcji. Osoba posiadająca 12,5% akcji ma wagę głosu `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Ustaw wagi głosów członków

Administrator grupy może otworzyć stronę **Członkowie** w grupie i wybrać **Edytuj wagi głosów**. Wprowadź wagi (`0` lub więcej, do trzech miejsc po przecinku) i wybierz **Zapisz wagi głosów**. Możesz wyszukać kogoś po imieniu i nazwisku lub adresie e-mail albo wybrać **Ustaw wszystkie wagi głosów**, aby nadać każdemu członkowi tę samą wagę.

![Wagi głosów członków grupy](member-weights.png)

Waga głosu członka jest kopiowana do każdej ankiety w momencie dodania go do niej. Późniejsza zmiana tej wagi nie wpływa na istniejące ankiety.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Użyj głosowania ważonego w ankiecie

Otwórz **Więcej ustawień** w formularzu ankiety i wybierz **Użyj głosowania ważonego**. Możesz włączyć lub wyłączyć głosowanie ważone po rozpoczęciu głosowania. Wyłączenie go resetuje wszystkie wagi głosów w ankiecie do `1`, a wszelkie niestandardowe wagi w tej ankiecie zostają utracone.

Jeśli twoja grupa korzysta z głosowania ważonego w regularnym procesie, włącz **Użyj głosowania ważonego** w [szablonie ankiety](/en/user_manual/polls/poll_templates). Ankiety tworzone na podstawie tego szablonu będą domyślnie korzystać z głosowania ważonego.

![Ustawienie Użyj głosowania ważonego w ankiecie](poll-setting.png)

Głosowanie ważone działa w następujących typach ankiet: [Propozycja](/en/user_manual/polls/proposals), [Wybór](/en/user_manual/polls/choose), [Ocena](/en/user_manual/polls/score), [Podział](/en/user_manual/polls/allocate) i [Ranking](/en/user_manual/polls/rank).

Nie możesz korzystać z głosowania ważonego i [głosowania anonimowego](/en/user_manual/polls/anonymous_voting) w tej samej ankiecie.

Aby zmienić wagę głosu jednej osoby, wybierz **Zarządzaj wyborcami**, a następnie wybierz wagę obok jej imienia i nazwiska. Aby zmienić wagi wszystkich głosujących, wybierz **Ustaw wszystkie wagi głosów**. Możesz skopiować wagę każdego członka z grupy lub nadać wszystkim tę samą wartość. Głosujący, którzy nie są członkami grupy, otrzymują wagę `1`.

![Głosujący w ankiecie z indywidualnymi wagami głosów](poll-voter-weights.png)

<!-- translation-section: results -->

## Wyniki

Wyniki pokazują obok siebie zwykłe sumy i sumy ważone:

- Ankiety typu Propozycja i Wybór pokazują **Głosy** i **Głosy ważone**.
- Ankiety typu Ocena, Podział i Ranking pokazują **Punkty** i **Punkty ważone**.

Wykres przedstawia wynik ważony. Wybierz nagłówek kolumny, aby zamiast niego przedstawić na wykresie dane z tej kolumny. Każdy, kto widzi głosy, może też zobaczyć wagę głosu każdej osoby.

W ankietach typu Propozycja i Wybór wiersz **Nie zagłosował(a)** pokazuje liczbę osób, które jeszcze nie głosowały, w kolumnie **Głosy**, a sumę wag ich głosów w kolumnie **Głosy ważone**. Te kolumny oraz **% wagi głosów uprawnionych głosujących** uwzględniają na wykresie osoby, które jeszcze nie głosowały. Kolumna **% wagi oddanych głosów** pozostawia wiersz **Nie zagłosował(a)** pusty i pomija go na wykresie.

Wagi głosów mają również zastosowanie do [kworum](/en/user_manual/polls/quorum) i [wymagań dotyczących udziału głosów](/en/user_manual/polls/vote_share_requirements).

W poniższym przykładzie Mateo oddaje głos **Zgoda** z wagą `2`. Trzy osoby oddają głos **Nie zgadzam się**, z wagami `1`, `0` i `0`. Dwie osoby, z wagami `2` i `1`, jeszcze nie głosowały.

Na opcję Zgadzam się przypada jeden z czterech oddanych głosów, ale dwie trzecie sumy wag oddanych głosów. Oddane głosy stanowią połowę sumy wag głosów wszystkich uprawnionych głosujących, więc kworum wynoszące 60 procent nie zostało osiągnięte.

![Wynik propozycji z głosami i głosami ważonymi](weighted-proposal-result.png)
