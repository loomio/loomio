---
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: e797621f22a17439
  group-admin: bcc92c401ac4d9dc
  moderator: 760c49b7508c6aca
  member: a8c082017893b7f8
  comparing-roles: c9a546bb358fac39
  group-permissions: 89729e03c6a75de6
  changing-roles: 95b4f643e59904c8
title: Role i uprawnienia
title_source: 17060310ffb1e91b
title_generated: 7874d6a7ea3b5a42
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Role i uprawnienia

W grupach obowiązują trzy role członkowskie: **administrator grupy**, **moderator** i **członek**. Role i uprawnienia współdziałają ze sobą, dzięki czemu możesz dzielić obowiązki związane z prowadzeniem dyskusji i moderacją bez nadawania wszystkim pełnej kontroli administracyjnej.

<!-- translation-section: group-admin -->

## Administrator grupy

Administratorzy grupy mają pełną kontrolę nad grupą, w tym nad jej profilem, prywatnością, uprawnieniami, subskrypcjami, rolami członków, usuwaniem administratorów i moderatorów, adresami e-mail w katalogu członków, wagami głosów, chatbotami, eksportem danych oraz usuwaniem grupy. Administratorzy grupy mogą także wykonywać wszystkie czynności dostępne dla moderatorów i członków.

Zalecamy wyznaczenie co najmniej dwóch administratorów grupy, aby zawsze miał kto nią zarządzać.

<!-- translation-section: moderator -->

## Moderator

Moderatorzy wspierają codzienne dyskusje i podejmowanie decyzji w całej grupie. Moderator ma uprawnienia **administratora wątku** w każdym wątku i każdej ankiecie w grupie oraz zawsze może rozpoczynać wątki, tworzyć ankiety, wysyłać ogłoszenia, zapraszać gości, tworzyć tagi i tworzyć szablony — nawet wtedy, gdy te uprawnienia są wyłączone dla zwykłych członków.

Moderatorzy nie mogą zmieniać ustawień ani uprawnień grupy, zmieniać ról innych osób, usuwać administratorów grupy ani innych moderatorów, przeglądać adresów e-mail członków w katalogu, ustawiać wag głosów w grupie, zarządzać rozliczeniami ani eksportować czy usuwać grupy. Większość działań polegających na usuwaniu treści w wątkach i ankietach przenosi elementy do odrzuconych zamiast trwale je kasować, co ogranicza ryzyko podczas moderacji.

Domyślnie tylko administratorzy grupy mogą zapraszać nowych członków, zatwierdzać prośby o dołączenie i usuwać członków. Administratorzy grupy mogą zezwolić moderatorom (lub wszystkim członkom) na obsługę zaproszeń i próśb o dołączenie w poniższych ustawieniach uprawnień; gdy moderatorzy mają to uprawnienie, mogą także usuwać zwykłych członków i anulować oczekujące zaproszenia.

Jeśli chcesz, aby dana osoba zarządzała tylko jedną dyskusją lub ankietą, a nie całą grupą, nadaj jej rolę **administratora wątku** w tym wątku zamiast roli moderatora grupy.

<!-- translation-section: member -->

## Członek

Członkowie biorą udział w dyskusjach, komentarzach i ankietach. To, co członkowie mogą tworzyć lub czym zarządzać — na przykład rozpoczynać wątki, tworzyć ankiety, edytować dyskusje czy wysyłać ogłoszenia — określają poniższe ustawienia uprawnień.

<!-- translation-section: comparing-roles -->

## Porównanie ról

| Uprawnienie | Administrator grupy | Moderator | Członek |
| --- | --- | --- | --- |
| Zarządzanie ustawieniami grupy, prywatnością, uprawnieniami, rolami, rozliczeniami, chatbotami, wagami głosów oraz eksportowanie i usuwanie grupy | Zawsze | Nie | Nie |
| Usuwanie administratorów grupy lub moderatorów | Zawsze | Nie | Nie |
| Usuwanie zwykłych członków i anulowanie oczekujących zaproszeń | Zawsze | Gdy może zapraszać członków | Tylko własne zaproszenia |
| Zapraszanie członków i zatwierdzanie próśb o dołączenie | Zawsze | Do skonfigurowania poniżej | Do skonfigurowania poniżej |
| Moderowanie dowolnego wątku, komentarza lub ankiety w grupie (administrator wątku wszędzie) | Zawsze | Zawsze | Tylko własne wątki |
| Rozpoczynanie wątków i tworzenie ankiet, wysyłanie ogłoszeń, dodawanie gości, tworzenie tagów i szablonów | Zawsze | Zawsze | Do skonfigurowania poniżej |
| Czytanie, komentowanie i głosowanie w wątkach i ankietach grupy | Tak | Tak | Tak |

<!-- translation-section: group-permissions -->

## Uprawnienia w grupie

Na stronie grupy otwórz **Ustawienia** i wybierz **Uprawnienia**, aby określić, kto może zapraszać członków, co mogą robić zwykli członkowie oraz (w grupach, które nie są tajne) czy osoby spoza grupy mogą rozpoczynać dyskusje.

![Ustawienia uprawnień w grupie](group_group_settings_permissions.png)

Użyj ustawienia **Kto może zapraszać członków i zatwierdzać prośby**, aby wybrać, czy zaproszenia i prośby o dołączenie obsługują **Wszyscy członkowie**, **Moderatorzy i administratorzy grupy**, czy **Tylko administratorzy grupy**. Gdy moderatorzy mogą zapraszać członków, mogą również usuwać zwykłych członków i anulować oczekujące zaproszenia (tylko administratorzy grupy mogą usuwać administratorów grupy lub moderatorów).

Pozostałe uprawnienia określają, czy zwykli członkowie mogą:

- Zapraszać gości
- Wysyłać ogłoszenia
- Tworzyć podgrupy
- Rozpoczynać dyskusje i nimi zarządzać
- Tworzyć tagi i nimi zarządzać
- Edytować lub usuwać komentarze, jeśli pozwala na to ustawienie
- Tworzyć propozycje i ankiety
- Tworzyć szablony dyskusji i ankiet

W grupach, które nie są tajne, administratorzy grupy mogą także zezwolić osobom spoza grupy na rozpoczynanie dyskusji. Osoba spoza grupy, która rozpoczyna dyskusję, staje się gościem w jej wątku, ale nie zostaje członkiem grupy ani nie uzyskuje dostępu do innych prywatnych dyskusji.

Ustawienie **Administratorzy mogą edytować komentarze członków** pozwala administratorom grupy edytować treści napisane przez członków. Włącz je tylko wtedy, gdy twoja grupa uzgodniła, że administratorzy grupy powinni mieć możliwość zmieniania komentarzy członków.

<!-- translation-section: changing-roles -->

## Zmiana roli członka

Aby zmienić czyjąś rolę, otwórz kartę **Członkowie** na stronie grupy, otwórz menu działań obok imienia i nazwiska tej osoby, a następnie w sekcji **Rola** wybierz **Administrator**, **Moderator** lub **Członek**.

Administratorzy grupy i moderatorzy mogą także otworzyć własne menu działań, aby przejść na niższą rolę. W podgrupie, która nie jest tajna, administrator grupy nadrzędnej, który dołączy do podgrupy, może otworzyć własne menu działań i wybrać **Administrator**, aby zostać administratorem podgrupy.
