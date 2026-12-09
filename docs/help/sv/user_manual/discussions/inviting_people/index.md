---
sections:
  introduction: d7b020cbed90ea35
  open-invite-people: 708d0f7d7fcd3b93
  choose-an-audience: 39117e2ca66c0b15
  check-your-recipients: abfd43038a55b47c
  invite-by-name-or-email: 2d5b006d863d7491
  guest-access: 55ce2b30a1bf0ba7
  send-invitations-and-notifications: 9a2b42b6479c7241
  manage-thread-members: 180842248a05ca0a
generated:
  introduction: 6b2af4285082a4ac
  open-invite-people: '099d1d634f2f2f61'
  choose-an-audience: bc365be758d24b83
  check-your-recipients: 8a2098022ca64ff0
  invite-by-name-or-email: e93c1eeed0a05ff7
  guest-access: f6b6b7a74337e01e
  send-invitations-and-notifications: e872e1f7336ccf55
  manage-thread-members: 036b39907483db20
title: Bjud in deltagare
title_source: b926eb8921d85971
title_generated: 50c25b9d25a33d19
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Bjud in deltagare till en diskussion

Bjud in personer för att uppmärksamma dem på en diskussion eller ge gäster tillgång till en viss tråd. Du kan bjuda in din grupp, en undergrupp, huvudgruppen eller enskilda personer, och du kan skicka inbjudningar till anslutna chattrum.

<!-- translation-section: open-invite-people -->

## Öppna Bjud in deltagare

Välj **Bjud in deltagare** i trådens högra sidofält för att öppna **Hantera trådmedlemmar**.

![Bjud in deltagare i trådens sidofält](thread_invite_icon.png)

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

Till exempel kan undergruppen **Bottle Trial Board** bjuda in sin huvudgrupp, **Oatmilk Cooperative**, för att diskutera flasktestet. Medlemmar i kooperativet som inte ingår i styrelsen ansluter som gäster endast i den tråden.

![Huvudgruppen Oatmilk Cooperative vald för en inbjudan till en diskussion i Bottle Trial Board, med antalet mottagare och ett meddelande som ber alla att granska planen](thread_invite_parent_group.png)

### Bjud in delegater

Välj **Delegater för** en grupp för att bjuda in enbart dess delegerade väljare. Det är användbart när du vill att de som ansvarar för ett beslut ska diskutera det först.

### Skicka till ett chattrum

Välj ett anslutet chattrum för att skicka inbjudan via dess chattbot. Att skicka till ett chattrum ger inte dess medlemmar tillgång till en privat diskussion; bjud in dem som gäster om de behöver tillgång. Se [Chattintegrationer](/en/user_manual/integrations/chatbots).

<!-- translation-section: check-your-recipients -->

## Kontrollera vilka som ingår

När du har valt en grupp eller kanal, kontrollera antalet mottagare under fältet. Välj gruppnamnet för att visa de enskilda personerna och välj sedan **×** bredvid de personer du vill utesluta. Det tar inte bort dem från deras grupp eller tar ifrån dem tillgång som de redan har.

![Huvudgruppens mottagarlista utökad så att Samira Patel och Alex Morgan visas, med en knapp för att ta bort varje person bredvid namnet](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## Bjud in personer via namn eller e-post

Skriv en persons namn och välj personen i listan, eller ange en e-postadress för att bjuda in någon ny. Du kan ta med flera personer i samma inbjudan.

![En gäst vald via e-postadress i Hantera trådmedlemmar](invite_guest.png)

<!-- translation-section: guest-access -->

## Vad gäster kan göra

Gäster kan läsa tråden, inklusive tidigare kommentarer, och skriva kommentarer och svar. Att bjuda in någon till en tråd gör inte personen till gruppmedlem och ger inte tillgång till andra privata diskussioner i gruppen.

Gäster kan rösta i omröstningar som är inställda på **Vem som helst i tråden**. För omröstningar som är inställda på **Endast utvalda personer**, lägg till dem separat via [Hantera väljare](/en/user_manual/polls/manage_voters).

Gruppadmin kan bjuda in gäster när gruppens abonnemang stöder gäståtkomst. Gruppmedlemmar kan också bjuda in gäster om gruppen tillåter det. Se [Gruppbehörigheter](/en/user_manual/groups/settings/permissions).

<!-- translation-section: send-invitations-and-notifications -->

## Skicka inbjudningar och notiser

Lägg till ett valfritt meddelande som förklarar varför du bjuder in personerna och välj sedan **Bjud in eller meddela**. Nya personer får en inbjudan; personer som redan har tillgång får en notis med ditt meddelande.

Mottagarna får en notis i Loomio, och leverans via e-post eller push beror på deras [notisinställningar](/en/user_manual/users/email_settings). Att bjuda in personer innebär inte att de börjar prenumerera på e-post för varje senare kommentar; de kan själva välja notisinställning för tråden.

Öppna **Aviserat** i trådens sidofält för att se vilka som fick en notis och, när informationen finns tillgänglig, om varje notis har lästs eller öppnats. **Ses av** visar vilka som har öppnat tråden. Se [Notiser och medlemmar](/en/user_manual/discussions/using_discussions#notifications-and-members).

<!-- translation-section: manage-thread-members -->

## Hitta eller ta bort en trådmedlem

Använd **Hitta eller bjud in personer** för att filtrera listan över nuvarande trådmedlemmar. Töm fältet för att visa hela listan igen och använd sidkontrollerna för längre listor. När du väljer mottagare ersätts medlemslistan tillfälligt med inbjudningsmeddelandet tills du skickar inbjudan eller rensar urvalet.

Trådadmin och gruppadmin kan ta bort en gäst genom att öppna trepunktsmenyn (**⋯**) bredvid personens namn och välja **Ta bort från diskussionen**. Gruppmedlemmar behåller sin tillgång genom sitt gruppmedlemskap.
