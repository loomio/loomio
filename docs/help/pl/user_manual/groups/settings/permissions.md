---
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: fe9984fbe21ca48a
  group-admin: 85b0978efaa05309
  moderator: 5e46b5a53bc4d908
  member: 627d1d693fc9dc69
  comparing-roles: 31790c71a15c2318
  group-permissions: 80109044e6d172e2
  changing-roles: 938adbaffef84512
title: Role i uprawnienia
title_source: 17060310ffb1e91b
title_generated: 7874d6a7ea3b5a42
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Role i uprawnienia

W grupach obowiązują trzy role: **administrator**, **moderator** i **członek**.

<!-- translation-section: group-admin -->

## Administrator

Administratorzy mają pełną kontrolę nad grupą: jej ustawieniami, prywatnością, uprawnieniami, rolami, subskrypcjami, adresami e-mail w katalogu członków, wagami głosów, chatbotami, eksportem danych oraz usuwaniem.

Zalecamy wyznaczenie co najmniej dwóch administratorów, aby zawsze miał kto zarządzać grupą.

<!-- translation-section: moderator -->

## Moderator

Moderatorzy zawsze mogą rozpoczynać wątki i tworzyć ankiety, wysyłać ogłoszenia, zapraszać gości, tworzyć tagi i szablony oraz edytować, przenosić, przypinać, zamykać lub usuwać dowolny wątek, komentarz lub ankietę w grupie — nawet wtedy, gdy te uprawnienia są wyłączone dla członków.

Moderatorzy nie mogą edytować ustawień grupy, przeglądać adresów e-mail członków, ustawiać wag głosów, zarządzać rozliczeniami, eksportować ani usuwać grupy, a także nadawać innym osobom roli administratora lub moderatora.

W sekcji **Uprawnienia** poniżej administratorzy mogą także zezwolić moderatorom na zapraszanie osób, rozpatrywanie próśb o dołączenie i usuwanie członków. Tylko administratorzy mogą usuwać administratorów lub innych moderatorów.

<!-- translation-section: member -->

## Członek

Członkowie czytają, komentują i głosują w wątkach i ankietach grupy. Użyj poniższych ustawień uprawnień, aby określić, co członkowie mogą tworzyć lub czym zarządzać.

<!-- translation-section: comparing-roles -->

## Porównanie ról

| Uprawnienie | Administrator | Moderator | Członek |
| --- | --- | --- | --- |
| Edytowanie ustawień grupy, ról, rozliczeń, wag głosów, chatbotów oraz eksportowanie i usuwanie grupy | Zawsze | Nie | Nie |
| Usuwanie administratorów lub moderatorów | Zawsze | Nie | Nie |
| Usuwanie członków i anulowanie oczekujących zaproszeń | Zawsze | Gdy może zapraszać członków | Tylko własne zaproszenia |
| Zapraszanie członków i zatwierdzanie próśb o dołączenie | Zawsze | Do skonfigurowania poniżej | Do skonfigurowania poniżej |
| Edytowanie, przenoszenie, przypinanie, zamykanie lub usuwanie dowolnego wątku, komentarza lub ankiety | Zawsze | Zawsze | Tylko własne wątki |
| Rozpoczynanie wątków i tworzenie ankiet, wysyłanie ogłoszeń, zapraszanie gości, tworzenie tagów i szablonów | Zawsze | Zawsze | Do skonfigurowania poniżej |
| Czytanie, komentowanie i głosowanie w wątkach i ankietach grupy | Tak | Tak | Tak |

<!-- translation-section: group-permissions -->

## Uprawnienia w grupie

Na stronie grupy otwórz **Ustawienia** i wybierz **Uprawnienia**, aby określić, kto może zapraszać członków, co mogą robić członkowie oraz (w grupach, które nie są tajne) czy osoby spoza grupy mogą rozpoczynać dyskusje.

![Ustawienia uprawnień w grupie](group_group_settings_permissions.png)

Użyj ustawienia **Kto może zapraszać członków i zatwierdzać prośby**, aby wybrać, czy zaproszenia i prośby o dołączenie obsługują **Wszyscy członkowie**, **Moderatorzy i administratorzy grupy**, czy **Tylko administratorzy grupy**. Gdy moderatorzy mogą zapraszać członków, mogą również usuwać członków i anulować oczekujące zaproszenia (tylko administratorzy mogą usuwać administratorów lub moderatorów).

Pozostałe uprawnienia określają, czy członkowie mogą:

- Zapraszać gości
- Powiadamiać wszystkich w grupie o wątku lub przez `@mentioning` grupy (autorzy ankiet zawsze mogą zapraszać i powiadamiać głosujących w ankietach, które rozpoczynają)
- Tworzyć podgrupy
- Rozpoczynać dyskusje i nimi zarządzać
- Tworzyć tagi i nimi zarządzać
- Edytować lub usuwać komentarze, jeśli pozwala na to ustawienie
- Tworzyć propozycje i ankiety
- Tworzyć szablony dyskusji i ankiet

W grupach, które nie są tajne, administratorzy mogą także zezwolić osobom spoza grupy na rozpoczynanie dyskusji. Osoba spoza grupy, która rozpoczyna dyskusję, staje się gościem w jej wątku, ale nie zostaje członkiem grupy ani nie uzyskuje dostępu do innych prywatnych dyskusji.

Ustawienie **Administratorzy mogą edytować komentarze członków** pozwala administratorom edytować treści napisane przez członków. Włącz je tylko wtedy, gdy twoja grupa uzgodniła, że administratorzy powinni mieć możliwość zmieniania komentarzy członków.

<!-- translation-section: changing-roles -->

## Zmiana roli członka

Aby zmienić czyjąś rolę, otwórz kartę **Członkowie** na stronie grupy, zaznacz jednego lub więcej członków, klikając ich awatary, i wybierz **Rola → Administrator**, **Moderator** lub **Członek**. Grupa musi mieć co najmniej jednego administratora.

Administratorzy i moderatorzy mogą także zaznaczyć własny awatar i otworzyć **Rola**, aby przejść na niższą rolę. W podgrupie, która nie jest tajna, administrator grupy nadrzędnej, który dołączy do podgrupy, może zaznaczyć własny awatar i wybrać **Rola → Administrator**, aby zostać administratorem podgrupy.
