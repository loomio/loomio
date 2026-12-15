---
sections:
  introduction: 5fa6e31316cc8770
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: eefdc27dd8068b92
  schedule: 986736641b1fd07c
  attendance: acf80fdea22810af
  changes: e825f779b8b4784b
title: Termine
title_source: 8d14f6e72de8f18a
title_generated: b047659c7285e08d
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Termine

Verwende einen **Termin**, um eine Veranstaltung zu planen und zu bestätigen, wer kommt. Termine bieten eine vollwertige Kalenderintegration: Eingeladene erhalten standardmäßige Kalendereinladungen (`.ics`) und können direkt in ihrer Kalender-App akzeptieren, als vorläufig markieren oder ablehnen – oder in Loomio mit **Zusage**, **Vielleicht** oder **Nimmt nicht teil** antworten.

Wähle **Termin**, wenn du eine Abstimmung startest, wähle **Termin erstellen** im [Gruppen- oder Übersichtskalender](/en/user_manual/groups/calendar) oder wähle **Termin erstellen** im [Fazit einer Terminfindung](/en/user_manual/polls/meeting_polls#share-an-outcome). Eine Terminfindung ermittelt den besten Zeitpunkt; ein Termin bittet um verbindliche Rückmeldung zur Teilnahme am gewählten Zeitpunkt.

<!-- translation-section: schedule -->

## Einen Termin planen

![Einen Termin planen](event_form.png)

Gib dem Termin einen Titel, eine Start- und Endzeit sowie einen Ort oder einen Meeting-Link. Wähle die Zeitzone des Termins oder aktiviere **Ganztägig** für einen Termin, der einen oder mehrere ganze Tage dauert. Lege eine Antwortfrist fest; standardmäßig wird die Rückmeldung beendet, sobald der Termin beginnt.

Für Termine gelten dieselben Berechtigungen wie für andere Abstimmungen. Wer Abstimmungen starten darf, kann auch Termine erstellen, und Thread-Admins können sie bearbeiten oder absagen. Rückmeldungen zur Teilnahme sind namentlich und gleichgewichtet.

<!-- translation-section: attendance -->

## Teilnahme bestätigen und Kalender-RSVP

![Teilnahme bei einer Termin-Abstimmung bestätigen](event_attendance.png)

Lade Personen über die Einstellungen für Abstimmende des Termins ein. Jede eingeladene Person erhält eine standardmäßige Kalendereinladung, die mit Google Kalender, Apple Kalender (iCloud), Outlook und Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho sowie anderen Kalender-Apps funktioniert, die E-Mail-Antworten (iMIP) unterstützen.

Wenn jemand in der eigenen Kalender-App antwortet, erfasst Loomio die Stimme automatisch:

- **Akzeptieren** erfasst **Zusage**.
- **Vorläufig / Vielleicht** erfasst **Vielleicht**.
- **Ablehnen** erfasst **Nimmt nicht teil**.

Teilnehmende können auch direkt in Loomio über die Optionen **Zusage**, **Vielleicht** und **Nimmt nicht teil** antworten oder ihre Antwort ändern. Falls eine Kalender-App keine E-Mail-Antworten sendet, nutze den Link in der Einladung, um in Loomio zu antworten.

**Keine Antwort** bedeutet, dass Loomio keine Rückmeldung dieser Person vorliegt. Es sagt nicht aus, ob die Einladung empfangen oder gelesen wurde. Informationen zur E-Mail-Zustellung sind von der Teilnahme getrennt.

Die Rückmeldungen erscheinen in drei Gruppen – **Zusage**, **Vielleicht** und **Nimmt nicht teil** – und zeigen jeweils die Anzahl sowie die Avatare der Teilnehmenden an; die Namen erscheinen beim Bewegen des Mauszeigers darüber oder beim Fokussieren. Wähle **Mehr anzeigen**, um bei größeren Gruppen weitere Avatare zu laden. **Keine Antwort** erscheint separat darunter.

<!-- translation-section: changes -->

## Einen Termin ändern oder absagen

Wenn du den Titel, den Ort, die Details oder den Zeitplan des Termins bearbeitest, erhalten alle Personen, die zuvor eine Kalendereinladung bekommen haben, eine aktualisierte Einladung, die den Eintrag in ihrer Kalender-App aktualisiert. Eine Änderung der Start- oder Endzeit fordert neue Teilnahmebestätigungen an.

Wähle **Termin absagen**, um den Termin abzusagen und Kalenderabsagen zu versenden, sodass der Termin in den Kalendern der Eingeladenen als abgesagt markiert wird. Wenn du die Rückmeldung vorzeitig beendest, sind keine weiteren Antworten mehr möglich, der Termin bleibt jedoch bestehen.

Wenn du deine E-Mail-Adresse in Loomio änderst, werden deine persönlichen Adressen für Kalendereinladungen automatisch erneuert, sodass Antworten weiterhin deiner aktuellen E-Mail-Adresse zugeordnet werden.

Termine erscheinen auch in den [Gruppen- und Übersichtskalendern](/en/user_manual/groups/calendar). Wer einen Gruppenkalender abonniert, behält anstehende Termine im Blick, antwortet aber weiterhin auf jeden einzelnen Termin (in Loomio oder über die Kalendereinladung), um die Teilnahme zu bestätigen.
