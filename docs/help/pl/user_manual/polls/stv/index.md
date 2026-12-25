---
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  share-an-outcome: fb4f8a3fd4f4322a
  exporting-ballots: e8609ddd8913e9c6
generated:
  introduction: 57d4ffbd58106b66
  when-to-use-stv: 20b7350ab299dc71
  creating-an-stv-election: b1e65b33738ab61d
  number-of-seats: e4049b9145f40746
  counting-method: c421da40618d0ff7
  quota-type: ef123eb7c9e7eec9
  how-voting-works: c30bff299373fc02
  how-counting-works: 01e46ff281dfb327
  understanding-results: 36c009744ceb2beb
  method-and-quota: 4307d83ae6d7de85
  elected-candidates: d6ecf26ec87f94e8
  round-by-round-details: b355f6ce778fd283
  share-an-outcome: d5b63c92bb18c897
  exporting-ballots: a92dde08d522a519
title: Wybory
title_source: 4e5c805d417e4c1e
title_generated: 9cbaa269b68b190f
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# Wybory

Ankieta **Wybory** w Loomio wykorzystuje **pojedynczy głos przechodni (STV)** — metodę głosowania opartą na rankingu, która służy do wyłaniania jednej lub kilku osób spośród kandydatów. W wyborach z kilkoma miejscami zapewnia proporcjonalną reprezentację, dzięki czemu wybrane osoby odzwierciedlają różnorodność poglądów głosujących. Przy jednym miejscu działa jak głosowanie z natychmiastową dogrywką.

<!-- translation-section: when-to-use-stv -->

## Kiedy korzystać z Wyborów

Użyj Wyborów, gdy chcesz:

- Wybrać **komisję, zarząd lub zespół delegatów** spośród zgłoszonych kandydatów
- Zapewnić **proporcjonalną reprezentację**, w której mniejszości mogą zdobyć liczbę miejsc proporcjonalną do swojego poparcia
- Wybrać **jedną osobę** w głosowaniu z natychmiastową dogrywką, w którym głosy oddane na opcję z najniższym wynikiem przechodzą na kolejne preferencje głosujących, aż jedna opcja uzyska większość

>[!NOTE]
>STV **nie** jest tym samym co [ankieta Ranking](/en/user_manual/polls/rank) w Loomio. Ranking sumuje punkty ze wszystkich wyborów, aby ustalić ogólną kolejność preferencji. STV wykorzystuje rundy eliminacji i przenoszenie głosów. Sprawdza się zarówno w wyborach z jednym miejscem, jak i z kilkoma miejscami.

<!-- translation-section: creating-an-stv-election -->

## Tworzenie wyborów

Tworząc ankietę, wybierz **Wybory** jako jej typ, a następnie dodaj kandydatów jako opcje ankiety. Możesz dostosować wybory, ustawiając **liczbę miejsc**, **metodę liczenia głosów** i **typ kwoty**.

W tym przykładzie All Hands Sailing Club wybiera troje członków komitetu na dwuletnią kadencję. Formularz opisuje tę rolę, wymienia pięcioro kandydatów i wykorzystuje szkockie STV z kwotą Droopa.

![Formularz Wyborów pokazujący trzy miejsca, szkockie STV, kwotę Droopa i pięcioro kandydatów](form.png)

<!-- translation-section: number-of-seats -->

### Liczba miejsc

Liczba osób, które mają zostać wybrane. Musi wynosić co najmniej 1 i być mniejsza od liczby kandydatów. Ustaw 1, aby przeprowadzić wybory z jednym miejscem i natychmiastową dogrywką.

<!-- translation-section: counting-method -->

### Metoda liczenia głosów

Dostępne są dwie metody liczenia głosów:

Szkockie STV
  : Zalecana. Ważona inkluzywna metoda Gregory’ego (WIGM), stosowana w szkockich wyborach samorządowych od 2007 roku. Ma precyzyjnie określone, proste zasady. Najlepsza dla większości organizacji.
  
STV Meeka
  : Dokładniejsza metoda, w której głosy może policzyć tylko komputer. Po wybraniu kandydata metoda Meeka stale przekazuje część każdego głosu, która nie jest mu potrzebna, na dalsze preferencje głosującego. Dotyczy to również głosów, które trafiają do tego kandydata na późniejszym etapie liczenia. Po wyeliminowaniu kandydata głosy są przeliczane tak, jakby ta osoba w ogóle nie kandydowała. Mniej głosów się marnuje niż w szkockim STV, ale obliczeń nie można sprawdzić ręcznie.

<!-- translation-section: quota-type -->

### Typ kwoty

Kwota to minimalna liczba głosów potrzebna do zdobycia miejsca. Dostępne są dwa typy:

Droop
  : Zalecana. Standardowa kwota w wyborach STV, stosowana w Irlandii, Australii i Szkocji. To najmniejsza kwota, którą może osiągnąć najwyżej tylu kandydatów, ile jest miejsc. Grupa głosujących, którzy umieszczają swoich kandydatów na pierwszych pozycjach, zdobywa co najmniej tyle miejsc, ile kwot stanowią jej głosy. Oblicza się ją następująco:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Wyższa kwota. Grupy z dużą liczbą głosów zużywają ich więcej na każde zdobyte miejsce, więc mniejsze grupy mają większą szansę zdobyć ostatnie miejsca. Oblicza się ją następująco:
    \\[ \frac{votes}{seats}\\]

W obu wzorach *votes* oznacza liczbę kart do głosowania, na których wskazano co najmniej jednego kandydata w rankingu.

STV Meeka oblicza kwotę bez zaokrąglania — dla kwoty Droopa jest to votes ÷ (seats + 1). W każdej rundzie przelicza kwotę na podstawie głosów pozostających u kandydatów. Aby kandydat został wybrany, musi ją przekroczyć.
  
  >[!TIP]
  > Kwota Droopa zawsze daje mniejszą liczbę głosów niż kwota Hare’a. Przy 100 głosach i czterech miejscach kwota Droopa wynosi 21, a kwota Hare’a 25. Przy 100 głosach i jednym miejscu kwota Droopa wynosi 51 (większość, ponad 50%), a kwota Hare’a 100, dlatego kwota Droopa jest właściwym wyborem w wyborach z jednym miejscem.

<!-- translation-section: how-voting-works -->

## Jak działa głosowanie

W tym przykładzie All Hands Sailing Club wybiera troje członków do swojego komitetu wolontariuszy. Głosujący przeciągają kandydatów nad linię i ustawiają ich w kolejności preferencji:

![Karta do głosowania STV z kandydatami przeciągniętymi nad linię w kolejności preferencji](stv-vote-in-progress.png)

- **Pozycja 1** = najbardziej preferowany kandydat
- **Pozycja 2** = drugi wybór
- Ustaw w rankingu tylu kandydatów, ilu chcesz

Głosujący muszą umieścić w rankingu co najmniej jednego kandydata, ale nie muszą uwzględniać wszystkich. Liczba kandydatów, których można umieścić w rankingu, nie jest ograniczona liczbą miejsc: nawet w wyborach z jednym miejscem głosujący mogą wskazać kolejne preferencje, aż do uwzględnienia wszystkich kandydatów. Kandydaci pominięci w rankingu nie otrzymają żadnej części głosu tej osoby.

Ankiety STV nie mają wbudowanej opcji „Wstrzymuję się”. Członkowie, którzy chcą wstrzymać się od głosu, mogą po prostu nie oddawać głosu. Unikaj dodawania opcji „Wstrzymuję się” jako kandydata, chyba że potrzebujesz odnotować wstrzymanie się od głosu na karcie do głosowania. Loomio liczy tę opcję tak samo jak każdego innego kandydata: karty, na których umieszczono ją w rankingu, są uwzględniane przy obliczaniu kwoty, a jeśli wystarczająco wielu głosujących umieści ją na pierwszej pozycji, może pozostać w liczeniu dłużej niż inne opcje lub je pokonać.

<!-- translation-section: how-counting-works -->

## Jak działa liczenie głosów
Liczenie przebiega następująco:

1. Obliczana jest **kwota** (minimalna liczba głosów potrzebna do zdobycia miejsca).
2. Dla każdego kandydata zliczane są **Pierwsze preferencje**.
3. Każdy kandydat, który osiągnie kwotę, zostaje **wybrany**. Nadwyżka jego głosów (ponad kwotę) jest **przenoszona** na kolejne preferencje głosujących z wartością ułamkową, począwszy od największej nadwyżki. Głosy przechodzą tylko na kandydatów, którzy nadal uczestniczą w liczeniu.
4. Jeśli nie pozostała żadna nadwyżka do przeniesienia, kandydat z **najmniejszą liczbą głosów zostaje wyeliminowany**. Jego głosy przechodzą na kolejne preferencje głosujących z pełną wartością.
5. Gdy liczba pozostałych kandydatów zrówna się z liczbą wolnych miejsc, wszyscy zostają wybrani, nawet jeśli nie osiągnęli kwoty.
6. W przeciwnym razie liczenie powtarza się od kroku 3, aż wszystkie miejsca zostaną obsadzone.

Wartość ułamkowa pozwala rozdzielić tylko tę część głosów, której wybrana osoba nie potrzebuje. Na przykład, jeśli kwota wynosi 26, a kandydat ma 40 głosów, nadwyżka wynosi 14. Każda z jego 40 kart do głosowania przechodzi na kolejną preferencję z wartością 14 ÷ 40 = 0,35 głosu.

W szkockim STV wartość każdego przenoszonego głosu jest zaokrąglana w dół do pięciu miejsc po przecinku, tak jak w szkockich wyborach samorządowych.

Jeśli co najmniej dwoje kandydatów ma najmniejszą liczbę głosów, wyeliminowana zostaje osoba, która miała mniej głosów w ostatniej wcześniejszej rundzie pozwalającej rozstrzygnąć remis.

>[!TIP]
>Karta do głosowania jest uwzględniana tylko wtedy, gdy w jej rankingu pozostaje kandydat, który nadal uczestniczy w liczeniu. Gdy nie pozostaje żaden taki kandydat, karta jest „wyczerpana” i nie jest już uwzględniana.

<!-- translation-section: understanding-results -->

## Jak rozumieć wyniki

Po zamknięciu ankiety wyniki są wyświetlane w kilku sekcjach. W tych wyborach trzy miejsca w komitecie zajmują Mei-Ling Zhou, Priya Nair i Mateo Silva:

![Podsumowanie wyników STV pokazujące szkockie STV, kwotę Droopa i troje wybranych kandydatów](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metoda i kwota

U góry zobaczysz metodę liczenia głosów (szkockie STV lub STV Meeka), typ kwoty (Droop lub Hare) oraz samą kwotę — liczbę głosów potrzebną do zdobycia miejsca.

<!-- translation-section: elected-candidates -->

### Wybrani kandydaci

Tabela podsumowująca wybrane osoby zawiera pięć kolumn:

| Kolumna | Znaczenie |
|--------|---------|
| **Kandydat** | Imię i nazwisko wybranej osoby |
| **Runda wybrana** | Runda liczenia, w której dana osoba osiągnęła kwotę i zdobyła miejsce. Runda 1 oznacza, że wystarczyły same pierwsze preferencje; późniejsze rundy oznaczają, że potrzebne były głosy przeniesione od kandydatów wyeliminowanych lub mających nadwyżkę. |
| **Pierwsze preferencje** | Liczba głosujących, którzy umieścili tę osobę na pierwszej pozycji. Pokazuje jej bezpośrednie poparcie przed przenoszeniem głosów. |
| **Ostateczny wynik** | Liczba głosów danej osoby w chwili jej wybrania. Ze względu na przenoszenie głosów często przewyższa liczbę pierwszych preferencji. |
| **Nadwyżka** | Różnica między ostatecznym wynikiem danej osoby a kwotą (ostateczny wynik minus kwota). Większa nadwyżka oznacza większe poparcie ponad poziom potrzebny do zdobycia miejsca. W szkockim STV nadwyżka jest rozdzielana między kolejne preferencje głosujących. |

Czasami wcześniejsze rundy nie pozwalają rozstrzygnąć remisu. Jeśli remis nie wpływa na to, kto zostanie wybrany, liczenie trwa dalej. Jeśli wpływa, liczenie zatrzymuje się na tej rundzie. Kandydaci, którzy zdobywają miejsce niezależnie od sposobu rozstrzygnięcia remisu, są pokazywani jako wybrani. Kandydaci, którzy mogą zdobyć lub stracić miejsce zależnie od rozstrzygnięcia remisu, są pokazywani w osobnej tabeli. Loomio pokazuje ich jako remisujących, zamiast wybierać jedną osobę losowo.

<!-- translation-section: round-by-round-details -->

### Szczegóły rundy po rundzie

Rozwiń **Szczegóły rundy po rundzie**, aby zobaczyć przenoszenie głosów i eliminacje. Każdy wiersz odpowiada jednemu kandydatowi, a każda kolumna — jednej rundzie liczenia. Każda liczba oznacza liczbę głosów danego kandydata na początku tej rundy:

![Rozwinięta tabela szczegółów rundy po rundzie STV pokazująca przeniesienia nadwyżki i rundy eliminacji](stv-results.png)

Zielone wyróżnienie pokazuje moment wybrania danej osoby, czerwone — jej wyeliminowania, a pomarańczowe — remisu.

<!-- translation-section: share-an-outcome -->

## Udostępnij konkluzję

Po zamknięciu wyborów udostępnij konkluzję. Wymień wybrane osoby i podaj, kiedy rozpoczyna się ich kadencja. Więcej o konkluzjach znajdziesz w sekcji [Udostępnij konkluzję](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome).

<!-- translation-section: exporting-ballots -->

## Eksportowanie kart do głosowania

Po zamknięciu wyborów osoby, które mają dostęp do wyników, mogą wyeksportować karty do głosowania w formacie BLT w celu niezależnego ponownego przeliczenia głosów lub audytu. Eksport zawiera kolejność preferencji kandydatów i łączy identyczne kolejności w jeden wiersz z liczbą kart do głosowania. W przypadku wyborów anonimowych nie zawiera danych identyfikujących głosujących, identyfikatorów kart do głosowania, czasu oddania głosów ani kolejności ich oddawania. Zobacz [Audyt wyników ankiety](/en/user_manual/polls/auditing_results#auditing-election-stv-polls), aby dowiedzieć się, jak połączyć listę głosujących i eksport BLT podczas audytu.
