---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: a3bc7b59a5bf4051
  schedule: 62ddf87a75253b63
  attendance: 403e466a90d76cbd
  changes: 885a17b7b558cf02
title: Evenement-RSVP
title_source: f9d5e50989eec0cc
title_generated: 5a83ab1b8dff00d5
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Evenementen

Gebruik **Evenement-RSVP** om een evenement te plannen en te bevestigen wie er komt. Evenementen bieden uitgebreide agenda-integratie: genodigden ontvangen standaard agendauitnodigingen (`.ics`) en kunnen rechtstreeks vanuit hun agenda-app aanvaarden, als voorlopig markeren of weigeren — of in Loomio reageren met **Gaat**, **Misschien** of **Niet aanwezig**.

Kies **Evenement-RSVP** bij het starten van een peiling, kies **Evenement aanmaken** vanuit de [groeps- of dashboardagenda](/en/user_manual/groups/calendar), of kies **Evenement aanmaken** bij een [conclusie van een tijdpeiling](/en/user_manual/polls/meeting_polls#share-an-outcome). Een tijdpeiling vindt het beste tijdstip; een Evenement vraagt mensen om hun aanwezigheid op het gekozen tijdstip te bevestigen.

<!-- translation-section: schedule -->

## Een evenement plannen

![Een evenement plannen](event_form.png)

Geef het Evenement een titel, begin- en eindtijd, en een locatie of vergaderlink. Kies de tijdzone van het evenement, of selecteer **Hele dag** voor een evenement dat een of meer hele dagen duurt. Stel een reactiedeadline in; standaard sluit de aanwezigheidsregistratie wanneer het evenement begint.

Evenementen gebruiken dezelfde rechten als andere peilingen. Mensen die peilingen kunnen starten, kunnen Evenementen aanmaken, en threadadmins kunnen ze bewerken of annuleren. Aanwezigheidsreacties staan op naam en hebben gelijk gewicht.

<!-- translation-section: attendance -->

## Aanwezigheid bevestigen en reageren via agenda

![Aanwezigheid bevestigen bij een Evenement-peiling](event_attendance.png)

Nodig mensen uit met de kiezersinstellingen van het Evenement. Elke genodigde ontvangt een standaard agendauitnodiging die werkt met Google Calendar, Apple Calendar (iCloud), Outlook en Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho en andere agenda-apps die e-mailreacties ondersteunen (iMIP).

Wanneer iemand in zijn of haar agenda-app reageert, registreert Loomio automatisch de stem:

- **Aanvaarden** registreert **Gaat**.
- **Voorlopig / Misschien** registreert **Misschien**.
- **Weigeren** registreert **Niet aanwezig**.

Mensen kunnen ook rechtstreeks in Loomio reageren of hun reactie wijzigen met de opties **Gaat**, **Misschien** en **Niet aanwezig**. Als een agenda-app geen e-mailreacties verstuurt, gebruik dan de link in de uitnodiging om in Loomio te reageren.

**Geen reactie** betekent dat Loomio geen aanwezigheidsreactie van die persoon heeft. Het geeft niet aan of diegene de uitnodiging heeft ontvangen of gelezen. Informatie over e-mailbezorging staat los van aanwezigheid.

Aanwezigheid wordt weergegeven als drie groepen — **Gaat**, **Misschien** en **Niet aanwezig** — die elk een aantal en avatars van deelnemers tonen, met namen wanneer je eroverheen beweegt of ze focust. Kies **Meer tonen** om extra avatars te laden voor grotere groepen. **Geen reactie** wordt apart daaronder weergegeven.

<!-- translation-section: changes -->

## Een evenement wijzigen of annuleren

Als je de titel, locatie, details of planning van het evenement bewerkt, worden bijgewerkte agendauitnodigingen gestuurd naar iedereen die er eerder een heeft ontvangen, waardoor de afspraak in hun agenda-app wordt bijgewerkt. Een wijziging van de begin- of eindtijd vraagt om nieuwe aanwezigheidsbevestigingen.

Kies **Evenement annuleren** om het evenement te annuleren en agenda-annuleringen te versturen, zodat het evenement als geannuleerd wordt gemarkeerd in de agenda's van genodigden. Door de aanwezigheidsregistratie vroegtijdig te sluiten stoppen de reacties, terwijl het evenement gepland blijft.

Als je je e-mailadres in Loomio wijzigt, worden je persoonlijke adressen voor agendauitnodigingen automatisch vernieuwd, zodat reacties blijven overeenkomen met je huidige e-mailadres.

Evenementen verschijnen ook op de [groeps- en dashboardagenda's](/en/user_manual/groups/calendar). Door zich op een groepsagenda te abonneren kunnen mensen aankomend werk volgen; ze reageren nog steeds op elk Evenement (in Loomio of via de agendauitnodiging) om hun aanwezigheid te bevestigen.
