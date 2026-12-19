---
title: Rollen en toestemmingen
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 6a2be2f573ffe54f
  group-admin: 28e764aa32f74c21
  moderator: a8ab4c087325b222
  member: c8ee9c9b0dce49fa
  comparing-roles: 93e4fd0f165d3d4d
  group-permissions: 4a7883db63b54e2b
  changing-roles: eace1e8769083c56
title_source: 17060310ffb1e91b
title_generated: '083ce350332dd2ab'
---

<!-- translation-section: introduction -->

# Rollen en toestemmingen

Groepen hebben drie rollen: **admin**, **moderator** en **lid**.

<!-- translation-section: group-admin -->

## Admin

Admins hebben volledige controle over de groep: instellingen, privacy, toestemmingen, rollen, abonnementen, e-mailadressen in de ledenlijst, stemgewichten, chatbots, gegevensexport en verwijdering.

We raden aan om minstens twee admins te hebben, zodat iemand de groep altijd kan beheren.

<!-- translation-section: moderator -->

## Moderator

Moderators kunnen altijd threads en peilingen starten, aankondigingen versturen, gasten uitnodigen, labels en sjablonen maken en elke thread, reactie of peiling in de groep bewerken, verplaatsen, vastzetten, sluiten of verwijderen—zelfs wanneer die toestemmingen voor leden zijn uitgeschakeld.

Moderators kunnen geen groepsinstellingen bewerken, e-mailadressen van leden bekijken, stemgewichten instellen, de facturering beheren, de groep exporteren of verwijderen, of anderen admin of moderator maken.

Onder **Toestemmingen** hieronder kunnen admins moderators ook toestaan om mensen uit te nodigen, lidmaatschapsverzoeken te beoordelen en leden te verwijderen. Alleen admins kunnen admins of andere moderators verwijderen.

<!-- translation-section: member -->

## Lid

Leden lezen, reageren en stemmen in groepsthreads en peilingen. Gebruik de toestemmingsinstellingen hieronder om te bepalen wat leden kunnen maken of beheren.

<!-- translation-section: comparing-roles -->

## Rollen vergelijken

| Mogelijkheid | Admin | Moderator | Lid |
| --- | --- | --- | --- |
| Groepsinstellingen, rollen, facturering, stemgewichten, chatbots bewerken, of de groep exporteren en verwijderen | Altijd | Nee | Nee |
| Admins of moderators verwijderen | Altijd | Nee | Nee |
| Leden verwijderen en openstaande uitnodigingen annuleren | Altijd | Wanneer toegestaan om leden uit te nodigen | Alleen eigen uitnodigingen |
| Leden uitnodigen en lidmaatschapsverzoeken goedkeuren | Altijd | Hieronder in te stellen | Hieronder in te stellen |
| Elke thread, reactie of peiling bewerken, verplaatsen, vastzetten, sluiten of verwijderen | Altijd | Altijd | Alleen eigen threads |
| Threads en peilingen starten, aankondigingen versturen, gasten uitnodigen, labels en sjablonen maken | Altijd | Altijd | Hieronder in te stellen |
| Lezen, reageren en stemmen in groepsthreads en peilingen | Ja | Ja | Ja |

<!-- translation-section: group-permissions -->

## Groepstoestemmingen

Open op de groepspagina **Instellingen** en kies **Toestemmingen** om te bepalen wie leden kan uitnodigen, wat leden kunnen doen en (voor groepen die niet geheim zijn) of niet-leden discussies kunnen starten.

![Instellingen voor groepstoestemmingen](group_group_settings_permissions.png)

Gebruik **Wie kan leden uitnodigen en verzoeken goedkeuren** om te kiezen of uitnodigingen en lidmaatschapsverzoeken worden afgehandeld door **Alle leden**, **Moderators en groepsadmins** of **Alleen groepsadmins**. Wanneer moderators leden mogen uitnodigen, kunnen ze ook leden verwijderen en openstaande uitnodigingen annuleren (alleen admins kunnen admins of moderators verwijderen).

Andere toestemmingen bepalen of leden:

- Gasten kunnen uitnodigen
- Iedereen in de groep een melding kunnen sturen over een thread of via `@mentioning` van de groep (makers van peilingen kunnen altijd kiezers uitnodigen en een melding sturen voor peilingen die ze starten)
- Subgroepen kunnen maken
- Discussies kunnen starten en beheren
- Labels kunnen maken en beheren
- Reacties kunnen bewerken of verwijderen als de instelling dat toestaat
- Voorstellen en peilingen kunnen starten
- Sjablonen voor discussies en peilingen kunnen maken

Voor groepen die niet geheim zijn, kunnen admins ook niet-leden toestemming geven om discussies te starten. Een niet-lid dat een discussie start, wordt gast in die thread, maar wordt geen lid van de groep en krijgt geen toegang tot andere privédiscussies.

Met de instelling **Beheerders kunnen de opmerkingen van leden bewerken** kunnen admins inhoud bewerken die door leden is geschreven. Schakel deze alleen in als jouw groep heeft afgesproken dat admins reacties van leden mogen wijzigen.

<!-- translation-section: changing-roles -->

## De rol van een lid wijzigen

Om de rol van iemand te wijzigen, open je het tabblad **Leden** op de groepspagina, selecteer je een of meer leden door op hun avatars te klikken en kies je **Rol → Admin**, **Moderator** of **Lid**. Een groep moet ten minste één admin behouden.

Admins en moderators kunnen ook hun eigen avatar selecteren en **Rol** openen om terug te treden naar een lagere rol. In een subgroep die niet geheim is, kan een admin van de hoofdgroep die lid wordt van de subgroep de eigen avatar selecteren en **Rol → Admin** kiezen om subgroepsadmin te worden.
