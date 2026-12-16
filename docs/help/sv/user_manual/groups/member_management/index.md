---
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 202ca67640c7132e
  administering-your-group: 3fcd6ddfe2467890
  managing-subgroups: 9cbcc916a63bcf73
  removing-members: 24e80d7a6cdbbf09
  leaving-group: c79b8c4d418b0a5a
  set-title: f4a7f9b5574b52bd
  member-email-addresses: 123d1f09ef1d0a2c
title: Medlemshantering
title_source: 23ac3a7fe9ee72a2
title_generated: a81a193299581edf
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Medlemshantering

På fliken **Medlemmar** på gruppsidan ser du medlemsförteckningen, kan filtrera och söka efter personer och hantera medlemskapsinställningar:

- **[Roller och behörigheter](/en/user_manual/groups/settings/permissions):** Tilldela rollen **Admin**, **Moderator** eller **Medlem** från en persons åtgärdsmeny och jämför vad varje roll kan göra.
- **[Bjuda in personer](/en/user_manual/groups/inviting_people):** Bjud in nya medlemmar via e-post eller delbar länk, skicka väntande inbjudningar på nytt och granska förfrågningar om att gå med.
- **[Delegerade väljare](/en/user_manual/groups/delegated_voters):** Markera medlemmar som delegater så att de kan bjudas in som en röstningsgrupp.
- **[Viktad röstning](/en/user_manual/polls/weighted_voting):** Använd **Redigera röstvikter** för att ange standardröstvikter för medlemmar.
- **Titlar, e-postadresser och borttagning:** Ställ in medlemstitlar, sök via e-postadress eller ta bort personer från gruppen med åtgärderna nedan.

![Åtgärdsmeny för en medlem på Oatmilk Cooperatives medlemssida](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrera din grupp

En Loomio-grupp har tre roller: **gruppadmin**, **moderator** och **medlem**. Se [Roller och behörigheter](/en/user_manual/groups/settings/permissions) för en fullständig jämförelse av vad varje roll kan göra.

Gruppadmins kan lägga till och ta bort medlemmar, hantera medlemmarnas behörigheter, ändra gruppens sekretessinställningar, hantera abonnemang, se medlemmarnas e-postadresser och exportera gruppdata. Moderatorer kan starta trådar och omröstningar och moderera alla trådar och kommentarer i gruppen utan att ha åtkomst till gruppadministration.

Den som skapar en grupp blir gruppadmin som standard. Vi rekommenderar att gruppen har minst två gruppadmins så att någon alltid kan hantera gruppen. En grupp kan ha så många gruppadmins och moderatorer som ni behöver.

För att ändra någons roll öppnar du åtgärdsmenyn bredvid personens namn på fliken **Medlemmar** och väljer **Medlem**, **Moderator** eller **Admin**.

![Åtgärden Gör admin i en medlems meny](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Hantera undergrupper

Administratörer i huvudgruppen kan gå med i alla undergrupper som inte är hemliga och sedan göra sig själva till administratörer i undergruppen.

Välj **Bli medlem i gruppen** på undergruppens sida.

![Knappen Bli medlem i gruppen i en stängd undergrupp i Oatmilk Cooperative](member_join_subgroup.png)

När du är medlem i undergruppen öppnar du åtgärdsmenyn bredvid ditt namn på fliken **Medlemmar** och väljer **Admin**.

>[!Note]
>Detta gäller inte [undergrupper med inställningen **Hemlig**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Ta bort medlemmar

Gruppadmins kan ta bort vem som helst från gruppen. Moderatorer som har behörighet att bjuda in medlemmar och godkänna förfrågningar om att gå med kan också ta bort vanliga medlemmar och avbryta väntande inbjudningar, men bara gruppadmins kan ta bort gruppadmins eller moderatorer.

För att ta bort någon öppnar du åtgärdsmenyn bredvid personens namn och väljer **Ta bort från grupp**.

![Åtgärden Ta bort från grupp i en medlems meny](member_remove.png)

När någon tas bort från en grupp:

- Personen förlorar åtkomst till gruppen och dess undergrupper och slutar få notiser från gruppen.
- Personens befintliga kommentarer och röster finns kvar.
- Privata omröstningar försvinner från personens översikt och röstningslista. Offentliga omröstningar går fortfarande att läsa, men personen kan inte rösta utan att bli inbjuden igen. Den som lämnar gruppen medan en omröstning är stängd behåller inte rätten att rösta om omröstningen återöppnas.

Du kan lägga till borttagna medlemmar igen senare. När de går med igen återställs deras åtkomst och befintliga röster i pågående omröstningar.

<!-- translation-section: leaving-group -->

## Lämna en grupp

För att lämna en grupp öppnar du **Inställningar** på gruppsidan och väljer **Lämna gruppen**.

Att lämna gruppen har samma effekt på åtkomsten till gruppen och dess undergrupper som att bli borttagen av en gruppadmin.

![Åtgärden Lämna gruppen på Oatmilk Cooperatives inställningssida](member_leave_group.png)

<!-- translation-section: set-title -->

## Ställ in titel

En medlems titel visar personens roll i gruppen eller vilken organisation personen representerar. Du eller en gruppadmin kan ställa in eller ändra din titel genom att välja **Ställ in titel** i åtgärdsmenyn bredvid ditt namn på fliken **Medlemmar**.

![Åtgärden Ställ in titel i en medlems meny](member_set_title.png)

Du kan ha olika titlar i olika undergrupper.

<!-- translation-section: member-email-addresses -->

## Medlemmarnas e-postadresser

Endast gruppadmins kan se medlemmarnas e-postadresser.

För att se alla medlemmars e-postadresser i gruppen och dess undergrupper [exporterar du gruppdata](/en/user_manual/groups/data_export) som en CSV-fil och öppnar den i Microsoft Excel eller Google Sheets.

Du kan också söka efter medlemmar med deras e-postadress på fliken **Medlemmar** för att hitta och hantera en viss person.
