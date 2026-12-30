---
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 5960ce8337a96290
  who-can-invite-members-and-approve-requests: 97dc368a272c3e94
  members-can-invite-guests: f872d515ea461379
  members-can-notify-everyone-in-the-group: 0f424a6dd14f2e04
  members-can-create-subgroups: 9d0b042add1edc17
  members-can-start-new-discussions: 5c30ccb83d5e139d
  non-members-can-start-discussions: e52e1b491eb5a3eb
  members-can-manage-discussions-and-comments: a747ce3705a0b060
  members-can-create-tags: cc39770baa9ba045
  members-can-edit-their-own-comments: 25bd5acea1148f32
  members-can-delete-their-own-comments: 3744829e5264c9d7
  members-can-start-polls: baf05c38f47e14e1
  members-can-create-templates: 39c8cb080eb02e8c
  admins-can-edit-members-comments: 4b245a7450710790
  parent-group-members-can-see-private-threads: 0357b517d569ea19
title: Uprawnienia
title_source: abccc78cc93c0793
title_generated: f0b250b9993761db
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Uprawnienia grupy

Uprawnienia grupy określają, kto może zapraszać członków, co członkowie mogą tworzyć lub czym zarządzać oraz (w przypadku grup innych niż tajne) czy osoby spoza grupy mogą rozpoczynać dyskusje. Na stronie grupy otwórz **Ustawienia** i wybierz **Uprawnienia**.

![Ustawienia uprawnień grupy](group_group_settings_permissions.png)

Administratorzy grupy zawsze zachowują pełny dostęp do zarządzania, a moderatorzy zawsze zachowują dostęp do facylitacji i moderowania wątków. Zobacz [Role w grupie](/en/user_manual/groups/roles), aby porównać role **administratora grupy**, **moderatora**, **członka**, **administratora wątku** i **gościa**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Kto może zapraszać członków i zatwierdzać prośby

Określa, kto może zapraszać nowe osoby do dołączenia do grupy, udostępniać lub resetować wielorazowy link zaproszenia do grupy oraz zatwierdzać, odrzucać lub ignorować prośby o dołączenie:

- **Tylko administratorzy grupy:** Tylko administratorzy grupy mogą zapraszać członków i rozpatrywać prośby o dołączenie.
- **Moderatorzy i administratorzy grupy:** Moderatorzy mogą również zapraszać członków, rozpatrywać prośby o dołączenie, usuwać zwykłych członków i anulować dowolne oczekujące zaproszenia. Tylko administratorzy grupy mogą usuwać administratorów grupy lub innych moderatorów, ponownie wysyłać oczekujące zaproszenia lub przeglądać historię dostarczania zaproszeń.
- **Wszyscy członkowie:** Każdy członek może zapraszać nowe osoby, rozpatrywać prośby o dołączenie i anulować wysłane przez siebie oczekujące zaproszenia. Moderatorzy mogą również usuwać zwykłych członków i anulować dowolne oczekujące zaproszenia.

Zobacz [Członkowie](/en/user_manual/groups/member_management), aby poznać procedury zaproszeń i próśb o dołączenie.

<!-- translation-section: members-can-invite-guests -->

## Członkowie mogą zapraszać gości

Pozwala członkom zapraszać osoby spoza grupy jako gości do konkretnych dyskusji lub ankiet, jeśli plan grupy obsługuje dostęp dla gości. Goście mogą uczestniczyć tylko w wątkach lub ankietach, do których ich zaproszono, i nie widzą innych prywatnych dyskusji w grupie.

Administratorzy grupy i moderatorzy mogą zawsze zapraszać gości, jeśli plan to obsługuje. Zobacz [Gość](/en/user_manual/groups/roles#guest) oraz [Zapraszanie osób do dyskusji](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Członkowie mogą powiadamiać wszystkich w grupie

Pozwala członkom powiadamiać wszystkich w grupie podczas rozpoczynania lub edytowania dyskusji, za pomocą opcji **Zaproś ludzi** w wątku lub używając `@mentioning` wobec grupy w komentarzu. Administratorzy grupy i moderatorzy mogą zawsze powiadamiać grupę.

To ustawienie nie dotyczy ankiet: każda osoba, która może rozpocząć ankietę, może zapraszać i powiadamiać głosujących w tej ankiecie.

<!-- translation-section: members-can-create-subgroups -->

## Członkowie mogą tworzyć podgrupy

Dostępne tylko w grupach nadrzędnych. Pozwala członkom i moderatorom tworzyć nowe podgrupy w ramach grupy nadrzędnej i zostawać administratorami utworzonych przez siebie podgrup. Gdy opcja jest wyłączona, tylko administratorzy grupy nadrzędnej mogą tworzyć podgrupy. Zobacz [Podgrupy](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Członkowie mogą rozpoczynać nowe dyskusje

Pozwala członkom rozpoczynać nowe dyskusje w grupie i przenosić wątki do grupy z innych miejsc. Gdy opcja jest wyłączona, tylko administratorzy grupy i moderatorzy mogą rozpoczynać nowe dyskusje, podczas gdy członkowie nadal mogą czytać, komentować i głosować w istniejących wątkach.

<!-- translation-section: non-members-can-start-discussions -->

## Osoby spoza grupy mogą rozpoczynać dyskusje

Dostępne tylko w grupach otwartych i zamkniętych (niedostępne w grupach tajnych). Pozwala zalogowanym użytkownikom Loomio spoza grupy rozpocząć dyskusję przy użyciu jednego z szablonów dyskusji grupy. Osoba zgłaszająca dołącza do tego wątku jako gość, nie stając się członkiem grupy ani nie uzyskując dostępu do innych prywatnych dyskusji. Zobacz [Zbieranie prywatnych zgłoszeń](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Członkowie mogą zarządzać dyskusjami i komentarzami

Pozwala członkom edytować tytuł i kontekst dowolnej niezablokowanej dyskusji w grupie, dodawać lub usuwać tagi kategorii w dowolnym wątku, komentarzu, ankiecie lub konkluzji oraz udostępniać lub edytować konkluzje w zamkniętych ankietach.

Przypinanie, przenoszenie, blokowanie, odblokowywanie lub usuwanie wątków, zmienianie ustawień wątku, przenoszenie elementów między wątkami oraz odrzucanie lub usuwanie komentarzy innych osób pozostają zastrzeżone dla administratorów grupy, moderatorów i [administratorów wątku](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Członkowie mogą tworzyć tagi

Pozwala członkom tworzyć nowe tagi kategorii podczas tagowania wątków, ankiet, konkluzji lub komentarzy. Gdy opcja jest wyłączona, członkowie mogą stosować tylko istniejące tagi organizacji oraz domyślne tagi z szablonów grupy, podczas gdy administratorzy grupy i moderatorzy nadal mogą tworzyć tagi podczas tagowania.

Zmiana nazwy, zmiana koloru, łączenie i usuwanie tagów organizacji są zawsze zastrzeżone dla administratorów grupy nadrzędnej. Zobacz [Tagi kategorii](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Członkowie mogą edytować własne komentarze

Pozwala członkom edytować własne komentarze w niezablokowanych wątkach w dowolnym momencie, z zachowaniem historii zmian dla każdej edycji. Wyłącz tę opcję, jeśli twoja grupa chce, aby komentarze pozostawały niezmienione po opublikowaniu. Zobacz [Komentarze](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Członkowie mogą usuwać własne komentarze

Pozwala członkom trwale usuwać własne odrzucone komentarze, jeśli nikt na nie nie odpowiedział. Nawet gdy opcja jest wyłączona, członkowie nadal mogą odrzucać i przywracać własne komentarze, a administratorzy grupy, moderatorzy i administratorzy wątku mogą trwale usuwać każdy odrzucony komentarz bez odpowiedzi. Zobacz [Komentarze](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Członkowie mogą rozpoczynać ankiety

Pozwala członkom rozpoczynać propozycje i ankiety w ramach dyskusji grupowych lub bezpośrednio w grupie. Administratorzy grupy, moderatorzy i administratorzy wątku (w swoich wątkach) mogą zawsze rozpoczynać ankiety.

<!-- translation-section: members-can-create-templates -->

## Członkowie mogą tworzyć szablony

Pozwala członkom tworzyć szablony dyskusji i ankiet – w tym zapisywać istniejące dyskusje lub ankiety jako szablony – oraz edytować, ukrywać lub usuwać własne szablony. Administratorzy grupy i moderatorzy zawsze mogą tworzyć własne szablony i nimi zarządzać, natomiast tylko administratorzy grupy mogą zmieniać kolejność szablonów lub ukrywać wbudowane domyślne szablony ankiet. Zobacz [Szablony dyskusji](/en/user_manual/discussions/templates) oraz [Szablony ankiet](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Administratorzy mogą edytować komentarze członków

Pozwala administratorom grupy, moderatorom i administratorom wątków edytować komentarze innych osób w odblokowanych wątkach, z zapisaniem każdej zmiany w historii edycji komentarza. Wyłącz tę opcję, jeśli twoja grupa ustaliła, że treść komentarza może edytować wyłącznie jego autor.

Nawet po wyłączeniu tej opcji administratorzy grupy, moderatorzy i administratorzy wątków nadal mogą odrzucać, przywracać lub usuwać komentarze.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Członkowie grupy nadrzędnej mogą widzieć prywatne wątki

Dostępne w podgrupach o ustawieniu prywatności **Zamknięta** lub **Widoczna dla grupy nadrzędnej**. Pozwala członkom grupy nadrzędnej czytać prywatne wątki i ankiety podgrupy bez dołączania do niej. Osoby z grupy nadrzędnej nie stają się członkami podgrupy i nie uzyskują prawa do komentowania ani głosowania, dopóki nie zostaną zaproszone. Zobacz [Podgrupy](/en/user_manual/groups/subgroups#permissions).
