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
  introduction: aa62c479aa284306
  authentication: 6bcaceeddd0c420e
  provisioning: b6f7528858a3bf44
  user-object: ec3e875a86aa1517
  list-users: 43b0527a900f4347
  example: 2ab6c6b0bd6ff4e0
  show-user: 427afc09a24e91fd
  examples: a0de52a4b62834f8
  update-user: 7886085573773cd7
  params: 8e6cfd305dc270aa
  examples-2: 41379322249b6587
  deactivate-user: 4674899d775807b4
  examples-3: be2aaa9ced4e1419
  reactivate-user: 4ae640d6aaa80661
  examples-4: a0d0bccdd3239ebf
  redact-user: 92dbfef2700d2ae6
  examples-5: 38f4a8c6d9f2c249
  delete-user: d1754f74c2c7eb48
  examples-6: 0c9ef0db791b52e8
  sso-profile-sync-settings: add541d48a5b76c0
title: Server-API
title_source: 370e81eb20eece44
title_generated: 110d7181b51daf50
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Dokumentation til Loomios server-API

<!-- seo-description: Brug Loomios server-API til at oprette brugerkonti, finde grupper og administrere medlemskaber på en Loomio-installation på din egen server. -->

`/api/server0` er til handlinger på serverniveau. Brug `/api/user0` til brugerrettede handlinger, der udføres som en Loomio-brugerkonto.

Brug én servernøgle til at oprette og administrere konti, finde grupper på tværs af installationen og administrere deres medlemskaber og roller. Det kræver hverken en botkonto, en bruger-API-nøgle eller medlemskab af grupperne. Bruger-API-nøgler følger fortsat brugerens grupperettigheder.

<!-- translation-section: authentication -->

## Godkendelse

Nøglen er indstillingen `SERVER_API_KEY` i servermiljøet. `create_env.sh` genererer en til nye installationer.

Send nøglen som et bearer-token:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Send kun legitimationsoplysninger i `Authorization`-headeren. API-nøgler i forespørgselsstrenge eller anmodningers indhold afvises.

<!-- translation-section: provisioning -->

## Opret konti og medlemskaber

| Metode | Endpoint | Formål |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Opret en konto |
| `GET` | `/api/server0/groups` | Find grupper på tværs af installationen |
| `GET` | `/api/server0/memberships` | Vis medlemskaber i en gruppe |
| `POST` | `/api/server0/memberships` | Inviter medlemmer, eller synkroniser en komplet medlemsliste |
| `PATCH` | `/api/server0/memberships/:id` | Skift roller som gruppeadmin og delegeret |
| `DELETE` | `/api/server0/memberships/:id` | Tilbagekald ét medlemskab |

De eksisterende endpoints til opdatering, deaktivering, genaktivering, anonymisering og sletning af konti er beskrevet nedenfor.

### Opret en konto

`POST /api/server0/users`

Send et `user`-objekt med det obligatoriske felt `email`. Indledende og afsluttende mellemrum fjernes fra e-mailadresser, og adresserne konverteres til små bogstaver. De valgfrie felter er `name`, `username` og `is_admin`.

Her betyder `is_admin` en administrator for hele installationen; roller som gruppeadmin administreres via medlemskaber. Udelad `username` for at generere et brugernavn automatisk. Ukendte felter afvises.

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

Svaret er HTTP `201` med et `user`-objekt. Ugyldige felter eller en e-mailadresse eller et brugernavn, der allerede er i brug, giver HTTP `422`. Oprettelse af en konto sender ikke en invitation, logger ikke personen ind og markerer ikke personens e-mailadresse som bekræftet. Inviter personen til en gruppe via medlemskabsendpointet for at sende en invitation gennem det normale notifikationsforløb.

### Find grupper

`GET /api/server0/groups`

Vis alle grupper, der ikke er slettet, herunder private grupper og grupper med udløbne abonnementer. Resultaterne sorteres efter stigende ID. Brug `limit` (standard og maksimum `50`) og `offset` (standard `0`) til at bladre gennem dem.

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

### Vis medlemskaber

`GET /api/server0/memberships?group_id=123`

`group_id` er obligatorisk. Resultaterne omfatter accepterede medlemskaber og afventende invitationer, sorteret efter stigende medlemskabs-ID. Tilbagekaldte medlemskaber er udeladt. Brug `limit` (standard og maksimum `50`) og `offset` (standard `0`) til sideinddeling.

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

`admin` og `delegate` er grupperoller. `accepted_at` er tidsstemplet for accept eller `null`, mens en invitation afventer svar. Dette endpoint udleverer ikke invitationstokens, loginoplysninger eller stemmer.

### Inviter eller synkroniser medlemmer

`POST /api/server0/memberships`

Send det obligatoriske felt `group_id` og det obligatoriske array `emails`. Som standard tilføjer dette de angivne personer, der ikke allerede har et aktivt medlemskab, og lader alle andre beholde deres medlemskab. Indledende og afsluttende mellemrum fjernes fra e-mailadresser, adresserne konverteres til små bogstaver, og dubletter fjernes.

Nye adresser opretter konti og afventende invitationer. Eksisterende, bekræftede medlemmer af en anden aktiv gruppe i samme organisation accepteres automatisk, ligesom i bruger-API'ets invitationsforløb.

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

Angiv udtrykkeligt `remove_absent` som `true` for at synkronisere en komplet medlemsliste. Alle, der mangler på listen, fjernes fra gruppen og dens undergrupper. Et tomt array med `remove_absent: true` fjerner alle, også gruppeadmins. Udelad `remove_absent`, eller angiv det som `false`, når du kun tilføjer personer. De ældre værdier `1` og `0` accepteres også.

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

Gentagelse af samme anmodning opretter ikke dublerede medlemskaber og sender ikke invitationer igen. Hvis du inviterer et medlem med et tilbagekaldt medlemskab igen, gendannes medlemmets adgang til gruppen uden at gendanne en tidligere rolle som gruppeadmin. Nye invitationer og rolleændringer bruger det normale notifikationsforløb, uden at nogen bruger registreres som den, der udførte handlingen.

Manglende eller forkert formaterede e-maillister og ugyldige booleske værdier giver HTTP `400`. En deaktiveret konto på listen giver HTTP `422`; genaktiver den udtrykkeligt, før du tilføjer den.

Ugyldige kontodata, abonnementsgrænser eller andre fejl ruller hele synkroniseringen tilbage, herunder nye konti og fjernelse af medlemskaber. Tilføjelser kræver en aktiv gruppe og er fortsat underlagt abonnementets grænser for antal medlemmer.

### Opdater medlemskabets roller

`PATCH /api/server0/memberships/:id`

Send et `membership`-objekt med det ene eller begge de booleske felter `admin` og `delegate`. Udeladte roller forbliver uændrede. Ukendte felter afvises; endpointet kan ikke overføre et medlemskab, acceptere en invitation eller ændre stemmevægte.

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

Returnerer et `membership`-objekt med de samme felter som et medlemskab på listen. Tildeling af en rolle opretter den sædvanlige rollenotifikation; gentagelse af en uændret rolle sender ikke en ny notifikation. Rolleændringer kræver en aktiv gruppe. Tilbagekaldte medlemskaber giver HTTP `404`.

### Fjern ét medlemskab

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Returnerer `{"success": true}`. Fjernelse tilbagekalder adgang til gruppen og dens undergrupper, herunder adgang til emner og stemmeret i aktive afstemninger. Det sletter ikke kontoen, ændrer ikke andre grupper og fjerner ikke direkte adgang til tråde.

Gentagelse af en fjernelse lykkes. Du kan fjerne medlemskaber fra grupper med udløbne abonnementer; slettede grupper giver HTTP `404`.

<!-- translation-section: user-object -->

## Brugerobjekt

Svar med brugerdata har denne struktur:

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

## Vis brugere

Vis alle brugerkonti på Loomio-installationen.

`GET /api/server0/users`

<!-- translation-section: example -->

### Eksempel

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Returnerer:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Vis bruger

Find en bruger ud fra brugerens Loomio-bruger-ID eller eksterne identitet.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Eksempler

Via Loomio-bruger-ID:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Via ekstern identitet:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerer:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Opdater bruger

Opdater profilfelterne for en bruger, der er fundet ud fra brugerens Loomio-bruger-ID eller eksterne identitet.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametre

| Felt | Beskrivelse |
| --- | --- |
| `name` | Vist navn |
| `username` | Loomio-brugernavn |
| `email` | E-mailadresse |

<!-- translation-section: examples-2 -->

### Eksempler

Via Loomio-bruger-ID:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Via ekstern identitet:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerer den opdaterede bruger:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Deaktiver bruger

Deaktiver en brugerkonto, der er fundet ud fra kontoens Loomio-bruger-ID eller eksterne identitet.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Eksempler

Med Loomio-bruger-ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Med ekstern identitet:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Returnerer:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Genaktivér bruger

Genaktivér en deaktiveret brugerkonto, som du finder via dens Loomio-bruger-ID eller eksterne identitet.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Eksempler

Med Loomio-bruger-ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Med ekstern identitet:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Returnerer:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Anonymisér bruger

Anonymisering bevarer brugerens kommentarer og andet brugergenereret indhold i brugerens grupper, men fjerner kendte personhenførbare oplysninger såsom navn, biografi, profilbillede, e-mailadresse, loginoplysninger, identiteter og aktive sessioner.

Dette er den anbefalede måde at fjerne en bruger fra Loomio på.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Eksempler

Med Loomio-bruger-ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Med ekstern identitet:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Returnerer:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Slet bruger

Sletning fjerner brugeren og de poster, brugeren har oprettet. Kommentarer fjernes fra tråde, stemmer fjernes fra afstemninger, og grupper, diskussioner, afstemninger og andre poster, som brugeren har oprettet, kan også blive slettet via relationer i databasen.

Dette er meget destruktivt. Anonymisering anbefales kraftigt i stedet.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Eksempler

Med Loomio-bruger-ID:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Med ekstern identitet:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerer:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## Indstillinger for synkronisering af SSO-profiler

Brug disse indstillinger, når et andet system administrerer profilfelter i Loomio.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` forhindrer brugere i selv at redigere disse felter:

| Felt | Bemærkninger |
| --- | --- |
| `name` | Administreres via ekstern synkronisering |
| `username` | Administreres via ekstern synkronisering |
| `email` | Administreres via ekstern synkronisering |
| `avatar_kind` / `uploaded_avatar` | Administreres via ekstern synkronisering |

Brugere kan stadig redigere lokale Loomio-felter som `short_bio` og `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` opdaterer `name` og `email` ud fra SSO-logindata. Lad indstillingen være kommenteret ud eller ikke angivet, når et eksternt synkroniseringsscript skal være den eneste kilde til disse opdateringer.

`LOOMIO_SSO_FORCE_USER_ATTRS` virker stadig på eksisterende installationer. Den forhindrer både brugere i at redigere felterne og opdaterer `name` og `email` ved SSO-login.
