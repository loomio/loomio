---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: df4b5d155b49e8c8
  group-admin: 7a2bbdfeb6a4664f
  moderator: fe092deb9ca57014
  member: c92624bdeb073d83
  thread-admin: 2dc4a341f1fc29d2
  guest: 6730701a9c9c6a52
  comparing-roles: 2285bd5dadcb6065
  changing-roles: 344f7d77bd47361e
title: Role
title_source: c25337055464f8d3
title_generated: 14736a2eb9f4159f
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Role w grupie

Grupy mają trzy role członkowskie: **administrator grupy**, **moderator** i **członek**. W poszczególnych dyskusjach i ankietach mogą też brać udział **administratorzy wątku** (którzy zarządzają pojedynczym wątkiem) oraz **goście** (osoby spoza grupy zaproszone do konkretnego wątku lub ankiety). Role pozwalają dzielić obowiązki związane z prowadzeniem i moderowaniem dyskusji bez dawania wszystkim pełnej kontroli administracyjnej nad grupą.

Używaj [Uprawnień grupy](/en/user_manual/groups/settings/permissions) razem z rolami, aby określić, co mogą robić zwykli członkowie oraz czy moderatorzy mogą zarządzać członkostwem.

<!-- translation-section: group-admin -->

## Administrator grupy

Administratorzy grupy mają pełną kontrolę nad grupą: jej profilem, prywatnością, uprawnieniami, funkcjami, subskrypcjami, rolami, usuwaniem członków, adresami e-mail w katalogu członków, wagami głosów, delegowanymi głosującymi, podgrupami, integracjami z czatami, eksportem danych oraz usuwaniem grupy. Administratorzy grupy nadrzędnej zarządzają również tagami kategorii w organizacji.

Administratorzy grupy mają także wszystkie uprawnienia moderatora i administratora wątku w każdym wątku i każdej ankiecie w grupie. Zalecamy, aby grupa miała co najmniej dwóch administratorów, dzięki czemu zawsze znajdzie się osoba mogąca nią zarządzać.

<!-- translation-section: moderator -->

## Moderator

Moderatorzy zajmują się codziennym prowadzeniem i moderowaniem aktywności w całej grupie. Mają uprawnienia **administratora wątku** w każdym wątku i każdej ankiecie w grupie oraz zawsze mogą rozpoczynać dyskusje i ankiety, powiadamiać wszystkich w grupie, zapraszać gości (jeśli plan grupy obsługuje gości), tworzyć tagi podczas tagowania elementów oraz tworzyć, edytować, ukrywać lub usuwać własne szablony dyskusji i ankiet — nawet gdy te uprawnienia są wyłączone dla członków.

Moderatorzy nie mogą edytować ustawień grupy, prywatności, uprawnień, ról, subskrypcji, delegowanych głosujących, wag głosów ani integracji z czatami; przeglądać adresów e-mail członków; ponownie wysyłać oczekujących zaproszeń; eksportować ani usuwać grupy; zmieniać kolejności szablonów ani ukrywać wbudowanych domyślnych szablonów ankiet; ani zmieniać nazw, kolorów, łączyć czy usuwać tagów kategorii. Moderatorzy nie mogą również tworzyć podgrup, chyba że włączone jest ustawienie [Członkowie mogą tworzyć podgrupy](/en/user_manual/groups/settings/permissions#members-can-create-subgroups), a moderatorzy grupy nadrzędnej nie mają podwyższonych uprawnień w podgrupach.

Moderatorzy mogą odrzucać, przywracać lub trwale usuwać dowolny komentarz w odblokowanym wątku. Mogą edytować komentarz innej osoby tylko wtedy, gdy włączone jest ustawienie [Administratorzy mogą edytować komentarze członków](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments).

W ustawieniu [Kto może zapraszać członków i zatwierdzać prośby](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) administratorzy grupy mogą również pozwolić moderatorom na zapraszanie osób, rozpatrywanie próśb o dołączenie, usuwanie zwykłych członków oraz anulowanie oczekujących zaproszeń. Tylko administratorzy grupy mogą usuwać administratorów grupy lub innych moderatorów.

<!-- translation-section: member -->

## Członek

Członkowie czytają, komentują i głosują w wątkach oraz ankietach grupy. Użyj [Uprawnień grupy](/en/user_manual/groups/settings/permissions), aby określić, co członkowie mogą tworzyć lub czym zarządzać — na przykład rozpoczynaniem dyskusji, rozpoczynaniem ankiet, powiadamianiem wszystkich w grupie, zapraszaniem gości albo tworzeniem tagów i szablonów.

<!-- translation-section: thread-admin -->

## Administrator wątku

**Administrator wątku** zarządza pojedynczą dyskusją lub ankietą bez posiadania roli obejmującej całą grupę. Rozpoczęcie wątku czyni Cię jego administratorem, a administratorzy grupy, moderatorzy lub obecni administratorzy wątku mogą nadać tę rolę innym uczestnikom na liście członków wątku.

Administratorzy wątku mogą zmieniać ustawienia wątku, przypinać, przenosić, blokować, odblokowywać lub usuwać ten wątek, przenosić elementy między wątkami, którymi administrują, usuwać gości, zarządzać ankietami w wątku oraz odrzucać, przywracać lub trwale usuwać komentarze (a także edytować komentarze innych osób, gdy włączone jest ustawienie [Administratorzy mogą edytować komentarze członków](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)).

Jeśli chcesz, aby jakaś osoba prowadziła tylko konkretną dyskusję lub ankietę, a nie całą grupę, nadaj jej rolę administratora wątku zamiast moderatora.

<!-- translation-section: guest -->

## Gość

**Gość** to osoba spoza grupy zaproszona do konkretnej dyskusji lub ankiety — albo osoba, która rozpoczyna dyskusję, gdy włączone jest ustawienie [Osoby spoza grupy mogą rozpoczynać dyskusje](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions). Zapraszanie gości do wątku lub ankiety w grupie wymaga planu obsługującego dostęp dla gości i zależy od ustawienia [Członkowie mogą zapraszać gości](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Goście mogą czytać wątek (w tym wcześniejsze komentarze), dodawać komentarze i odpowiedzi oraz głosować w ankietach, do których mają zaproszenie (w tym w otwartych ankietach ustawionych tak, aby przydzielały głosy nowym członkom wątku). Możliwość edytowania lub trwałego usuwania własnych komentarzy zależy od uprawnień grupy dotyczących komentarzy.

Goście nie stają się członkami grupy, nie widzą innych prywatnych wątków ani katalogu członków grupy i nie mogą zapraszać innych osób, powiadamiać całej grupy, tworzyć tagów ani rozpoczynać ankiet (chyba że otrzymają rolę administratora tego wątku). Administratorzy grupy, moderatorzy i administratorzy wątku mogą w dowolnym momencie usunąć gościa z wątku. Zobacz [Zapraszanie osób do dyskusji](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Porównanie ról

| Możliwość | Administrator grupy | Moderator | Członek | Gość |
| --- | --- | --- | --- | --- |
| Edycja ustawień grupy, ról, rozliczeń, wag głosów, delegatów, integracji z czatami oraz eksport i usuwanie grupy | Zawsze | Nie | Nie | Nie |
| Zmiana nazw, kolorów, łączenie lub usuwanie tagów kategorii | Administrator grupy nadrzędnej | Nie | Nie | Nie |
| Tworzenie podgrup | Zawsze | Konfigurowalne w [Uprawnieniach grupy](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Konfigurowalne w [Uprawnieniach grupy](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Nie |
| Usuwanie administratorów grupy lub moderatorów | Zawsze | Nie | Nie | Nie |
| Usuwanie zwykłych członków i anulowanie oczekujących zaproszeń | Zawsze | Gdy ma uprawnienie do zapraszania członków | Tylko własne oczekujące zaproszenia | Nie |
| Zapraszanie członków i rozpatrywanie próśb o dołączenie | Zawsze | Konfigurowalne w [Uprawnieniach grupy](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Konfigurowalne w [Uprawnieniach grupy](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Nie |
| Przypinanie, przenoszenie, blokowanie lub usuwanie wątków, zarządzanie ankietami oraz odrzucanie lub usuwanie komentarzy | Zawsze | Zawsze | Tylko administratorzy wątku (w tym rozpoczętych przez Ciebie) | Tylko administratorzy wątku |
| Edytowanie komentarzy innej osoby | Gdy włączone jest ustawienie [Administratorzy mogą edytować komentarze członków](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) | Gdy włączone jest ustawienie [Administratorzy mogą edytować komentarze członków](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) | Tylko administratorzy wątku, gdy ustawienie jest włączone | Tylko administratorzy wątku, gdy ustawienie jest włączone |
| Rozpoczynanie wątków i ankiet, powiadamianie wszystkich w grupie, zapraszanie gości, tworzenie tagów i własnych szablonów | Zawsze | Zawsze | Konfigurowalne w [Uprawnieniach grupy](/en/user_manual/groups/settings/permissions) | Nie (z wyjątkiem ankiet, jeśli jest administratorem wątku) |
| Czytanie, komentowanie i głosowanie | Wszystkie wątki i ankiety grupy | Wszystkie wątki i ankiety grupy | Wszystkie wątki i ankiety grupy | Tylko wątki i ankiety, do których ma zaproszenie |

<!-- translation-section: changing-roles -->

## Zmiana roli członka

Aby zmienić czyjąś rolę, otwórz kartę **Członkowie** na stronie grupy, wybierz **Akcje** (lub kliknij awatary członków), zaznacz jednego lub więcej członków i wybierz **Rola → Administrator**, **Moderator** lub **Członek**. Grupa musi mieć co najmniej jednego administratora.

Administratorzy grupy i moderatorzy mogą również zaznaczyć siebie i otworzyć menu **Rola**, aby przejść na niższą rolę. W nietajnej podgrupie administrator grupy nadrzędnej, który dołączy do podgrupy, może zaznaczyć siebie i wybrać **Rola → Administrator**, aby zostać administratorem podgrupy.
