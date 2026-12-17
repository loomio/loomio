---
title: Roolit ja käyttöoikeudet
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
  introduction: 4a70b46c312e7f2c
  group-admin: bb655944042c9f7b
  moderator: 0074cff6c754579d
  member: ffb24b0da3ed0274
  comparing-roles: 0acbb4aaf364f680
  group-permissions: 1b1ebb9e8da06e2b
  changing-roles: 97a3c1e78dae5870
title_source: 17060310ffb1e91b
title_generated: 06b1ed2787bb1cd1
---

<!-- translation-section: introduction -->

# Roolit ja käyttöoikeudet

Ryhmissä on kolme jäsenroolia: **ryhmän ylläpitäjä**, **moderaattori** ja **jäsen**. Roolit ja käyttöoikeudet toimivat yhdessä, jotta voitte jakaa fasilitointi- ja moderointitehtäviä antamatta kaikille täysiä hallintaoikeuksia.

<!-- translation-section: group-admin -->

## Ryhmän ylläpitäjä

Ryhmän ylläpitäjillä on täysi hallinta ryhmään, mukaan lukien sen profiili, yksityisyys, käyttöoikeudet, tilaukset, jäsenten roolit, ylläpitäjien tai moderaattorien poistaminen, jäsenluettelon sähköpostiosoitteet, äänipainot, chatbotit, tietojen vienti ja ryhmän poistaminen. Ryhmän ylläpitäjät voivat myös tehdä kaikki moderaattoreille ja jäsenille kuuluvat toiminnot.

Suosittelemme vähintään kahta ryhmän ylläpitäjää, jotta joku voi aina hallita ryhmää.

<!-- translation-section: moderator -->

## Moderaattori

Moderaattorit fasilitoivat päivittäisiä keskusteluja ja päätöksentekoa koko ryhmässä. Moderaattorilla on **ketjun ylläpitäjän** oikeudet jokaiseen ryhmän ketjuun ja kyselyyn, ja hän voi aina aloittaa ketjuja, aloittaa kyselyjä, lähettää tiedotteita, kutsua vieraita, luoda tunnisteita ja luoda malleja – myös silloin, kun nämä oikeudet on poistettu tavallisilta jäseniltä.

Moderaattorit eivät voi muuttaa ryhmän asetuksia tai käyttöoikeuksia, vaihtaa muiden rooleja, poistaa ryhmän ylläpitäjiä tai muita moderaattoreita, nähdä jäsenten sähköpostiosoitteita luettelossa, asettaa ryhmän äänipainoja, hallita laskutusta tai viedä tai poistaa ryhmää. Useimmat sisällön poistotoiminnot ketjuissa ja kyselyissä hylkäävät kohteet pysyvän poistamisen sijaan, mikä pitää moderoinnin riskittömänä.

Oletuksena vain ryhmän ylläpitäjät voivat kutsua uusia jäseniä, hyväksyä liittymispyyntöjä ja poistaa jäseniä. Ryhmän ylläpitäjät voivat sallia moderaattorien (tai kaikkien jäsenten) hoitaa kutsuja ja liittymispyyntöjä alla olevissa käyttöoikeusasetuksissa; kun moderaattoreilla on tämä oikeus, he voivat myös poistaa tavallisia jäseniä ja peruuttaa odottavia kutsuja.

Jos haluat, että henkilö hallitsee vain yhtä keskustelua tai kyselyä koko ryhmän sijaan, tee hänestä kyseisen ketjun **ketjun ylläpitäjä** ryhmän moderaattorin sijaan.

<!-- translation-section: member -->

## Jäsen

Jäsenet osallistuvat keskusteluihin, kommentointiin ja kyselyihin. Se, mitä jäsenet voivat luoda tai hallita – kuten ketjujen aloittaminen, kyselyjen aloittaminen, keskustelujen muokkaaminen tai tiedotteiden lähettäminen – määritetään alla olevissa käyttöoikeusasetuksissa.

<!-- translation-section: comparing-roles -->

## Roolien vertailu

| Oikeus | Ryhmän ylläpitäjä | Moderaattori | Jäsen |
| --- | --- | --- | --- |
| Hallita ryhmän asetuksia, yksityisyyttä, käyttöoikeuksia, rooleja, laskutusta, chatbotteja, äänipainoja tai viedä ja poistaa ryhmä | Aina | Ei | Ei |
| Poistaa ryhmän ylläpitäjiä tai moderaattoreita | Aina | Ei | Ei |
| Poistaa tavallisia jäseniä ja peruuttaa odottavia kutsuja | Aina | Kun saa kutsua jäseniä | Vain omat kutsut |
| Kutsua jäseniä ja hyväksyä liittymispyyntöjä | Aina | Määritettävissä alla | Määritettävissä alla |
| Moderoida mitä tahansa ryhmän ketjua, kommenttia tai kyselyä (ketjun ylläpitäjä kaikkialla) | Aina | Aina | Vain omat ketjut |
| Aloittaa ketjuja ja kyselyjä, lähettää tiedotteita, lisätä vieraita, luoda tunnisteita ja malleja | Aina | Aina | Määritettävissä alla |
| Lukea, kommentoida ja äänestää ryhmän ketjuissa ja kyselyissä | Kyllä | Kyllä | Kyllä |

<!-- translation-section: group-permissions -->

## Ryhmän käyttöoikeudet

Avaa ryhmän sivulla **asetukset** ja valitse **Käyttöoikeudet** määrittääksesi, kuka voi kutsua jäseniä, mitä tavalliset jäsenet voivat tehdä ja (ryhmissä, jotka eivät ole salaisia) voivatko muut kuin jäsenet aloittaa keskusteluja.

![Ryhmän käyttöoikeusasetukset](group_group_settings_permissions.png)

Valitse asetuksella **Kuka voi kutsua jäseniä ja hyväksyä pyyntöjä**, hoitavatko kutsuja ja liittymispyyntöjä **Kaikki jäsenet**, **Moderaattorit ja ryhmän ylläpitäjät** vai **Vain ryhmän ylläpitäjät**. Kun moderaattorit saavat kutsua jäseniä, he voivat myös poistaa tavallisia jäseniä ja peruuttaa odottavia kutsuja (vain ryhmän ylläpitäjät voivat poistaa ryhmän ylläpitäjiä tai moderaattoreita).

Muilla käyttöoikeuksilla määritetään, voivatko tavalliset jäsenet:

- kutsua vieraita
- lähettää tiedotteita
- luoda alaryhmiä
- aloittaa ja hallita keskusteluja
- luoda ja hallita tunnisteita
- muokata tai poistaa kommentteja, kun asetus sallii sen
- aloittaa ehdotuksia ja kyselyjä
- luoda keskustelu- ja kyselymalleja

Ryhmissä, jotka eivät ole salaisia, ryhmän ylläpitäjät voivat myös sallia keskustelujen aloittamisen muille kuin jäsenille. Keskustelun aloittavasta henkilöstä tulee kyseisen ketjun vieras, mutta hänestä ei tule ryhmän jäsentä eikä hän saa pääsyä muihin yksityisiin keskusteluihin.

**Järjestelmänvalvojat voivat muokata jäsenten kommentteja** -asetus antaa ryhmän ylläpitäjille oikeuden muokata jäsenten kirjoittamaa sisältöä. Ota se käyttöön vain, jos ryhmäsi on sopinut, että ryhmän ylläpitäjät saavat muuttaa jäsenten kommentteja.

<!-- translation-section: changing-roles -->

## Jäsenen roolin vaihtaminen

Voit vaihtaa henkilön roolin avaamalla ryhmän sivulla **Jäsenet**-välilehden, avaamalla hänen nimensä vieressä olevan toimintovalikon ja valitsemalla kohdasta **Rooli** vaihtoehdon **Ylläpitäjä**, **Moderaattori** tai **Jäsen**.

Ryhmän ylläpitäjät ja moderaattorit voivat myös avata oman toimintovalikkonsa siirtyäkseen alempaan rooliin. Alaryhmässä, joka ei ole salainen, alaryhmään liittyvä pääryhmän ylläpitäjä voi avata oman toimintovalikkonsa ja valita **Ylläpitäjä** tullakseen alaryhmän ylläpitäjäksi.
