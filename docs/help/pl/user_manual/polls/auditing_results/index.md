---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 612d73a8dd46a9b5
  before-voting-opens: 7f73302d6185f985
  who-can-audit: ba21758a59435e7e
  named-polls: e66975c6ccd1c792
  anonymous-unweighted-polls: 806785a2c453de6f
  anonymous-weighted-polls: e372cd87cfc6a8a1
  stv-elections: 0f0371cabaa67c99
  scope-of-audit: d00036fa2ccb397c
  auditing-tools: 2e52dd2dc0a5be0a
title: Audyt wyników ankiety
title_source: e2e498696f185576
title_generated: 88ca11d143e8a9d2
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Audyt wyników ankiety

<!-- seo-description: Jak zweryfikować uprawnionych głosujących, zablokowane wagi głosów, sumy uczestnictwa i wyniki ankiet jawnych, anonimowych, ważonych i STV w Loomio. -->

Loomio udostępnia członkom i administratorom wbudowane narzędzia pozwalające sprawdzić, kto był uprawniony do głosowania, potwierdzić, że sumy głosów wydanych, oddanych i nieoddanych się zgadzają, oraz zweryfikować opublikowane wyniki.

Przebieg audytu zależy od tego, czy ankieta jest jawna czy [anonimowa](/en/user_manual/polls/anonymous_voting), czy włączono [głosowanie ważone](/en/user_manual/polls/weighted_voting) oraz czy ankieta jest [wyborami STV](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Narzędzia do audytu

Większość audytów korzysta z dwóch miejsc w Loomio — strony **Głosy** oraz eksportów arkuszy kalkulacyjnych ankiety — a także dwóch opcjonalnych eksportów do przeglądu przed głosowaniem i dla wyborów STV:

- **Strona Głosy (`View votes`):** Pokazuje sumy głosów wydanych, oddanych i nieoddanych (w tym sumy wag głosów w ankietach ważonych), wymienia każdego uprawnionego głosującego wraz z informacją, kto go zaprosił i kiedy dołączył, oznacza osoby dodane po otwarciu głosowania (**Dodano po otwarciu**) oraz pozwala wyszukiwać lub filtrować według **Zagłosował(a)** i **Nie zagłosował(a)**.
- **Eksporty arkuszy kalkulacyjnych (`XLSX` i `CSV`):** Dostępne z poziomu **Zobacz głosy** lub menu ankiety po zamknięciu głosowania (albo gdy wyniki są widoczne w ankietach jawnych). Każdy plik zawiera trzy sekcje lub arkusze: **Ankieta** (ustawienia, czas otwarcia i zamknięcia, kworum oraz sumy głosów wydanych, oddanych i nieoddanych), **Opcje** (obliczone wyniki) oraz **Głosy** (ankiety jawne) lub **Głosujący** (zamknięte ankiety anonimowe), dzięki czemu możesz sprawdzić sumy bezpośrednio w programie Excel lub Arkuszach Google.
- **Eksport listy głosujących przed głosowaniem (`XLSX` i `CSV`):** Dostępny dla administratorów ankiety w **Zarządzaj wyborcami** przed zamknięciem ankiety, aby członek komisji skrutacyjnej lub drugi administrator mógł sprawdzić uprawnionych głosujących i skonfigurowane wagi głosów przed rozpoczęciem głosowania. Nigdy nie zawiera informacji o tym, czy ktoś głosował, ani żadnych wyników.
- **Eksport kart do głosowania BLT (tylko wybory STV):** Dostępny z poziomu **Zobacz głosy** lub menu ankiety po zamknięciu wyborów STV. Zawiera zgrupowane rankingi kandydatów bez tożsamości głosujących, dzięki czemu każdy może ponownie przeliczyć wybory w niezależnym narzędziu do liczenia głosów STV.

<!-- translation-section: who-can-audit -->

## Kto może przeprowadzić audyt

Każda osoba, która może wyświetlać wyniki zamkniętej ankiety, może otworzyć **Zobacz głosy** i pobrać eksport **XLSX** lub **CSV** (oraz eksport **BLT** dla wyborów STV).

- **Status uczestnictwa (kto głosował):** W ankietach anonimowych informacja o tym, czy dana osoba głosowała (`vote_cast`), jest widoczna dopiero wtedy, gdy w głosowaniu weźmie udział wystarczająca liczba różnych osób: co najmniej tyle, ile wynosi kworum ankiety (mierzone liczbą głosujących), a w przeciwnym razie co najmniej połowa uprawnionych głosujących, i nigdy mniej niż trzy osoby głosujące.
- **Indywidualne wagi głosów:** W jawnych ankietach ważonych każda osoba mająca dostęp do głosów widzi wagę każdego głosującego. W zamkniętych anonimowych ankietach ważonych administratorzy i członkowie mają taki sam dostęp do wyników i danych audytu: po osiągnięciu progu uczestnictwa każdy członek grupy, głosujący w ankiecie i administrator ankiety widzi zablokowaną wagę każdego głosującego, dzięki czemu każdy może pełnić rolę członka komisji skrutacyjnej i zweryfikować sumy ważone. Poniżej tego progu każdy głosujący widzi tylko własną wagę. Odwiedzający, którzy nie są ani członkami grupy, ani głosującymi w publicznej ankiecie, widzą tylko imiona i nazwiska.
- **Adresy e-mail:** Widoczne wyłącznie dla administratorów grupy, aby odróżnić osoby o tym samym imieniu i nazwisku.

<!-- translation-section: before-voting-opens -->

## Przed otwarciem głosowania

W przypadku formalnych głosowań, komisji lub walnych zgromadzeń przygotuj i zapisz listę głosujących przed rozpoczęciem głosowania:

1. Utwórz ankietę i wybierz **Zapisz jako szkic (otwórz później)** lub zaplanuj przyszły czas otwarcia w kroku 3 (**Otwarcie i zamknięcie**).
2. Otwórz **Zarządzaj wyborcami**, aby sprawdzić uprawnionych głosujących i dostosować indywidualne wagi głosów.
3. Wybierz **Eksportuj listę głosujących (XLSX)** lub **Eksportuj listę głosujących (CSV)**, aby zapisać kopię listy uprawnionych głosujących i ich skonfigurowanych wag przed rozpoczęciem głosowania.
4. Poproś członka komisji skrutacyjnej lub drugiego administratora o sprawdzenie wyeksportowanej listy i potwierdzenie łącznej wagi wydanych głosów.
5. Otwórz głosowanie po uzgodnieniu listy.

W ankietach anonimowych anonimowość, głosowanie ważone, usuwanie głosujących oraz istniejące wagi głosów zostają trwale zablokowane w momencie otwarcia głosowania. Administratorzy mogą nadal dodawać głosujących, gdy głosowanie jest otwarte, oraz eksportować aktualną listę głosujących w dowolnym momencie przed zamknięciem; lista głosujących sprzed zamknięcia nigdy nie zawiera informacji o tym, czy ktoś głosował, ani żadnych wyników.

<!-- translation-section: named-polls -->

## Audyt ankiet jawnych

Ankiety jawne zapisują tożsamość każdego głosującego wraz z jego wyborami, znacznikami czasu i wagą głosu.

1. Pobierz eksport **XLSX** (lub **CSV**) po zamknięciu ankiety.
2. W arkuszu **Głosy** potwierdź, że każdy wiersz odpowiada uprawnionemu głosującemu, i sprawdź jego `vote_weight` (w ankietach ważonych).
3. Policz wiersze ze znacznikiem czasu `cast_at` i potwierdź, że suma zgadza się z `vote_count_cast` w arkuszu **Ankieta**. W ankietach ważonych zsumuj `vote_weight` dla wierszy z oddanymi i nieoddanymi głosami i potwierdź, że zgadzają się z `vote_weight_cast` oraz `vote_weight_uncast`.
4. Przelicz ponownie sumę dla każdej opcji bezpośrednio na podstawie kolumn poszczególnych opcji w arkuszu **Głosy** (mnożąc każdy wybór przez `vote_weight` w ankietach ważonych) i porównaj z arkuszem **Opcje**.

<!-- translation-section: anonymous-unweighted-polls -->

## Audyt anonimowych ankiet nieważonych

Anonimowe ankiety nieważone przechowują oddzielone karty do głosowania bez tożsamości głosujących, znaczników czasu ani kolejności przesłania. Eksporty zawierają listę uczestnictwa i zagregowane sumy opcji, bez pojedynczych kart do głosowania.

1. Pobierz eksport **XLSX** (lub **CSV**) po zamknięciu ankiety.
2. W arkuszu **Głosujący** potwierdź listę uprawnionych głosujących i sprawdź osoby oznaczone jako `added_after_open`.
3. Gdy próg uczestnictwa został osiągnięty, policz wiersze z `vote_cast = TRUE` i `vote_cast = FALSE` oraz zweryfikuj, czy zgadzają się z `vote_count_cast`, `vote_count_uncast` i `vote_count_eligible` w arkuszu **Ankieta**.
4. W arkuszu **Opcje** uzgodnij sumy opcji z `vote_count_cast`:
   - **Propozycja** i **ankieta wielokrotnego wyboru z jedną odpowiedzią:** Suma liczby głosów na opcje plus **Żadne z powyższych** (jeśli włączono) jest równa `vote_count_cast`.
   - **Ankieta wielokrotnego wyboru z wieloma odpowiedziami:** Liczba głosów dla każdej opcji wynosi co najwyżej `vote_count_cast`, a łączna liczba wyborów mieści się w przedziale wyznaczonym przez minimalny i maksymalny limit wyborów ankiety pomnożony przez `vote_count_cast`.
   - **Podział punktów:** Łączna liczba punktów we wszystkich opcjach wynosi co najwyżej `points_per_voter × vote_count_cast`.
   - **Ankieta z oceną:** Łączny wynik każdej opcji mieści się między `score_min × vote_count_cast` a `score_max × vote_count_cast`.
   - **Ranking:** Gdy każdy głosujący szereguje taką samą liczbę opcji `n`, łączna liczba punktów we wszystkich opcjach wynosi `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Audyt anonimowych ankiet ważonych

W anonimowych ankietach ważonych Loomio nigdy nie przechowuje indywidualnych ważonych kart do głosowania ani liczby głosujących przypadającej na poszczególne opcje. Przechowywanie karty obok charakterystycznej wagi (takiej jak `12.375`) lub łączenie liczby głosujących na opcję z sumami ważonymi mogłoby ujawnić, jak głosowały konkretne osoby. Zamiast tego każdy głos jest w momencie oddania dodawany bezpośrednio do sum ważonych dla wybranych opcji.

1. Porównaj listę głosujących sprzed otwarcia (jeśli została wyeksportowana przed otwarciem głosowania) z arkuszem **Głosujący** w zamkniętym eksporcie **XLSX** lub **CSV**, aby potwierdzić, że istniejące wagi nie uległy zmianie, oraz zidentyfikować głosujących dodanych później (`added_after_open = TRUE`).
2. W arkuszu **Głosujący** zweryfikuj zarówno liczbę głosujących, jak i sumy wag:
   - Policz wiersze z `vote_cast = TRUE` i `vote_cast = FALSE` i porównaj z `vote_count_cast` oraz `vote_count_uncast` w arkuszu **Ankieta**.
   - Zsumuj `vote_weight` tam, gdzie `vote_cast = TRUE`, i potwierdź, że suma równa się `vote_weight_cast`.
   - Zsumuj `vote_weight` tam, gdzie `vote_cast = FALSE`, i potwierdź, że suma równa się `vote_weight_uncast`.
   - Potwierdź, że `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. W arkuszu **Opcje** uzgodnij ważoną kolumnę `score` z `vote_weight_cast`:
   - **Propozycja** i **ankieta wielokrotnego wyboru z jedną odpowiedzią:** Suma ważonych wyników opcji plus `vote_weight_none_of_the_above` (jeśli włączono) jest równa `vote_weight_cast`.
   - **Ankieta wielokrotnego wyboru z wieloma odpowiedziami:** Ważony wynik każdej opcji wynosi co najwyżej `vote_weight_cast`, a suma ważonych wyników opcji mieści się w przedziale `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Podział punktów:** Suma ważonych wyników opcji wynosi co najwyżej `points_per_voter × vote_weight_cast`.
   - **Ankieta z oceną:** Ważona średnia `average` każdej opcji mieści się między `score_min` a `score_max`, a jej ważony wynik `score` mieści się między `score_min × vote_weight_cast` a `score_max × vote_weight_cast`.
   - **Ranking:** Gdy każdy głosujący szereguje taką samą liczbę opcji `n`, suma ważonych wyników opcji wynosi `vote_weight_cast × n × (n + 1) ÷ 2`.

Na przykład jeśli trzech głosujących o wagach `2`, `1` i `1` głosuje nad propozycją (a jeden głosujący o wadze `2` nie głosuje), arkusz **Głosujący** sumuje się do wagi oddanej `4` i nieoddanej `2` (`6` uprawnionej), a ważone głosy w arkuszu **Opcje** dla pozycji Zgadzam się, Nie zgadzam się i Wstrzymuję się sumują się do `4`.

<!-- translation-section: stv-elections -->

## Audyt wyborów STV

Ankiety [wyborów STV](/en/user_manual/polls/stv) są zawsze nieważone i można je poddać audytowi w dwóch krokach: zweryfikować listę uprawnionych głosujących, a następnie niezależnie przeliczyć karty do głosowania.

1. Pobierz eksport **XLSX** (lub **CSV**) i sprawdź arkusz **Głosujący** (lub arkusz **Głosy** w przypadku wyborów jawnych), aby potwierdzić uprawnienia i zweryfikować, że `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Pobierz eksport **BLT** z widoku **Zobacz głosy** lub z menu ankiety. Plik BLT zawiera rankingi kandydatów pogrupowane według identycznych wzorców wraz z liczbą kart do głosowania, bez tożsamości głosujących, identyfikatorów kart ani kolejności przesłania.
3. Potwierdź, że suma liczby kart do głosowania w pliku BLT jest równa `vote_count_cast` w arkuszu **Ankieta**.
4. Wczytaj plik BLT do niezależnego narzędzia do liczenia głosów STV skonfigurowanego z tą samą liczbą miejsc, metodą liczenia (Scottish STV lub Meek STV) i kwotą (Droop lub Hare), aby zweryfikować wybranych kandydatów oraz przeniesienia głosów w poszczególnych rundach.

<!-- translation-section: scope-of-audit -->

## Co audyt Loomio potwierdza, a czego nie potwierdza

Audyt Loomio pozwala administratorom i członkom niezależnie zweryfikować:

- kto był uprawniony do głosowania, kto zaprosił daną osobę i czy kogoś dodano po otwarciu;
- dokładne wagi głosów zablokowane dla każdego głosującego;
- czy liczby i wagi głosów wydanych, oddanych i nieoddanych się zgadzają;
- czy sumy opcji i obliczenia kworum zgadzają się z oddanymi głosami; oraz
- w przypadku wyborów STV — czy niezależne przeliczenie wyeksportowanych rankingów BLT wyłania tych samych zwycięzców.

W ankietach anonimowych Loomio zapewnia rozdzielenie na poziomie aplikacji między tożsamością głosujących a przesłanymi wyborami. Nie zapewnia dowodów kryptograficznych (takich jak potwierdzenia weryfikowalne end-to-end), które chronią przed operatorem serwera mającym bezpośredni dostęp do bazy danych, kopii zapasowych lub działającego kodu. Organizacje objęte ustawowymi wymogami weryfikacji kryptograficznej potrzebują systemu do głosowania zaprojektowanego specjalnie dla tego modelu.
