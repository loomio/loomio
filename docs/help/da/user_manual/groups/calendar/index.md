---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: ce76ca8a37f6f6e4
  subscribe: 77ec7e9f5e8ee3ba
  privacy-and-updates: 69a64dfa06c44cd6
  views: 179d3d0dec95835e
  dashboard-calendar: bf4f1cdac23b2b2c
  external-calendars: b6206e500cd1a76f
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

# Gruppekalender

Fanen **Kalender** samler din gruppes kommende begivenheder, afstemningsfrister, datoer for gennemgang af konklusioner samt eventuelle eksterne kalendere, som dine gruppeadmins forbinder. Åbn enhver post i Loomio for at hoppe direkte til den pågældende afstemning eller konklusion.

![Gruppekalender i månedsvisning](group_calendar.png)

Kalender er slået fra som standard, så grupper, der ikke har brug for den, beholder en enklere brugerflade. Gruppeadmins kan slå den til når som helst under **Indstillinger → Funktioner** (se [Gruppeindstillinger](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalendervisninger og oprettelse af begivenheder

Skift mellem visningerne **Måned**, **Uge**, **Dag**, **År** og **Kommende** fra værktøjslinjen.

- **Måned, Uge og Dag** viser tidsbestemte poster og heldagsposter i din personlige tidszone.
- **År** viser alle 12 måneder på én gang med farvede prikker på dage med poster; vælg en måned eller dag for at zoome ind.
- **Kommende** viser kommende poster i kronologisk rækkefølge.

![Gruppekalender i årsvisning](group_calendar_year.png)

Medlemmer, der kan oprette afstemninger, kan vælge **Opret begivenhed** direkte fra kalenderens værktøjslinje for at planlægge en ny [begivenhed](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Oversigtskalender

Hvis du tilhører mindst én gruppe med Kalender aktiveret, vises fanen **Kalender** også på dit **Dashboard**. Den samler begivenheder, afstemningsfrister, datoer for gennemgang af konklusioner og forbundne eksterne kalendere på tværs af alle dine grupper med kalender aktiveret i én visning, mærket med gruppenavn.

![Oversigtskalender på tværs af grupper](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Abonnér i din kalenderapp

Vælg **Abonnér** på gruppekalenderen, og kopiér derefter dit personlige kalenderlink for at tilføje det som et live-abonnement i din kalenderapp:

![Abonnér på gruppekalender](group_calendar_subscribe.png)

- **Google Kalender:** Vælg **Andre kalendere → Fra webadresse** på websitet, og indsæt linket.
- **Outlook:** Vælg **Tilføj kalender → Abonner fra internettet**, og indsæt linket.
- **Apple Kalender:** Vælg **Arkiv → Nyt kalenderabonnement**, og indsæt linket.

Abonnér ved hjælp af linket, så fremtidige ændringer synkroniseres automatisk. Hvis du importerer en downloadet `.ics`-fil, oprettes der et øjebliksbillede, som ikke modtager opdateringer.

Abonnementsfeedet er skrivebeskyttet. Dets poster linker tilbage til Loomio, hvor du kan deltage i diskussioner og beslutninger. For at bekræfte deltagelse i en begivenhed skal du svare på dens kalenderinvitation eller [stemme i begivenhedsafstemningen](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Eksterne kalendere

Gruppeadmins kan vise begivenheder fra eksterne kalendere (såsom en delt Google Kalender, bookinger af forsamlingshus eller feeds med helligdage) side om side med Loomio-arbejde i gruppe- og oversigtskalenderen.

Vælg **Eksterne kalendere** fra kalenderens værktøjslinje, giv feedet et navn og en farve, og indsæt et `https://`- eller `webcal://`-`.ics`-link.

![Administrer eksterne kalendere](group_calendar_external.png)

- Eksterne kalendere opdateres automatisk i baggrunden hvert 30. minut, og admins kan udløse en manuel opdatering når som helst.
- Feed-URL'er indeholder ofte private tokens, så de er kun synlige for gruppeadmins. Almindelige medlemmer ser kalenderens navn og dens begivenheder.
- Begivenheder fra eksterne kalendere er skrivebeskyttede i Loomios kalendervisning og geneksporteres aldrig i din gruppes udgående `.ics`-abonnementsfeed.

<!-- translation-section: privacy-and-updates -->

## Privatliv og opdateringer

Hold dit personlige kalenderabonnementslink privat: Alle med linket kan læse de kalenderoplysninger, det eksporterer, inklusive din kalenderudbyder. Feedet indeholder kun arbejde, du i øjeblikket har adgang til i den gruppe, og udelader deltageres e-mailadresser, stemmer og indholdet af diskussioner.

Du kan nulstille dit link når som helst fra dialogen **Abonnér**. Det gamle link holder op med at virke med det samme, og du skal abonnere igen med det nye. Hvis du forlader gruppen, mister adgang eller slår Kalender fra, stopper fremtidig hentning af feedet; kopier, der allerede er gemt i cachen i din kalenderapp, kan forblive der, indtil de fjernes.

Din kalenderapp styrer, hvor ofte den opdaterer abonnerede feeds, så ændringer kan tage tid at vise sig. Fortsæt med at bruge begivenhedsinvitationer og Loomio-notifikationer til tidskritiske opdateringer.
