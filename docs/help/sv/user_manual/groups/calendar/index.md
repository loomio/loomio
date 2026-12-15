---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: f0baafe4158f6cd2
  subscribe: 546e50f9f7b65c79
  privacy-and-updates: 579ed78027fd236e
  views: fb6c71581febeec7
  dashboard-calendar: 6bff19614ae1be50
  external-calendars: afb6e839c316caf1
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

# Gruppkalender

Fliken **Kalender** samlar din grupps kommande evenemang, sista datum för röstning, datum för uppföljning av slutsatser och eventuella externa kalendrar som dina gruppadmins ansluter. Öppna valfri Loomio-post för att hoppa direkt till den omröstningen eller slutsatsen.

![Gruppkalender i månadsvy](group_calendar.png)

Kalender är avstängd som standard så att grupper som inte behöver den behåller ett enklare gränssnitt. Gruppadmins kan slå på den när som helst under **Inställningar → Funktioner** (se [Gruppinställningar](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalendervyer och att skapa evenemang

Växla mellan vyerna **Månad**, **Vecka**, **Dag**, **År** och **Kommande** från verktygsfältet.

- **Månad, Vecka och Dag** visar tidsbestämda poster och heldagsposter i din personliga tidszon.
- **År** visar alla 12 månader samtidigt med färgade prickar på dagar som har poster; välj valfri månad eller dag för att zooma in.
- **Kommande** listar kommande poster i kronologisk ordning.

![Gruppkalender i årsvy](group_calendar_year.png)

Medlemmar som kan starta omröstningar kan välja **Skapa evenemang** direkt från kalenderns verktygsfält för att schemalägga ett nytt [evenemang](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Översiktskalender

Om du tillhör minst en grupp med Kalender aktiverad visas även en flik **Kalender** i din **Översikt**. Den kombinerar evenemang, sista datum för röstning, datum för uppföljning av slutsatser och anslutna externa kalendrar från alla dina aktiverade grupper i en och samma vy, märkta med gruppnamn.

![Översiktskalender för flera grupper](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Prenumerera i din kalenderapp

Välj **Prenumerera** i gruppkalendern och kopiera sedan din personliga kalenderlänk för att lägga till den som en aktiv prenumeration i din kalenderapp:

![Prenumerera på gruppkalender](group_calendar_subscribe.png)

- **Google Kalender:** På webbplatsen väljer du **Andra kalendrar → Från webbadress** och klistrar in länken.
- **Outlook:** Välj **Lägg till kalender → Prenumerera från webben** och klistra in länken.
- **Apple Kalender:** Välj **Arkiv → Ny kalenderprenumeration** och klistra in länken.

Prenumerera med länken så att framtida ändringar synkroniseras automatiskt. Om du importerar en nedladdad `.ics`-fil skapas en engångsbild som inte får uppdateringar.

Prenumerationsflödet är skrivskyddat. Dess poster länkar tillbaka till Loomio, där du kan delta i diskussioner och beslut. För att bekräfta deltagande i ett evenemang svarar du på dess kalenderinbjudan eller [röstar i evenemangets omröstning](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Externa kalendrar

Gruppadmins kan visa händelser från externa kalendrar (till exempel en delad Google Kalender, bokningar av en föreningslokal eller flöden med allmänna helgdagar) tillsammans med arbete i Loomio i grupp- och översiktskalendrarna.

Välj **Externa kalendrar** i kalenderns verktygsfält, ge flödet ett namn och en färg och klistra in en `.ics`-länk med `https://` eller `webcal://`.

![Hantera externa kalendrar](group_calendar_external.png)

- Externa kalendrar uppdateras automatiskt i bakgrunden var 30:e minut, och admins kan starta en manuell uppdatering när som helst.
- Flödesadresser innehåller ofta privata token, så de är bara synliga för gruppadmins. Vanliga medlemmar ser kalenderns namn och dess händelser.
- Händelser från externa kalendrar är skrivskyddade i Loomios kalendergränssnitt och återexporteras aldrig i din grupps utgående `.ics`-prenumerationsflöde.

<!-- translation-section: privacy-and-updates -->

## Integritet och uppdateringar

Håll din personliga kalenderprenumerationslänk privat: alla som har länken kan läsa de kalenderuppgifter den exporterar, inklusive din kalenderleverantör. Flödet innehåller bara arbete som du för närvarande har åtkomst till i den gruppen och utelämnar deltagarnas e-postadresser, röster och diskussionstexter.

Du kan återställa din länk när som helst i dialogrutan **Prenumerera**. Den gamla länken slutar fungera direkt och du behöver prenumerera igen med den nya. Om du lämnar gruppen, förlorar åtkomst eller stänger av Kalender stoppas framtida hämtning av flödet; kopior som redan har cachats av din kalenderapp kan finnas kvar där tills de tas bort.

Din kalenderapp styr hur ofta den uppdaterar prenumererade flöden, så ändringar kan ta tid att synas. Fortsätt att förlita dig på evenemangsinbjudningar och notiser i Loomio för tidskänsliga uppdateringar.
