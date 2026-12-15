---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: d6405de5d4e22ace
  subscribe: dafd6ce28d4a1423
  privacy-and-updates: 4ad57e16259c4399
  views: f12d0bfef340e7a0
  dashboard-calendar: 76ceaf41c25c40e4
  external-calendars: 0be0922b14ec6302
title: Kalender
title_source: d5d0a30b517e3bea
title_generated: 36f1504f51182fee
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Gruppenkalender

Der Tab **Kalender** vereint die anstehenden Veranstaltungen deiner Gruppe, Abstimmungsfristen, Überprüfungstermine für Fazits sowie alle externen Kalender, die deine Gruppen-Admins verknüpfen. Öffne einen beliebigen Loomio-Eintrag, um direkt zu dieser Abstimmung oder diesem Fazit zu springen.

![Gruppenkalender in der Monatsansicht](group_calendar.png)

Der Kalender ist standardmäßig deaktiviert, damit Gruppen, die ihn nicht benötigen, eine einfachere Oberfläche behalten. Gruppen-Admins können ihn jederzeit unter **Einstellungen → Funktionen** aktivieren (siehe [Gruppeneinstellungen](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalenderansichten und Veranstaltungen erstellen

Wechsle über die Symbolleiste zwischen den Ansichten **Monat**, **Woche**, **Tag**, **Jahr** und **Anstehend**.

- **Monat, Woche und Tag** zeigen zeitlich festgelegte und ganztägige Einträge in deiner persönlichen Zeitzone an.
- **Jahr** zeigt alle 12 Monate gleichzeitig mit farbigen Punkten an Tagen mit Einträgen; wähle einen beliebigen Monat oder Tag aus, um hineinzuzoomen.
- **Anstehend** listet anstehende Einträge chronologisch auf.

![Gruppenkalender in der Jahresansicht](group_calendar_year.png)

Mitglieder, die Abstimmungen starten können, können direkt in der Kalender-Symbolleiste **Veranstaltung erstellen** wählen, um eine neue [Veranstaltung](/en/user_manual/polls/events) zu planen.

<!-- translation-section: dashboard-calendar -->

## Kalender in der Übersicht

Wenn du mindestens einer Gruppe mit aktiviertem Kalender angehörst, erscheint auch in deiner **Übersicht** ein Tab **Kalender**. Er vereint Veranstaltungen, Abstimmungsfristen, Überprüfungstermine für Fazits und verknüpfte externe Kalender aus allen deinen Gruppen mit aktiviertem Kalender in einer Ansicht, jeweils mit dem Gruppennamen gekennzeichnet.

![Kalender in der Übersicht über mehrere Gruppen](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## In deiner Kalender-App abonnieren

Wähle im Gruppenkalender **Benachrichtigungen aktivieren** und kopiere dann deinen persönlichen Kalender-Link, um ihn als Live-Abonnement in deiner Kalender-App hinzuzufügen:

![Gruppenkalender abonnieren](group_calendar_subscribe.png)

- **Google Kalender:** Wähle auf der Website **Weitere Kalender → Per URL** und füge den Link ein.
- **Outlook:** Wähle **Kalender hinzufügen → Aus dem Web abonnieren** und füge den Link ein.
- **Apple Kalender:** Wähle **Ablage → Neues Kalenderabonnement** und füge den Link ein.

Abonniere den Kalender über den Link, damit künftige Änderungen automatisch synchronisiert werden. Beim Importieren einer heruntergeladenen `.ics`-Datei entsteht eine einmalige Momentaufnahme, die keine Aktualisierungen erhält.

Der Abonnement-Feed ist schreibgeschützt. Die Einträge verlinken zurück zu Loomio, wo du dich an Diskussionen und Entscheidungen beteiligen kannst. Um deine Teilnahme an einer Veranstaltung zu bestätigen, antworte auf die Kalendereinladung oder [stimme in der Veranstaltungsabstimmung ab](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Externe Kalender

Gruppen-Admins können Termine aus externen Kalendern (wie einem geteilten Google Kalender, Raumbelegungen oder Feiertags-Feeds) neben der Arbeit in Loomio im Gruppenkalender und im Kalender der Übersicht anzeigen.

Wähle in der Kalender-Symbolleiste **Externe Kalender**, vergib einen Namen und eine Farbe für den Feed und füge einen `https://`- oder `webcal://`-Link zu einer `.ics`-Datei ein.

![Externe Kalender verwalten](group_calendar_external.png)

- Externe Kalender werden alle 30 Minuten automatisch im Hintergrund aktualisiert, und Admins können jederzeit eine manuelle Aktualisierung auslösen.
- Feed-URLs enthalten oft private Token und sind daher nur für Gruppen-Admins sichtbar. Reguläre Mitglieder sehen den Kalendernamen und dessen Termine.
- Termine aus externen Kalendern sind in der Kalenderoberfläche von Loomio schreibgeschützt und werden niemals im ausgehenden `.ics`-Abonnement-Feed deiner Gruppe weiterexportiert.

<!-- translation-section: privacy-and-updates -->

## Datenschutz und Aktualisierungen

Behandle deinen persönlichen Kalender-Abonnement-Link vertraulich: Alle, die den Link haben, können die exportierten Kalenderdetails lesen, einschließlich deines Kalenderanbieters. Der Feed enthält nur Inhalte, auf die du in dieser Gruppe aktuell zugreifen kannst, und lässt E-Mail-Adressen von Teilnehmenden, Stimmen und Diskussionstexte weg.

Du kannst deinen Link jederzeit im Dialog **Benachrichtigungen aktivieren** zurücksetzen. Der alte Link funktioniert sofort nicht mehr und du musst den Kalender mit dem neuen Link erneut abonnieren. Wenn du die Gruppe verlässt, den Zugriff verlierst oder den Kalender deaktivierst, werden keine weiteren Feed-Daten abgerufen; bereits von deiner Kalender-App zwischengespeicherte Kopien können dort verbleiben, bis sie entfernt werden.

Deine Kalender-App steuert, wie oft abonnierte Feeds aktualisiert werden, sodass es eine Weile dauern kann, bis Änderungen erscheinen. Verlasse dich für zeitkritische Aktualisierungen weiterhin auf Veranstaltungseinladungen und Loomio-Benachrichtigungen.
