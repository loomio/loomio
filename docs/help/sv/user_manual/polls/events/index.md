---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: b68b09dff52f089c
  schedule: c413d8b91e6e8fb0
  attendance: b3ca0aac33b3d0d1
  changes: 2f26cf0b695b1061
title: O.s.a. för händelse
title_source: f9d5e50989eec0cc
title_generated: 3ce4158ba72d7fef
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Händelser

Använd **O.s.a. för händelse** för att schemalägga en händelse och bekräfta vilka som kommer. Händelser har fullständig kalenderintegration: inbjudna får vanliga kalenderinbjudningar (`.ics`) och kan tacka ja, markera preliminärt eller tacka nej direkt i sin kalenderapp – eller svara i Loomio med **Kommer**, **Kanske** eller **Deltar inte**.

Välj **O.s.a. för händelse** när du startar en omröstning, välj **Skapa händelse** i [grupp- eller översiktskalendern](/en/user_manual/groups/calendar), eller välj **Skapa händelse** på en [slutsats för en tidsomröstning](/en/user_manual/polls/meeting_polls#share-an-outcome). En tidsomröstning hittar den bästa tiden; en händelse ber personer att bekräfta sitt deltagande vid den valda tiden.

<!-- translation-section: schedule -->

## Schemalägg en händelse

![Schemalägg en händelse](event_form.png)

Ge händelsen en titel, start- och sluttid samt en plats eller möteslänk. Välj händelsens tidszon, eller markera **Hela dagen** för en händelse som pågår en eller flera hela dagar. Ange en svarsfrist; som standard stänger deltagandesvaren när händelsen börjar.

Händelser använder samma behörigheter som andra omröstningar. Personer som kan starta omröstningar kan skapa händelser, och trådadministratörer kan redigera eller ställa in dem. Deltagandesvar visas med namn och har lika vikt.

<!-- translation-section: attendance -->

## Bekräfta deltagande och kalendersvar

![Bekräfta deltagande i en händelseomröstning](event_attendance.png)

Bjud in personer med hjälp av händelsens väljarkontroller. Varje inbjuden person får en vanlig kalenderinbjudan som fungerar med Google Kalender, Apple Kalender (iCloud), Outlook och Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho och andra kalenderappar som stöder e-postsvar (iMIP).

När någon svarar i sin kalenderapp registrerar Loomio automatiskt deras röst:

- **Acceptera** registrerar **Kommer**.
- **Preliminärt / Kanske** registrerar **Kanske**.
- **Nedgång** registrerar **Deltar inte**.

Personer kan också svara eller ändra sitt svar direkt i Loomio med alternativen **Kommer**, **Kanske** och **Deltar inte**. Om en kalenderapp inte skickar e-postsvar använder du länken i inbjudan för att svara i Loomio.

**Inget svar** betyder att Loomio inte har något deltagandesvar från den personen. Det visar inte om personen har tagit emot eller läst inbjudan. Information om e-postleverans är separat från deltagande.

Deltagandet visas som tre grupper – **Kommer**, **Kanske** och **Deltar inte** – där varje grupp visar ett antal och deltagaravatarer, med namn när du för muspekaren över eller fokuserar på dem. Välj **Visa fler** för att ladda fler avatarer för större grupper. **Inget svar** visas separat nedanför.

<!-- translation-section: changes -->

## Ändra eller ställ in en händelse

Om du redigerar händelsens titel, plats, detaljer eller schema skickas uppdaterade kalenderinbjudningar till alla som tidigare har fått en, vilket uppdaterar posten i deras kalenderapp. En ändring av start- eller sluttiden begär nya bekräftelser av deltagande.

Välj **Ställ in händelse** för att ställa in händelsen och skicka kalenderavbokningar så att händelsen markeras som inställd i de inbjudnas kalendrar. Om du stänger deltagandesvaren i förtid avslutas svaren medan händelsen förblir schemalagd.

Om du ändrar din e-postadress i Loomio roteras dina personliga adresser för kalenderinbjudningar automatiskt så att svar fortsätter att kopplas till din aktuella e-postadress.

Händelser visas också i [grupp- och översiktskalendrarna](/en/user_manual/groups/calendar). Genom att prenumerera på en gruppkalender kan personer följa kommande arbete; de svarar fortfarande på varje händelse (i Loomio eller via dess kalenderinbjudan) för att bekräfta sitt deltagande.
