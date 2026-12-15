---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: 5c650d3ca8857e33
  subscribe: 5b5105906969f742
  privacy-and-updates: 96d40076dbe36044
  views: 6a02d2fed986e9ee
  dashboard-calendar: 68d1c54eeae34e1f
  external-calendars: d786fafe15e9cdad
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

Fanen **Kalender** samler gruppens kommende arrangementer, stemmefrister, datoer for gjennomgang av konklusjoner og eventuelle eksterne kalendere som gruppeadmins kobler til. Åpne en Loomio-oppføring for å gå rett til den avstemningen eller konklusjonen.

![Gruppekalender i månedsvisning](group_calendar.png)

Kalender er slått av som standard slik at grupper som ikke trenger den beholder et enklere grensesnitt. Gruppeadmins kan slå den på når som helst under **Innstillinger → Funksjoner** (se [Gruppeinnstillinger](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalendervisninger og oppretting av arrangementer

Bytt mellom visningene **Måned**, **Uke**, **Dag**, **År** og **Kommende** fra verktøylinjen.

- **Måned, Uke og Dag** viser tidsfestede oppføringer og heldagsoppføringer i din personlige tidssone.
- **År** viser alle 12 månedene samtidig med fargede prikker på dager som har oppføringer; velg en måned eller dag for å zoome inn.
- **Kommende** viser kommende oppføringer kronologisk.

![Gruppekalender i årsvisning](group_calendar_year.png)

Medlemmer som kan starte avstemninger kan velge **Opprett arrangement** rett fra verktøylinjen i kalenderen for å planlegge et nytt [arrangement](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Kalender på oversikten

Hvis du tilhører minst én gruppe der Kalender er slått på, vises også en **Kalender**-fane på din **Oversikt**. Den samler arrangementer, stemmefrister, datoer for gjennomgang av konklusjoner og tilkoblede eksterne kalendere på tvers av alle gruppene dine med kalender i én visning, merket med gruppenavn.

![Oversiktskalender på tvers av grupper](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Abonner i kalenderappen din

Velg **Abonner** på gruppekalenderen, og kopier deretter din personlige kalenderlenke for å legge den til som et oppdatert abonnement i kalenderappen din:

![Abonner på gruppekalender](group_calendar_subscribe.png)

- **Google Kalender:** På nettstedet velger du **Andre kalendere → Fra nettadresse** og limer inn lenken.
- **Outlook:** Velg **Legg til kalender → Abonner fra nettet** og lim inn lenken.
- **Apple Kalender:** Velg **Arkiv → Nytt kalenderabonnement** og lim inn lenken.

Abonner ved hjelp av lenken slik at fremtidige endringer synkroniseres automatisk. Hvis du importerer en nedlastet `.ics`-fil, opprettes et engangs-øyeblikksbilde som ikke mottar oppdateringer.

Abonnementsstrømmen er skrivebeskyttet. Oppføringene lenker tilbake til Loomio, der du kan delta i diskusjoner og beslutninger. For å bekrefte deltakelse på et arrangement svarer du på kalenderinvitasjonen eller [stemmer i arrangementsavstemningen](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Eksterne kalendere

Gruppeadmins kan vise hendelser fra eksterne kalendere (for eksempel en delt Google Kalender, reservasjoner av grendehus eller offentlige helligdager) sammen med Loomio-arbeid i gruppekalenderen og på oversikten.

Velg **Eksterne kalendere** fra verktøylinjen i kalenderen, gi strømmen et navn og en farge, og lim inn en `https://`- eller `webcal://`-lenke til en `.ics`-fil.

![Administrer eksterne kalendere](group_calendar_external.png)

- Eksterne kalendere oppdateres automatisk i bakgrunnen hvert 30. minutt, og admins kan starte en manuell oppdatering når som helst.
- Nettadresser til strømmer inneholder ofte private nøkler, så de er bare synlige for gruppeadmins. Vanlige medlemmer ser kalendernavnet og hendelsene.
- Hendelser fra eksterne kalendere er skrivebeskyttede i Loomios kalendervisning og eksporteres aldri videre i gruppens utgående `.ics`-abonnementsstrøm.

<!-- translation-section: privacy-and-updates -->

## Personvern og oppdateringer

Hold din personlige lenke for kalenderabonnement privat: alle med lenken kan lese kalenderdetaljene den eksporterer, inkludert kalenderleverandøren din. Strømmen inneholder bare arbeid du for øyeblikket har tilgang til i den gruppen, og utelater e-postadresser til deltakere, stemmer og brødtekst i diskusjoner.

Du kan tilbakestille lenken når som helst fra dialogboksen **Abonner**. Den gamle lenken slutter å virke umiddelbart, og du må abonnere på nytt med den nye. Hvis du forlater gruppen, mister tilgangen eller slår av Kalender, stopper fremtidig henting av strømmen; kopier som allerede er bufret i kalenderappen din kan bli liggende der til de fjernes.

Kalenderappen din styrer hvor ofte den oppdaterer abonnerte strømmer, så det kan ta tid før endringer vises. Fortsett å bruke arrangementsinvitasjoner og varsler i Loomio for tidssensitive oppdateringer.
