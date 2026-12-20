---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: 3bfc53466228dee6
  eligible-voters-and-votes-cast: 803c48d3c60399c6
  different-vote-share-requirements: b5f8be345b0b7cad
  detailed-example: ea307660c9db9f8f
  exclude-from-votes-cast: 1fc7a37a106063d0
title: Wymagania dotyczące udziału głosów
title_source: a654891ca817844e
title_generated: 21ceb94db06b2a1c
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Wymagania dotyczące udziału głosów

Ustaw dla opcji wymagany udział głosów, gdy przyjęcie propozycji wymaga minimalnego odsetka poparcia lub nieprzekroczenia maksymalnego odsetka głosów przeciwnych.

Możesz połączyć wymagania dotyczące udziału głosów z [kworum](/en/user_manual/polls/quorum/), aby wymagać zarówno wystarczającego udziału głosujących, jak i określonego rozkładu głosów.

W formularzu propozycji wybierz ikonę edycji obok opcji.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Uprawnieni głosujący i oddane głosy

Podstawą obliczania odsetka mogą być **Oddane głosy** lub **Uprawnieni wyborcy**, z użyciem jednego z czterech porównań: **Co najmniej**, **Więcej niż**, **Nie więcej niż** lub **Mniej niż**.

**Uprawnieni wyborcy** to wszystkie osoby, które mogą głosować nad propozycją. **Oddane głosy** to wyłącznie głosy, które zostały przesłane.

Wymaganie **Co najmniej 75%** uprawnionych głosujących jest spełnione, gdy co najmniej 75 procent wszystkich uprawnionych głosujących wybierze daną opcję. Wymaganie **Więcej niż 50%** oddanych głosów wymaga ściśle ponad połowy przesłanych głosów, więc dokładny podział 50–50 nie wystarcza.

Wymaganie oparte na oddanych głosach bierze pod uwagę tylko przesłane głosy, niezależnie od ogólnej frekwencji. Dodaj [kworum](/en/user_manual/polls/quorum/), jeśli twój proces wymaga również minimalnego poziomu uczestnictwa.

Przy [głosowaniu ważonym](/en/user_manual/polls/weighted_voting) obie podstawy obliczeń wykorzystują wagi głosów. **Waga oddanych głosów** porównuje sumę wag głosów na daną opcję z sumą wag wszystkich oddanych głosów. **Waga głosów uprawnionych głosujących** porównuje ją z sumą wag głosów wszystkich uprawnionych głosujących, w tym osób, które jeszcze nie głosowały. Na przykład jedna osoba z wagą głosu wynoszącą 70 ze 100 łącznej wagi głosów uprawnionych głosujących może spełnić wymaganie 60 procent poparcia oparte na tej podstawie.

<!-- translation-section: exclude-from-votes-cast -->

## Wykluczenie opcji z oddanych głosów

Zaznacz **Wliczaj tylko do kworum** przy opcji **Wstrzymuję się**, gdy twoje zasady wliczają głosy wstrzymujące się do uczestnictwa i kworum bez obniżania odsetka oddanych głosów na inne opcje.

Na przykład w propozycji z opcjami **Tak**, **Nie** i **Wstrzymuję się**, wykluczenie opcji **Wstrzymuję się** z oddanych głosów i ustawienie dla opcji **Tak** wymagania **Więcej niż 50% (Oddane głosy)** oznacza, że propozycja przechodzi, gdy więcej osób zagłosuje **Tak** niż **Nie**, niezależnie od tego, ile osób wybierze **Wstrzymuję się**. Każda osoba, która wybierze **Wstrzymuję się**, nadal wlicza się do uczestnictwa i kworum.

Opcja wykluczona z oddanych głosów nie może być sama oceniana względem podstawy **Oddane głosy** (ani **Waga oddanych głosów**), ale nadal może być oceniana względem podstawy **Uprawnieni wyborcy** (lub **Waga głosów uprawnionych głosujących**).

<!-- translation-section: different-vote-share-requirements -->

## Różne wymagania dotyczące udziału głosów

Propozycja może mieć wymagania dotyczące więcej niż jednej opcji. Na przykład:

- Głosy „Zgadzam się” muszą stanowić co najmniej 75 procent głosów wszystkich uprawnionych głosujących.
- Głosy wstrzymujące się muszą stanowić nie więcej niż 30 procent oddanych głosów.
- Głosy „Blokuję” muszą stanowić nie więcej niż 0 procent oddanych głosów.

Ustawienie dla opcji wymagania **Nie więcej niż 0%** jest częstym rozwiązaniem. Oznacza to, że propozycja nie może zostać przyjęta, jeśli ktokolwiek wybierze tę opcję. Użyj go dla opcji **Blokuję**, aby pojedynczy głos blokujący zatrzymał propozycję. Wbudowany szablon **Większość** stosuje wymaganie **Więcej niż 50% (Oddane głosy)** dla opcji **Tak**.

Przy głosowaniu ważonym tylko głos blokujący o dodatniej wadze przekracza próg 0 procent. Głos blokujący o wadze `0` nie zwiększa wagi głosów w wyniku.

Możesz też dodać wymagania do [szablonu ankiety](/en/user_manual/polls/poll_templates/), aby nowe propozycje utworzone na jego podstawie domyślnie z nich korzystały.

<!-- translation-section: detailed-example -->

## Szczegółowy przykład

All Hands Sailing Club głosuje nad wnioskiem statutowym dotyczącym ustalenia rocznych składek na lata 2026–27 w wysokości 165 $ (stawka standardowa) oraz 75 $ (stawka studencka i ulgowa). Pięciu członków komitetu jest uprawnionych do głosowania.

Statut klubu wymaga **60-procentowego kworum** (głosu co najmniej trzech z pięciu członków) oraz **co najmniej 75 procent oddanych głosów** poparcia. Ryan edytuje opcję **Zgoda** w propozycji, włącza wymaganie dotyczące udziału głosów i ustawia je na **Co najmniej 75% oddanych głosów**.

![Opcja Zgadzam się wymagająca co najmniej 75 procent oddanych głosów, z widocznym przełącznikiem Oddane głosy i Uprawnieni wyborcy](./agree-vote-option.png)

Ryan ustawia też kworum na 60 procent. Ryan i Jo oddają głosy „Zgadzam się”. Opcja **Zgoda** osiąga 100 procent oddanych głosów — spełniając wymaganie 75 procent udziału głosów — ale frekwencja wynosi tylko 40 procent, więc 60-procentowe kworum nie zostało jeszcze osiągnięte.

![Dwie z pięciu osób oddały głosy Zgadzam się, spełniając wymaganie 75 procent udziału głosów, ale nie osiągając 60-procentowego kworum](./first-vote-breakdown.png)

Następnie Hannah i Tessa wybierają „Zgadzam się”, a Liam wybiera „Nie zgadzam się”. Wszystkie pięć osób oddaje głos (100 procent frekwencji, co spełnia 60-procentowe kworum), a cztery z pięciu oddanych głosów popierają propozycję (80 procent, co przekracza wymagany udział głosów wynoszący 75 procent), więc przy obu wymaganiach pojawiają się zielone znaczniki wyboru.

![Wszystkie pięć osób oddało głos i oba wymagania są spełnione](./final-vote-breakdown.png)
