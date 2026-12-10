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
  introduction: 6a3bece6c1f185ad
  authentication: d53cb41a09425968
  provisioning: 5bd89ae8714cceb2
  user-object: 66f2a91bd7c4c30b
  list-users: 863e03e43f8d493c
  example: 2ab6c6b0bd6ff4e0
  show-user: e64922b731fc7060
  examples: 64746dd38701dcd8
  update-user: 2844f0ca394b2db3
  params: 76ec8bc4a010795a
  examples-2: 5a1a320b892a3de5
  deactivate-user: 46e44550131c6e0a
  examples-3: a1bfc743dd451651
  reactivate-user: 6b25dfd93e473b5a
  examples-4: d8a48edbeaed8221
  redact-user: 57302dd6de2491d8
  examples-5: aab833d525b7ab57
  delete-user: 84ea5bd98f60fd32
  examples-6: cf1239a5dc0888c2
  sso-profile-sync-settings: 0ee84aec42af4044
title: Server-API
title_source: 370e81eb20eece44
title_generated: 110d7181b51daf50
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Dokumentasjon for Loomios server-API

<!-- seo-description: Bruk Loomios server-API til å opprette brukerkontoer, finne grupper og administrere medlemskap på en Loomio-installasjon du drifter selv. -->

`/api/server0` er for operasjoner på servernivå. Bruk `/api/user0` for brukerrettede handlinger som utføres med en Loomio-brukerkonto.

Bruk én servernøkkel til å opprette og administrere kontoer, finne grupper på tvers av installasjonen og administrere medlemskap og roller i dem. Du trenger ingen botkonto, API-nøkkel for en bruker eller medlemskap i gruppene. API-nøkler for brukere følger fortsatt brukerens gruppetillatelser.

<!-- translation-section: authentication -->

## Autentisering

Nøkkelen angis i innstillingen `SERVER_API_KEY` i servermiljøet. `create_env.sh` genererer en nøkkel for nye installasjoner.

Send nøkkelen som et bearer-token:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Send påloggingsopplysninger bare i `Authorization`-headeren. API-nøkler i spørringsstrenger eller forespørselskropper avvises.

<!-- translation-section: provisioning -->

## Opprett kontoer og medlemskap

| Metode | Endepunkt | Formål |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Opprett en konto |
| `GET` | `/api/server0/groups` | Finn grupper på tvers av installasjonen |
| `GET` | `/api/server0/memberships` | List medlemskap i en gruppe |
| `POST` | `/api/server0/memberships` | Inviter medlemmer eller synkroniser en fullstendig medlemsliste |
| `PATCH` | `/api/server0/memberships/:id` | Endre rollene som gruppeadmin og delegat |
| `DELETE` | `/api/server0/memberships/:id` | Tilbakekall ett medlemskap |

Eksisterende endepunkter for oppdatering, deaktivering, reaktivering, anonymisering og sletting av kontoer er beskrevet nedenfor.

### Opprett en konto

`POST /api/server0/users`

Send et `user`-objekt med det obligatoriske feltet `email`. Innledende og avsluttende mellomrom fjernes fra e-postadresser, og adressene konverteres til små bokstaver. Valgfrie felt er `name`, `username` og `is_admin`.

Her betyr `is_admin` en instansadmin; roller som gruppeadmin administreres via medlemskap. Utelat `username` for å generere et brukernavn automatisk. Ukjente felt avvises.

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

Svaret er HTTP `201` med et `user`-objekt. Ugyldige felt eller en e-postadresse eller et brukernavn som allerede er i bruk, gir HTTP `422`. Når du oppretter en konto, sendes det ingen invitasjon, personen logges ikke inn, og e-postadressen merkes ikke som bekreftet. Inviter personen til en gruppe via endepunktet for medlemskap for å sende en invitasjon gjennom den vanlige varslingsflyten.

### Finn grupper

`GET /api/server0/groups`

List alle grupper som ikke er slettet, inkludert private grupper og grupper med utløpte abonnementer. Oppføringene sorteres etter stigende ID. Bruk `limit` (standard og maksimum `50`) og `offset` (standard `0`) for å bla gjennom dem side for side.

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

### List medlemskap

`GET /api/server0/memberships?group_id=123`

`group_id` er obligatorisk. Svaret inkluderer godtatte medlemskap og ventende invitasjoner, sortert etter stigende medlemskaps-ID. Tilbakekalte medlemskap er utelatt. Bruk `limit` (standard og maksimum `50`) og `offset` (standard `0`) for sideinndeling.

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

`admin` og `delegate` er grupperoller. `accepted_at` er tidspunktet da invitasjonen ble godtatt, eller `null` mens invitasjonen venter på svar. Dette endepunktet viser ikke invitasjonstokener, påloggingsopplysninger eller stemmer.

### Inviter eller synkroniser medlemmer

`POST /api/server0/memberships`

Send det obligatoriske feltet `group_id` og en obligatorisk `emails`-liste. Som standard legges de oppførte personene som ikke allerede har et aktivt medlemskap, til, mens alle andre beholder medlemskapet sitt. Innledende og avsluttende mellomrom fjernes fra e-postadresser, adressene konverteres til små bokstaver, og duplikater fjernes.

Nye adresser oppretter kontoer og ventende invitasjoner. Eksisterende bekreftede medlemmer av en annen aktiv gruppe i samme organisasjon godtas automatisk, i samsvar med invitasjonsflyten i bruker-API-et.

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

For å synkronisere en fullstendig medlemsliste må du uttrykkelig sette `remove_absent` til `true`. Alle som mangler i listen, fjernes fra gruppen og undergruppene. En tom liste med `remove_absent: true` fjerner alle, inkludert gruppeadminer. Utelat `remove_absent` eller sett det til `false` når du bare skal legge til personer. De eldre verdiene `1` og `0` godtas også.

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

Gjentatte identiske forespørsler oppretter ikke dupliserte medlemskap og sender ikke invitasjoner på nytt. Hvis du inviterer et medlem med tilbakekalt medlemskap på nytt, gjenopprettes tilgangen til gruppen uten at en tidligere rolle som gruppeadmin gjenopprettes. Nye invitasjoner og rolleendringer bruker den vanlige varslingsflyten, uten at noen bruker registreres som den som utførte handlingen.

Manglende eller feilformaterte e-postlister og ugyldige boolske verdier gir HTTP `400`. Hvis en deaktivert konto er oppført, returneres HTTP `422`; reaktiver den uttrykkelig før du legger den til.

Ugyldige kontodata, abonnementsgrenser eller andre feil fører til at hele synkroniseringen rulles tilbake, inkludert nye kontoer og fjerning av medlemskap. Tillegg krever en aktiv gruppe og er fortsatt underlagt abonnementets medlemsgrenser.

### Oppdater medlemskapsroller

`PATCH /api/server0/memberships/:id`

Send et `membership`-objekt som inneholder ett av eller begge de boolske feltene `admin` og `delegate`. Utelatte roller forblir uendret. Ukjente felt avvises; endepunktet kan ikke overføre et medlemskap, godta en invitasjon eller endre stemmevekter.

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

Returnerer et `membership`-objekt med de samme feltene som et medlemskap i listen. Tildeling av en rolle oppretter det vanlige rollevarselet; gjentakelse av en uendret rolle sender ikke et nytt varsel. Rolleendringer krever en aktiv gruppe. Tilbakekalte medlemskap gir HTTP `404`.

### Fjern ett medlemskap

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Returnerer `{"success": true}`. Fjerning tilbakekaller tilgangen til gruppen og undergruppene, inkludert tilgang til emner og stemmerett i aktive avstemninger. Kontoen slettes ikke, andre grupper endres ikke, og direkte tilgang til tråder fjernes ikke.

Gjentatt fjerning lykkes. Du kan fjerne medlemskap fra grupper med utløpte abonnementer; slettede grupper gir HTTP `404`.

<!-- translation-section: user-object -->

## Brukerobjekt

Svar med brukerdata har denne strukturen:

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

## List brukere

List alle brukerkontoer på Loomio-installasjonen.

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

## Vis bruker

Finn en bruker ved hjelp av brukerens Loomio-bruker-ID eller eksterne identitet.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Eksempler

Med Loomio-bruker-ID:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Med ekstern identitet:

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

## Oppdater bruker

Oppdater profilfeltene til en bruker du finner ved hjelp av brukerens Loomio-bruker-ID eller eksterne identitet.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametere

| Felt | Beskrivelse |
| --- | --- |
| `name` | Visningsnavn |
| `username` | Loomio-brukernavn |
| `email` | E-postadresse |

<!-- translation-section: examples-2 -->

### Eksempler

Med Loomio-bruker-ID:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Med ekstern identitet:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Returnerer den oppdaterte brukeren:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Deaktiver bruker

Deaktiver en brukerkonto du finner ved hjelp av kontoens Loomio-bruker-ID eller eksterne identitet.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Eksempler

Med Loomio-bruker-ID:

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

## Reaktiver bruker

Reaktiver en deaktivert brukerkonto ved hjelp av kontoens Loomio-bruker-ID eller eksterne identitet.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Eksempler

Med Loomio-bruker-ID:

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

## Fjern personopplysninger om bruker

Fjerning av personopplysninger bevarer brukerens kommentarer og annet brukergenerert innhold i gruppene brukeren tilhører, men fjerner kjente personidentifiserende opplysninger som navn, biografi, profilbilde, e-postadresse, påloggingsopplysninger, identiteter og aktive økter.

Dette er den anbefalte måten å fjerne en bruker fra Loomio på.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Eksempler

Med Loomio-bruker-ID:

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

## Slett bruker

Sletting fjerner brukeren og oppføringer brukeren har opprettet. Kommentarer fjernes fra tråder, stemmer fjernes fra avstemninger, og grupper, diskusjoner, avstemninger og andre oppføringer brukeren har opprettet, kan også bli slettet gjennom relasjoner i databasen.

Dette medfører omfattende sletting av data. Det anbefales på det sterkeste å fjerne personopplysningene i stedet.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Eksempler

Med Loomio-bruker-ID:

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

## Innstillinger for profilsynkronisering med SSO

Bruk disse innstillingene når et annet system administrerer profilfeltene i Loomio.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` hindrer brukere i å redigere disse feltene selv:

| Felt | Merknader |
| --- | --- |
| `name` | Administreres av ekstern synkronisering |
| `username` | Administreres av ekstern synkronisering |
| `email` | Administreres av ekstern synkronisering |
| `avatar_kind` / `uploaded_avatar` | Administreres av ekstern synkronisering |

Brukere kan fortsatt redigere lokale Loomio-felt som `short_bio` og `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` oppdaterer `name` og `email` fra SSO-påloggingsdata. La innstillingen være kommentert ut eller ikke angitt når et eksternt synkroniseringsskript skal være den eneste kilden til disse oppdateringene.

`LOOMIO_SSO_FORCE_USER_ATTRS` fungerer fortsatt for eksisterende installasjoner. Innstillingen hindrer brukere i å redigere feltene og oppdaterer `name` og `email` ved SSO-pålogging.
