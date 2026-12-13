---
sections:
  introduction: 33c4ce1c59342826
  authentication: e5fe51f7081e921f
  provisioning: 78ae303208080368
  user-object: 7e9e8ff3e48a4055
  list-users: 16e557db2983e597
  example: ce307617f5c7c453
  show-user: ef061aab9e142a98
  examples: cd03c00071f69fe7
  update-user: fc52abc60aa4eb6e
  params: 368f797e2a2b5c3d
  examples-2: 85443b9a17d9d575
  deactivate-user: 19c9b37ded7cad07
  examples-3: 71c895d3a0f08435
  reactivate-user: 03bccb45ded4f11c
  examples-4: 0a3165fe36464e0c
  redact-user: 9560a30820cb43cc
  examples-5: 73d5a5e70718af40
  delete-user: 1aad5e4da586e0ed
  examples-6: '0812d9cf2ce7c015'
  sso-profile-sync-settings: 416144004d040e4f
generated:
  introduction: bdcf821f6a7f2d84
  authentication: e1041d479691ae4e
  provisioning: 19011866a6be651a
  user-object: 8edfa471f95a2c4f
  list-users: 1b5d1ec5b57184f1
  example: d347275eb83c8f6a
  show-user: d96157e15eb128d4
  examples: bc996500f6d1cfd5
  update-user: 95e753e4584cd136
  params: 1acd1d47e0827078
  examples-2: f89ede1e29e09a1d
  deactivate-user: 2b661011bfa277d8
  examples-3: b863c2e59f4b9a18
  reactivate-user: d0dd9bdfd993dccf
  examples-4: eed0d2e6d1a886a6
  redact-user: 1c4a1c6b218e5350
  examples-5: 302dc2a459c37a50
  delete-user: 87e6571f005cfa25
  examples-6: 8201e3af62ab7692
  sso-profile-sync-settings: 25be14a92bd1c5ed
title: Serveri API
title_source: 370e81eb20eece44
title_generated: 9a5b09f59da46919
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Loomio serveri API dokumentatsioon

<!-- seo-description: Kasuta Loomio serveri API-t kasutajakontode loomiseks, gruppide leidmiseks ja liikmesuste haldamiseks oma serveris majutatud Loomio paigalduses. -->

`/api/server0` on mõeldud serveritaseme toiminguteks. Kasutajapõhiste toimingute jaoks, mida tehakse Loomio kasutajakontona, kasuta `/api/user0`.

Kasuta ühte serverivõtit kontode loomiseks ja haldamiseks, gruppide leidmiseks kogu paigalduses ning nende liikmesuste ja rollide haldamiseks. Botikontot, kasutaja API võtit ega gruppidesse kuulumist ei ole vaja. Kasutaja API võtmed järgivad endiselt kasutaja grupiõigusi.

<!-- translation-section: authentication -->

## Autentimine

Võti on serveri keskkonnasäte `SERVER_API_KEY`. Uute paigalduste jaoks loob selle `create_env.sh`.

Saada võti kandjatõendina (bearer token):

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Saada sisselogimisandmed ainult päises `Authorization`. Päringustringides või päringu sisus saadetud API võtmed lükatakse tagasi.

<!-- translation-section: provisioning -->

## Kontode ja liikmesuste haldamine

| Meetod | Otspunkt | Eesmärk |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Loo konto |
| `GET` | `/api/server0/groups` | Leia grupid kogu paigalduses |
| `GET` | `/api/server0/memberships` | Loetle grupi liikmesused |
| `POST` | `/api/server0/memberships` | Kutsu liikmeid või sünkrooni täielik liikmesuste nimekiri |
| `PATCH` | `/api/server0/memberships/:id` | Muuda grupi administraatori ja delegaadi rolle |
| `DELETE` | `/api/server0/memberships/:id` | Tühista üks liikmesus |

Olemasolevate kontode uuendamise, deaktiveerimise, taasaktiveerimise, anonümiseerimise ja kustutamise otspunkte kirjeldatakse allpool.

### Loo konto

`POST /api/server0/users`

Saada objekt `user` koos kohustusliku väljaga `email`. E-posti aadressidest eemaldatakse tühikud ja need teisendatakse väiketähtedeks. Valikulised väljad on `name`, `username` ja `is_admin`.

Siin tähendab `is_admin` instantsi administraatorit; grupi administraatori rolle hallatakse liikmesuste kaudu. Jäta `username` välja, et see loodaks automaatselt. Tundmatud väljad lükatakse tagasi.

```bash
curl https://loomio.example.org/api/server0/users \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  --json '{
    "user": {
      "email": "ada@example.org",
      "name": "Ada Lovelace",
      "username": "ada",
      "is_admin": false
    }
  }'
```

Vastuseks on HTTP `201` koos objektiga `user`. Vigased väljad või juba kasutusel olev e-posti aadress või kasutajanimi tagastavad HTTP `422`. Konto loomine ei saada kutset, ei logi inimest sisse ega märgi tema e-posti aadressi kinnitatuks. Kutsu ta gruppi liikmesuse otspunkti kaudu, et saata kutse tavapärase teavituste töövoo kaudu.

### Leia grupid

`GET /api/server0/groups`

Loetleb kõik kustutamata grupid, sealhulgas privaatsed grupid ja aegunud tellimusega grupid. Tulemused on järjestatud ID järgi kasvavalt. Kasuta lehekülgedeks jagamiseks parameetreid `limit` (vaikimisi ja maksimaalselt `50`) ja `offset` (vaikimisi `0`).

```bash
curl 'https://loomio.example.org/api/server0/groups?limit=50&offset=0' \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

```json
{
  "groups": [
    {
      "id": 123,
      "key": "examplegroup",
      "name": "Planning group",
      "handle": "planning",
      "parent_id": null,
      "group_privacy": "secret"
    }
  ],
  "meta": {
    "total": 1
  }
}
```

### Loetle liikmesused

`GET /api/server0/memberships?group_id=123`

Parameeter `group_id` on kohustuslik. Tulemused sisaldavad vastu võetud liikmesusi ja ootel kutseid, järjestatuna liikmesuse ID järgi kasvavalt. Tühistatud liikmesusi ei kaasata. Kasuta lehekülgedeks jagamiseks parameetreid `limit` (vaikimisi ja maksimaalselt `50`) ja `offset` (vaikimisi `0`).

```bash
curl 'https://loomio.example.org/api/server0/memberships?group_id=123&limit=50&offset=0' \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

```json
{
  "memberships": [
    {
      "id": 456,
      "group_id": 123,
      "user_id": 789,
      "user_email": "ada@example.org",
      "user_name": "Ada Lovelace",
      "admin": false,
      "delegate": false,
      "accepted_at": null,
      "pending": true
    }
  ],
  "meta": {
    "total": 1
  }
}
```

`admin` ja `delegate` on grupi rollid. `accepted_at` on vastuvõtmise ajatempel või `null`, kui kutse on veel ootel. See otspunkt ei avalda kutsetõendeid, sisselogimisandmeid ega hääli.

### Kutsu või sünkrooni liikmeid

`POST /api/server0/memberships`

Saada kohustuslik `group_id` ja massiiv `emails`. Vaikimisi lisab see loetletud inimesed, kellel ei ole veel aktiivset liikmesust, jättes kõik teised alles. E-posti aadressidest eemaldatakse tühikud, need teisendatakse väiketähtedeks ja duplikaadid eemaldatakse.

Uute aadresside jaoks luuakse kontod ja ootel kutsed. Sama organisatsiooni mõne teise aktiivse grupi olemasolevad kinnitatud liikmed võetakse vastu automaatselt, vastavalt kasutaja API kutsete töövoole.

```bash
curl https://loomio.example.org/api/server0/memberships \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  --json '{
    "group_id": 123,
    "emails": [
      "ada@example.org",
      "alex@example.org"
    ]
  }'
```

Täieliku liikmesuste nimekirja sünkroonimiseks määra selgesõnaliselt `remove_absent` väärtuseks `true`. Kõik nimekirjast puuduvad inimesed eemaldatakse sellest grupist ja selle alamgruppidest. Tühi massiiv koos parameetriga `remove_absent: true` eemaldab kõik, sealhulgas grupi administraatorid. Kui soovid inimesi ainult lisada, jäta `remove_absent` välja või määra selleks `false`. Aktsepteeritakse ka vanemaid väärtusi `1` ja `0`.

```bash
curl https://loomio.example.org/api/server0/memberships \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  --json '{
    "group_id": 123,
    "emails": [
      "ada@example.org"
    ],
    "remove_absent": true
  }'
```

```json
{
  "added_emails": [],
  "removed_emails": [
    "alex@example.org"
  ]
}
```

Sama päringu kordamine ei loo topeltliikmesusi ega saada korduvaid kutseid. Tühistatud liikme uuesti kutsumine taastab tema ligipääsu grupile ilma varasemat grupi administraatori rolli taastamata. Uued kutsed ja rollimuudatused kasutavad tavapärast teavituste töövoogu, ilma et tegutsejaks märgitaks ühtegi kasutajat.

Puuduvad või vigases vormingus e-posti nimekirjad ja vigased tõeväärtused tagastavad HTTP `400`. Nimekirjas olev deaktiveeritud konto tagastab HTTP `422`; taasaktiveeri see enne lisamist eraldi.

Vigased kontoandmed, tellimuse piirangud või muud tõrked tühistavad kogu sünkroonimise, sealhulgas uute kontode loomise ja liikmesuste eemaldamise. Lisamine eeldab aktiivset gruppi ja allub tellimuse liikmete arvu piirangutele.

### Uuenda liikmesuse rolle

`PATCH /api/server0/memberships/:id`

Saada objekt `membership`, mis sisaldab ühte või mõlemat tõeväärtuse välja `admin` ja `delegate`. Välja jäetud rollid jäävad muutmata. Tundmatud väljad lükatakse tagasi; selle otspunktiga ei saa liikmesust üle kanda, kutset vastu võtta ega häälekaalusid muuta.

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  --json '{
    "membership": {
      "admin": true,
      "delegate": false
    }
  }'
```

Tagastab objekti `membership` samade väljadega nagu liikmesuste loendis. Rolli andmine loob tavapärase rolliteavituse; muutmata rolli kordamine uut teavitust ei saada. Rollimuudatused eeldavad aktiivset gruppi. Tühistatud liikmesused tagastavad HTTP `404`.

### Eemalda üks liikmesus

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Tagastab `{"success": true}`. Eemaldamine tühistab ligipääsu grupile ja selle alamgruppidele, sealhulgas ligipääsu teemadele ja hääletamisõiguse aktiivsetes hääletustes. See ei kustuta kontot, ei muuda teisi gruppe ega eemalda otselõimede ligipääsu.

Eemaldamise kordamine õnnestub. Liikmesusi saab eemaldada ka aegunud tellimusega gruppidest; kustutatud grupid tagastavad HTTP `404`.

<!-- translation-section: user-object -->

## Kasutaja objekt

Kasutaja vastused kasutavad järgmist kuju:

```json
{
  "id": 123,
  "name": "Ada Lovelace",
  "username": "ada",
  "email": "ada@example.org",
  "is_admin": false,
  "active": true,
  "deactivated_at": null,
  "identities": [
    {
      "id": 456,
      "identity_type": "oauth",
      "uid": "external-123",
      "email": "ada@example.org",
      "name": "Ada Lovelace"
    }
  ]
}
```

<!-- translation-section: list-users -->

## Loetle kasutajad

Loetle kõik Loomio paigalduse kasutajakontod.

`GET /api/server0/users`

<!-- translation-section: example -->

### Näide

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Tagastab:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Kuva kasutaja

Leia kasutaja tema Loomio kasutaja ID või välise identiteedi järgi.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Näited

Loomio kasutaja ID järgi:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Välise identiteedi järgi:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Tagastab:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Uuenda kasutajat

Uuenda Loomio kasutaja ID või välise identiteedi järgi leitud kasutaja profiilivälju.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parameetrid

| Väli | Kirjeldus |
| --- | --- |
| `name` | Kuvatav nimi |
| `username` | Loomio kasutajanimi |
| `email` | E-posti aadress |

<!-- translation-section: examples-2 -->

### Näited

Loomio kasutaja ID järgi:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Välise identiteedi järgi:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Tagastab uuendatud kasutaja:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Deaktiveeri kasutaja

Deaktiveeri Loomio kasutaja ID või välise identiteedi järgi leitud kasutajakonto.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Näited

Loomio kasutaja ID järgi:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Välise identiteedi järgi:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Tagastab:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Kasutaja taasaktiveerimine

Taasaktiveeri inaktiveeritud kasutajakonto selle Loomio kasutaja ID või välise identiteedi järgi.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Näited

Loomio kasutaja ID järgi:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Välise identiteedi järgi:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Tagastab:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Kasutaja anonüümimine

Anonüümimine säilitab kasutaja kommentaarid ja muu kasutaja loodud sisu tema gruppides, kuid eemaldab teadaolevad isikut tuvastavad andmed, nagu nimi, lühitutvustus, profiilipilt, e-posti aadress, sisselogimisandmed, identiteedid ja aktiivsed seansid.

See on soovitatav viis kasutaja eemaldamiseks Loomiost.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Näited

Loomio kasutaja ID järgi:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Välise identiteedi järgi:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Tagastab:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Kasutaja kustutamine

Kustutamine eemaldab kasutaja ja tema loodud kirjed. Kommentaarid eemaldatakse lõimedest, hääled eemaldatakse hääletustelt ning kasutaja loodud grupid, arutelud, hääletused ja muud kirjed võidakse samuti andmebaasiseoste kaudu kustutada.

See on väga hävitav toiming. Selle asemel on tungivalt soovitatav kasutada anonüümimist.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Näited

Loomio kasutaja ID järgi:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Välise identiteedi järgi:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Tagastab:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## SSO profiili sünkroonimise seaded

Kasuta neid seadeid, kui Loomio profiilivälju haldab mõni teine süsteem.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` takistab kasutajatel neid välju ise muuta:

| Väli | Märkused |
| --- | --- |
| `name` | Hallatakse välise sünkroonimisega |
| `username` | Hallatakse välise sünkroonimisega |
| `email` | Hallatakse välise sünkroonimisega |
| `avatar_kind` / `uploaded_avatar` | Hallatakse välise sünkroonimisega |

Kasutajad saavad endiselt muuta Loomio-kohaseid välju, nagu `short_bio` ja `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` uuendab välju `name` ja `email` SSO sisselogimisandmete põhjal. Jäta see välja kommenteerituks või määramata, kui väline sünkroonimisskript peaks olema nende uuenduste ainus allikas.

`LOOMIO_SSO_FORCE_USER_ATTRS` töötab olemasolevate paigalduste puhul endiselt. See nii keelab kasutaja muudatused kui ka uuendab välju `name` ja `email` SSO sisselogimisel.
