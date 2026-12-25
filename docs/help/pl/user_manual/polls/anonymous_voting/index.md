---
sections:
  introduction: ffcecd2f4297c47d
  how-anonymous-voting-protects-voters: 9573be85521a9f50
  while-voting-is-open: 773cce0aefa7c05f
  votes-cannot-be-changed: 3a99e6c3f48e10ee
  why-anonymous-votes-do-not-have-reasons: 4027d6c1fbf4d29c
  results-and-exports: 54ec14dcdb1ca9a3
  participation-verification: e7bfa5263dde4a0b
  reminders: f711a180ae7c948f
  what-coordinators-and-administrators-can-see: d873cd48677fc324
  limits-of-anonymous-voting: 63bad9a15d9c04f2
  questions: 60cc6f1a0163ec5d
  can-a-coordinator-see-how-i-voted: bfa1baf48f41cdd1
  can-i-see-my-vote-after-submitting-it: 435010e0c2ecf488
  can-i-change-or-withdraw-my-vote: 676d5401bf4d73cc
  will-i-receive-an-email-confirming-my-vote: 9660f10e8ffb9f9c
  does-a-public-poll-reveal-more-information: '087defb00bb8b99f'
  is-anonymous-voting-suitable-for-every-election: 9fae56c0661f0ec9
generated:
  introduction: 37c0afe6f2bf8e21
  how-anonymous-voting-protects-voters: 27f40403da0b7afd
  while-voting-is-open: 6d759063304d0138
  votes-cannot-be-changed: 7064ebfdad495cf7
  why-anonymous-votes-do-not-have-reasons: e26baf34422e9b4d
  results-and-exports: 745f201164e9c0ab
  participation-verification: d3464009be780a79
  reminders: dffdf63f4ebbcf89
  what-coordinators-and-administrators-can-see: 38589278b49d7220
  limits-of-anonymous-voting: e251e6d72a8810a7
  questions: d5f9f9fe55a7f484
  can-a-coordinator-see-how-i-voted: 3be6809c9576ff5f
  can-i-see-my-vote-after-submitting-it: c87422210d016303
  can-i-change-or-withdraw-my-vote: aba35bb073410b93
  will-i-receive-an-email-confirming-my-vote: a880a0d709ee1cdd
  does-a-public-poll-reveal-more-information: 47a0921264f9bf10
  is-anonymous-voting-suitable-for-every-election: b5a4332a4d89f8aa
title: Anonimowe głosowanie
title_source: 1bc4567506ad4d51
title_generated: 0da2ad9f7eabb7a4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonimowe głosowanie

Anonimowe głosowanie, nazywane też głosowaniem w ciemno, oddziela informacje o tym, kto oddał głos, od samych głosów. Po zamknięciu ankiety każdy, kto widzi wyniki, może sprawdzić, kto wziął udział, ale nikt korzystający z Loomio nie może powiązać głosu z osobą, która go oddała.

Ta strona wyjaśnia, jak działa anonimowe głosowanie, jakie informacje są przechowywane i jakie są granice tej ochrony.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Jak anonimowe głosowanie chroni głosujących

Anonimowa ankieta przechowuje dwa oddzielne zbiory danych:

| Dane o uczestnictwie | Oddane głosy |
| --- | --- |
| Kto jest uprawniony do głosowania | Wybrane opcje lub przyznane oceny |
| Kto otrzymał zaproszenie i od kogo | Ankieta, do której należy głos |
| Czy każda uprawniona osoba oddała głos | Bez imienia i nazwiska ani konta użytkownika |
| Bez wybranych opcji ani przyznanych ocen | Bez powiązania z danymi o uczestnictwie |

Żaden wspólny identyfikator nie łączy tych danych. Oddane głosy nie zawierają też czasu oddania, szczegółów zaproszenia, powodów, załączników ani innych metadanych, które mogłyby ujawnić tożsamość głosującego.

To rozdzielenie następuje podczas zapisywania głosu — nie polega jedynie na ukrywaniu imion i nazwisk w interfejsie.

![Ustawienie Anonimowe głosowanie podczas tworzenia ankiety](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Gdy głosowanie trwa

Do zamknięcia ankiety wyniki są ukryte przed wszystkimi, w tym administratorami wątku, grupy i instancji.

Gdy ktoś oddaje głos:

- głos jest zapisywany bez imienia i nazwiska tej osoby ani powiązania z jej danymi o uczestnictwie;
- w danych o uczestnictwie tej osoby zapisywana jest informacja o oddaniu głosu;
- nie powstaje żadne zdarzenie oddania głosu, powiadomienie, e-mail, komentarz ani wpis w aktywności;
- po oddaniu głosu nie jest zwracana kopia dokonanych wyborów; oraz
- ekran potwierdza jedynie zapisanie głosu.

![Otwarta anonimowa ankieta z potwierdzeniem zapisania głosu i wynikami ukrytymi do zamknięcia](anonymous_vote_recorded.png)

Dane o uczestnictwie nie zawierają dokładnego czasu oddania głosu przez daną osobę, a oddane głosy nie są uporządkowane według czasu oddania.

<!-- translation-section: votes-cannot-be-changed -->

## Głosów nie można zmieniać

Każda uprawniona osoba może oddać głos raz. Oddanego anonimowego głosu nie można sprawdzić, zmienić, wycofać ani zastąpić — nie może tego zrobić nawet administrator.

Umożliwienie komuś odczytania lub zastąpienia swojego głosu wymagałoby powiązania tej osoby z jej głosem, czego anonimowe głosowanie celowo unika.

Dokładnie sprawdź swoje wybory przed oddaniem głosu.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Dlaczego anonimowe głosy nie zawierają powodów

Anonimowe głosy nie mogą zawierać powodu ani załącznika. Powody mogą zawierać imiona i nazwiska, dane osobowe, charakterystyczny styl pisania lub wzmianki ujawniające tożsamość głosującego i ułatwiać rozpoznanie poszczególnych głosów w wynikach.

Uczestnicy nadal mogą rozmawiać o ankiecie w jej wątku. Te komentarze są zwykłymi wypowiedziami z widocznym autorem i nie są powiązane z anonimowym głosem.

<!-- translation-section: results-and-exports -->

## Wyniki i eksport

Po zamknięciu ankiety Loomio oblicza wyniki na podstawie głosów oddzielonych od danych o uczestnictwie i wyświetla podsumowanie odpowiednie dla danego typu ankiety.

Loomio nie publikuje identyfikatorów głosów, kolejności ani czasu ich oddania. Eksporty ankiet w formatach CSV i XLSX zawierają zbiorcze wyniki oraz listę uczestnictwa uprawnionych głosujących zamiast osobnego wiersza dla każdego głosu. Jedynym wyjątkiem są zamknięte wybory STV, które można również wyeksportować w formacie BLT w celu ponownego przeliczenia głosów. Eksport BLT zawiera rankingi kandydatów (zgrupowane, gdy kilka kart do głosowania jest identycznych), bez tożsamości głosujących ani metadanych kart do głosowania. Zobacz [Audytowanie wyników ankiety](/en/user_manual/polls/auditing_results), aby zapoznać się z instrukcją weryfikacji krok po kroku.

Gdy w anonimowej ankiecie włączone jest również [głosowanie ważone](/en/user_manual/polls/weighted_voting), przed otwarciem głosowania możesz dostosowywać indywidualne wagi lub usuwać głosujących w sekcji **Zarządzaj wyborcami**. Po otwarciu głosowania wagi głosów są trwale blokowane, a każdy oddany głos jest bezpośrednio dodawany do sum ważonych dla poszczególnych opcji, zamiast być przechowywany jako pojedyncza karta do głosowania; głosujący dodani po otwarciu głosowania otrzymują swoją aktualną wagę głosu w grupie (lub `1`, jeśli nie są członkami grupy). Po zamknięciu ankiety wyniki pokazują wyłącznie sumy ważone, bez liczby głosujących dla poszczególnych opcji.

Po zamknięciu anonimowej ankiety nie można wznowić w niej głosowania.

<!-- translation-section: participation-verification -->

## Kto wziął udział

Po zamknięciu anonimowej ankiety każdy, kto widzi jej wyniki, może sprawdzić, kto wziął udział. Nikt nie widzi tych informacji, gdy głosowanie trwa.

Wybierz **Zobacz głosy**, aby wyświetlić listę. Zawsze pokazuje ona, kto był uprawniony do głosowania, i nigdy nie pokazuje, jak ani kiedy ktokolwiek oddał głos. Informacja o tym, czy dana osoba oddała głos, pojawia się tylko wtedy, gdy udział wzięła wystarczająca liczba osób: osiągnięto kworum ankiety (jeśli je ustawiono), a w przeciwnym razie głos oddała co najmniej połowa uprawnionych głosujących, przy czym zawsze wymagane są co najmniej trzy głosy.

![Lista uczestników „Zobacz głosy” w zamkniętej anonimowej ankiecie pokazująca uprawnionych głosujących bez ujawniania ich wyborów](anonymous_view_votes.png)

Członkowie grupy i głosujący w ankiecie widzą też, kiedy każda osoba dołączyła do grupy i kto ją zaprosił. Administratorzy grupy widzą również adresy e-mail, aby odróżnić osoby o tym samym imieniu i nazwisku. W zamkniętych ważonych anonimowych ankietach, po osiągnięciu progu uczestnictwa, członkowie grupy, głosujący w ankiecie oraz administratorzy ankiety widzą zablokowaną wagę każdego głosującego, dzięki czemu każdy w grupie może zweryfikować sumy ważone; poniżej tego progu każdy głosujący widzi tylko własną wagę.

Ponieważ każdy, kto widzi wyniki, może sprawdzić, kto oddał głos, jednomyślny wynik może ujawnić wybory poszczególnych osób. Na przykład jeśli każdy głos to „Zgadzam się”, wszyscy głosujący wyrazili zgodę.

Administratorzy mogą dodawać uprawnionych głosujących przed otwarciem głosowania lub gdy głosowanie trwa, nawet jeśli inni już oddali głos. Głosujących można usuwać z anonimowej ankiety tylko przed otwarciem głosowania.

<!-- translation-section: reminders -->

## Przypomnienia

W anonimowej ankiecie trwającej co najmniej 24 godziny uprawnione osoby, które jeszcze nie oddały głosu, otrzymują jedno automatyczne przypomnienie w ciągu ostatnich 24 godzin.

Loomio wybiera odbiorców wyłącznie na podstawie danych o uczestnictwie, bez sprawdzania oddanych głosów.

Ankiety z okresem głosowania krótszym niż 24 godziny nie wysyłają tego automatycznego przypomnienia.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Co widzą administratorzy

W aplikacji administrator wątku, grupy lub instancji może mieć dostęp do:

- ankiety i osób uprawnionych do głosowania;
- informacji o tym, czy każda uprawniona osoba oddała głos (jeśli rola administratora pozwala na dostęp i wystarczająca liczba osób oddała głos); oraz
- zbiorczych wyników po zamknięciu ankiety.

W aplikacji nie mogą sprawdzić:

- jakie wybory należą do danej osoby;
- poszczególnych głosów ani wzorców głosowania;
- kiedy oddano głos; ani
- powodu, załącznika, zdarzenia lub powiadomienia powiązanego z głosem.

<!-- translation-section: limits-of-anonymous-voting -->

## Ograniczenia anonimowego głosowania

Anonimowe głosowanie uniemożliwia użytkownikom Loomio powiązanie głosu z głosującym. Nie zapewnia ochrony kryptograficznej przed operatorem serwera, który może przeglądać bazę danych, kopie zapasowe, dzienniki serwera, pamięć procesów, ruch sieciowy lub zmodyfikowany kod.

Same wyniki również mogą dostarczać wskazówek. Mała grupa, jednomyślność, unikalna kombinacja wyborów, wyróżniające się lub duże wagi głosów albo komentarze udostępnione poza ankietą mogą ułatwić wywnioskowanie, jaki głos oddała dana osoba.

Zanim oprzesz się na anonimowym głosowaniu na poziomie aplikacji, weź pod uwagę wielkość grupy i to, jak wrażliwa jest dana decyzja.

<!-- translation-section: questions -->

## Pytania

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Czy ktoś może zobaczyć mój wybór?

Nie. Nikt korzystający z Loomio nie może powiązać cię z twoim głosem. Gdy wystarczająca liczba osób odda głos, każdy, kto widzi wyniki, może sprawdzić twój udział. Przed osiągnięciem tego progu nawet informacja o oddaniu przez ciebie głosu pozostaje ukryta.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Czy mogę zobaczyć swój głos po jego oddaniu?

Nie. Loomio potwierdza zapisanie twojego głosu i usuwa zaznaczone opcje z ekranu. Nie może odszukać twojego głosu bez utworzenia powiązania, którego anonimowe głosowanie celowo unika.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Czy mogę zmienić lub wycofać swój głos?

Nie. Ponieważ nie ma powiązania między tobą a twoim głosem, Loomio nie może ustalić, który głos zmienić lub usunąć.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Czy otrzymam e-mail z potwierdzeniem oddania głosu?

Nie. Oddanie głosu powoduje jedynie wyświetlenie potwierdzenia na ekranie i aktualizację twojego rekordu uczestnictwa. Nie powoduje wysłania e-maila ani utworzenia powiadomienia lub wpisu w historii aktywności.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Czy publiczna ankieta ujawnia więcej informacji?

Po zamknięciu publicznej ankiety każdy może zobaczyć jej wyniki oraz to, kto wziął w niej udział. Nie może zobaczyć poszczególnych głosów ani szczegółów członkostwa i zaproszeń.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Czy anonimowe głosowanie nadaje się do każdych wyborów?

Nie. Zapewnia oddzielenie głosujących od ich głosów na poziomie aplikacji. Wybory wymagające ochrony przed operatorami serwera lub niezależnej weryfikacji kryptograficznej wymagają systemu stworzonego z myślą o tych potrzebach.
