---
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 8666506a91c8e284
  invite-people-to-vote-in-a-poll: 4fcd948e8302086a
  choose-an-audience: 7ef78bc9af9d5c7f
  check-your-recipients: a0644c5f21a001ee
  invite-guests-or-experts: a4b6d7944556c66a
  remove-people-from-the-poll: 4e58abf52a69d32d
  remind-people-to-vote: 73d74ca481aabfed
  view-notification-history: e8701c9b407a3427
  new-members-setting: '081a2117393960c3'
  manage-voters-after-saving: 5a98847866fec671
  adding-voters-before-vs-after-opening: 425138fbd426f94b
  remind: 6d4c8ddce10194bd
title: Hantera väljare
title_source: 10858faa0464257e
title_generated: ff465627000824fa
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Hantera väljare

Välj vem som kan rösta i steg 2 (**Väljare**) när du skapar ett förslag eller en omröstning, och öppna **Hantera väljare** i omröstningen när som helst efteråt för att granska väljare, lägga till eller ta bort personer eller justera röstvikter.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Välj väljare

När du skapar en omröstning är steg 2 (**Väljare**) förifyllt med mallens standardmålgrupp av väljare – din grupp (eller tråd), dess [delegater](/en/user_manual/groups/delegated_voters), eller tomt så att du kan välja specifika personer. Ingenting sparas eller skickas förrän i steg 3 (**Öppna och stäng**).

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

Välj en mottagargrupp för att inkludera personerna tillsammans. Om du till exempel väljer **All Hands Sailing Club** inkluderas alla i den gruppen. Du kan också välja ett anslutet chattrum för att publicera inbjudan där – att publicera i ett chattrum lägger inte till dess medlemmar som väljare.

<!-- translation-section: check-your-recipients -->

### Kontrollera vilka som ingår

När du har valt en mottagargrupp visar fältet dess namn och hur många personer som kommer att ingå. Kontrollera antalet innan du fortsätter.

Välj mottagargruppens namn för att visa de enskilda personerna. Du kan sedan välja **×** bredvid en person för att utesluta personen från den här omröstningen. Det tar inte bort personen från gruppen.

![Gruppens mottagare visas som namngivna personer, var och en med en knapp för att ta bort personen](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Lägg till personer med namn eller e-postadress

Du kan också skriva en persons namn och välja personen bland förslagen, eller ange en e-postadress för att bjuda in någon ny. Du kan lägga till flera personer samtidigt.

![En inbjudan till en gruppmedlem och en gäst via e-post, med ett meddelande redo att skickas](proposal_invite_guest.png)

Gäster får tillgång till den här omröstningen. Om omröstningen finns i en tråd kan de också läsa tråden och dess kommentarer. Inbjudan ger dem inte rätt att kommentera i tråden, rösta i dess andra omröstningar eller se andra trådar i gruppen.

<!-- translation-section: new-members-setting -->

### Automatiska röster för nya medlemmar

När omröstningens egen grupp (eller tråd, i en direkt tråd) är vald är **Ge även röster till personer som går med i denna grupp senare** (eller **denna tråd senare**) ikryssad som standard så att framtida medlemmar automatiskt får en röst. Avmarkera rutan när du vill ha en fast röstlängd, till exempel vid ett val med brytdatum. När du bjuder in delegater eller enskilda personer får nya gruppmedlemmar inte automatiskt en röst.

När du skapar en omröstning väljer du **Nästa: Öppna och stäng** för att öppna omröstningen nu, schemalägga en öppningstid eller välja **Spara som utkast (öppna senare)** (till exempel om du vill justera anpassade [röstvikter](/en/user_manual/polls/weighted_voting) innan röstningen öppnar). Se [Steg 3: Öppna och stäng](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Hantera väljare i en sparad omröstning

Välj **Hantera väljare** i ett utkast, en schemalagd omröstning eller en öppen omröstning för att visa den aktuella röstlängden, lägga till eller ta bort väljare eller justera röstvikter. Befintliga väljare visas med de senast tillagda personerna först; skriv ett namn i **Hitta eller bjud in väljare** för att filtrera listan, eller använd sidkontrollerna för att bläddra i längre listor.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Lägga till väljare innan jämfört med medan omröstningen är öppen

- **Innan röstningen öppnar (utkast eller schemalagd):** När du lägger till personer i **Hantera väljare** läggs de till tyst utan att notiser skickas (**Lägg till väljare**). När du är redo att skicka notiser till väljarna och starta röstningen använder du **Öppna omröstningen** eller **Öppna och stäng** i omröstningen.
- **Medan röstningen är öppen:** Välj personer eller mottagargrupper, lägg till ett valfritt meddelande som förklarar vad de ska besluta om och välj **Bjud in**. Låt **Skicka aviseringar** vara ikryssad för att skicka notiser till personerna du bjuder in, eller avmarkera den för att lägga till dem utan notis.

När automatiska röster för nya medlemmar är aktiverat kan trådadmins också stänga av det i **Hantera väljare**.

<!-- translation-section: remove-people-from-the-poll -->

### Ta bort väljare och redigera röstvikter

Välj papperskorgsknappen bredvid en person och bekräfta med **Ta bort väljare** för att ta bort personens rösträtt i den här omröstningen. Den som skapar en styrelseomröstning kan till exempel ta bort sig själv om personen inte har rösträtt.

![Fönstret Hantera väljare med befintliga väljare och en väljares papperskorgsknapp markerad](proposal_invite_remove.png)

Väljare kan inte tas bort från en anonym omröstning efter att röstningen har öppnat.

I omröstningar med [viktad röstning](/en/user_manual/polls/weighted_voting) kan trådadmins välja vikten bredvid en väljares namn för att redigera den, eller välja **Ange alla röstvikter** för att återställa allas vikt. I anonyma viktade omröstningar kan röstvikter endast redigeras innan röstningen öppnar.

<!-- translation-section: remind-people-to-vote -->

## Påminn väljare och kontrollera historik

<!-- translation-section: remind -->

### Påminn personer om att rösta

Välj **Påminn** i en öppen omröstning, välj mottagare (till exempel **De som inte har röstat**), lägg till ett meddelande och välj **Påminn** för att skicka det.

För att påminna väljare i flera öppna omröstningar samtidigt, öppna fliken **Omröstningar**, välj omröstningsikonerna för de omröstningar du vill inkludera och välj **Påminn**. Du kan påminna personer som inte har röstat eller alla som har bjudits in att rösta; om någon vald omröstning är anonym kan påminnelser endast skickas till alla som har bjudits in att rösta.

![En påminnelse till personer som inte har röstat, med ett meddelande om sista tidpunkten för beslutet](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Visa notishistorik

Öppna omröstningens trepunktsmeny (**⋯**) och välj **Aviseringshistorik** för att se vilka som bjöds in, när varje inbjudan skickades och om den lästes, när den informationen finns tillgänglig.

![Notishistorik som visar mottagarna av en inbjudan till en omröstning](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

För att öppna, boka om, stänga tidigt eller återöppna en omröstning, se [Hantera en omröstning](../settings/#open-reschedule-close-or-reopen).
