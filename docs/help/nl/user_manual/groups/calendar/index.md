---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: b5fe1f0e8a1791ea
  subscribe: decf84764d344cb9
  privacy-and-updates: 298b806339141575
  views: 722353c4607dcde6
  dashboard-calendar: da7b6adb8e133834
  external-calendars: cb59cadc2f74cb07
title: Agenda
title_source: d5d0a30b517e3bea
title_generated: 0fdf485f5bfd3762
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Groepsagenda

Het tabblad **Agenda** brengt de aankomende evenementen van je groep, stemdeadlines, herzieningsdatums van conclusies en alle externe agenda's die je groepsadmins koppelen samen. Open een Loomio-item om direct naar die peiling of conclusie te gaan.

![Groepsagenda in maandweergave](group_calendar.png)

Agenda staat standaard uit, zodat groepen die het niet nodig hebben een eenvoudigere interface houden. Groepsadmins kunnen het op elk moment inschakelen onder **Instellingen → Functies** (zie [Groepsinstellingen](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Agendaweergaven en evenementen aanmaken

Schakel via de werkbalk tussen de weergaven **Maand**, **Week**, **Dag**, **Jaar** en **Aankomend**.

- **Maand, Week en Dag** tonen items met een tijdstip en items die de hele dag duren in je persoonlijke tijdzone.
- **Jaar** toont alle 12 maanden tegelijk met gekleurde stippen op dagen met items; selecteer een maand of dag om in te zoomen.
- **Aankomend** geeft aankomende items chronologisch weer.

![Groepsagenda in jaarweergave](group_calendar_year.png)

Leden die peilingen kunnen starten, kunnen rechtstreeks vanuit de werkbalk van de agenda **Evenement aanmaken** kiezen om een nieuw [evenement](/en/user_manual/polls/events) in te plannen.

<!-- translation-section: dashboard-calendar -->

## Dashboardagenda

Als je lid bent van minstens één groep waarin Agenda is ingeschakeld, verschijnt er ook een tabblad **Agenda** op je **Dashboard**. Dit combineert evenementen, stemdeadlines, herzieningsdatums van conclusies en gekoppelde externe agenda's van al je ingeschakelde groepen in één weergave, gelabeld op groepsnaam.

![Dashboardagenda over groepen heen](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Abonneren in je agenda-app

Kies **Inschrijven** in de groepsagenda en kopieer daarna je persoonlijke agendalink om deze als live abonnement toe te voegen in je agenda-app:

![Abonneren op groepsagenda](group_calendar_subscribe.png)

- **Google Agenda:** Kies op de website **Andere agenda's → Via URL** en plak de link.
- **Outlook:** Kies **Agenda toevoegen → Abonneren via internet** en plak de link.
- **Apple Agenda:** Kies **Archief → Nieuw agenda-abonnement** en plak de link.

Abonneer je via de link zodat toekomstige wijzigingen automatisch worden gesynchroniseerd. Het importeren van een gedownload `.ics`-bestand maakt een eenmalige momentopname die geen updates ontvangt.

De abonnementsfeed is alleen-lezen. De items verwijzen terug naar Loomio, waar je kunt deelnemen aan discussies en besluiten. Om je aanwezigheid bij een evenement te bevestigen, reageer je op de agenda-uitnodiging of [stem je in de evenementpeiling](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Externe agenda's

Groepsadmins kunnen evenementen uit externe agenda's (zoals een gedeelde Google Agenda, reserveringen van een buurthuis of feeds met feestdagen) naast Loomio-werk weergeven in de groeps- en dashboardagenda.

Kies **Externe agenda's** in de werkbalk van de agenda, geef de feed een naam en kleur en plak een `https://`- of `webcal://`-link naar een `.ics`-bestand.

![Externe agenda's beheren](group_calendar_external.png)

- Externe agenda's worden elke 30 minuten automatisch op de achtergrond vernieuwd, en admins kunnen op elk moment handmatig vernieuwen.
- Feed-URL's bevatten vaak privétokens en zijn daarom alleen zichtbaar voor groepsadmins. Gewone leden zien de naam van de agenda en de bijbehorende evenementen.
- Evenementen uit externe agenda's zijn alleen-lezen in de agenda-interface van Loomio en worden nooit opnieuw geëxporteerd in de uitgaande `.ics`-abonnementsfeed van je groep.

<!-- translation-section: privacy-and-updates -->

## Privacy en updates

Houd je persoonlijke agenda-abonnementslink privé: iedereen met de link kan de geëxporteerde agendagegevens lezen, inclusief je agendaprovider. De feed bevat alleen werk waartoe je op dat moment toegang hebt in die groep en laat e-mailadressen van deelnemers, stemmen en de tekst van discussies weg.

Je kunt je link op elk moment resetten via het venster **Inschrijven**. De oude link werkt direct niet meer en je moet je opnieuw abonneren met de nieuwe link. Als je de groep verlaat, je toegang verliest of Agenda uitschakelt, stopt het ophalen van toekomstige feedgegevens; kopieën die al door je agenda-app zijn opgeslagen, kunnen daar blijven staan totdat ze worden verwijderd.

Je agenda-app bepaalt hoe vaak geabonneerde feeds worden vernieuwd, dus het kan even duren voordat wijzigingen zichtbaar zijn. Blijf vertrouwen op evenementuitnodigingen en Loomio-meldingen voor tijdgevoelige updates.
