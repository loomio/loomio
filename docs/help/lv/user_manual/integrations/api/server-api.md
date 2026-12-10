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
  introduction: b1b790566fea4189
  authentication: 307dc8697d89c08b
  provisioning: 0ab7732da82e013a
  user-object: 265ddcd3f31eaf7d
  list-users: 72f8619e78555a7a
  example: 0ed717c3d17c7346
  show-user: 98ea6947d98f792b
  examples: 5571a0ee429e410c
  update-user: b0a55e97da01e84a
  params: c7434c4ce166bd72
  examples-2: 55f73b30fc5b4fd3
  deactivate-user: d68ff53c481175da
  examples-3: 0475735f3ead4f6d
  reactivate-user: 3b367c329e7512db
  examples-4: 569897b799adc6fc
  redact-user: 581461c3343c0739
  examples-5: 472ba14252f074ac
  delete-user: 411eb5878a10c2f4
  examples-6: 5582d72f8668c3b1
  sso-profile-sync-settings: fb5bd77516d919c1
title: Servera API
title_source: 370e81eb20eece44
title_generated: f65ebf94da73dc74
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Loomio Servera API dokumentācija

<!-- seo-description: Izmanto Loomio Servera API, lai izveidotu lietotāju kontus, atklātu grupas un pārvaldītu dalību pašmitinātā Loomio instalācijā. -->

`/api/server0` ir paredzēts servera līmeņa darbībām. Izmanto `/api/user0` lietotājam orientētām darbībām, kas tiek veiktas kā Loomio lietotāja konts.

Izmanto vienu servera atslēgu, lai izveidotu un pārvaldītu kontus, atklātu grupas visā instalācijā un pārvaldītu to dalību un lomas. Nav nepieciešams bota konts, lietotāja API atslēga vai dalība grupās. Lietotāja API atslēgas turpina ievērot lietotāja grupas atļaujas.

<!-- translation-section: authentication -->

## Autentifikācija

Atslēga ir `SERVER_API_KEY` iestatījums servera vidē. `create_env.sh` to ģenerē jaunām instalācijām.

Sūti atslēgu kā bearer marķieri:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Sūti akreditācijas datus tikai `Authorization` galvenē. API atslēgas vaicājuma virknēs vai pieprasījuma pamattekstā tiek noraidītas.

<!-- translation-section: provisioning -->

## Kontu un dalības pārvaldība

| Metode | Galapunkts | Mērķis |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Izveidot kontu |
| `GET` | `/api/server0/groups` | Atklāt grupas visā instalācijā |
| `GET` | `/api/server0/memberships` | Uzskaitīt dalībniekus grupā |
| `POST` | `/api/server0/memberships` | Ielūgt dalībniekus vai sinhronizēt pilnu dalības sarakstu |
| `PATCH` | `/api/server0/memberships/:id` | Mainīt grupas administratora un delegāta lomas |
| `DELETE` | `/api/server0/memberships/:id` | Atsaukt vienu dalību |

Esošie kontu atjaunināšanas, deaktivizēšanas, atkārtotas aktivizēšanas, rediģēšanas un dzēšanas galapunkti ir aprakstīti tālāk.

### Izveidot kontu

`POST /api/server0/users`

Nosūti `user` objektu ar obligātu `email`. E-pasta adreses tiek apgrieztas un pārveidotas mazajos burtos. Neobligātie lauki ir `name`, `username` un `is_admin`.

Šeit `is_admin` nozīmē instances administratoru; grupas administratora lomas tiek pārvaldītas dalības iestatījumos. Izlaid `username`, lai tas tiktu ģenerēts automātiski. Nezināmi lauki tiek noraidīti.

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

Atbilde ir HTTP `201` ar `user` objektu. Nederīgi lauki vai jau izmantots e-pasts vai lietotājvārds atgriež HTTP `422`. Konta izveide nenosūta ielūgumu, nepieraksta personu un neatzīmē tās e-pastu kā verificētu. Ielūdz personu grupā, izmantojot dalības galapunktu, lai nosūtītu ielūgumu parastajā paziņojumu darbplūsmā.

### Atklāt grupas

`GET /api/server0/groups`

Uzskaiti visas grupas, kas nav dzēstas, tostarp privātās grupas un grupas ar beigušos abonementu. Rezultāti ir sakārtoti pēc ID augošā secībā. Izmanto `limit` (noklusējums un maksimums `50`) un `offset` (noklusējums `0`), lai pāršķirtu lapas.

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

### Uzskaitīt dalību

`GET /api/server0/memberships?group_id=123`

`group_id` ir obligāts. Rezultātos ir iekļauta apstiprinātā dalība un gaidošie ielūgumi, sakārtoti pēc dalības ID augošā secībā. Atsauktā dalība ir izslēgta. Izmanto `limit` (noklusējums un maksimums `50`) un `offset` (noklusējums `0`) lapošanai.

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

`admin` un `delegate` ir grupas lomas. `accepted_at` ir pieņemšanas laikspiedols vai `null`, kamēr ielūgums gaida apstiprinājumu. Šis galapunkts neatklāj ielūguma marķierus, pieteikšanās akreditācijas datus vai balsis.

### Ielūgt vai sinhronizēt dalībniekus

`POST /api/server0/memberships`

Nosūti obligāto `group_id` un `emails` masīvu. Pēc noklusējuma tas pievieno norādītās personas, kurām vēl nav aktīvas dalības, atstājot visus pārējos neskartus. E-pasta adreses tiek apgrieztas, pārveidotas mazajos burtos un tiek noņemti dublikāti.

Jaunas adreses izveido kontus un gaidošus ielūgumus. Esošie verificētie citas aktīvas grupas dalībnieki tajā pašā organizācijā tiek apstiprināti automātiski, atbilstoši Lietotāja API ielūgumu darbplūsmai.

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

Lai sinhronizētu pilnu dalības sarakstu, skaidri iestati `remove_absent` uz `true`. Ikviens, kura nav sarakstā, tiek noņemts no šīs grupas un tās apakšgrupām. Tukšs masīvs ar `remove_absent: true` noņem visus, tostarp grupas administratorus. Izlaid `remove_absent` vai iestati to uz `false`, ja tikai pievieno personas. Tiek pieņemtas arī mantotās vērtības `1` un `0`.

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

Tā paša pieprasījuma atkārtošana neizveido dublētu dalību un neatkārto ielūgumus. Atsaukta dalībnieka atkārtota ielūgšana atjauno viņa piekļuvi grupai, neatjaunojot iepriekšējo grupas administratora lomu. Jauni ielūgumi un lomu maiņas izmanto parasto paziņojumu darbplūsmu, nereģistrējot nevienu lietotāju kā darbības veicēju.

Trūkstoši vai nepareizi formatēti e-pastu saraksti un nederīgas Būla vērtības atgriež HTTP `400`. Sarakstā iekļauts deaktivizēts konts atgriež HTTP `422`; pirms pievienošanas to skaidri aktivizē atkārtoti.

Nederīgi konta dati, abonementa ierobežojumi vai citas kļūmes atsauc visu sinhronizāciju, tostarp jaunus kontus un dalības noņemšanu. Pievienošanai ir nepieciešama aktīva grupa, un uz to attiecas abonementa dalībnieku ierobežojumi.

### Atjaunināt dalības lomas

`PATCH /api/server0/memberships/:id`

Nosūti `membership` objektu, kas satur vienu vai abus Būla laukus `admin` un `delegate`. Izlaistās lomas paliek nemainīgas. Nezināmi lauki tiek noraidīti; galapunkts nevar pārsūtīt dalību, pieņemt ielūgumu vai mainīt balsošanas svaru.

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

Atgriež `membership` objektu ar tiem pašiem laukiem kā dalības sarakstā. Lomas piešķiršana izveido parasto lomas paziņojumu; nemainītas lomas atkārtošana nepaziņo vēlreiz. Lomu maiņai ir nepieciešama aktīva grupa. Atsauktā dalība atgriež HTTP `404`.

### Noņemt vienu dalību

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Atgriež `{"success": true}`. Noņemšana atsauc piekļuvi grupā un tās apakšgrupās, tostarp piekļuvi tēmām un balsošanas tiesības aktīvās aptaujās. Tā nedzēš kontu, nemaina nesaistītas grupas un nenoņem piekļuvi tiešajiem pavedieniem.

Atkārtota noņemšana ir veiksmīga. Tu vari noņemt dalību no grupām ar beigušos abonementu; dzēstas grupas atgriež HTTP `404`.

<!-- translation-section: user-object -->

## Lietotāja objekts

Lietotāja atbildes izmanto šādu struktūru:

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

## Uzskaitīt lietotājus

Uzskaiti visus lietotāju kontus Loomio instalācijā.

`GET /api/server0/users`

<!-- translation-section: example -->

### Piemērs

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Atgriež:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Parādīt lietotāju

Atrodi lietotāju pēc viņa Loomio lietotāja ID vai ārējās identitātes.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Piemēri

Pēc Loomio lietotāja ID:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Pēc ārējās identitātes:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Atgriež:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Atjaunināt lietotāju

Atjaunini profila laukus lietotājam, kurš atrasts pēc viņa Loomio lietotāja ID vai ārējās identitātes.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametri

| Lauks | Apraksts |
| --- | --- |
| `name` | Redzamais vārds |
| `username` | Loomio lietotājvārds |
| `email` | E-pasta adrese |

<!-- translation-section: examples-2 -->

### Piemēri

Pēc Loomio lietotāja ID:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Pēc ārējās identitātes:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Atgriež atjaunināto lietotāju:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Deaktivizēt lietotāju

Deaktivizē lietotāja kontu, kas atrasts pēc tā Loomio lietotāja ID vai ārējās identitātes.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Piemēri

Pēc Loomio lietotāja ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Pēc ārējās identitātes:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Atgriež:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Atkārtoti aktivizēt lietotāju

Atkārtoti aktivizē deaktivizētu lietotāja kontu, kas atrasts pēc tā Loomio lietotāja ID vai ārējās identitātes.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Piemēri

Pēc Loomio lietotāja ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Pēc ārējās identitātes:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Atgriež:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Anonimizēt lietotāju

Anonimizēšana saglabā lietotāja komentārus un citu lietotāja radīto saturu viņa grupās, bet noņem zināmo personu identificējošo informāciju, piemēram, vārdu, biogrāfiju, profila fotoattēlu, e-pasta adresi, pieteikšanās datus, identitātes un aktīvās sesijas.

Šis ir ieteicamais veids, kā noņemt lietotāju no Loomio.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Piemēri

Pēc Loomio lietotāja ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Pēc ārējās identitātes:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Atgriež:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Dzēst lietotāju

Dzēšana noņem lietotāju un viņa izveidotos ierakstus. Komentāri tiek noņemti no pavedieniem, balsis tiek noņemtas no aptaujām, un grupas, diskusijas, aptaujas un citi lietotāja izveidotie ieraksti arī var tikt dzēsti, izmantojot datubāzes saites.

Šī darbība ir ļoti destruktīva. Tās vietā ir ļoti ieteicams izmantot anonimizēšanu.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Piemēri

Pēc Loomio lietotāja ID:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Pēc ārējās identitātes:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Atgriež:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## SSO profila sinhronizācijas iestatījumi

Izmanto šos iestatījumus, ja cita sistēma pārvalda Loomio profila laukus.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` neļauj lietotājiem pašiem rediģēt šos laukus:

| Lauks | Piezīmes |
| --- | --- |
| `name` | Pārvalda ārējā sinhronizācija |
| `username` | Pārvalda ārējā sinhronizācija |
| `email` | Pārvalda ārējā sinhronizācija |
| `avatar_kind` / `uploaded_avatar` | Pārvalda ārējā sinhronizācija |

Lietotāji joprojām var rediģēt Loomio lokālos laukus, piemēram, `short_bio` un `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` atjaunina `name` un `email` no SSO pieteikšanās datiem. Atstāj to aizkomentētu vai nenorādītu, ja vienīgajam šo atjauninājumu avotam ir jābūt ārējam sinhronizācijas skriptam.

`LOOMIO_SSO_FORCE_USER_ATTRS` joprojām darbojas esošajās instalācijās. Tas gan atspējo lietotāja rediģēšanu, gan atjaunina `name` un `email` SSO pieteikšanās laikā.
