---
sections:
  introduction: c3332a7f31fd933f
  removing-members: 94afe17a706cb773
  leaving-group: c4c0a65af228ad0b
  set-title: b860d251a5d7e6e8
  member-email-addresses: 0e800419a7bdacc6
  send-invitations-via-email: 904c499356067344
  invite-many-at-once: b16b041c438139ef
  invite-people-to-subgroups: 6c2ac41cc7ac721d
  share-a-link-to-your-group: 3206f1085da2d300
  request-to-join-group: f168a33680677781
  review-membership-requests: adb2b38a2093dabe
  managing-invitations: b169967a7433ee8c
  invitation-notification-history: edfe660cfce18887
  re-send-invitations: eeaab3068492c3d1
  cancelling-invitations: 90a59e1905eafbf6
generated:
  introduction: 6e843c16bad3929b
  removing-members: 7c54a81a2cf0638d
  leaving-group: 0a10a9576a940227
  set-title: a59b4ccbe93882e3
  member-email-addresses: 123d1f09ef1d0a2c
  send-invitations-via-email: 2cf95058676067c1
  invite-many-at-once: 5ddf52337b29e924
  invite-people-to-subgroups: 604a1f518524f25a
  share-a-link-to-your-group: 449ee415796155e9
  request-to-join-group: a47f66e69a8b4aa3
  review-membership-requests: 6300246ac9666d2e
  managing-invitations: 15c82a276b80611d
  invitation-notification-history: 41605ecbe843b892
  re-send-invitations: 6cfa15e25f3fab14
  cancelling-invitations: 9c937254edc9af26
title: Medlemmar
title_source: 1044a4c056d0d685
title_generated: 86b267b7c2145944
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Medlemmar

På fliken **Medlemmar** på din gruppsida ser och söker du i medlemsförteckningen, bjuder in nya personer, granskar medlemsförfrågningar och hanterar medlemskap.

- **[Roller och behörigheter](/en/user_manual/groups/settings/permissions):** Tilldela **Admin**, **Moderator** eller **Medlem** från en persons åtgärdsmeny och jämför vad varje roll kan göra.
- **[Delegerade väljare](/en/user_manual/groups/delegated_voters):** Markera medlemmar som delegater så att de kan bjudas in som en röstningsgrupp.
- **[Viktad röstning](/en/user_manual/polls/weighted_voting):** Använd **Redigera röstvikter** för att ange standardröstvikter för medlemmar.

![Åtgärdsmeny för en medlem på All Hands Sailing Clubs medlemssida](member_management.png)

<!-- translation-section: send-invitations-via-email -->

## Skicka inbjudningar via e-post

Välj **Bjud in** på fliken **Medlemmar** (eller på kortet **Medlemmar** på gruppsidan) för att skicka ett e-postmeddelande med en engångslänk för inbjudan. Mottagaren kan gå med med ett befintligt Loomio-konto eller skapa ett nytt.

![Formulär för e-postinbjudan med mottagaradresser, kryssrutor för undergrupper och inbjudningsmeddelande](group_invite_email.png)

<!-- translation-section: invite-many-at-once -->

### Bjud in många samtidigt

Du kan bjuda in upp till 100 personer åt gången genom att ange eller klistra in e-postadresser separerade med kommatecken eller mellanslag.

När du bjuder in personer till en grupp i en organisation kan du också välja huvudgruppen eller relaterade undergrupper som du tillhör. Expandera en vald grupp till enskilda personer för att ta bort någon du inte vill bjuda in. Personer som redan är medlemmar exkluderas automatiskt.

>[!Tip]
>Du kan kopiera en kolumn med e-postadresser från Google Kalkylark eller Microsoft Excel och klistra in den direkt i inbjudningsfältet.

När du väljer **Bjud in** skickar Loomio en unik engångslänk för inbjudan till varje adress på ditt aktuella språk.

<!-- translation-section: invite-people-to-subgroups -->

### Bjud in personer till undergrupper

När du bjuder in personer till en huvudgrupp kan du lägga till dem i en eller flera undergrupper samtidigt. Markera de undergrupper du vill att de ska gå med i när de accepterar inbjudan.

<!-- translation-section: share-a-link-to-your-group -->

## Dela en länk till din grupp

Välj **Dela** för att skapa en återanvändbar inbjudningslänk för ett nyhetsbrev, en chattkanal, e-post eller en webbplats. Slå på **Ta med ett introduktionsmeddelande** för att kopiera ett kort meddelande tillsammans med länken.

![Dialogruta för delbar inbjudningslänk med återanvändbar länk och kopieringsknapp](group_invite_sharable_link.png)

För att hindra personer från att gå med via en befintlig länk väljer du **Återställ länken**. Detta ogiltigförklarar den gamla länken och skapar en ny.

<!-- translation-section: request-to-join-group -->

## Be om att få gå med i grupp

Personer kan be om att få gå med i en öppen eller stängd grupp via dess grupp-URL, till exempel `https://www.loomio.com/group-name`. Besökare ser gruppens offentliga uppgifter och väljer **Gå med i grupp** för att besvara anslutningsfrågan och skicka in sin medlemsförfrågan.

Anslutningsfrågan låter sökande presentera sig och förklara varför de vill gå med.

![Formulär för att be om att få gå med där en sökande presenterar sig för All Hands Sailing Club](group_request_to_join.png)

Under [Gruppens sekretess](/en/user_manual/groups/settings/privacy#how-people-join) väljer du **Be om att få gå med** för att kräva granskning av medlemsförfrågningar. Du kan också anpassa anslutningsfrågan i gruppens inställningar.

<!-- translation-section: review-membership-requests -->

### Granska medlemsförfrågningar

Gruppadmins och medlemmar med behörighet att lägga till medlemmar kan granska förfrågningar under **Medlemsförfrågningar** på fliken **Medlemmar**.

![Panel för medlemsförfrågningar som visar åtgärderna Godkänn och Nedgång](group_review_request_to_join.png)

För varje medlemsförfrågan kan du välja:

- **Godkänn** för att lägga till den sökande som medlem och skicka en notis till personen.
- **Ignorera** för att stänga förfrågan utan att meddela den sökande eller tillåta en ny förfrågan.
- **Nedgång** för att skicka en förklaring via e-post och notis; den sökande kan skicka en ny förfrågan senare.

<!-- translation-section: managing-invitations -->

## Hantera inbjudningar

Öppna filtermenyn på fliken **Medlemmar** och välj **Inbjudningar** för att se väntande inbjudningar. Använd åtgärdsmenyn bredvid en inbjudan för att hantera den.

![Åtgärdsmeny för väntande inbjudan med alternativen leveranshistorik, skicka igen och avbryt](group_invite_actions.png)

Du kan också göra en inbjuden person till gruppadmin eller ställa in personens titel (till exempel "Race Officer") innan personen accepterar.

<!-- translation-section: invitation-notification-history -->

### Leveranshistorik för inbjudningar

Om någon inte får sitt inbjudningsmejl kan en gruppadmin kontrollera dess leveransstatus. Öppna åtgärdsmenyn bredvid personens namn på fliken **Medlemmar** och välj **Leveranshistorik för inbjudningar** för att se när inbjudningar skickades och eventuella registrerade leveransproblem.

<!-- translation-section: re-send-invitations -->

### Skicka inbjudningar igen

Om någon har tappat bort eller missat sitt inbjudningsmejl öppnar du åtgärdsmenyn bredvid personens namn på fliken **Medlemmar** och väljer **Skicka inbjudan igen**.

<!-- translation-section: cancelling-invitations -->

### Avbryta inbjudningar

Om du har angett fel e-postadress eller inte längre vill bjuda in någon öppnar du åtgärdsmenyn bredvid personens inbjudan på fliken **Medlemmar** och väljer **Avbryt inbjudan**.

<!-- translation-section: set-title -->

## Ställ in titel

En medlems titel visar personens roll i gruppen eller vilken organisation personen representerar. Du eller en gruppadmin kan ställa in eller ändra din titel genom att välja **Ställ in titel** i åtgärdsmenyn bredvid ditt namn på fliken **Medlemmar**.

![Dialogruta för att ställa in titel som visar en medlems rolltitel i All Hands Sailing Club](member_set_title_modal.png)

Du kan ha olika titlar i olika undergrupper.

<!-- translation-section: member-email-addresses -->

## Medlemmarnas e-postadresser

Endast gruppadmins kan se medlemmarnas e-postadresser.

För att se alla medlemmars e-postadresser i gruppen och dess undergrupper [exporterar du gruppdata](/en/user_manual/groups/data_export) som en CSV-fil och öppnar den i Microsoft Excel eller Google Sheets.

Du kan också söka efter medlemmar med deras e-postadress på fliken **Medlemmar** för att hitta och hantera en viss person.

<!-- translation-section: removing-members -->

## Ta bort medlemmar

Gruppadmins kan ta bort vem som helst från gruppen. Moderatorer som har behörighet att bjuda in medlemmar och godkänna förfrågningar om att gå med kan också ta bort vanliga medlemmar och avbryta väntande inbjudningar, men bara gruppadmins kan ta bort gruppadmins eller moderatorer.

För att ta bort någon öppnar du åtgärdsmenyn bredvid personens namn och väljer **Ta bort från grupp**.

När någon tas bort från en grupp:

- Personen förlorar åtkomst till gruppen och dess undergrupper och slutar få notiser från gruppen.
- Personens befintliga kommentarer och röster finns kvar.
- Privata omröstningar försvinner från personens översikt och röstningslista. Offentliga omröstningar går fortfarande att läsa, men personen kan inte rösta utan att bli inbjuden igen. Den som lämnar gruppen medan en omröstning är stängd behåller inte rätten att rösta om omröstningen återöppnas.

Du kan lägga till borttagna medlemmar igen senare. När de går med igen återställs deras åtkomst och befintliga röster i pågående omröstningar.

<!-- translation-section: leaving-group -->

## Lämna en grupp

För att lämna en grupp öppnar du **Inställningar** på gruppsidan och väljer **Lämna gruppen**.

Att lämna gruppen har samma effekt på åtkomsten till gruppen och dess undergrupper som att bli borttagen av en gruppadmin.
