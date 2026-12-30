---
sections:
  introduction: d7b020cbed90ea35
  open-invite-people: 14c56fa23c82d320
  choose-an-audience: 2566d18a119bc261
  check-your-recipients: d0c0086f072a82c9
  invite-by-name-or-email: 2d5b006d863d7491
  guest-access: 542a733af0be1ca3
  send-invitations-and-notifications: 9a2b42b6479c7241
  manage-thread-members: 30d7c1bf9ac4ab84
generated:
  introduction: 6b2af4285082a4ac
  open-invite-people: e8738271c18158d6
  choose-an-audience: 55f41dc7fd7e839a
  check-your-recipients: 0b32c533c3c5e4b1
  invite-by-name-or-email: e93c1eeed0a05ff7
  guest-access: 0d66f56db3dcb363
  send-invitations-and-notifications: e872e1f7336ccf55
  manage-thread-members: baafbd3471e2a4e4
title: Bjud in deltagare
title_source: b926eb8921d85971
title_generated: 50c25b9d25a33d19
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Bjud in deltagare till en diskussion

Bjud in personer för att uppmärksamma dem på en diskussion eller ge gäster tillgång till en viss tråd. Du kan bjuda in din grupp, en undergrupp, huvudgruppen eller enskilda personer, och du kan skicka inbjudningar till anslutna chattrum.

<!-- translation-section: open-invite-people -->

## Öppna Bjud in deltagare

Välj **Bjud in deltagare** i trådens högra sidofält för att öppna **Hantera trådmedlemmar**.

<!-- translation-section: choose-an-audience -->

## Välj mottagare

Välj det tomma fältet **Hitta eller bjud in personer** för att se tillgängliga grupper och kanaler:

- gruppen som diskussionen tillhör
- **Delegater för** en grupp, om den har [delegerade väljare](/en/user_manual/groups/delegated_voters)
- anslutna chattrum, som Slack eller Microsoft Teams
- undergrupper och huvudgruppen

![Hantera trådmedlemmar med förslag på gruppen, dess delegater, ett anslutet chattrum och en undergrupp](thread_invite.png)

### Bjud in din grupp

Välj din grupps namn för att meddela medlemmarna om diskussionen. De har redan tillgång genom sitt gruppmedlemskap.

### Bjud in en undergrupp eller huvudgruppen

När du väljer en annan grupp bjuds dess medlemmar in till den här diskussionen. Personer som inte tillhör diskussionens egen grupp ansluter som gäster: de kan läsa och delta i den här tråden utan att gå med i gruppen eller se dess andra privata diskussioner.

Till exempel kan undergruppen **Committee** bjuda in sin huvudgrupp, **All Hands Sailing Club**, för att granska vintersäkerhetsrutinerna. Klubbmedlemmar utanför kommittén ansluter som gäster endast i den tråden.

![Huvudgruppen All Hands Sailing Club vald för en inbjudan till en diskussion i Committee, med antalet mottagare och inbjudningsmeddelande](thread_invite_parent_group.png)

### Bjud in delegater

Välj **Delegater för** en grupp för att bjuda in enbart dess delegerade väljare. Det är användbart när du vill att de som ansvarar för ett beslut ska diskutera det först.

### Skicka till ett chattrum

Välj ett anslutet chattrum för att skicka inbjudan via dess chattbot. Att skicka till ett chattrum ger inte dess medlemmar tillgång till en privat diskussion; bjud in dem som gäster om de behöver tillgång. Se [Chattintegrationer](/en/user_manual/integrations/chatbots).

<!-- translation-section: check-your-recipients -->

## Kontrollera vilka som ingår

När du har valt en grupp eller kanal, kontrollera antalet mottagare under fältet. Välj gruppnamnet för att visa de enskilda personerna och välj sedan **×** bredvid de personer du vill utesluta. Det tar inte bort dem från deras grupp eller tar ifrån dem tillgång som de redan har.

![Huvudgruppens mottagarlista utökad till enskilda klubbmedlemmar, med en knapp för att ta bort bredvid varje namn](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## Bjud in personer via namn eller e-post

Skriv en persons namn och välj personen i listan, eller ange en e-postadress för att bjuda in någon ny. Du kan ta med flera personer i samma inbjudan.

![En gäst vald via e-postadress i Hantera trådmedlemmar](invite_guest.png)

<!-- translation-section: guest-access -->

## Vad gäster kan göra

Gäster kan läsa tråden, inklusive tidigare kommentarer, och skriva kommentarer och svar. Att bjuda in någon till en tråd gör inte personen till gruppmedlem och ger inte tillgång till andra privata diskussioner i gruppen.

Gäster får automatiskt en röst i öppna omröstningar som är inställda på att ge röster till nya trådmedlemmar. För andra omröstningar, lägg till dem separat via [Hantera väljare](/en/user_manual/polls/manage_voters).

Gruppadmin och moderatorer kan bjuda in gäster när gruppens abonnemang stöder gäståtkomst. Gruppmedlemmar kan också bjuda in gäster när [Medlemmar kan bjuda in gäster](/en/user_manual/groups/settings/permissions#members-can-invite-guests) är aktiverat.

<!-- translation-section: send-invitations-and-notifications -->

## Skicka inbjudningar och notiser

Lägg till ett valfritt meddelande som förklarar varför du bjuder in personerna och välj sedan **Bjud in eller meddela**. Nya personer får en inbjudan; personer som redan har tillgång får en notis med ditt meddelande.

Mottagarna får en notis i Loomio, och leverans via e-post eller push beror på deras [notisinställningar](/en/user_manual/users/email_settings). Att bjuda in personer innebär inte att de börjar prenumerera på e-post för varje senare kommentar; de kan själva välja notisinställning för tråden.

Öppna **Aviserat** i trådens sidofält för att se vilka som fick en notis och, när informationen finns tillgänglig, om varje notis har lästs eller öppnats. **Ses av** visar vilka som har öppnat tråden. Se [Notiser och medlemmar](/en/user_manual/discussions/using_discussions#notifications-and-members).

<!-- translation-section: manage-thread-members -->

## Hitta eller ta bort en trådmedlem

Använd **Hitta eller bjud in personer** för att filtrera listan över nuvarande trådmedlemmar. Töm fältet för att visa hela listan igen och använd sidkontrollerna för längre listor. När du väljer mottagare ersätts medlemslistan tillfälligt med inbjudningsmeddelandet tills du skickar inbjudan eller rensar urvalet.

Gruppadmin, moderatorer och trådadmin kan ta bort en gäst genom att öppna trepunktsmenyn (**⋯**) bredvid personens namn och välja **Ta bort från diskussionen**. Gruppmedlemmar behåller sin tillgång genom sitt gruppmedlemskap.
