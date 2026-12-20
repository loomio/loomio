---
title: Roolit ja käyttöoikeudet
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
  introduction: 5a0547c53ca46b52
  group-admin: 1f4dbb9ae789e79c
  moderator: 85a9898184d3cb3e
  member: 8489a29f642cfeb8
  comparing-roles: b56f1680d38ef897
  group-permissions: '08d13db4063b2db5'
  changing-roles: cb927eaaec566145
title_source: 17060310ffb1e91b
title_generated: 06b1ed2787bb1cd1
---

<!-- translation-section: introduction -->

# Roolit ja käyttöoikeudet

Ryhmissä on kolme roolia: **ylläpitäjä**, **moderaattori** ja **jäsen**.

<!-- translation-section: group-admin -->

## Ylläpitäjä

Ylläpitäjillä on täysi hallinta ryhmään: asetukset, yksityisyys, käyttöoikeudet, roolit, tilaukset, jäsenluettelon sähköpostiosoitteet, äänipainot, chatbotit, tietojen vienti ja poistaminen.

Suosittelemme vähintään kahta ylläpitäjää, jotta joku voi aina hallita ryhmää.

<!-- translation-section: moderator -->

## Moderaattori

Moderaattorit voivat aina aloittaa ketjuja ja kyselyjä, lähettää tiedotteita, kutsua vieraita, luoda tunnisteita ja malleja sekä muokata, siirtää, kiinnittää, sulkea tai poistaa minkä tahansa ryhmän ketjun, kommentin tai kyselyn – myös silloin, kun nämä oikeudet on poistettu jäseniltä.

Moderaattorit eivät voi muokata ryhmän asetuksia, nähdä jäsenten sähköpostiosoitteita, asettaa äänipainoja, hallita laskutusta, viedä tai poistaa ryhmää tai tehdä muista ylläpitäjiä tai moderaattoreita.

Alla olevassa **Käyttöoikeudet**-kohdassa ylläpitäjät voivat myös sallia moderaattorien kutsua ihmisiä, tarkistaa liittymispyyntöjä ja poistaa jäseniä. Vain ylläpitäjät voivat poistaa ylläpitäjiä tai muita moderaattoreita.

<!-- translation-section: member -->

## Jäsen

Jäsenet lukevat, kommentoivat ja äänestävät ryhmän ketjuissa ja kyselyissä. Käytä alla olevia käyttöoikeusasetuksia määrittääksesi, mitä jäsenet voivat luoda tai hallita.

<!-- translation-section: comparing-roles -->

## Roolien vertailu

| Oikeus | Ylläpitäjä | Moderaattori | Jäsen |
| --- | --- | --- | --- |
| Muokata ryhmän asetuksia, rooleja, laskutusta, äänipainoja, chatbotteja tai viedä ja poistaa ryhmä | Aina | Ei | Ei |
| Poistaa ylläpitäjiä tai moderaattoreita | Aina | Ei | Ei |
| Poistaa jäseniä ja peruuttaa odottavia kutsuja | Aina | Kun saa kutsua jäseniä | Vain omat kutsut |
| Kutsua jäseniä ja hyväksyä liittymispyyntöjä | Aina | Määritettävissä alla | Määritettävissä alla |
| Muokata, siirtää, kiinnittää, sulkea tai poistaa mitä tahansa ketjua, kommenttia tai kyselyä | Aina | Aina | Vain omat ketjut |
| Aloittaa ketjuja ja kyselyjä, lähettää tiedotteita, kutsua vieraita, luoda tunnisteita ja malleja | Aina | Aina | Määritettävissä alla |
| Lukea, kommentoida ja äänestää ryhmän ketjuissa ja kyselyissä | Kyllä | Kyllä | Kyllä |

<!-- translation-section: group-permissions -->

## Ryhmän käyttöoikeudet

Avaa ryhmän sivulla **asetukset** ja valitse **Käyttöoikeudet** määrittääksesi, kuka voi kutsua jäseniä, mitä jäsenet voivat tehdä ja (ryhmissä, jotka eivät ole salaisia) voivatko muut kuin jäsenet aloittaa keskusteluja.

![Ryhmän käyttöoikeusasetukset](group_group_settings_permissions.png)

Valitse asetuksella **Kuka voi kutsua jäseniä ja hyväksyä pyyntöjä**, hoitavatko kutsuja ja liittymispyyntöjä **Kaikki jäsenet**, **Moderaattorit ja ryhmän ylläpitäjät** vai **Vain ryhmän ylläpitäjät**. Kun moderaattorit saavat kutsua jäseniä, he voivat myös poistaa jäseniä ja peruuttaa odottavia kutsuja (vain ylläpitäjät voivat poistaa ylläpitäjiä tai moderaattoreita).

Muilla käyttöoikeuksilla määritetään, voivatko jäsenet:

- kutsua vieraita
- ilmoittaa kaikille ryhmän jäsenille ketjusta tai ryhmän `@mentioning`-maininnalla (kyselyn tekijät voivat aina kutsua äänestäjiä ja ilmoittaa heille aloittamistaan kyselyistä)
- luoda alaryhmiä
- aloittaa ja hallita keskusteluja
- luoda ja hallita tunnisteita
- muokata tai poistaa kommentteja, kun asetus sallii sen
- aloittaa ehdotuksia ja kyselyjä
- luoda keskustelu- ja kyselymalleja

Ryhmissä, jotka eivät ole salaisia, ylläpitäjät voivat myös sallia keskustelujen aloittamisen muille kuin jäsenille. Keskustelun aloittavasta henkilöstä tulee kyseisen ketjun vieras, mutta hänestä ei tule ryhmän jäsentä eikä hän saa pääsyä muihin yksityisiin keskusteluihin.

**Järjestelmänvalvojat voivat muokata jäsenten kommentteja** -asetus antaa ylläpitäjille oikeuden muokata jäsenten kirjoittamaa sisältöä. Ota se käyttöön vain, jos ryhmäsi on sopinut, että ylläpitäjät saavat muuttaa jäsenten kommentteja.

<!-- translation-section: changing-roles -->

## Jäsenen roolin vaihtaminen

Voit vaihtaa henkilön roolin avaamalla ryhmän sivulla **Jäsenet**-välilehden, valitsemalla yhden tai useamman jäsenen napsauttamalla heidän profiilikuviaan ja valitsemalla **Rooli → Ylläpitäjä**, **Moderaattori** tai **Jäsen**. Ryhmässä on oltava vähintään yksi ylläpitäjä.

Ylläpitäjät ja moderaattorit voivat myös valita oman profiilikuvansa ja avata **Rooli**-valikon siirtyäkseen alempaan rooliin. Alaryhmässä, joka ei ole salainen, alaryhmään liittyvä pääryhmän ylläpitäjä voi valita oman profiilikuvansa ja valita **Rooli → Ylläpitäjä** tullakseen alaryhmän ylläpitäjäksi.
