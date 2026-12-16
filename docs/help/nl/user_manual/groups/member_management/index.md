---
title: Ledenbeheer
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 32e78198615dc5fc
  administering-your-group: d5d8259e9740bdb3
  managing-subgroups: e6df7ecc58c70d6c
  removing-members: 8e46549929b39a17
  leaving-group: 66ecad30dfd740c0
  set-title: e991082ac315798c
  member-email-addresses: e3c4cc1175f9cf84
title_source: 23ac3a7fe9ee72a2
title_generated: 1b36e79e2303b520
---

<!-- translation-section: introduction -->

# Ledenbeheer

Op het tabblad **Leden** op de groepspagina kun je de ledenlijst bekijken, personen filteren en zoeken, en lidmaatschapsinstellingen beheren:

- **[Rollen en rechten](/en/user_manual/groups/settings/permissions):** Wijs **Admin**, **Moderator** of **Lid** toe via het actiemenu van een persoon en vergelijk wat elke rol kan doen.
- **[Mensen uitnodigen](/en/user_manual/groups/inviting_people):** Nodig nieuwe leden uit via e-mail of een deelbare link, verstuur openstaande uitnodigingen opnieuw en beoordeel lidmaatschapsverzoeken.
- **[Gedelegeerde kiezers](/en/user_manual/groups/delegated_voters):** Markeer leden als gedelegeerde zodat ze kunnen worden uitgenodigd als kiezersgroep.
- **[Gewogen stemmen](/en/user_manual/polls/weighted_voting):** Gebruik **Stemgewichten bewerken** om standaard stemgewichten voor leden in te stellen.
- **Titels, e-mailadressen en verwijderen:** Stel titels voor leden in, zoek op e-mailadres of verwijder mensen uit de groep met de acties hieronder.

![Menu met ledenacties op de ledenpagina van Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Jouw groep beheren

Een Loomio-groep heeft drie rollen: **groepsadmin**, **moderator** en **lid**. Zie [Rollen en rechten](/en/user_manual/groups/settings/permissions) voor een volledige vergelijking van wat elke rol kan doen.

Groepsadmins kunnen leden toevoegen en verwijderen, rechten van leden beheren, de privacyinstellingen van de groep wijzigen, abonnementen beheren, e-mailadressen van leden bekijken en groepsgegevens exporteren. Moderators kunnen threads en peilingen starten en elke thread of reactie in de groep modereren zonder beheerrechten voor de groep te hebben.

Wie een groep aanmaakt, wordt standaard groepsadmin. We raden aan om minstens twee groepsadmins te hebben, zodat er altijd iemand is die de groep kan beheren. Een groep kan zoveel groepsadmins en moderators hebben als je nodig hebt.

Om iemands rol te wijzigen, open je het actiemenu naast de naam op het tabblad **Leden** en kies je **Lid**, **Moderator** of **Admin**.

![Actie Admin maken in het menu van een lid](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Subgroepen beheren

Admins van een hoofdgroep kunnen lid worden van elke niet-geheime subgroep en zichzelf daarna admin van die subgroep maken.

Selecteer **Word lid van de groep** op de subgroeppagina.

![Knop om lid te worden van een besloten subgroep van Oatmilk Cooperative](member_join_subgroup.png)

Zodra je lid bent van de subgroep, open je het actiemenu naast jouw naam op het tabblad **Leden** van de subgroep en selecteer je **Admin**.

>[!Note]
>Dit geldt niet voor subgroepen met de instelling [**Geheim**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Leden verwijderen

Groepsadmins kunnen iedereen uit de groep verwijderen. Moderators die rechten hebben om leden uit te nodigen en lidmaatschapsverzoeken goed te keuren, kunnen ook gewone leden verwijderen en openstaande uitnodigingen annuleren, maar alleen groepsadmins kunnen groepsadmins of moderators verwijderen.

Om iemand te verwijderen, open je het actiemenu naast de naam en selecteer je **Van groep verwijderen**.

![Actie Van groep verwijderen in het menu van een lid](member_remove.png)

Wanneer iemand uit een groep wordt verwijderd:

- Verliest die persoon toegang tot de groep en de subgroepen en ontvangt die geen groepsmeldingen meer.
- Blijven bestaande reacties en stemmen van die persoon behouden.
- Verdwijnen privépeilingen van het dashboard en uit de stemlijst van die persoon. Openbare peilingen blijven leesbaar, maar die persoon kan niet stemmen tenzij die opnieuw wordt uitgenodigd. Als iemand de groep verlaat terwijl een peiling gesloten is, behoudt die geen stemrecht wanneer de peiling wordt heropend.

Je kunt verwijderde leden later weer toevoegen. Wanneer ze opnieuw lid worden, krijgen ze weer toegang en worden hun bestaande stemmen in actieve peilingen hersteld.

<!-- translation-section: leaving-group -->

## Groep verlaten

Om een groep te verlaten, open je **Instellingen** op de groepspagina en selecteer je **Groep verlaten**.

Een groep verlaten heeft dezelfde gevolgen voor de toegang tot de groep en subgroepen als verwijdering door een groepsadmin.

![Actie Groep verlaten op de instellingenpagina van Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Titel aanmaken

De titel van een lid geeft de rol binnen de groep aan of de organisatie die het lid vertegenwoordigt. Jij of een groepsadmin kan jouw titel instellen of wijzigen door **Titel aanmaken** te selecteren in het actiemenu naast jouw naam op het tabblad **Leden**.

![Actie Titel aanmaken in het menu van een lid](member_set_title.png)

Je kunt in verschillende subgroepen verschillende titels hebben.

<!-- translation-section: member-email-addresses -->

## E-mailadressen van leden

Alleen groepsadmins kunnen de e-mailadressen van leden zien.

Om alle e-mailadressen van leden in de groep en de subgroepen te bekijken, [exporteer je de groepsgegevens](/en/user_manual/groups/data_export) als CSV-bestand en open je het bestand in Microsoft Excel of Google Sheets.

Je kunt op het tabblad **Leden** ook zoeken op e-mailadres om een specifieke persoon te vinden en te beheren.
