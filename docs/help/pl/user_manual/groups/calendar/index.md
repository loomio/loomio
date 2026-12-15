---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: 4023a1f739f456ba
  subscribe: 7575ebeadaf3bd28
  privacy-and-updates: 6ee6701912ef3853
  views: 62613a294d374846
  dashboard-calendar: 57810db6422890d4
  external-calendars: b999a719f46a8318
title: Kalendarz
title_source: d5d0a30b517e3bea
title_generated: 9098b20a1bff50f9
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Kalendarz grupy

Karta **Kalendarz** gromadzi nadchodzące wydarzenia Twojej grupy, terminy głosowania, daty przeglądu konkluzji oraz zewnętrzne kalendarze połączone przez administratorów grupy. Otwórz dowolny wpis Loomio, aby przejść bezpośrednio do tej ankiety lub konkluzji.

![Kalendarz grupy w widoku Miesiąc](group_calendar.png)

Kalendarz jest domyślnie wyłączony, aby grupy, które go nie potrzebują, zachowały prostszy interfejs. Administratorzy grupy mogą go włączyć w dowolnym momencie w sekcji **Ustawienia → Funkcje** (zobacz [Ustawienia grupy](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Widoki kalendarza i tworzenie wydarzeń

Przełączaj między widokami **Miesiąc**, **Tydzień**, **Dzień**, **Rok** i **Nadchodzące** na pasku narzędzi.

- **Miesiąc, Tydzień i Dzień** pokazują wpisy o określonej godzinie oraz całodniowe w Twojej strefie czasowej.
- **Rok** pokazuje wszystkie 12 miesięcy naraz z kolorowymi kropkami przy dniach zawierających wpisy; wybierz dowolny miesiąc lub dzień, aby go przybliżyć.
- **Nadchodzące** wyświetla nadchodzące wpisy w kolejności chronologicznej.

![Kalendarz grupy w widoku Rok](group_calendar_year.png)

Członkowie, którzy mogą rozpoczynać ankiety, mogą wybrać **Utwórz wydarzenie** bezpośrednio na pasku narzędzi kalendarza, aby zaplanować nowe [Wydarzenie](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Kalendarz w panelu

Jeśli należysz do co najmniej jednej grupy z włączonym Kalendarzem, karta **Kalendarz** pojawi się również na stronie **Panel**. Łączy ona wydarzenia, terminy głosowania, daty przeglądu konkluzji oraz podłączone zewnętrzne kalendarze ze wszystkich Twoich grup z włączonym kalendarzem w jednym widoku, z oznaczeniem nazwy grupy.

![Kalendarz w panelu dla wszystkich grup](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Subskrybuj w swojej aplikacji kalendarza

Wybierz **Powiadomienia** w kalendarzu grupy, a następnie skopiuj swój osobisty link do kalendarza, aby dodać go jako aktywną subskrypcję w swojej aplikacji kalendarza:

![Subskrybuj kalendarz grupy](group_calendar_subscribe.png)

- **Kalendarz Google:** Na stronie internetowej wybierz **Inne kalendarze → Z adresu URL** i wklej link.
- **Outlook:** Wybierz **Dodaj kalendarz → Subskrybuj z sieci Web** i wklej link.
- **Kalendarz Apple:** Wybierz **Plik → Nowa subskrypcja kalendarza** i wklej link.

Zasubskrybuj za pomocą linku, aby przyszłe zmiany synchronizowały się automatycznie. Zaimportowanie pobranego pliku `.ics` tworzy jednorazową kopię, która nie otrzymuje aktualizacji.

Kanał subskrypcji jest tylko do odczytu. Jego wpisy prowadzą z powrotem do Loomio, gdzie możesz uczestniczyć w dyskusjach i decyzjach. Aby potwierdzić udział w wydarzeniu, odpowiedz na jego zaproszenie w kalendarzu lub [zagłosuj w ankiecie wydarzenia](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Zewnętrzne kalendarze

Administratorzy grupy mogą wyświetlać wydarzenia z zewnętrznych kalendarzy (takich jak współdzielony Kalendarz Google, rezerwacje sali czy kanały ze świętami państwowymi) obok pracy w Loomio w kalendarzu grupy i kalendarzu w panelu.

Wybierz **Zewnętrzne kalendarze** na pasku narzędzi kalendarza, nadaj kanałowi nazwę i kolor oraz wklej link `.ics` zaczynający się od `https://` lub `webcal://`.

![Zarządzanie zewnętrznymi kalendarzami](group_calendar_external.png)

- Zewnętrzne kalendarze odświeżają się automatycznie w tle co 30 minut, a administratorzy mogą w dowolnym momencie uruchomić ręczne odświeżenie.
- Adresy URL kanałów często zawierają prywatne tokeny, dlatego są widoczne tylko dla administratorów grupy. Zwykli członkowie widzą nazwę kalendarza i jego wydarzenia.
- Wydarzenia z zewnętrznych kalendarzy są tylko do odczytu w interfejsie kalendarza Loomio i nigdy nie są ponownie eksportowane w wychodzącym kanale subskrypcji `.ics` Twojej grupy.

<!-- translation-section: privacy-and-updates -->

## Prywatność i aktualizacje

Zachowaj swój osobisty link subskrypcji kalendarza w tajemnicy: każda osoba posiadająca ten link może odczytać eksportowane w nim szczegóły kalendarza, w tym dostawca Twojego kalendarza. Kanał zawiera tylko te pozycje, do których masz obecnie dostęp w tej grupie, i pomija adresy e-mail uczestników, głosy oraz treść dyskusji.

Możesz zresetować swój link w dowolnym momencie w oknie **Powiadomienia**. Stary link natychmiast przestaje działać i konieczne będzie ponowne zasubskrybowanie nowego linku. Opuszczenie grupy, utrata dostępu lub wyłączenie Kalendarza zatrzymuje przyszłe pobieranie kanału; kopie już zapisane w pamięci podręcznej aplikacji kalendarza mogą tam pozostać do czasu ich usunięcia.

Twoja aplikacja kalendarza decyduje o tym, jak często odświeża subskrybowane kanały, dlatego pojawienie się zmian może zająć trochę czasu. W przypadku pilnych aktualizacji nadal polegaj na zaproszeniach na wydarzenia i powiadomieniach Loomio.
