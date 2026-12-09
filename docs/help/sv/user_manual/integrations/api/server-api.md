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
  introduction: 898f78650a0b28bb
  authentication: 47eae28526ddd58a
  provisioning: 9c18d926a8153561
  user-object: 48c0f43b07ff525c
  list-users: bb22d1acdcd3c744
  example: d2388def90ffff3e
  show-user: 94fe8fba36a0cf2b
  examples: 87c25778845e2530
  update-user: cb4018902863a935
  params: 5299b2a77be19472
  examples-2: a6e025e6af9ffd3e
  deactivate-user: 4375ee8def434fd4
  examples-3: db612a8fd86b1841
  reactivate-user: 8544d319a6bed44f
  examples-4: 0adddec304fd15fd
  redact-user: 389cf20950fe8102
  examples-5: 2e52692514b08986
  delete-user: ee9c90bf53971cde
  examples-6: 6d9ddff369947554
  sso-profile-sync-settings: a3a77912dc576aaf
title: Server-API
title_source: 370e81eb20eece44
title_generated: 110d7181b51daf50
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Dokumentation för Loomios server-API

<!-- seo-description: Använd Loomios server-API för att skapa användarkonton, hitta grupper och hantera medlemskap på en Loomio-installation på egen server. -->

`/api/server0` används för åtgärder på servernivå. Använd `/api/user0` för användaråtgärder som utförs med ett Loomio-användarkonto.

Använd en servernyckel för att skapa och hantera konton, hitta grupper i hela installationen och hantera deras medlemskap och roller. Inget botkonto, ingen API-nyckel för användare och inget medlemskap i grupperna krävs. API-nycklar för användare följer fortfarande användarens gruppbehörigheter.

<!-- translation-section: authentication -->

## Autentisering

Nyckeln anges med inställningen `SERVER_API_KEY` i servermiljön. `create_env.sh` genererar en nyckel för nya installationer.

Skicka nyckeln som en bearer-token:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Skicka autentiseringsuppgifter endast i HTTP-headern `Authorization`. API-nycklar i frågesträngar eller anropskroppar avvisas.

<!-- translation-section: provisioning -->

## Skapa konton och hantera medlemskap

| Metod | Slutpunkt | Syfte |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Skapa ett konto |
| `GET` | `/api/server0/groups` | Hitta grupper i hela installationen |
| `GET` | `/api/server0/memberships` | Lista medlemskap i en grupp |
| `POST` | `/api/server0/memberships` | Bjud in medlemmar eller synkronisera en fullständig medlemslista |
| `PATCH` | `/api/server0/memberships/:id` | Ändra roller som gruppadmin och delegat |
| `DELETE` | `/api/server0/memberships/:id` | Återkalla ett medlemskap |

Befintliga slutpunkter för att uppdatera, inaktivera, återaktivera, avidentifiera och radera konton beskrivs nedan.

### Skapa ett konto

`POST /api/server0/users`

Skicka ett `user`-objekt med det obligatoriska fältet `email`. Inledande och avslutande blanksteg tas bort från e-postadresser och adresserna omvandlas till gemener. Valfria fält är `name`, `username` och `is_admin`.

Här betyder `is_admin` en instansadmin; roller som gruppadmin hanteras via medlemskap. Utelämna `username` för att generera ett användarnamn automatiskt. Okända fält avvisas.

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

Svaret är HTTP `201` med ett `user`-objekt. Ogiltiga fält eller en e-postadress eller ett användarnamn som redan används ger HTTP `422`. När ett konto skapas skickas ingen inbjudan, personen loggas inte in och e-postadressen markeras inte som verifierad. Bjud in personen till en grupp via slutpunkten för medlemskap för att skicka en inbjudan genom det vanliga notisflödet.

### Hitta grupper

`GET /api/server0/groups`

Lista alla grupper som inte har raderats, inklusive privata grupper och grupper med utgångna abonnemang. Resultaten sorteras i stigande ID-ordning. Använd `limit` (standardvärde och högsta värde `50`) och `offset` (standardvärde `0`) för att bläddra mellan resultatsidorna.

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

### Lista medlemskap

`GET /api/server0/memberships?group_id=123`

`group_id` krävs. Resultaten omfattar accepterade medlemskap och väntande inbjudningar, sorterade i stigande ordning efter medlemskapets ID. Återkallade medlemskap ingår inte. Använd `limit` (standardvärde och högsta värde `50`) och `offset` (standardvärde `0`) för sidindelning.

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

`admin` och `delegate` är grupproller. `accepted_at` är tidsstämpeln för när inbjudan accepterades, eller `null` medan en inbjudan väntar på svar. Den här slutpunkten lämnar inte ut inbjudningstoken, inloggningsuppgifter eller röster.

### Bjud in eller synkronisera medlemmar

`POST /api/server0/memberships`

Skicka det obligatoriska fältet `group_id` och den obligatoriska arrayen `emails`. Som standard läggs de angivna personerna till om de inte redan har ett aktivt medlemskap, medan alla andra behåller sina medlemskap. Inledande och avslutande blanksteg tas bort från e-postadresser, adresserna omvandlas till gemener och dubbletter tas bort.

Nya adresser skapar konton och väntande inbjudningar. Befintliga verifierade medlemmar i en annan aktiv grupp inom samma organisation accepteras automatiskt, på samma sätt som i användar-API:ets inbjudningsflöde.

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

För att synkronisera en fullständig medlemslista, sätt uttryckligen `remove_absent` till `true`. Alla som saknas i listan tas bort från gruppen och dess undergrupper. En tom array med `remove_absent: true` tar bort alla, även gruppadmin. Utelämna `remove_absent` eller sätt det till `false` när du bara lägger till personer. Även de äldre värdena `1` och `0` accepteras.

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

Om du upprepar samma anrop skapas inga dubbla medlemskap och inga inbjudningar skickas på nytt. Om du bjuder in en medlem vars medlemskap har återkallats återställs åtkomsten till gruppen utan att en tidigare roll som gruppadmin återställs. Nya inbjudningar och rolländringar använder det vanliga notisflödet, utan att någon användare registreras som utförare.

Saknade eller felaktigt formaterade e-postlistor och ogiltiga booleska värden ger HTTP `400`. Ett inaktiverat konto i listan ger HTTP `422`; återaktivera det uttryckligen innan du lägger till det.

Ogiltiga kontouppgifter, abonnemangsgränser eller andra fel gör att hela synkroniseringen återställs, inklusive nya konton och borttagna medlemskap. Att lägga till medlemmar kräver en aktiv grupp och omfattas fortfarande av abonnemangets medlemsgränser.

### Uppdatera medlemsroller

`PATCH /api/server0/memberships/:id`

Skicka ett `membership`-objekt som innehåller ett eller båda av de booleska fälten `admin` och `delegate`. Utelämnade roller förblir oförändrade. Okända fält avvisas; slutpunkten kan inte överföra ett medlemskap, acceptera en inbjudan eller ändra röstvikter.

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

Returnerar ett `membership`-objekt med samma fält som ett listat medlemskap. När en roll tilldelas skapas den vanliga rollnotisen; om samma oförändrade roll skickas igen skapas ingen ny notis. Rolländringar kräver en aktiv grupp. Återkallade medlemskap ger HTTP `404`.

### Ta bort ett medlemskap

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Returnerar `{"success": true}`. Borttagningen återkallar åtkomsten till gruppen och dess undergrupper, inklusive åtkomst till ämnen och rösträtt i aktiva omröstningar. Den raderar inte kontot, ändrar inte andra grupper och tar inte bort åtkomst till direkttrådar.

Att upprepa en borttagning lyckas. Du kan ta bort medlemskap från grupper med utgångna abonnemang; raderade grupper ger HTTP `404`.

<!-- translation-section: user-object -->

## Användarobjekt

Svar med användaruppgifter har följande struktur:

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

## Lista användare

Lista alla användarkonton på Loomio-installationen.

`GET /api/server0/users`

<!-- translation-section: example -->

### Exempel

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Returnerar:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Visa användare

Hitta en användare via användarens Loomio-användar-ID eller externa identitet.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Exempel

Via Loomio-användar-ID:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Via extern identitet:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerar:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Uppdatera användare

Uppdatera profilfälten för en användare som hittas via användarens Loomio-användar-ID eller externa identitet.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametrar

| Fält | Beskrivning |
| --- | --- |
| `name` | Visningsnamn |
| `username` | Loomio-användarnamn |
| `email` | E-postadress |

<!-- translation-section: examples-2 -->

### Exempel

Via Loomio-användar-ID:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Via extern identitet:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerar den uppdaterade användaren:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Inaktivera användare

Inaktivera ett användarkonto som hittas via kontots Loomio-användar-ID eller externa identitet.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Exempel

Med Loomio-användar-ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Med extern identitet:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Returnerar:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Återaktivera användare

Återaktivera ett inaktiverat användarkonto som hittas via sitt Loomio-användar-ID eller sin externa identitet.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Exempel

Med Loomio-användar-ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Med extern identitet:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Returnerar:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Avidentifiera användare

Avidentifiering behåller användarens kommentarer och annat användarskapat innehåll i användarens grupper, men tar bort kända personidentifierande uppgifter som namn, presentation, profilbild, e-postadress, inloggningsuppgifter, identiteter och aktiva sessioner.

Det här är det rekommenderade sättet att ta bort en användare från Loomio.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Exempel

Med Loomio-användar-ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Med extern identitet:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Returnerar:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Radera användare

Radering tar bort användaren och de poster som användaren har skapat. Kommentarer tas bort från trådar, röster tas bort från omröstningar, och grupper, diskussioner, omröstningar och andra poster som användaren har skapat kan också raderas genom databasrelationer.

Det här förstör mycket data. Avidentifiering rekommenderas starkt i stället.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Exempel

Med Loomio-användar-ID:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Med extern identitet:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerar:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## Inställningar för profilsynkronisering via SSO

Använd de här inställningarna när ett annat system hanterar profilfält i Loomio.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` hindrar användare från att själva redigera de här fälten:

| Fält | Anmärkningar |
| --- | --- |
| `name` | Hanteras via extern synkronisering |
| `username` | Hanteras via extern synkronisering |
| `email` | Hanteras via extern synkronisering |
| `avatar_kind` / `uploaded_avatar` | Hanteras via extern synkronisering |

Användare kan fortfarande redigera lokala Loomio-fält som `short_bio` och `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` uppdaterar `name` och `email` från inloggningsdata för SSO. Låt inställningen vara utkommenterad eller odefinierad när ett externt synkroniseringsskript ska vara den enda källan till de här uppdateringarna.

`LOOMIO_SSO_FORCE_USER_ATTRS` fungerar fortfarande för befintliga installationer. Inställningen både hindrar användare från att redigera fälten och uppdaterar `name` och `email` vid SSO-inloggning.
