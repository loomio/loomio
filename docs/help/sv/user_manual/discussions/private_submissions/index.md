---
sections:
  introduction: 4ec7d13335b07a50
  enable-private-submissions: 013e00c5ac4d7a7e
  set-up-a-private-submission-process: cb0361b8044af3e3
  make-a-submission: 6569e9bec0df508c
  review-submissions: 267be9e3c705c196
generated:
  introduction: b80f2b32b2fa3f01
  enable-private-submissions: 81b1d7f64e3009e2
  set-up-a-private-submission-process: 6697628d198673c4
  make-a-submission: fea0b22836bf8f59
  review-submissions: fe36779ac679f740
title: Samla in privata ärenden
title_source: e82ab76916d594f4
title_generated: 3186fa1d84013962
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/discussions/private_submissions/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Samla in privata ärenden

Använd en stängd grupp för att samla in privata ärenden från personer utanför gruppen. Varje ärende blir en separat diskussion där den som skickat in ärendet och granskningsgruppen kan utbyta information, ställa frågor och dokumentera ett beslut. Den som skickar in ett ärende kan inte se andra privata diskussioner eller ärenden i gruppen.

Det här passar bra för nomineringar när uppgifter om kandidaterna eller listan över nominerade måste hållas privata under urvalet. En person kan nominera sig själv eller någon annan till ett val, en kommitté eller en styrelsepost, medan urvalsgruppen granskar varje nominering i en egen tråd.

Andra vanliga användningsområden är:

- Klagomål, rapporter om övergrepp eller missförhållanden, säkerhetsfrågor och incidentrapporter
- Överklaganden och begäran om omprövning av beslut i enskilda ärenden
- Begäran om medling, konfliktlösning eller personligt stöd
- Ansökningar med personliga eller ekonomiska uppgifter eller uppgifter om behörighet, till exempel ansökningar om ekonomiskt stöd eller stipendier
- Slutna anbud eller anbudssvar som måste hållas privata under bedömningen

De som skickar in ärenden kan inte se varandras ärenden, men processen är inte anonym. Den som skickar in ett ärende behöver ett användarkonto, och varje medlem i den stängda gruppen kan se alla ärenden. Kontrollera vilka som är medlemmar i gruppen innan du använder den för känsliga uppgifter.

<!-- translation-section: enable-private-submissions -->

## Aktivera privata inlämningar

Du måste vara gruppadmin i den grupp eller undergrupp där du vill samla in inlämningar.

1. Öppna gruppen.
2. Öppna **Inställningar** och välj sedan **Redigera gruppinställningar**.
3. Öppna **Behörigheter**.
4. Aktivera **Icke-medlemmar kan starta diskussioner**.
5. Spara gruppinställningarna.

![Fliken Behörigheter i gruppinställningarna, med Icke-medlemmar kan starta diskussioner markerat](non_members_can_start_discussions.png)

Det här alternativet visas bara för grupper med inställningen **Öppen** eller **Stängd**, inte **Hemlig**. Om du inte ser det öppnar du **Integritet** i gruppinställningarna, ställer in **Gruppens integritet** på **Stängd** (rekommenderas för privata inlämningar) eller **Öppen** och går tillbaka till **Behörigheter**.

Att aktivera den här behörigheten gör inte gruppens diskussioner offentliga. En person som inte är medlem kan starta en diskussion och få tillgång till den tråden som gäst, men kan inte se andra privata diskussioner i gruppen.

<!-- translation-section: set-up-a-private-submission-process -->

## Skapa en process för privata ärenden

1. Skapa en särskild undergrupp för ärenden och ställ in dess integritet på **Stängd**. En undergrupp håller ärendena åtskilda från huvudgruppens övriga arbete.
2. Lägg till granskningsgruppen eller urvalsgruppen som medlemmar i undergruppen. Varje medlem i undergruppen kan se alla ärenden, så lägg bara till personer som behöver tillgång.
3. Skapa en eller flera [diskussionsmallar](/en/user_manual/discussions/templates) i undergruppen med de frågor och uppgifter som den som skickar in ett ärende ska besvara och lämna.
4. Ställ in medlemskap på **Endast med inbjudan** om de som skickar in ärenden inte ska kunna ansöka om att gå med i undergruppen.
5. [Aktivera privata ärenden](#enable-private-submissions) i undergruppens behörigheter.
6. Testa flödet med ett konto som inte är medlem i undergruppen.
7. Dela undergruppens sida med dem som ska skicka in ärenden. De måste logga in på ett användarkonto innan de skickar in ett ärende.

<!-- translation-section: make-a-submission -->

## Skicka in ett ärende

Den som vill skicka in ett ärende öppnar undergruppen och väljer **Ny tråd**. Loomio visar undergruppens diskussionsmallar. Personen väljer rätt mall, besvarar frågorna och startar diskussionen.

![Vy för icke-medlemmar i den stängda undergruppen Youth Scholarships, med knappen Ny tråd och utan privata ärenden från andra sökande](non_member_submission_view.png)

Diskussionen tillhör undergruppen, och Loomio lägger till den som skickat in ärendet som gäst i tråden, inte som medlem i undergruppen. Personen kan delta i sin egen tråd tillsammans med granskningsgruppen, men kan inte se andra privata diskussioner eller ärenden i undergruppen.

<!-- translation-section: review-submissions -->

## Granska ärenden

Undergruppens medlemmar kan se alla ärendetrådar i undergruppen. De kan ställa följdfrågor och använda kommentarer, omröstningar eller andra verktyg för att slutföra granskningen.

Om någon annan behöver ge sin syn på ärendet kan en medlem i undergruppen med rätt behörighet bjuda in personen till tråden. När någon har skickat in en nominering kan urvalsgruppen till exempel bjuda in den nominerade till tråden. Den inbjudna personen deltar som gäst utan att få tillgång till andra privata diskussioner i undergruppen.

Inaktivera **Icke-medlemmar kan starta diskussioner** när tiden för att skicka in ärenden är slut. Befintliga ärendetrådar och gästers tillgång påverkas inte.
