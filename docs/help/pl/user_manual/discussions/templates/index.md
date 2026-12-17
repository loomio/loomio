---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: 5eb3a1456e876bfd
  template-settings: d703f649231a8ada
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 223eee427ebb52bb
  save-an-existing-discussion-as-a-template: f858067aab6e4b9b
  manage-the-template-list: 9a4957687be2b34d
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 0cfd990ff48a1a09
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: 445e92236285a6dc
  how-templates-are-used: 555915ade7afc0b1
  choose-who-is-notified-by-default: f19b66a162abd2b7
  template-settings: de1b91b1a2900998
  example-bottle-trial-review: 9466934f41ee75f3
  create-a-template: ed4005a7856368de
  save-an-existing-discussion-as-a-template: e7c82d531adb5fb7
  manage-the-template-list: c94a1247888b2d81
  share-templates-between-groups: 69ec80a5292c3f7a
  let-members-create-templates: e470a297b16da32f
  templates-for-non-members: 6c5ca24ce0906cc1
  related: 1bc09ecd6116b7ea
title: Szablony dyskusji
title_source: 5ac608aa42806d13
title_generated: 6a8c7e9a81ea334c
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Szablony dyskusji

Szablony dyskusji pomagają twojej grupie za każdym razem rozpoczynać dyskusje w ten sam sposób. Szablon może zawierać tytuł, kontekst, tagi i instrukcje dla osoby rozpoczynającej dyskusję. Określa też ustawienia domyślne, na przykład czy powiadomić całą grupę i jakie ankiety proponować.

Każda nowa dyskusja w grupie powstaje na podstawie szablonu. Gdy ktoś wybiera **Rozpocznij dyskusję**, Loomio pokazuje szablony grupy. Nawet **Pusty szablon** jest szablonem, więc twoja grupa może również zmienić jego ustawienia domyślne.

Szablony sprawdzają się w procesach, które twoja grupa powtarza, takich jak przeglądy projektów, procesy doradcze, przygotowanie do spotkań, decyzje o finansowaniu czy zatwierdzanie dokumentów. Osoba rozpoczynająca dyskusję może nadal edytować wszystkie elementy przed jej rozpoczęciem.

<!-- translation-section: how-templates-are-used -->

## Jak korzystać z szablonów

1. Członek wybiera **Rozpocznij dyskusję** na stronie grupy.
2. Loomio wyświetla widoczne szablony grupy. Każdy z nich ma tytuł i podtytuł.
3. Członek wybiera szablon. Loomio otwiera formularz nowej dyskusji, wypełniony na podstawie szablonu.
4. Pomoc dotycząca szablonu pojawia się na górze formularza jako wskazówka.
5. Członek edytuje tytuł, kontekst, tagi i listę zaproszonych osób, a następnie wybiera **Rozpocznij dyskusję**.

![Lista szablonów dyskusji grupy pokazująca szablon „Wniosek o dofinansowanie regat”](list.png)

Zmiana szablonu wpływa tylko na dyskusje rozpoczęte po tej zmianie. Dyskusje rozpoczęte wcześniej na jego podstawie zachowują swoją treść i ustawienia.

<!-- translation-section: choose-who-is-notified-by-default -->

## Wybierz, kto domyślnie otrzymuje powiadomienia

Ustawienie **Zaproś** określa, kogo formularz nowej dyskusji domyślnie zaprasza. Ma dwie opcje:

- **Wszyscy w grupie**: grupa pojawia się w polu **Zaproś** w formularzu dyskusji, a każdy członek otrzymuje powiadomienie o rozpoczęciu dyskusji.
- **Nic**: pole **Zaproś** jest początkowo puste. Nikt nie otrzymuje powiadomienia, chyba że osoba rozpoczynająca dyskusję doda wybrane osoby.

Wbudowane szablony Loomio, w tym **Pusty szablon**, korzystają z opcji **Wszyscy w grupie**. Jeśli twoja grupa nie chce powiadamiać wszystkich członków o każdej nowej dyskusji, edytuj używane przez nią szablony i ustaw **Zaproś** na **Nic**.

![Formularz nowej dyskusji wstępnie wypełniony na podstawie szablonu „Wniosek o dofinansowanie regat”](use.png)

Osoba rozpoczynająca dyskusję może zawsze zmienić listę zaproszonych osób przed jej rozpoczęciem. Może usunąć grupę, aby nikogo nie powiadamiać, lub dodać konkretne osoby. To ustawienie wpływa tylko na powiadomienia. Członkowie grupy nadal mogą znaleźć i przeczytać dyskusję w grupie, niezależnie od wybranej opcji.

Grupa jest dodawana do listy zaproszonych tylko wtedy, gdy osoba rozpoczynająca dyskusję ma uprawnienie do powiadamiania całej grupy. Administratorzy zawsze mogą to robić. Członkowie mogą to robić, gdy w uprawnieniach grupy jest włączone ustawienie **Członkowie mogą powiadomić wszystkich w grupie**.

<!-- translation-section: template-settings -->

## Ustawienia szablonu

Administratorzy grupy mogą edytować szablon za pomocą menu działań obok niego na liście szablonów. Formularz zawiera następujące ustawienia:

![Formularz ustawień szablonu dyskusji dla szablonu „Wniosek o dofinansowanie regat”](form.png)

- **Tytuł szablonu**: krótka nazwa wyświetlana na liście szablonów.
- **Podtytuł szablonu**: jeden wiersz wyjaśniający, kiedy używać szablonu.
- **Pomoc dotycząca szablonu**: instrukcje wyświetlane na górze formularza nowej dyskusji. Wyjaśnij w nich proces i dodaj linki do materiałów. Nie są częścią dyskusji.
- **Grupa**: określa, czy szablon rozpoczyna dyskusję w grupie, czy dyskusję bezpośrednią. Dyskusja bezpośrednia jest widoczna tylko dla zaproszonych do niej osób.
- **Domyślny tytuł**: tytuł wpisywany w każdej nowej dyskusji. Osoba rozpoczynająca dyskusję może go edytować.
- **Przykładowy tytuł**: przykład wyświetlany w pustym polu tytułu. Użyj go, gdy domyślny tytuł nie pasowałby do każdej dyskusji.
- **Tagi**: tagi dodawane do każdej nowej dyskusji. Osoba rozpoczynająca dyskusję może je usunąć.
- **Kontekst**: początkowy tekst dyskusji. Użyj nagłówków, pytań lub linków, aby wskazać, co należy napisać.
- **Zaproś**: określa, czy domyślnie zapraszać wszystkich w grupie. Zobacz [Wybierz, kto domyślnie otrzymuje powiadomienia](#choose-who-is-notified-by-default).
- **Szablony ankiet**: ankiety proponowane w tym procesie. Są wyświetlane w formularzu nowej dyskusji. Pojawiają się też jako pierwsze, gdy ktoś rozpoczyna ankietę w dyskusji. Nie rozpoczynają się automatycznie.
- **Tylko jedna ankieta naraz**: zapobiega rozpoczęciu kolejnej ankiety, dopóki bieżąca ankieta nie zostanie zamknięta. Domyślnie wyłączone w nowych szablonach.
- **Limit długości komentarza**: opcjonalna maksymalna długość komentarzy.
- **Tylko administratorzy mogą dodawać załączniki**: pozwala dodawać nowe pliki i obrazy w treści wyłącznie administratorom wątku i administratorom grupy w dyskusjach rozpoczętych na podstawie tego szablonu.

Używaj domyślnego tytułu tylko wtedy, gdy będzie zawsze trafny. W przeciwnym razie napisz przykładowy tytuł, który podpowie osobie rozpoczynającej dyskusję, by wskazać konkretny przegląd, okres, dokument lub decyzję.

<!-- translation-section: example-bottle-trial-review -->

## Przykład: wniosek o dofinansowanie regat

Klub żeglarski All Hands używa standardowego szablonu za każdym razem, gdy flota wnioskuje o dofinansowanie regat. Jego szablon nosi tytuł „Wniosek o dofinansowanie regat” i ma domyślny tytuł. Dodaje tag „Regaty i dofinansowanie”. Kontekst zawiera tabelę podsumowania budżetu i prosi o sprawdzenie rezerw przez skarbnika przed głosowaniem. Zaleca sondowanie nastrojów, a następnie ankietę typu Zgoda.

To sprawdza się jako szablon, ponieważ cel i dane do oceny pozostają takie same w każdym cyklu. Zmieniają się tylko obserwacje i decyzje.

<!-- translation-section: create-a-template -->

## Utwórz szablon

Administratorzy grupy mogą wybrać **Nowy szablon** z listy szablonów. Wybierz przykład z galerii Loomio lub zacznij od pustego szablonu, a następnie dostosuj go i zapisz.

Możesz przeszukiwać lub filtrować galerię. Przykład zostaje dodany do twojej grupy dopiero po zapisaniu.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Zapisz istniejącą dyskusję jako szablon

Wybierz **Zapisz jako szablon** z menu działań pod kontekstem dyskusji. Nowy szablon zachowuje tytuł, kontekst, tagi i ustawienia wątku tej dyskusji. Dodaj podtytuł szablonu, sprawdź treść i wybierz **Zapisz szablon**. Zapisany szablon pojawi się na liście szablonów grupy.

Z tego działania mogą korzystać administratorzy grupy. Członkowie również mogą z niego korzystać, gdy jest włączone ustawienie **Członkowie mogą tworzyć szablony**. Działanie jest dostępne dla dyskusji w grupie.

<!-- translation-section: manage-the-template-list -->

## Zarządzaj listą szablonów

Podczas tworzenia grupy Loomio dodaje zestaw szablonów dostosowanych do jej rodzaju. Początkowo widoczne są tylko **Pusty szablon** i **Ćwicz dyskusję**. Pozostałe są ukryte, a administratorzy mogą je odkryć.

Administratorzy grupy mogą użyć menu działań obok szablonu, aby:

- edytować jego treść i ustawienia;
- ukryć go na liście szablonów;
- odkryć go na liście **Ukryte szablony**;
- zmienić kolejność widocznych szablonów;
- wyeksportować go jako plik JSON; lub
- usunąć go.

Ukrycie szablonu zachowuje go do późniejszego użycia. Usunięcie szablonu nie usuwa dyskusji rozpoczętych na jego podstawie.

<!-- translation-section: share-templates-between-groups -->

## Udostępniaj szablony między grupami

Wybierz **Eksportuj json** w menu działań szablonu, aby pobrać go jako plik. Aby użyć go w innej grupie, wybierz **Nowy szablon**, a następnie **Importuj json**. Formularz otworzy się z zaimportowaną treścią, którą możesz sprawdzić przed zapisaniem.

Plik nie zawiera linków do niestandardowych szablonów ankiet. Wyeksportuj i zaimportuj te szablony ankiet osobno.

<!-- translation-section: let-members-create-templates -->

## Pozwól członkom tworzyć szablony

Domyślnie tylko administratorzy grupy mogą tworzyć i edytować szablony. Administrator może włączyć opcję **Członkowie mogą tworzyć szablony** w **Ustawienia grupy** → **Uprawnienia**.

Gdy ta opcja jest włączona, członkowie mogą tworzyć szablony dyskusji i ankiet oraz edytować własne szablony. Administratorzy mogą edytować każdy szablon w grupie. Szablon członka pojawia się na liście szablonów grupy po zapisaniu, więc przed włączeniem tego uprawnienia ustal z grupą zasady nazywania i przeglądania szablonów.

<!-- translation-section: templates-for-non-members -->

## Szablony dla osób niebędących członkami

Jeśli jest włączone ustawienie **Osoby niebędące członkami mogą rozpoczynać dyskusje**, osoby spoza grupy wybierają z tej samej listy szablonów. Ich formularz dyskusji nigdy domyślnie nie zaprasza grupy. Zobacz [Zbieraj prywatne zgłoszenia](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Powiązane

- [Szablony ankiet](/en/user_manual/polls/poll_templates)
