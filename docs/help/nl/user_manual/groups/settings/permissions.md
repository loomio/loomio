---
title: Rollen en toestemmingen
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 324cfb448515795e
  group-admin: 1fab4488c652bd87
  moderator: 05ea131b0e3c6307
  member: 23ebde46f5b7750c
  comparing-roles: 17c46780390be7ed
  group-permissions: e1757720eaa96f97
  changing-roles: 2bf62494ff4b0ad7
title_source: 17060310ffb1e91b
title_generated: '083ce350332dd2ab'
---

<!-- translation-section: introduction -->

# Rollen en toestemmingen

Groepen hebben drie lidmaatschapsrollen: **groepsadmin**, **moderator** en **lid**. Rollen en toestemmingen werken samen, zodat je taken voor begeleiding en moderatie kunt verdelen zonder iedereen volledige controle als admin te geven.

<!-- translation-section: group-admin -->

## Groepsadmin

Groepsadmins hebben volledige controle over de groep, waaronder het profiel, de privacy, toestemmingen, abonnementen, rollen van leden, het verwijderen van admins of moderators, e-mailadressen in de ledenlijst, stemgewichten, chatbots, gegevensexport en verwijdering. Groepsadmins kunnen ook elke actie uitvoeren die beschikbaar is voor moderators en leden.

We raden aan om minstens twee groepsadmins te hebben, zodat iemand de groep altijd kan beheren.

<!-- translation-section: moderator -->

## Moderator

Moderators begeleiden de dagelijkse discussies en besluitvorming in de groep. Een moderator heeft **threadadmin**-toestemmingen voor elke thread en peiling in de groep en kan altijd threads starten, peilingen starten, aankondigingen versturen, gasten uitnodigen, labels maken en sjablonen maken—zelfs wanneer die toestemmingen voor gewone leden zijn uitgeschakeld.

Moderators kunnen geen groepsinstellingen of toestemmingen wijzigen, de rollen van anderen wijzigen, groepsadmins of andere moderators verwijderen, e-mailadressen van leden in de ledenlijst bekijken, stemgewichten van de groep instellen, de facturering beheren of de groep exporteren of verwijderen. De meeste acties om inhoud uit threads en peilingen te verwijderen, verplaatsen items naar de prullenbak in plaats van ze permanent te wissen, waardoor moderatie weinig risico met zich meebrengt.

Standaard kunnen alleen groepsadmins nieuwe leden uitnodigen, lidmaatschapsverzoeken goedkeuren en leden verwijderen. Groepsadmins kunnen moderators (of alle leden) toestaan om uitnodigingen en lidmaatschapsverzoeken af te handelen in de toestemmingsinstellingen hieronder; wanneer moderators deze toestemming hebben, kunnen ze ook gewone leden verwijderen en openstaande uitnodigingen annuleren.

Als je alleen wilt dat iemand een enkele discussie of peiling beheert in plaats van de hele groep, maak die persoon dan **threadadmin** van die thread in plaats van groepsmoderator.

<!-- translation-section: member -->

## Lid

Leden nemen deel aan discussies, reacties en peilingen. Wat leden kunnen maken of beheren—zoals threads starten, peilingen starten, discussies bewerken of aankondigingen versturen—wordt bepaald door de toestemmingsinstellingen hieronder.

<!-- translation-section: comparing-roles -->

## Rollen vergelijken

| Mogelijkheid | Groepsadmin | Moderator | Lid |
| --- | --- | --- | --- |
| Groepsinstellingen, privacy, toestemmingen, rollen, facturering, chatbots, stemgewichten beheren, of de groep exporteren en verwijderen | Altijd | Nee | Nee |
| Groepsadmins of moderators verwijderen | Altijd | Nee | Nee |
| Gewone leden verwijderen en openstaande uitnodigingen annuleren | Altijd | Wanneer toegestaan om leden uit te nodigen | Alleen eigen uitnodigingen |
| Leden uitnodigen en lidmaatschapsverzoeken goedkeuren | Altijd | Hieronder in te stellen | Hieronder in te stellen |
| Elke thread, reactie of peiling in de groep modereren (overal threadadmin) | Altijd | Altijd | Alleen eigen threads |
| Threads en peilingen starten, aankondigingen versturen, gasten toevoegen, labels en sjablonen maken | Altijd | Altijd | Hieronder in te stellen |
| Lezen, reageren en stemmen in groepsthreads en peilingen | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Groepstoestemmingen

Open op de groepspagina **Instellingen** en kies **Toestemmingen** om te bepalen wie leden kan uitnodigen, wat gewone leden kunnen doen en (voor groepen die niet geheim zijn) of niet-leden discussies kunnen starten.

![Instellingen voor groepstoestemmingen](group_group_settings_permissions.png)

Gebruik **Wie kan leden uitnodigen en verzoeken goedkeuren** om te kiezen of uitnodigingen en lidmaatschapsverzoeken worden afgehandeld door **Alle leden**, **Moderators en groepsadmins** of **Alleen groepsadmins**. Wanneer moderators leden mogen uitnodigen, kunnen ze ook gewone leden verwijderen en openstaande uitnodigingen annuleren (alleen groepsadmins kunnen groepsadmins of moderators verwijderen).

Andere toestemmingen bepalen of gewone leden:

- Gasten kunnen uitnodigen
- Aankondigingen kunnen versturen
- Subgroepen kunnen maken
- Discussies kunnen starten en beheren
- Labels kunnen maken en beheren
- Reacties kunnen bewerken of verwijderen als de instelling dat toestaat
- Voorstellen en peilingen kunnen starten
- Sjablonen voor discussies en peilingen kunnen maken

Voor groepen die niet geheim zijn, kunnen groepsadmins ook niet-leden toestemming geven om discussies te starten. Een niet-lid dat een discussie start, wordt gast in die thread, maar wordt geen lid van de groep en krijgt geen toegang tot andere privédiscussies.

Met de instelling **Beheerders kunnen de opmerkingen van leden bewerken** kunnen groepsadmins inhoud bewerken die door leden is geschreven. Schakel deze alleen in als jouw groep heeft afgesproken dat groepsadmins reacties van leden mogen wijzigen.

<!-- translation-section: changing-roles -->

## De rol van een lid wijzigen

Om de rol van iemand te wijzigen, open je het tabblad **Leden** op de groepspagina, open je het actiemenu naast hun naam en kies je **Admin**, **Moderator** of **Lid** onder **Rol**.

Groepsadmins en moderators kunnen ook hun eigen actiemenu openen om terug te treden naar een lagere rol. In een subgroep die niet geheim is, kan een admin van de hoofdgroep die lid wordt van de subgroep het eigen actiemenu openen en **Admin** selecteren om subgroepsadmin te worden.
