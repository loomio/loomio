---
sections:
  introduction: bc7d2de9abc2ea86
  administering-your-group: 7ae1b105c20977fc
  managing-subgroups: 2e4bdee3283e8ef8
  removing-members: d70807bdd968d594
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 86ea02a095ab8ad8
  administering-your-group: f34f63ef4fba5af6
  managing-subgroups: fc69973b520d0037
  removing-members: 96626bdac7cb6e22
  leaving-group: c79b8c4d418b0a5a
  set-title: f4a7f9b5574b52bd
  member-email-addresses: 123d1f09ef1d0a2c
title: Medlemshantering
title_source: 23ac3a7fe9ee72a2
title_generated: a81a193299581edf
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Medlemshantering

Gruppadmins hanterar medlemmar på fliken **Medlemmar** på gruppsidan. Öppna åtgärdsmenyn bredvid en medlem för att ställa in medlemmens titel, göra medlemmen till gruppadmin eller delegat eller ta bort medlemmen från gruppen.

![Åtgärdsmeny för en medlem på Oatmilk Cooperatives medlemssida](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrera din grupp

En Loomio-grupp har två roller: **medlem** och **gruppadmin**.

Gruppadmins kan lägga till och ta bort medlemmar, hantera medlemmarnas behörigheter, ändra gruppens sekretessinställningar, hantera abonnemang, se medlemmarnas e-postadresser och exportera gruppdata.

Den som skapar en grupp blir gruppadmin som standard. Vi rekommenderar att gruppen har minst två gruppadmins så att någon alltid kan hantera gruppen. En grupp kan ha så många gruppadmins som ni behöver.

För att göra en medlem till gruppadmin öppnar du åtgärdsmenyn bredvid medlemmens namn på fliken **Medlemmar** och väljer **Gör admin**.

![Åtgärden Gör admin i en medlems meny](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Hantera undergrupper

Administratörer i huvudgruppen kan gå med i alla undergrupper som inte är hemliga och sedan göra sig själva till administratörer i undergruppen.

Välj **Bli medlem i gruppen** på undergruppens sida.

![Knappen Bli medlem i gruppen i en stängd undergrupp i Oatmilk Cooperative](member_join_subgroup.png)

När du är medlem i undergruppen öppnar du åtgärdsmenyn bredvid ditt namn på fliken **Medlemmar** och väljer **Gör admin**.

>[!Note]
>Detta gäller inte [undergrupper med inställningen **Hemlig**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Ta bort medlemmar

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
