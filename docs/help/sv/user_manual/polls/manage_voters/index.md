---
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  invite-guests-or-experts: 8cad53202bef398e
  send-the-invitations: cba897c1771abe8c
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
generated:
  introduction: 72f6c2a876eae7d2
  invite-people-to-vote-in-a-poll: 407b139e678ce350
  choose-an-audience: 404c9e54b7cc00eb
  check-your-recipients: e8bd5cc57515e3fe
  invite-guests-or-experts: 61e50f482be2c2ae
  send-the-invitations: 2a73b2f45df1fd31
  engage-people-while-a-poll-is-running: d2fcefd04d91fa54
  add-voters-to-the-poll: 9d5e49b9ad85f4cc
  remove-people-from-the-poll: 39426ed3d8061fe8
  remind-people-to-vote: 9ff79b4a106a7929
  view-notification-history: ad5abafcc8a4abb3
  close-early: b8868fa95c895cde
  reopen: 7f21b0023d2b675c
title: Hantera väljare
title_source: 10858faa0464257e
title_generated: ff465627000824fa
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Hantera väljare

Använd **Hantera väljare** för att ge personer rösträtt och bjuda in dem att delta i ett förslag eller en omröstning.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Bjud in personer att rösta

När du startar eller schemalägger en omröstning öppnas **Hantera väljare** automatiskt, förifyllt med mallens standardmålgrupp av väljare – din grupp (eller tråd), dess [delegater](/en/user_manual/groups/delegated_voters), eller tomt så att du kan välja specifika personer. Om du stänger fönstret utan att lägga till väljare visar omröstningen en uppmaning att öppna **Hantera väljare** igen och dela ut röster. Du kan också öppna det när som helst genom att välja **Hantera väljare** i omröstningen.

<!-- translation-section: choose-an-audience -->

### Välj mottagare

Välj det tomma fältet **Hitta eller bjud in väljare** för att se förslag. De visas i den här ordningen:

- din grupp
- **Delegater för** din grupp, om gruppen har [delegerade väljare](/en/user_manual/groups/delegated_voters)
- anslutna chattrum, till exempel Slack eller Microsoft Teams
- undergrupper och huvudgruppen
- enskilda medlemmar

I en [direkt tråd](/en/user_manual/discussions/direct_discussions) visar listan **Alla i tråden** i stället för en grupp.

![Fönstret Hantera väljare med förslag på gruppen, dess delegater, ett chattrum och en undergrupp](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Välj en mottagargrupp för att bjuda in personerna tillsammans. Om du till exempel väljer **All Hands Sailing Club** inkluderas alla i den gruppen. Du kan också välja ett anslutet chattrum för att publicera inbjudan där. Att publicera i ett chattrum lägger inte till dess medlemmar som väljare.

<!-- translation-section: check-your-recipients -->

### Kontrollera vilka som ingår

När du har valt en mottagargrupp visar fältet dess namn och hur många personer som ingår. Kontrollera antalet innan du skickar inbjudan.

Välj mottagargruppens namn för att visa de enskilda personerna. Du kan sedan välja **×** bredvid en person för att utesluta personen från den här inbjudan. Det tar inte bort personen från gruppen.

![Gruppens mottagare visas som namngivna personer, var och en med en knapp för att ta bort personen](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Lägg till personer med namn eller e-postadress

Du kan också skriva en persons namn och välja personen bland förslagen, eller ange en e-postadress för att bjuda in någon ny. Du kan lägga till flera personer i samma inbjudan.

![En inbjudan till en gruppmedlem och en gäst via e-post, med ett meddelande redo att skickas](proposal_invite_guest.png)

Gäster får tillgång till den här omröstningen. Om omröstningen finns i en tråd kan de också läsa tråden och dess kommentarer. Inbjudan ger dem inte rätt att kommentera i tråden, rösta i dess andra omröstningar eller se andra trådar i gruppen.

<!-- translation-section: send-the-invitations -->

### Skicka inbjudningarna

När omröstningens egen grupp (eller tråd, i en direkt tråd) är vald är **Ge även röster till personer som går med i denna grupp senare** (eller **denna tråd senare**) markerat som standard så att framtida medlemmar automatiskt får en röst. Avmarkera det när du vill ha en fast röstlängd, till exempel vid ett val med ett brytdatum. När du bjuder in delegater eller enskilda personer får nya gruppmedlemmar inte automatiskt någon röst.

Lägg till ett meddelande som förklarar vad du ber personerna att besluta om och välj sedan **Bjud in**. Låt **Skicka aviseringar** vara markerat för att skicka notiser till dem du bjuder in, eller avmarkera det för att lägga till väljare utan att skicka någon notis – till exempel när du vill justera [röstvikter](/en/user_manual/polls/weighted_voting) innan du meddelar väljarna.

För en schemalagd omröstning (inklusive en schemalagd anonym omröstning) låter du **Meddela väljarna när röstningen öppnar** vara markerat för att meddela väljarna automatiskt vid öppningstiden, eller avmarkerar det för att öppna röstningen utan notiser, och väljer sedan **Lägg till väljare**.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## När du har bjudit in personer

<!-- translation-section: add-voters-to-the-poll -->

### Lägg till fler väljare

Du kan öppna **Hantera väljare** igen när som helst för att lägga till personer, även innan en schemalagd omröstning öppnar. När automatisk rösträtt för nya medlemmar är aktiverad kan du också stänga av den här, och för schemalagda omröstningar kan du ändra om väljarna ska meddelas när röstningen öppnar. Fönstret visar också befintliga väljare, med de senast tillagda personerna först. Skriv ett namn för att hitta någon, eller använd sidkontrollerna för att bläddra i en längre lista.

<!-- translation-section: remove-people-from-the-poll -->

### Ta bort personer från omröstningen

Välj papperskorgsknappen bredvid en person och bekräfta med **Ta bort väljare** för att ta bort personens rösträtt i den här omröstningen. Den som skapar en styrelseomröstning kan till exempel ta bort sig själv om personen inte har rösträtt.

![Fönstret Hantera väljare med befintliga väljare och en väljares papperskorgsknapp markerad](proposal_invite_remove.png)

Det går inte att ta bort personer från en anonym omröstning. I omröstningar med [röstvikter](/en/user_manual/polls/weighted_voting) kan trådens admin också granska och redigera röstvikterna här.

<!-- translation-section: remind-people-to-vote -->

### Påminn personer om att rösta

Välj **Påminn** i omröstningen, välj mottagare (till exempel **De som inte har röstat**), lägg till ett meddelande och välj **Påminn** för att skicka det.

För att påminna väljare i flera öppna omröstningar samtidigt, öppna fliken **Omröstningar**, välj omröstningsikonerna för de omröstningar du vill inkludera och välj **Påminn**. Du kan påminna personer som inte har röstat eller alla som har bjudits in att rösta; om någon vald omröstning är anonym kan påminnelser endast skickas till alla som har bjudits in att rösta.

![En påminnelse till personer som inte har röstat, med ett meddelande om sista tidpunkten för beslutet](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Visa notishistorik

Öppna omröstningens trepunktsmeny (**⋯**) och välj **Aviseringshistorik** för att se vilka som bjöds in, när varje inbjudan skickades och om den lästes, när den informationen finns tillgänglig.

![Notishistorik som visar mottagarna av en inbjudan till en omröstning](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Stäng tidigt

Välj **Stäng tidigt** när alla har röstat eller omröstningen inte längre behöver vara öppen.

<!-- translation-section: reopen -->

### Öppna igen

Välj **Öppna igen** i en stängd omröstning och ange ett nytt slutdatum och klockslag. Omröstningar som döljer resultat tills röstningen stängs, inklusive anonyma omröstningar, kan inte återöppnas; du kan förlänga röstningstiden medan de fortfarande är öppna.
