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
  introduction: 4e730d46557203bd
  authentication: 1f7f4739e0c09d13
  provisioning: e118968dcf03ea82
  user-object: b4c15f0a17ad6eea
  list-users: aeae227d7c7d18d2
  example: 516ebcc25945be6a
  show-user: feac07ae1ccacc6d
  examples: 1d17631e5916e36a
  update-user: 7bf98f05c8ac7d6b
  params: c4068dd702e642c2
  examples-2: 2c14fb0e098ba0dc
  deactivate-user: 44e6473982f7e8b3
  examples-3: a02efa2593e7cc7b
  reactivate-user: 371b122a00eccc97
  examples-4: 4aa8edc18c56b5fa
  redact-user: 3affa75bae45a426
  examples-5: 64fb170f1d60f327
  delete-user: 48ddc5b65ddfbb49
  examples-6: d536783c64d36563
  sso-profile-sync-settings: '060145940450f0f2'
title: API del servidor
title_source: 370e81eb20eece44
title_generated: 52f1803799fb221f
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Documentació de l'API del servidor de Loomio

<!-- seo-description: Utilitza l'API del servidor de Loomio per crear comptes d'usuari, trobar grups i gestionar la pertinença als grups en una instal·lació de Loomio allotjada en un servidor propi. -->

`/api/server0` serveix per a operacions de servidor. Utilitza `/api/user0` per a accions d'usuari fetes amb un compte d'usuari de Loomio.

Utilitza una única clau de servidor per crear i gestionar comptes, trobar grups a tota la instal·lació i gestionar-ne els membres i els rols. No cal cap compte de bot, clau d'API d'usuari ni pertànyer als grups. Les claus d'API d'usuari continuen respectant els permisos de l'usuari als grups.

<!-- translation-section: authentication -->

## Autenticació

La clau és el valor de `SERVER_API_KEY` a l'entorn del servidor. `create_env.sh` en genera una per a les instal·lacions noves.

Envia la clau com a token de portador:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Envia les credencials només a la capçalera `Authorization`. Es rebutgen les claus d'API enviades als paràmetres de consulta o al cos de la petició.

<!-- translation-section: provisioning -->

## Crea comptes i gestiona la pertinença als grups

| Mètode | Endpoint | Finalitat |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Crear un compte |
| `GET` | `/api/server0/groups` | Trobar grups a tota la instal·lació |
| `GET` | `/api/server0/memberships` | Llistar les pertinences a un grup |
| `POST` | `/api/server0/memberships` | Convidar membres o sincronitzar una llista completa de membres |
| `PATCH` | `/api/server0/memberships/:id` | Canviar els rols d'admin de grup i de delegat |
| `DELETE` | `/api/server0/memberships/:id` | Revocar una pertinença |

Els endpoints per actualitzar, desactivar, reactivar, anonimitzar i eliminar comptes existents es descriuen més avall.

### Crea un compte

`POST /api/server0/users`

Envia un objecte `user` amb el camp obligatori `email`. S'eliminen els espais inicials i finals de les adreces de correu electrònic i es converteixen a minúscules. Els camps opcionals són `name`, `username` i `is_admin`.

Aquí `is_admin` indica un admin de la instància; els rols d'admin de grup es gestionen a les pertinences. Omet `username` per generar-ne un automàticament. Es rebutgen els camps desconeguts.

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

La resposta és HTTP `201` amb un objecte `user`. Els camps no vàlids o una adreça de correu electrònic o un nom d'usuari que ja s'utilitzen retornen HTTP `422`. Crear un compte no envia cap invitació, no inicia la sessió de la persona ni marca la seva adreça de correu electrònic com a verificada. Convida-la a un grup amb l'endpoint de pertinences per enviar-li una invitació mitjançant el procés habitual de notificacions.

### Troba grups

`GET /api/server0/groups`

Llista tots els grups que no s'han eliminat, inclosos els grups privats i els grups amb subscripcions caducades. Els resultats s'ordenen per ID ascendent. Utilitza `limit` (valor per defecte i màxim: `50`) i `offset` (valor per defecte: `0`) per consultar-los per pàgines.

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

### Llista les pertinences

`GET /api/server0/memberships?group_id=123`

`group_id` és obligatori. Els resultats inclouen les pertinences acceptades i les invitacions pendents, ordenades per ID de pertinença ascendent. Se n'exclouen les pertinences revocades. Utilitza `limit` (valor per defecte i màxim: `50`) i `offset` (valor per defecte: `0`) per a la paginació.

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

`admin` i `delegate` són rols de grup. `accepted_at` és la marca de temps de l'acceptació, o `null` mentre una invitació està pendent. Aquest endpoint no exposa tokens d'invitació, credencials d'inici de sessió ni vots.

### Convida o sincronitza membres

`POST /api/server0/memberships`

Envia els camps obligatoris `group_id` i `emails`, aquest últim en forma de matriu. Per defecte, s'afegeixen les persones de la llista que encara no tenen una pertinença activa, i es mantenen la resta de membres. S'eliminen els espais inicials i finals de les adreces de correu electrònic, es converteixen a minúscules i se n'eliminen els duplicats.

Les adreces noves creen comptes i invitacions pendents. Els membres verificats que ja pertanyen a un altre grup actiu de la mateixa organització s'accepten automàticament, igual que en el procés d'invitació de l'API d'usuari.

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

Per sincronitzar una llista completa de membres, estableix explícitament `remove_absent` a `true`. Qualsevol persona que no sigui a la llista s'elimina d'aquest grup i dels seus subgrups. Una matriu buida amb `remove_absent: true` elimina tothom, inclosos els admins del grup. Omet `remove_absent` o estableix-lo a `false` quan només vulguis afegir persones. També s'accepten els valors antics `1` i `0`.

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

Repetir la mateixa petició no crea pertinences duplicades ni repeteix les invitacions. Tornar a convidar un membre amb la pertinença revocada li restaura l'accés al grup sense restaurar cap rol anterior d'admin de grup. Les invitacions noves i els canvis de rol utilitzen el procés habitual de notificacions, sense registrar cap usuari com a autor de l'acció.

Les llistes d'adreces de correu electrònic absents o mal formades i els valors booleans no vàlids retornen HTTP `400`. Un compte desactivat inclòs a la llista retorna HTTP `422`; reactiva'l explícitament abans d'afegir-lo.

Les dades de compte no vàlides, els límits de subscripció o altres errors desfan tota la sincronització, inclosos els comptes nous i les eliminacions de pertinences. Per afegir membres cal que el grup estigui actiu i es respecten els límits de membres de la subscripció.

### Actualitza els rols de pertinença

`PATCH /api/server0/memberships/:id`

Envia un objecte `membership` que contingui un dels camps booleans `admin` i `delegate`, o tots dos. Els rols omesos es mantenen sense canvis. Es rebutgen els camps desconeguts; l'endpoint no pot transferir una pertinença, acceptar una invitació ni canviar els pesos dels vots.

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

Retorna un objecte `membership` amb els mateixos camps que una pertinença de la llista. Atorgar un rol crea la notificació habitual de rol; repetir un rol sense canvis no torna a enviar cap notificació. Els canvis de rol requereixen un grup actiu. Les pertinences revocades retornen HTTP `404`.

### Elimina una pertinença

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Retorna `{"success": true}`. L'eliminació revoca l'accés al grup i als seus subgrups, inclosos l'accés als temes i el dret de vot a les enquestes actives. No elimina el compte, no modifica altres grups ni elimina l'accés directe als fils.

Repetir una eliminació també té èxit. Pots eliminar pertinences de grups amb subscripcions caducades; els grups eliminats retornen HTTP `404`.

<!-- translation-section: user-object -->

## Objecte d'usuari

Les respostes d'usuari utilitzen aquesta estructura:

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

## Llista els usuaris

Llista tots els comptes d'usuari de la instal·lació de Loomio.

`GET /api/server0/users`

<!-- translation-section: example -->

### Exemple

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Retorna:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Mostra un usuari

Troba un usuari pel seu ID d'usuari de Loomio o per la seva identitat externa.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Exemples

Per ID d'usuari de Loomio:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Per identitat externa:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Retorna:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Actualitza un usuari

Actualitza els camps del perfil d'un usuari trobat pel seu ID d'usuari de Loomio o per la seva identitat externa.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Paràmetres

| Camp | Descripció |
| --- | --- |
| `name` | Nom visible |
| `username` | Nom d'usuari de Loomio |
| `email` | Adreça de correu electrònic |

<!-- translation-section: examples-2 -->

### Exemples

Per ID d'usuari de Loomio:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Per identitat externa:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Retorna l'usuari actualitzat:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Desactiva un usuari

Desactiva un compte d'usuari trobat pel seu ID d'usuari de Loomio o per la seva identitat externa.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Exemples

Per l'ID d'usuari de Loomio:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Per la identitat externa:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Retorna:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Reactiva un usuari

Reactiva un compte d'usuari desactivat cercant-lo pel seu ID d'usuari de Loomio o per la seva identitat externa.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Exemples

Per l'ID d'usuari de Loomio:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Per la identitat externa:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Retorna:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Suprimeix les dades personals d'un usuari

La supressió de dades personals conserva els comentaris de l'usuari i altres continguts que ha generat dins dels seus grups, però elimina la informació coneguda que permet identificar-lo, com ara el nom, la biografia, la foto de perfil, l'adreça electrònica, les credencials d'accés, les identitats i les sessions actives.

Aquesta és la manera recomanada d'eliminar un usuari de Loomio.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Exemples

Per l'ID d'usuari de Loomio:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Per la identitat externa:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Retorna:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Elimina un usuari

L'eliminació suprimeix l'usuari i els registres que ha creat. Els comentaris s'eliminen dels fils, els vots s'eliminen de les enquestes i els grups, les discussions, les enquestes i altres registres creats per l'usuari també es poden eliminar a través de les associacions de la base de dades.

Aquesta operació és molt destructiva. Es recomana fermament suprimir les dades personals.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Exemples

Per l'ID d'usuari de Loomio:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Per la identitat externa:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Retorna:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## Configuració de la sincronització del perfil amb SSO

Fes servir aquesta configuració quan un altre sistema gestioni els camps del perfil de Loomio.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` impedeix que els usuaris editin aquests camps directament:

| Camp | Notes |
| --- | --- |
| `name` | Gestionat per la sincronització externa |
| `username` | Gestionat per la sincronització externa |
| `email` | Gestionat per la sincronització externa |
| `avatar_kind` / `uploaded_avatar` | Gestionat per la sincronització externa |

Els usuaris encara poden editar els camps locals de Loomio, com ara `short_bio` i `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` actualitza `name` i `email` a partir de les dades d'inici de sessió amb SSO. Deixa aquesta variable comentada o sense definir quan un script de sincronització externa hagi de ser l'única font d'aquestes actualitzacions.

`LOOMIO_SSO_FORCE_USER_ATTRS` continua funcionant en les instal·lacions existents. Impedeix que els usuaris editin aquests camps i actualitza `name` i `email` en iniciar sessió amb SSO.
