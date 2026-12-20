---
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: b7651b9c9f00028f
  invite-people-to-vote-in-a-poll: 548ae1f39549ba80
  choose-an-audience: f4570aeafa3f756c
  check-your-recipients: eda4bb50cb5c49c1
  invite-guests-or-experts: 0ee4883d2da63421
  remove-people-from-the-poll: 6c1957c8a1dc33d4
  remind-people-to-vote: f4b38bd123a311bc
  view-notification-history: 906ca6f9415f42ae
  new-members-setting: 0c0e4fcdbea7906d
  manage-voters-after-saving: c846a1101ea97e8f
  adding-voters-before-vs-after-opening: d6dcc574c821b8cd
  remind: e95c280212365b2b
title: Zarządzaj wyborcami
title_source: 10858faa0464257e
title_generated: 63bc353df402a9bf
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Zarządzaj wyborcami

Wybierz, kto może głosować, w kroku 2 (**Głosujący**) podczas tworzenia propozycji lub ankiety, a potem w dowolnym momencie ponownie otwórz **Zarządzaj wyborcami** w ankiecie, aby przejrzeć głosujących, dodać lub usunąć osoby albo dostosować wagi głosów.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Wybierz głosujących

Podczas tworzenia ankiety krok 2 (**Głosujący**) jest wstępnie wypełniony domyślnym gronem głosujących z szablonu — twoją grupą (lub wątkiem), jej [delegatami](/en/user_manual/groups/delegated_voters) albo pozostaje pusty, aby można było wybrać konkretne osoby. Nic nie zostaje zapisane ani wysłane aż do kroku 3 (**Otwarcie i zamknięcie**).

<!-- translation-section: choose-an-audience -->

### Wybierz odbiorców

Wybierz puste pole **Znajdź lub zaproś wyborców**, aby zobaczyć sugestie. Pojawiają się w tej kolejności:

- twoja grupa
- **Delegaci grupy**, jeśli twoja grupa ma [delegowanych głosujących](/en/user_manual/groups/delegated_voters)
- połączone pokoje czatu, na przykład w Slacku lub Microsoft Teams
- podgrupy i grupa nadrzędna
- poszczególni członkowie

W [bezpośrednim wątku](/en/user_manual/discussions/direct_discussions) zamiast grupy na liście pojawia się opcja **Wszyscy w wątku**.

![Okno Zarządzaj wyborcami z sugestiami grupy, jej delegatów, pokoju czatu i podgrupy](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Wybierz odbiorców, aby uwzględnić te osoby razem. Na przykład wybranie **All Hands Sailing Club** obejmuje wszystkich członków tej grupy. Możesz też wybrać połączony pokój czatu, aby opublikować tam zaproszenie — opublikowanie zaproszenia w pokoju czatu nie dodaje jego uczestników do głosujących.

<!-- translation-section: check-your-recipients -->

### Sprawdź, kto jest uwzględniony

Po wybraniu odbiorców pole pokazuje ich nazwę i liczbę uwzględnionych osób. Sprawdź tę liczbę przed przejściem dalej.

Wybierz nazwę odbiorców, aby rozwinąć listę poszczególnych osób. Następnie możesz wybrać **×** obok osoby, aby pominąć ją w tej ankiecie. Nie usuwa to tej osoby z grupy.

![Lista odbiorców z grupy rozwinięta do poszczególnych osób, z przyciskiem usuwania przy każdej osobie](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Dodaj osoby według imienia lub adresu e-mail

Możesz też wpisać imię osoby i wybrać ją z sugestii albo podać adres e-mail, aby zaprosić kogoś nowego. Możesz dodać kilka osób naraz.

![Zaproszenie skierowane do członka grupy i gościa pod adresem e-mail, z wiadomością gotową do wysłania](proposal_invite_guest.png)

Goście otrzymują dostęp do tej ankiety. Jeśli ankieta znajduje się w wątku, mogą też przeczytać ten wątek i jego komentarze. Zaproszenie nie pozwala im komentować w wątku, głosować w innych ankietach w tym wątku ani przeglądać innych wątków grupy.

<!-- translation-section: new-members-setting -->

### Automatyczne głosy dla nowych członków

Gdy wybrana jest grupa, do której należy ankieta (lub wątek, w przypadku bezpośredniego wątku), opcja **Przyznaj głosy również osobom, które dołączą do tej grupy później** (lub **do tego wątku później**) jest domyślnie zaznaczona, dzięki czemu przyszli członkowie automatycznie otrzymują głos. Odznacz ją, jeśli chcesz mieć stałą listę głosujących, na przykład w wyborach z określoną datą graniczną. Podczas zapraszania delegatów lub poszczególnych osób nowi członkowie grupy nie otrzymują automatycznie głosu.

Podczas tworzenia ankiety wybierz **Dalej: Otwarcie i zamknięcie**, aby otworzyć głosowanie teraz, zaplanować czas otwarcia albo wybrać **Zapisz jako szkic (otwórz później)** (na przykład jeśli chcesz dostosować własne [wagi głosów](/en/user_manual/polls/weighted_voting) przed otwarciem głosowania). Zobacz [Krok 3: Otwarcie i zamknięcie](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Zarządzaj głosującymi w zapisanej ankiecie

Wybierz **Zarządzaj wyborcami** w dowolnym szkicu, zaplanowanej lub otwartej ankiecie, aby zobaczyć aktualną listę głosujących, dodać lub usunąć głosujących albo dostosować wagi głosów. Obecni głosujący wyświetlają się od ostatnio dodanych osób; wpisz imię w polu **Znajdź lub zaproś wyborców**, aby przefiltrować listę, albo użyj przycisków stron, aby przeglądać dłuższe listy.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Dodawanie głosujących przed otwarciem i w trakcie głosowania

- **Przed otwarciem głosowania (szkic lub zaplanowana ankieta):** Dodanie osób w **Zarządzaj wyborcami** dodaje je bez wysyłania powiadomień (**Dodaj wyborców**). Gdy zechcesz powiadomić głosujących i rozpocząć głosowanie, użyj **Otwórz głosowanie** lub **Otwarcie i zamknięcie** w ankiecie.
- **W trakcie otwartego głosowania:** Wybierz osoby lub odbiorców, dodaj opcjonalną wiadomość wyjaśniającą, o czym decydują, i wybierz **Zaproś**. Pozostaw zaznaczoną opcję **Wysyłaj powiadomienia**, aby powiadomić zapraszane osoby, albo odznacz ją, aby dodać je bez powiadomienia.

Gdy automatyczne przyznawanie głosów nowym członkom jest włączone, administratorzy wątku mogą je też wyłączyć w **Zarządzaj wyborcami**.

<!-- translation-section: remove-people-from-the-poll -->

### Usuń głosujących i edytuj wagi głosów

Wybierz przycisk kosza obok osoby i potwierdź, wybierając **Usuń wyborcę**, aby odebrać jej prawo głosu w tej ankiecie. Na przykład osoba przygotowująca głosowanie zarządu może usunąć siebie, jeśli nie ma prawa głosu.

![Okno Zarządzaj wyborcami z listą obecnych głosujących i wyróżnionym przyciskiem kosza przy jednej osobie](proposal_invite_remove.png)

Po otwarciu głosowania nie można usuwać głosujących z anonimowej ankiety.

W ankietach z [głosowaniem ważonym](/en/user_manual/polls/weighted_voting) administratorzy wątku mogą wybrać wagę obok nazwiska dowolnego głosującego, aby ją edytować, albo wybrać **Ustaw wszystkie wagi głosów**, aby zresetować wagi wszystkich osób. W anonimowych ankietach z głosowaniem ważonym wagi głosów można edytować tylko przed otwarciem głosowania.

<!-- translation-section: remind-people-to-vote -->

## Przypomnij głosującym i sprawdź historię

<!-- translation-section: remind -->

### Przypomnij o głosowaniu

Wybierz **Przypomnij** w otwartej ankiecie, wybierz odbiorców (na przykład **Ci, którzy jeszcze nie głosowali**), dodaj wiadomość i wybierz **Przypomnij**, aby ją wysłać.

Aby przypomnieć głosującym o kilku otwartych ankietach jednocześnie, otwórz kartę **Ankiety**, zaznacz ikony ankiet, które chcesz uwzględnić, i wybierz **Przypomnij**. Możesz wysłać przypomnienie osobom, które nie głosowały, lub wszystkim zaproszonym do głosowania; jeśli którakolwiek z wybranych ankiet jest anonimowa, przypomnienia można wysłać tylko do wszystkich zaproszonych do głosowania.

![Przypomnienie skierowane do osób, które jeszcze nie głosowały, z wiadomością o terminie podjęcia decyzji](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Zobacz historię powiadomień

Otwórz menu z trzema kropkami (**⋯**) w ankiecie i wybierz **Historia powiadomień**, aby sprawdzić, kogo zaproszono, kiedy wysłano każde zaproszenie oraz czy zostało przeczytane, jeśli ta informacja jest dostępna.

![Historia powiadomień z odbiorcami zaproszenia do ankiety](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Aby otworzyć, przełożyć, zamknąć wcześniej lub wznowić ankietę, zobacz [Zarządzanie ankietą](../settings/#open-reschedule-close-or-reopen).
