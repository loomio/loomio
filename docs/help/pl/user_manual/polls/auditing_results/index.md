---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 2a1def5e69f34191
  before-voting-opens: 769d1333ac8ad751
  who-can-audit: ba21758a59435e7e
  scope-of-audit: d00036fa2ccb397c
  auditing-tools: e416100effd7a339
  checking-eligibility-and-weights: fedc3314ba17dda0
  reconciling-totals: 92430a003f543139
  checking-the-vote-count: e2794551c901fae1
title: Audyt wyników ankiety
title_source: e2e498696f185576
title_generated: 88ca11d143e8a9d2
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Audyt wyników ankiety

<!-- seo-description: Jak zweryfikować uprawnionych głosujących, zablokowane wagi głosów, sumy uczestnictwa i wyniki ankiet jawnych, anonimowych, ważonych i STV w Loomio. -->

Audyt pomaga grupie, zarządowi lub komisji skrutacyjnej zweryfikować, czy głosowanie przebiegło uczciwie i czy opublikowany wynik się zgadza. W Loomio audyt odpowiada na cztery praktyczne pytania:

- **Uprawnienia:** Czy na liście głosujących znalazły się właściwe osoby i czy dodano kogoś po otwarciu głosowania?
- **Wagi:** Czy każda głosująca osoba miała właściwą wagę głosu i czy wagi zostały zablokowane po rozpoczęciu głosowania?
- **Uzgodnienie sum:** Czy sumy wydane, oddane i nieoddane (zarówno dla głosujących, jak i dla wag głosów) się zgadzają?
- **Sprawdzenie obliczeń:** Co możesz zweryfikować samodzielnie w arkuszu kalkulacyjnym lub narzędziu do liczenia głosów STV, a jakie dane Loomio ukrywa, aby chronić anonimowość głosujących?

Zakres audytu zależy od tego, czy ankieta jest jawna czy [anonimowa](/en/user_manual/polls/anonymous_voting), czy włączono [głosowanie ważone](/en/user_manual/polls/weighted_voting) oraz czy ankieta jest [wyborami STV](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Narzędzia do audytu

Większość audytów korzysta z dwóch miejsc w Loomio — strony **Głosy** oraz eksportów arkuszy kalkulacyjnych ankiety — a także dwóch opcjonalnych eksportów do przeglądu przed głosowaniem i dla wyborów STV:

- **Strona Głosy (`View votes`):** Pokazuje sumy głosów wydanych, oddanych i nieoddanych (w tym sumy wag głosów w ankietach ważonych), wymienia każdego uprawnionego głosującego wraz z informacją, kto go zaprosił i kiedy dołączył, oznacza osoby dodane po otwarciu głosowania (**Dodano po otwarciu**) oraz pozwala wyszukiwać lub filtrować według **Zagłosował(a)** i **Nie zagłosował(a)**.
- **Eksporty arkuszy kalkulacyjnych (`XLSX` i `CSV`):** Dostępne przez **Eksportuj wyniki** na stronie **Zobacz głosy** lub w menu **...** ankiety po zamknięciu głosowania (albo gdy wyniki są widoczne w ankietach jawnych). Każdy plik zawiera trzy sekcje lub arkusze: **Ankieta** (ustawienia, czas otwarcia i zamknięcia, kworum oraz sumy głosów wydanych, oddanych i nieoddanych), **Opcje** (obliczone wyniki) oraz **Głosy** (ankiety jawne) lub **Głosujący** (zamknięte ankiety anonimowe), dzięki czemu możesz sprawdzić sumy bezpośrednio w programie Excel lub Arkuszach Google.
- **Eksport listy głosujących przed głosowaniem (`XLSX` i `CSV`):** Dostępny dla administratorów ankiety przez **Eksportuj listę głosujących** w menu **...** ankiety w ankietach anonimowych lub ważonych przed otwarciem wyników, aby członek komisji skrutacyjnej lub drugi administrator mógł sprawdzić uprawnionych głosujących i skonfigurowane wagi głosów przed rozpoczęciem głosowania. Nigdy nie zawiera informacji o tym, czy ktoś głosował, ani żadnych wyników.
- **Eksport kart do głosowania BLT (tylko wybory STV):** Dostępny przez **Eksportuj wyniki** na stronie **Zobacz głosy** lub w menu **...** ankiety po zamknięciu wyborów STV. Zawiera zgrupowane rankingi kandydatów bez tożsamości głosujących, dzięki czemu każdy może ponownie przeliczyć wybory w niezależnym narzędziu do liczenia głosów STV.

![Karta zamkniętej ankiety ważonej z wyróżnionymi opcjami Zobacz głosy i Eksportuj wyniki w menu ankiety](poll-audit-entry.png)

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
2. Otwórz **Zarządzaj wyborcami**, aby sprawdzić uprawnionych głosujących, dostosować indywidualne wagi głosów i potwierdzić łączną wagę wydanych głosów.
3. Otwórz menu **...** ankiety, wybierz **Eksportuj listę głosujących** i pobierz plik **XLSX** lub **CSV**, aby zapisać kopię listy uprawnionych głosujących i ich skonfigurowanych wag przed rozpoczęciem głosowania.
4. Poproś członka komisji skrutacyjnej lub drugiego administratora o sprawdzenie wyeksportowanej listy i potwierdzenie łącznej wagi wydanych głosów.
5. Otwórz głosowanie po uzgodnieniu listy.

![Okno dialogowe Eksportuj listę głosujących pokazujące opcje pobierania XLSX i CSV do przeglądu przed głosowaniem](pre-vote-voter-roll.png)

W ankietach anonimowych anonimowość, głosowanie ważone, usuwanie głosujących oraz istniejące wagi głosów zostają trwale zablokowane w momencie otwarcia głosowania. Administratorzy mogą nadal dodawać głosujących, gdy głosowanie jest otwarte, oraz eksportować aktualną listę głosujących w dowolnym momencie przed zamknięciem; lista głosujących sprzed zamknięcia nigdy nie zawiera informacji o tym, czy ktoś głosował, ani żadnych wyników.

<!-- translation-section: checking-eligibility-and-weights -->

## Sprawdzanie uprawnień i wag głosów

Sprawdzanie listy głosujących działa tak samo w każdej ankiecie — jawnej lub anonimowej, ważonej lub nieważonej.

Otwórz **Zobacz głosy** lub pobierz eksport **XLSX** (albo **CSV**) zamkniętej ankiety i przejrzyj arkusz **Głosy** (ankiety jawne) lub arkusz **Głosujący** (ankiety anonimowe):

- Potwierdź, że każdy wiersz odpowiada uprawnionemu głosującemu, oraz sprawdź, kto go zaprosił i kiedy został dodany.
- Sprawdź osoby oznaczone jako **Dodano po otwarciu** (`added_after_open = TRUE` w eksporcie), aby potwierdzić, że późniejsze dodania były spodziewane.
- W ankietach ważonych potwierdź wartość `vote_weight` każdego głosującego. Jeśli lista głosujących została wyeksportowana przed otwarciem głosowania, porównaj ją z eksportem po zamknięciu, aby potwierdzić, że wagi istniejących głosujących nie uległy zmianie.

![Strona Głosy zamkniętej anonimowej ankiety ważonej pokazująca sumy wydane, oddane i nieoddane, przycisk Eksportuj wyniki, zablokowane wagi głosów oraz oznaczenie Dodano po otwarciu](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Uzgadnianie sum wydanych, oddanych i nieoddanych

Uzgadnianie uczestnictwa działa tak samo we wszystkich typach ankiet. W eksporcie **XLSX** lub **CSV** porównaj arkusz **Głosy** (lub **Głosujący**) z wierszami podsumowania w arkuszu **Ankieta**:

- **Liczba głosujących (wszystkie ankiety):** Policz wiersze osób, które oddały głos — wiersze ze znacznikiem czasu `cast_at` w ankietach jawnych lub `vote_cast = TRUE` w zamkniętych ankietach anonimowych po osiągnięciu progu uczestnictwa — oraz wiersze osób, które nie głosowały. Potwierdź, że zgadzają się z `vote_count_cast` i `vote_count_uncast` oraz że `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Wagi głosów (ankiety ważone):** Zsumuj `vote_weight` dla wierszy z oddanym głosem i bez oddanego głosu, potwierdź, że zgadzają się z `vote_weight_cast` i `vote_weight_uncast`, oraz potwierdź, że `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Na przykład jeśli trzy osoby głosujące o wagach `2`, `1` i `1` oddadzą głos, a jedna osoba głosująca o wadze `2` nie zagłosuje, arkusz głosujących daje sumę `4` wagi oddanej i `2` wagi nieoddanej (`6` uprawnionej), co odpowiada wartościom `vote_weight_cast = 4`, `vote_weight_uncast = 2` oraz `vote_weight_eligible = 6` w arkuszu **Ankieta**.

<!-- translation-section: checking-the-vote-count -->

## Sprawdzanie liczby głosów

Sposób weryfikacji sum opcji w arkuszu **Opcje** zależy od tego, czy ankieta jest jawna, anonimowa, czy są to wybory STV.

### Ankiety jawne (nieważone i ważone)

Ankiety jawne zapisują tożsamość każdego głosującego wraz z jego wyborami, znacznikami czasu i wagą głosu w arkuszu **Głosy**. Możesz ponownie przeliczyć całą ankietę bezpośrednio w arkuszu kalkulacyjnym: oblicz sumę dla każdej opcji na podstawie kolumn poszczególnych opcji w arkuszu **Głosy** (mnożąc każdy wybór przez `vote_weight` w ankietach ważonych) i porównaj swoje sumy z arkuszem **Opcje**.

### Ankiety anonimowe (nieważone i ważone)

Ankiety anonimowe nie zawierają indywidualnych kart do głosowania w eksportach. W anonimowych ankietach nieważonych karty są zapisywane bez tożsamości głosujących, znaczników czasu ani kolejności oddania. W anonimowych ankietach ważonych Loomio w ogóle nie przechowuje indywidualnych ważonych kart ani liczby głosujących dla poszczególnych opcji — zapisanie karty wraz z charakterystyczną wagą (np. `12.375`) lub zestawienie liczby głosujących na opcję z sumami ważonymi mogłoby ujawnić, jak zagłosowały konkretne osoby. Zamiast tego każdy głos jest w momencie oddania dodawany bezpośrednio do sum ważonych wybranych opcji.

Zamiast ponownie przeliczać indywidualne karty, uzgodnij arkusz **Opcje** z **sumą oddanych głosów** w ankiecie — `vote_count_cast` w ankietach nieważonych lub `vote_weight_cast` w ankietach ważonych (porównując z ważoną kolumną `score`):

- **Propozycja i wielokrotny wybór (jednokrotnego wyboru):** Suma wyników opcji powiększona o **Żadne z powyższych** (`vote_weight_none_of_the_above` w ankietach ważonych, jeśli włączono) jest równa sumie oddanych głosów.
- **Wielokrotny wybór (wielu opcji):** Suma każdej opcji wynosi co najwyżej tyle, ile suma oddanych głosów, a suma wszystkich opcji mieści się między `choice_count_min × cast total` a `choice_count_max × cast total`.
- **Podział punktów:** Suma wszystkich opcji wynosi co najwyżej `points_per_voter × cast total`.
- **Ankieta z ocenami:** Łączny wynik każdej opcji mieści się między `score_min × cast total` a `score_max × cast total` (a w ankietach ważonych jej ważona średnia `average` mieści się między `score_min` a `score_max`).
- **Ranking:** Gdy każda osoba głosująca szereguje taką samą liczbę opcji `n`, suma wszystkich opcji jest równa `cast total × n × (n + 1) ÷ 2`.

Kontynuując powyższy przykład ważony, jeśli `vote_weight_cast` wynosi `4` w propozycji, ważone głosy dla opcji Zgadzam się, Nie zgadzam się i Wstrzymuję się w arkuszu **Opcje** zsumują się do `4`.

### Wybory STV

[Wybory STV](/en/user_manual/polls/stv) są zawsze nieważone i można je niezależnie przeliczyć na podstawie wyeksportowanych kart:

1. Wybierz **Eksportuj wyniki** na stronie **Zobacz głosy** lub w menu **...** ankiety i pobierz eksport **BLT**. Plik BLT zawiera rankingi kandydatów zgrupowane według identycznego wzorca wraz z liczbą kart, bez tożsamości głosujących, identyfikatorów kart ani kolejności oddania.
2. Potwierdź, że suma liczby kart w pliku BLT jest równa `vote_count_cast` w arkuszu **Ankieta**.
3. Wczytaj plik BLT do niezależnego narzędzia do liczenia głosów STV skonfigurowanego z tą samą liczbą miejsc, metodą liczenia (szkockie STV lub Meek STV) oraz kwotą (Droop lub Hare), aby zweryfikować wybranych kandydatów i przeniesienia głosów w poszczególnych rundach.

<!-- translation-section: scope-of-audit -->

## Co audyt Loomio potwierdza, a czego nie potwierdza

Audyt Loomio pozwala administratorom i członkom niezależnie zweryfikować:

- kto był uprawniony do głosowania, kto zaprosił daną osobę i czy kogoś dodano po otwarciu;
- dokładne wagi głosów zablokowane dla każdego głosującego;
- czy liczby i wagi głosów wydanych, oddanych i nieoddanych się zgadzają;
- czy sumy opcji i obliczenia kworum zgadzają się z oddanymi głosami; oraz
- w przypadku wyborów STV — czy niezależne przeliczenie wyeksportowanych rankingów BLT wyłania tych samych zwycięzców.

W ankietach anonimowych Loomio zapewnia rozdzielenie na poziomie aplikacji między tożsamością głosujących a przesłanymi wyborami. Nie zapewnia dowodów kryptograficznych (takich jak potwierdzenia weryfikowalne end-to-end), które chronią przed operatorem serwera mającym bezpośredni dostęp do bazy danych, kopii zapasowych lub działającego kodu. Organizacje objęte ustawowymi wymogami weryfikacji kryptograficznej potrzebują systemu do głosowania zaprojektowanego specjalnie dla tego modelu.
