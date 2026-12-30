---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: 445e92236285a6dc
  how-templates-are-used: 555915ade7afc0b1
  choose-who-is-notified-by-default: 88fbd6899392a39f
  template-settings: 935522ceef1faacc
  example-bottle-trial-review: 9466934f41ee75f3
  create-a-template: fa87bd521ffb35ed
  save-an-existing-discussion-as-a-template: de403b2e41a922e2
  manage-the-template-list: b2cbbba86628f874
  share-templates-between-groups: 69ec80a5292c3f7a
  let-members-create-templates: 1e2388740c4da01e
  templates-for-non-members: 6c5ca24ce0906cc1
  related: 1bc09ecd6116b7ea
title: Szablony dyskusji
title_source: 5ac608aa42806d13
title_generated: 6a8c7e9a81ea334c
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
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

Grupa jest dodawana do listy zaproszonych tylko wtedy, gdy osoba rozpoczynająca dyskusję ma uprawnienie do powiadamiania całej grupy. Administratorzy grupy i moderatorzy zawsze mogą to robić. Członkowie mogą to robić, gdy jest włączone ustawienie [Członkowie mogą powiadomić wszystkich w grupie](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group).

<!-- translation-section: template-settings -->

## Ustawienia szablonu

Administratorzy grupy i moderatorzy mogą edytować szablon za pomocą menu działań obok niego na liście szablonów. Formularz zawiera następujące ustawienia:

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
- **Tylko administratorzy mogą dodawać załączniki**: pozwala dodawać nowe pliki i obrazy w treści wyłącznie administratorom grupy, moderatorom i administratorom wątku w dyskusjach rozpoczętych na podstawie tego szablonu.

Używaj domyślnego tytułu tylko wtedy, gdy będzie zawsze trafny. W przeciwnym razie napisz przykładowy tytuł, który podpowie osobie rozpoczynającej dyskusję, by wskazać konkretny przegląd, okres, dokument lub decyzję.

<!-- translation-section: example-bottle-trial-review -->

## Przykład: wniosek o dofinansowanie regat

Klub żeglarski All Hands używa standardowego szablonu za każdym razem, gdy flota wnioskuje o dofinansowanie regat. Jego szablon nosi tytuł „Wniosek o dofinansowanie regat” i ma domyślny tytuł. Dodaje tag „Regaty i dofinansowanie”. Kontekst zawiera tabelę podsumowania budżetu i prosi o sprawdzenie rezerw przez skarbnika przed głosowaniem. Zaleca sondowanie nastrojów, a następnie ankietę typu Zgoda.

To sprawdza się jako szablon, ponieważ cel i dane do oceny pozostają takie same w każdym cyklu. Zmieniają się tylko obserwacje i decyzje.

<!-- translation-section: create-a-template -->

## Utwórz szablon

Administratorzy grupy i moderatorzy mogą wybrać **Nowy szablon** z listy szablonów. Wybierz przykład z galerii Loomio lub zacznij od pustego szablonu, a następnie dostosuj go i zapisz.

Możesz przeszukiwać lub filtrować galerię. Przykład zostaje dodany do twojej grupy dopiero po zapisaniu.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Zapisz istniejącą dyskusję jako szablon

Wybierz **Zapisz jako szablon** z menu działań pod kontekstem dyskusji. Nowy szablon zachowuje tytuł, kontekst, tagi i ustawienia wątku tej dyskusji. Dodaj podtytuł szablonu, sprawdź treść i wybierz **Zapisz szablon**. Zapisany szablon pojawi się na liście szablonów grupy.

Z tego działania mogą korzystać administratorzy grupy i moderatorzy. Członkowie również mogą z niego korzystać, gdy jest włączone ustawienie [Członkowie mogą tworzyć szablony](/en/user_manual/groups/settings/permissions#members-can-create-templates). Działanie jest dostępne dla dyskusji w grupie.

<!-- translation-section: manage-the-template-list -->

## Zarządzaj listą szablonów

Podczas tworzenia grupy Loomio dodaje zestaw szablonów dostosowanych do jej rodzaju. Początkowo widoczne są tylko **Pusty szablon** i **Ćwicz dyskusję**. Pozostałe są ukryte, a administratorzy mogą je odkryć.

Administratorzy grupy i moderatorzy mogą użyć menu działań obok szablonu, aby:

- edytować jego treść i ustawienia;
- ukryć go na liście szablonów;
- odkryć go na liście **Ukryte szablony**;
- zmienić kolejność widocznych szablonów (tylko administratorzy grupy);
- wyeksportować go jako plik JSON; lub
- usunąć go.

Ukrycie szablonu zachowuje go do późniejszego użycia. Usunięcie szablonu nie usuwa dyskusji rozpoczętych na jego podstawie.

<!-- translation-section: share-templates-between-groups -->

## Udostępniaj szablony między grupami

Wybierz **Eksportuj json** w menu działań szablonu, aby pobrać go jako plik. Aby użyć go w innej grupie, wybierz **Nowy szablon**, a następnie **Importuj json**. Formularz otworzy się z zaimportowaną treścią, którą możesz sprawdzić przed zapisaniem.

Plik nie zawiera linków do niestandardowych szablonów ankiet. Wyeksportuj i zaimportuj te szablony ankiet osobno.

<!-- translation-section: let-members-create-templates -->

## Pozwól członkom tworzyć szablony

Domyślnie tylko administratorzy grupy i moderatorzy mogą tworzyć i edytować szablony. Administrator grupy może włączyć opcję [Członkowie mogą tworzyć szablony](/en/user_manual/groups/settings/permissions#members-can-create-templates) w **Ustawienia grupy** → **Uprawnienia**.

Gdy ta opcja jest włączona, członkowie mogą tworzyć szablony dyskusji i ankiet oraz zarządzać utworzonymi przez siebie szablonami. Administratorzy grupy i moderatorzy mogą zarządzać każdym niestandardowym szablonem w grupie. Szablon członka pojawia się na liście szablonów grupy po zapisaniu, więc przed włączeniem tego uprawnienia ustal z grupą zasady nazywania i przeglądania szablonów.

<!-- translation-section: templates-for-non-members -->

## Szablony dla osób niebędących członkami

Jeśli jest włączone ustawienie **Osoby niebędące członkami mogą rozpoczynać dyskusje**, osoby spoza grupy wybierają z tej samej listy szablonów. Ich formularz dyskusji nigdy domyślnie nie zaprasza grupy. Zobacz [Zbieraj prywatne zgłoszenia](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Powiązane

- [Szablony ankiet](/en/user_manual/polls/poll_templates)
