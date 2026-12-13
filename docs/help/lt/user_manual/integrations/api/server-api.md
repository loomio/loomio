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
  introduction: 26458d30a923a2f9
  authentication: 6b50e425f3c72486
  provisioning: 0d1c1e5b33fb4100
  user-object: ebd12a3388a7b453
  list-users: 5d2ecae240b02017
  example: 6bc74c794ea44077
  show-user: 22febd77e22cf2da
  examples: 51377ca77ccb2ea5
  update-user: c15f8a2ad28f8731
  params: 3aa11bf3cdaf98dd
  examples-2: 23a0e4b3b6158a7a
  deactivate-user: 4510ebb5cc00c59f
  examples-3: 60fa6e2f5f663027
  reactivate-user: 9b9cc39b0b0258d6
  examples-4: e30fa24db3d1e8a8
  redact-user: 40cb1fc302b9a452
  examples-5: ffabd57b08f3bb1c
  delete-user: a1dabbde4280c421
  examples-6: 8782ef4827bb18be
  sso-profile-sync-settings: 9d83946fa94e56e2
title: Serverio API
title_source: 370e81eb20eece44
title_generated: 963ca9c7de9a5eea
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Loomio serverio API dokumentacija

<!-- seo-description: Naudok Loomio serverio API naudotojų paskyroms kurti, grupėms atrasti ir narystėms tvarkyti savo serveryje įdiegtoje Loomio sistemoje. -->

`/api/server0` skirtas serverio lygio operacijoms. Naudok `/api/user0` naudotojo veiksmams, atliekamiems kaip Loomio naudotojo paskyra.

Naudok vieną serverio raktą paskyroms kurti ir tvarkyti, grupėms visoje sistemoje atrasti bei jų narystėms ir vaidmenims valdyti. Nereikia boto paskyros, naudotojo API rakto ar narystės grupėse. Naudotojo API raktai toliau laikosi naudotojo grupės leidimų.

<!-- translation-section: authentication -->

## Autentifikavimas

Raktas yra `SERVER_API_KEY` nustatymas serverio aplinkoje. `create_env.sh` sugeneruoja jį naujiems diegimams.

Siųsk raktą kaip „bearer“ prieigos raktą:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Prisijungimo duomenis siųsk tik `Authorization` antraštėje. API raktai užklausos eilutėse arba užklausos turinyje yra atmetami.

<!-- translation-section: provisioning -->

## Paskyrų ir narysčių tvarkymas

| Metodas | Galinis taškas | Paskirtis |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Sukurti paskyrą |
| `GET` | `/api/server0/groups` | Atrasti grupes visoje sistemoje |
| `GET` | `/api/server0/memberships` | Gauti grupės narysčių sąrašą |
| `POST` | `/api/server0/memberships` | Pakviesti narius arba sinchronizuoti visą narysčių sąrašą |
| `PATCH` | `/api/server0/memberships/:id` | Keisti grupės administratoriaus ir delegato vaidmenis |
| `DELETE` | `/api/server0/memberships/:id` | Atšaukti vieną narystę |

Esami paskyros atnaujinimo, išjungimo, pakartotinio įjungimo, nuasmeninimo ir ištrynimo galiniai taškai aprašyti žemiau.

### Sukurti paskyrą

`POST /api/server0/users`

Siųsk `user` objektą su privalomu `email` lauku. El. pašto adresai apkerpami ir paverčiami mažosiomis raidėmis. Neprivalomi laukai yra `name`, `username` ir `is_admin`.

Čia `is_admin` reiškia sistemos administratorių; grupės administratoriaus vaidmenys tvarkomi narystėse. Praleisk `username`, kad jis būtų sugeneruotas automatiškai. Nežinomi laukai yra atmetami.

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

Atsakymas yra HTTP `201` su `user` objektu. Neteisingi laukai arba jau naudojamas el. pašto adresas ar naudotojo vardas grąžina HTTP `422`. Paskyros sukūrimas neišsiunčia kvietimo, neprijungia asmens ir nepažymi jo el. pašto kaip patvirtinto. Pakviesk jį į grupę naudodamas narysčių galinį tašką, kad kvietimas būtų išsiųstas įprastu pranešimų būdu.

### Atrasti grupes

`GET /api/server0/groups`

Gauk visų neištrintų grupių sąrašą, įskaitant privačias grupes ir grupes su pasibaigusia prenumerata. Rezultatai rikiuojami didėjančia ID tvarka. Naudok `limit` (numatytoji ir didžiausia reikšmė `50`) bei `offset` (numatytoji reikšmė `0`) puslapiavimui.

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

### Gauti narysčių sąrašą

`GET /api/server0/memberships?group_id=123`

`group_id` yra privalomas. Rezultatai apima patvirtintas narystes ir laukiančius kvietimus, surikiuotus didėjančia narystės ID tvarka. Atšauktos narystės neįtraukiamos. Puslapiavimui naudok `limit` (numatytoji ir didžiausia reikšmė `50`) ir `offset` (numatytoji reikšmė `0`).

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

`admin` ir `delegate` yra grupės vaidmenys. `accepted_at` yra priėmimo laiko žyma arba `null`, kol kvietimas laukia patvirtinimo. Šis galinis taškas neatskleidžia kvietimų prieigos raktų, prisijungimo duomenų ar balsų.

### Pakviesti arba sinchronizuoti narius

`POST /api/server0/memberships`

Siųsk privalomą `group_id` ir `emails` masyvą. Pagal numatytuosius nustatymus pridedami sąraše esantys žmonės, kurie dar neturi aktyvios narystės, o visi kiti paliekami nepakeisti. El. pašto adresai apkerpami, paverčiami mažosiomis raidėmis ir pašalinami dublikatai.

Nauji adresai sukuria paskyras ir laukiančius kvietimus. Esami patvirtinti kitos aktyvios grupės toje pačioje organizacijoje nariai priimami automatiškai, kaip ir naudotojo API kvietimų procese.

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

Norėdamas sinchronizuoti visą narysčių sąrašą, aiškiai nustatyk `remove_absent` į `true`. Visi, kurių nėra sąraše, pašalinami iš tos grupės ir jos pogrupių. Tuščias masyvas su `remove_absent: true` pašalina visus, įskaitant grupės administratorius. Praleisk `remove_absent` arba nustatyk `false`, kai tik pridedi žmones. Taip pat priimamos senesnės reikšmės `1` ir `0`.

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

Pakartojus tą pačią užklausą nesukuriamos pasikartojančios narystės ir nesiunčiami pakartotiniai kvietimai. Pakartotinai pakvietus atšauktą narį, atkuriama jo prieiga prie grupės, bet neatkuriamas ankstesnis grupės administratoriaus vaidmuo. Nauji kvietimai ir vaidmenų pakeitimai naudoja įprastą pranešimų procesą, nenurodant jokio naudotojo kaip veiksmo atlikėjo.

Trūkstami arba netinkamai suformatuoti el. pašto sąrašai ir neteisingos loginės reikšmės grąžina HTTP `400`. Sąraše esanti išjungta paskyra grąžina HTTP `422`; prieš pridėdamas ją, aiškiai ją vėl įjunk.

Neteisingi paskyros duomenys, prenumeratos limitai ar kitos klaidos atšaukia visą sinchronizavimą, įskaitant naujas paskyras ir narysčių pašalinimus. Pridėjimui reikalinga aktyvi grupė ir taikomi prenumeratos narių limitai.

### Atnaujinti narystės vaidmenis

`PATCH /api/server0/memberships/:id`

Siųsk `membership` objektą, kuriame yra vienas arba abu loginiai laukai `admin` ir `delegate`. Praleisti vaidmenys lieka nepakeisti. Nežinomi laukai atmetami; šis galinis taškas negali perkelti narystės, priimti kvietimo ar keisti balsavimo svorių.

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

Grąžina `membership` objektą su tais pačiais laukais kaip narysčių sąraše. Suteikus vaidmenį sukuriamas įprastas vaidmens pranešimas; pakartojus nepakeistą vaidmenį pranešimas pakartotinai nesiunčiamas. Vaidmenų keitimui reikalinga aktyvi grupė. Atšauktos narystės grąžina HTTP `404`.

### Pašalinti vieną narystę

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Grąžina `{"success": true}`. Pašalinimas atšaukia prieigą prie grupės ir jos pogrupių, įskaitant prieigą prie temų ir balsavimo teises aktyviose apklausose. Tai neištrina paskyros, nepakeičia nesusijusių grupių ir nepašalina prieigos prie tiesioginių gijų.

Pakartotinis pašalinimas pavyksta. Gali pašalinti narystes iš grupių su pasibaigusia prenumerata; ištrintos grupės grąžina HTTP `404`.

<!-- translation-section: user-object -->

## Naudotojo objektas

Naudotojo atsakymai turi tokią struktūrą:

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

## Gauti naudotojų sąrašą

Gauk visų Loomio sistemos naudotojų paskyrų sąrašą.

`GET /api/server0/users`

<!-- translation-section: example -->

### Pavyzdys

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Grąžina:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Rodyti naudotoją

Rask naudotoją pagal jo Loomio naudotojo ID arba išorinę tapatybę.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Pavyzdžiai

Pagal Loomio naudotojo ID:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Pagal išorinę tapatybę:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Grąžina:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Atnaujinti naudotoją

Atnaujink naudotojo, rasto pagal jo Loomio naudotojo ID arba išorinę tapatybę, profilio laukus.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametrai

| Laukas | Aprašymas |
| --- | --- |
| `name` | Rodomas vardas |
| `username` | Loomio naudotojo vardas |
| `email` | El. pašto adresas |

<!-- translation-section: examples-2 -->

### Pavyzdžiai

Pagal Loomio naudotojo ID:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Pagal išorinę tapatybę:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Grąžina atnaujintą naudotoją:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Išjungti naudotoją

Išjunk naudotojo paskyrą, rastą pagal jos Loomio naudotojo ID arba išorinę tapatybę.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Pavyzdžiai

Pagal Loomio naudotojo ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Pagal išorinę tapatybę:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Grąžina:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Naudotojo aktyvavimas iš naujo

Iš naujo aktyvuok išjungtą naudotojo paskyrą, rastą pagal jos Loomio naudotojo ID arba išorinę tapatybę.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Pavyzdžiai

Pagal Loomio naudotojo ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Pagal išorinę tapatybę:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Grąžina:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Naudotojo nuasmeninimas

Nuasmeninimas išsaugo naudotojo komentarus ir kitą jo sukurtą turinį grupėse, bet pašalina žinomą asmenį identifikuojančią informaciją, pavyzdžiui, vardą, aprašymą, profilio nuotrauką, el. pašto adresą, prisijungimo duomenis, tapatybes ir aktyvias sesijas.

Tai rekomenduojamas būdas pašalinti naudotoją iš Loomio.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Pavyzdžiai

Pagal Loomio naudotojo ID:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Pagal išorinę tapatybę:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Grąžina:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Naudotojo ištrynimas

Ištrynimas pašalina naudotoją ir jo sukurtus įrašus. Komentarai pašalinami iš gijų, balsai pašalinami iš apklausų, o naudotojo sukurtos grupės, diskusijos, apklausos ir kiti įrašai taip pat gali būti ištrinti per duomenų bazės ryšius.

Tai labai destruktyvus veiksmas. Vietoj to primygtinai rekomenduojama naudoti nuasmeninimą.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Pavyzdžiai

Pagal Loomio naudotojo ID:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Pagal išorinę tapatybę:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Grąžina:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## SSO profilio sinchronizavimo nustatymai

Naudok šiuos nustatymus, kai Loomio profilio laukus tvarko kita sistema.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` neleidžia naudotojams patiems redaguoti šių laukų:

| Laukas | Pastabos |
| --- | --- |
| `name` | Tvarkoma išoriniu sinchronizavimu |
| `username` | Tvarkoma išoriniu sinchronizavimu |
| `email` | Tvarkoma išoriniu sinchronizavimu |
| `avatar_kind` / `uploaded_avatar` | Tvarkoma išoriniu sinchronizavimu |

Naudotojai vis tiek gali redaguoti vietinius Loomio laukus, pavyzdžiui, `short_bio` ir `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` atnaujina `name` ir `email` pagal SSO prisijungimo duomenis. Palik jį užkomentuotą arba nenustatytą, kai vienintelis šių atnaujinimų šaltinis turi būti išorinis sinchronizavimo scenarijus.

`LOOMIO_SSO_FORCE_USER_ATTRS` vis dar veikia esamuose diegimuose. Jis kartu išjungia naudotojų redagavimą ir atnaujina `name` bei `email` prisijungiant per SSO.
