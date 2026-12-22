---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 8bbc523cd7b7908e
  schedule: 0d6004805ae950fd
  attendance: e73bd68a9bfd5aba
  changes: ca7909970ac98c8d
title: Tapahtumailmoittautuminen
title_source: f9d5e50989eec0cc
title_generated: 9743606612ae55e5
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Tapahtumat

Käytä **Tapahtumailmoittautumista** tapahtuman aikatauluttamiseen ja osallistujien vahvistamiseen. Tapahtumiin sisältyy kattava kalenteri-integraatio: kutsutut saavat vakiomuotoisen kalenterikutsun (`.ics`) ja voivat hyväksyä, merkitä alustavaksi tai hylätä kutsun suoraan kalenterisovelluksessaan — tai vastata Loomiossa vaihtoehdolla **Osallistuu**, **Ehkä** tai **Ei osallistu**.

Valitse **Tapahtumailmoittautuminen**, kun aloitat kyselyn, valitse **Luo tapahtuma** [ryhmän tai yleiskatsauksen kalenterista](/en/user_manual/groups/calendar) tai valitse **Luo tapahtuma** [aikakyselyn johtopäätöksessä](/en/user_manual/polls/meeting_polls#share-an-outcome). Aikakysely etsii parhaan ajankohdan; tapahtuma pyytää ihmisiä vahvistamaan osallistumisensa valittuna ajankohtana.

<!-- translation-section: schedule -->

## Tapahtuman aikatauluttaminen

![Tapahtuman aikatauluttaminen](event_form.png)

Anna tapahtumalle otsikko, alkamis- ja päättymisaika sekä paikka tai kokouslinkki. Valitse tapahtuman aikavyöhyke tai valitse **Koko päivä**, jos tapahtuma kestää yhden tai useamman kokonaisen päivän. Aseta vastausaika; oletusarvoisesti ilmoittautuminen sulkeutuu, kun tapahtuma alkaa.

Tapahtumissa käytetään samoja oikeuksia kuin muissa kyselyissä. Henkilöt, jotka voivat aloittaa kyselyitä, voivat luoda tapahtumia, ja ketjun ylläpitäjät voivat muokata tai peruuttaa niitä. Osallistumisvastaukset ovat nimellisiä ja samanarvoisia.

<!-- translation-section: attendance -->

## Osallistumisen vahvistaminen ja kalenterivastaukset

![Osallistumisen vahvistaminen tapahtumakyselyssä](event_attendance.png)

Kutsu ihmisiä tapahtuman äänestäjien hallintatoiminnoilla. Jokainen kutsuttu saa vakiomuotoisen kalenterikutsun, joka toimii Google Kalenterissa, Apple Kalenterissa (iCloud), Outlookissa ja Microsoft 365:ssä, Fastmailissa, Proton Mailissa, Yahoossa, Zohossa sekä muissa kalenterisovelluksissa, jotka tukevat sähköpostivastauksia (iMIP).

Kun joku vastaa kalenterisovelluksessaan, Loomio kirjaa hänen äänensä automaattisesti:

- **Hyväksyä** kirjaa vastaukseksi **Osallistuu**.
- **Alustava / Ehkä** kirjaa vastaukseksi **Ehkä**.
- **Hylkää** kirjaa vastaukseksi **Ei osallistu**.

Ihmiset voivat myös vastata tai muuttaa vastaustaan suoraan Loomiossa käyttämällä vaihtoehtoja **Osallistuu**, **Ehkä** ja **Ei osallistu**. Jos kalenterisovellus ei lähetä sähköpostivastauksia, vastaa Loomiossa käyttämällä kutsussa olevaa linkkiä.

**Ei vastausta** tarkoittaa, että Loomiolla ei ole kyseisen henkilön osallistumisvastausta. Se ei kerro, onko hän saanut tai lukenut kutsun. Sähköpostin toimitustiedot ovat erillään osallistumisesta.

Osallistuminen näytetään kolmena ryhmänä — **Osallistuu**, **Ehkä** ja **Ei osallistu** — joista jokainen näyttää lukumäärän ja osallistujien profiilikuvat, ja nimet näkyvät osoittimen ollessa kuvan päällä tai kohdistettaessa siihen. Valitse **Näytä lisää** ladataksesi lisää profiilikuvia suuremmissa ryhmissä. **Ei vastausta** näkyy erikseen alapuolella.

<!-- translation-section: changes -->

## Tapahtuman muuttaminen tai peruuttaminen

Tapahtuman otsikon, paikan, tietojen tai aikataulun muokkaaminen lähettää päivitetyt kalenterikutsut kaikille, jotka ovat aiemmin saaneet kutsun, ja päivittää merkinnän heidän kalenterisovelluksessaan. Alkamis- tai päättymisajan muutos pyytää uudet osallistumisvahvistukset.

Valitse **Peruuta tapahtuma** peruuttaaksesi tapahtuman ja lähettääksesi kalenteriperuutukset, jotta tapahtuma merkitään peruutetuksi kutsuttujen kalentereissa. Ilmoittautumisen sulkeminen etuajassa päättää vastaamisen, mutta pitää tapahtuman aikataulutettuna.

Jos vaihdat sähköpostiosoitteesi Loomiossa, henkilökohtaiset kalenterikutsuosoitteesi vaihtuvat automaattisesti, jotta vastaukset kohdistuvat edelleen nykyiseen sähköpostiosoitteeseesi.

Tapahtumat näkyvät myös [ryhmän ja yleiskatsauksen kalentereissa](/en/user_manual/groups/calendar). Ryhmän kalenterin tilaaminen antaa ihmisille mahdollisuuden seurata tulevia tehtäviä; heidän on silti vastattava jokaiseen tapahtumaan (Loomiossa tai sen kalenterikutsun kautta) vahvistaakseen osallistumisensa.
