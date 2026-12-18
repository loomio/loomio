---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: 3bfc53466228dee6
  eligible-voters-and-votes-cast: ab82e2b541e3c9ad
  different-vote-share-requirements: '089a89ad0b0b6d86'
  detailed-example: c8f7824757067654
title: Wymagania dotyczące udziału głosów
title_source: a654891ca817844e
title_generated: 21ceb94db06b2a1c
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Wymagania dotyczące udziału głosów

Ustaw dla opcji wymagany udział głosów, gdy przyjęcie propozycji wymaga minimalnego odsetka poparcia lub nieprzekroczenia maksymalnego odsetka głosów przeciwnych.

Możesz połączyć wymagania dotyczące udziału głosów z [kworum](/en/user_manual/polls/quorum/), aby wymagać zarówno wystarczającego udziału głosujących, jak i określonego rozkładu głosów.

W formularzu propozycji wybierz ikonę edycji obok opcji.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Uprawnieni głosujący i oddane głosy

Podstawą obliczania odsetka mogą być **Oddane głosy** lub **Uprawnieni wyborcy**.

**Uprawnieni wyborcy** to wszystkie osoby, które mogą głosować nad propozycją. **Oddane głosy** to wyłącznie głosy, które zostały przesłane.

Wymaganie 75 procent poparcia wśród uprawnionych głosujących jest spełnione tylko wtedy, gdy co najmniej 75 procent wszystkich uprawnionych głosujących wybierze daną opcję.

Wymaganie 60 procent poparcia wśród oddanych głosów jest spełnione, gdy 60 procent przesłanych głosów popiera daną opcję, niezależnie od ogólnej frekwencji. Dodaj kworum, jeśli twój proces wymaga również minimalnego poziomu uczestnictwa.

Przy [głosowaniu ważonym](/en/user_manual/polls/weighted_voting) obie podstawy obliczeń wykorzystują wagi głosów. **Waga oddanych głosów** porównuje sumę wag głosów na daną opcję z sumą wag wszystkich oddanych głosów. **Waga głosów uprawnionych głosujących** porównuje ją z sumą wag głosów wszystkich uprawnionych głosujących, w tym osób, które jeszcze nie głosowały. Na przykład jedna osoba z wagą głosu wynoszącą 70 ze 100 łącznej wagi głosów uprawnionych głosujących może spełnić wymaganie 60 procent poparcia oparte na tej podstawie.

<!-- translation-section: different-vote-share-requirements -->

## Różne wymagania dotyczące udziału głosów

Propozycja może mieć wymagania dotyczące więcej niż jednej opcji. Na przykład:

- Głosy „Zgadzam się” muszą stanowić co najmniej 75 procent głosów wszystkich uprawnionych głosujących.
- Głosy wstrzymujące się muszą stanowić nie więcej niż 30 procent oddanych głosów.
- Głosy „Blokuję” muszą stanowić nie więcej niż 0 procent oddanych głosów.

Ustawienie dla opcji wymagania **Nie więcej niż 0%** jest częstym rozwiązaniem. Oznacza to, że propozycja nie może zostać przyjęta, jeśli ktokolwiek wybierze tę opcję. Użyj go dla opcji **Blokuję**, aby pojedynczy głos blokujący zatrzymał propozycję.

Przy głosowaniu ważonym tylko głos blokujący o dodatniej wadze przekracza próg 0 procent. Głos blokujący o wadze `0` nie zwiększa wagi głosów w wyniku.

Możesz też dodać wymagania do [szablonu ankiety](/en/user_manual/polls/poll_templates/), aby nowe propozycje utworzone na jego podstawie domyślnie z nich korzystały.

<!-- translation-section: detailed-example -->

## Szczegółowy przykład

All Hands Sailing Club głosuje nad wnioskiem statutowym dotyczącym ustalenia rocznych składek na lata 2026–27 w wysokości 165 $ (stawka standardowa) oraz 75 $ (stawka studencka i ulgowa). Pięciu członków komitetu jest uprawnionych do głosowania.

Statut klubu wymaga poparcia co najmniej 75 procent uprawnionych głosujących. Ryan edytuje opcję **Zgoda** w propozycji, włącza wymaganie dotyczące udziału głosów i ustawia je na **Co najmniej 75% uprawnionych wyborców**.

![Opcja Zgadzam się wymagająca poparcia co najmniej 75 procent uprawnionych głosujących, z widocznym przełącznikiem Uprawnieni wyborcy i Oddane głosy](./agree-vote-option.png)

Ryan ustawia też kworum na 60 procent. Ryan i Jo oddają głosy „Zgadzam się”. Wszystkie przesłane głosy popierają propozycję, ale stanowią tylko 40 procent głosów uprawnionych głosujących, więc żadne z wymagań nie jest spełnione.

![Dwie z pięciu osób oddały głosy Zgadzam się i żadne z wymagań nie jest spełnione](./first-vote-breakdown.png)

Następnie Hannah i Tessa wybierają „Zgadzam się”, a Liam wybiera „Nie zgadzam się”. Wszystkie pięć osób oddaje głos, dzięki czemu kworum zostaje osiągnięte, a cztery z pięciu uprawnionych osób popierają propozycję. Poparcie na poziomie 80 procent przekracza wymagany udział głosów wynoszący 75 procent, więc przy obu wymaganiach pojawiają się zielone znaczniki wyboru.

![Wszystkie pięć osób oddało głos i oba wymagania są spełnione](./final-vote-breakdown.png)
