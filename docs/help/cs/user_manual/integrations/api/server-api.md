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
  introduction: e1effeacb0f3904d
  authentication: 845e41a1f0cb982c
  provisioning: 596d3574161c2e0b
  user-object: 28e059060f8bea5c
  list-users: 3615c8c7c8336a4f
  example: 0fa4b7ad577425da
  show-user: 47d0d95eb53e422a
  examples: e3c0eb169faf5e7a
  update-user: b32c3e1529548f4c
  params: f55b44d9ef4385a5
  examples-2: 02fb267ffb55bee8
  deactivate-user: 36eb56c787b7b323
  examples-3: ea2004d15bdd75c2
  reactivate-user: 7356122b2ddcda9e
  examples-4: 679ee4f8fd6f91c1
  redact-user: c4890a0b468c7dc7
  examples-5: d4d34aaac9116afe
  delete-user: 7f7898484bf7306f
  examples-6: 8edc58e20dc3ed87
  sso-profile-sync-settings: 3d3e019b4d80eae2
title: Serverové API
title_source: 370e81eb20eece44
title_generated: 9556b20da02c003a
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Dokumentace serverového API Loomio

<!-- seo-description: Použij serverové API Loomio k vytváření uživatelských účtů, vyhledávání skupin a správě členství v instalaci Loomio na vlastním serveru. -->

`/api/server0` slouží k operacím na úrovni serveru. Pro uživatelské akce prováděné pod uživatelským účtem Loomio použij `/api/user0`.

Pomocí jednoho serverového klíče vytvářej a spravuj účty, vyhledávej skupiny v celé instalaci a spravuj jejich členství a role. Není potřeba účet bota, uživatelský klíč API ani členství v těchto skupinách. Uživatelské klíče API se nadále řídí oprávněními uživatele ve skupinách.

<!-- translation-section: authentication -->

## Ověřování

Klíč je uložen v nastavení `SERVER_API_KEY` v prostředí serveru. Pro nové instalace ho generuje `create_env.sh`.

Odešli klíč jako token typu bearer:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Přihlašovací údaje posílej pouze v hlavičce `Authorization`. Klíče API v řetězcích dotazu nebo tělech požadavků se odmítají.

<!-- translation-section: provisioning -->

## Vytváření účtů a správa členství

| Metoda | Koncový bod | Účel |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Vytvořit účet |
| `GET` | `/api/server0/groups` | Vyhledat skupiny v celé instalaci |
| `GET` | `/api/server0/memberships` | Vypsat členství ve skupině |
| `POST` | `/api/server0/memberships` | Pozvat členy nebo synchronizovat úplný seznam členství |
| `PATCH` | `/api/server0/memberships/:id` | Změnit role správce skupiny a delegáta |
| `DELETE` | `/api/server0/memberships/:id` | Zrušit jedno členství |

Koncové body pro aktualizaci, deaktivaci, opětovnou aktivaci, anonymizaci a smazání existujících účtů jsou popsány níže.

### Vytvořit účet

`POST /api/server0/users`

Odešli objekt `user` s povinným polem `email`. Z e-mailových adres se odstraní mezery na začátku a na konci a adresy se převedou na malá písmena. Volitelná pole jsou `name`, `username` a `is_admin`.

Pole `is_admin` zde označuje správce instance; role správce skupiny se spravují u členství. Vynech `username`, pokud se má uživatelské jméno vygenerovat automaticky. Neznámá pole se odmítají.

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

Odpověď má stav HTTP `201` a obsahuje objekt `user`. Neplatná pole nebo již používaný e-mail či uživatelské jméno vrátí HTTP `422`. Vytvoření účtu neodešle pozvánku, nepřihlásí danou osobu ani neoznačí její e-mail jako ověřený. Pozvi ji do skupiny pomocí koncového bodu pro členství, aby se pozvánka odeslala běžným postupem pro oznámení.

### Vyhledat skupiny

`GET /api/server0/groups`

Vypiš všechny nesmazané skupiny včetně soukromých skupin a skupin s vypršeným předplatným. Záznamy jsou seřazeny vzestupně podle ID. K jejich stránkování použij `limit` (výchozí a maximální hodnota `50`) a `offset` (výchozí hodnota `0`).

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

### Vypsat členství

`GET /api/server0/memberships?group_id=123`

Pole `group_id` je povinné. Odpověď zahrnuje přijatá členství a nevyřízené pozvánky, seřazené vzestupně podle ID členství. Zrušená členství jsou vynechána. Pro stránkování použij `limit` (výchozí a maximální hodnota `50`) a `offset` (výchozí hodnota `0`).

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

Pole `admin` a `delegate` označují role ve skupině. Pole `accepted_at` obsahuje časové razítko přijetí, nebo `null`, pokud pozvánka čeká na přijetí. Tento koncový bod nezpřístupňuje tokeny pozvánek, přihlašovací údaje ani hlasy.

### Pozvat nebo synchronizovat členy

`POST /api/server0/memberships`

Odešli povinné pole `group_id` a pole `emails`. Ve výchozím nastavení se přidají uvedené osoby, které ještě nemají aktivní členství, a členství všech ostatních zůstane zachováno. Z e-mailových adres se odstraní mezery na začátku a na konci, adresy se převedou na malá písmena a duplicity se odstraní.

Pro nové adresy se vytvoří účty a pozvánky čekající na přijetí. Stávajícím ověřeným členům jiné aktivní skupiny ve stejné organizaci se členství přijme automaticky, stejně jako při zvaní přes uživatelské API.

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

Pro synchronizaci úplného seznamu členství výslovně nastav `remove_absent` na `true`. Každý, kdo v seznamu chybí, bude odebrán z dané skupiny i jejích podskupin. Prázdné pole s `remove_absent: true` odebere všechny včetně správců skupiny. Pokud pouze přidáváš osoby, vynech `remove_absent` nebo ho nastav na `false`. Přijímají se také starší hodnoty `1` a `0`.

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

Opakování stejného požadavku nevytváří duplicitní členství ani znovu neodesílá pozvánky. Opětovné pozvání člena se zrušeným členstvím obnoví jeho přístup ke skupině, ale neobnoví dřívější roli správce skupiny. Nové pozvánky a změny rolí používají běžný postup pro oznámení, přičemž jako původce akce není zaznamenán žádný uživatel.

Chybějící nebo chybně formátované seznamy e-mailů a neplatné booleovské hodnoty vrátí HTTP `400`. Deaktivovaný účet uvedený v seznamu vrátí HTTP `422`; před přidáním ho výslovně znovu aktivuj.

Neplatné údaje účtu, limity předplatného nebo jiné chyby vrátí zpět celou synchronizaci včetně nových účtů a odebrání členství. Přidávání vyžaduje aktivní skupinu a podléhá limitům počtu členů v rámci předplatného.

### Aktualizovat role členství

`PATCH /api/server0/memberships/:id`

Odešli objekt `membership` obsahující jedno nebo obě booleovská pole `admin` a `delegate`. Vynechané role zůstanou beze změny. Neznámá pole se odmítají; tento koncový bod nemůže převést členství, přijmout pozvánku ani změnit váhy hlasů.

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

Vrátí objekt `membership` se stejnými poli jako členství ve výpisu. Přidělení role vytvoří obvyklé oznámení o roli; opakované odeslání nezměněné role další oznámení nevytvoří. Změny rolí vyžadují aktivní skupinu. Zrušená členství vrátí HTTP `404`.

### Odebrat jedno členství

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Vrátí `{"success": true}`. Odebrání zruší přístup do skupiny a jejích podskupin včetně přístupu k tématům a hlasovacích práv v aktivních anketách. Nesmaže účet, nezmění nesouvisející skupiny ani nezruší přímý přístup k vláknům.

Opakované odebrání skončí úspěšně. Členství můžeš odebrat i ze skupin s vypršeným předplatným; smazané skupiny vrátí HTTP `404`.

<!-- translation-section: user-object -->

## Objekt uživatele

Odpovědi s údaji uživatele mají tuto strukturu:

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

## Vypsat uživatele

Vypiš všechny uživatelské účty v instalaci Loomio.

`GET /api/server0/users`

<!-- translation-section: example -->

### Příklad

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Vrátí:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Zobrazit uživatele

Vyhledej uživatele podle jeho uživatelského ID v Loomio nebo externí identity.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Příklady

Podle uživatelského ID v Loomio:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Podle externí identity:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Vrátí:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Aktualizovat uživatele

Aktualizuj profilová pole uživatele vyhledaného podle jeho uživatelského ID v Loomio nebo externí identity.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametry

| Pole | Popis |
| --- | --- |
| `name` | Zobrazované jméno |
| `username` | Uživatelské jméno v Loomio |
| `email` | E-mailová adresa |

<!-- translation-section: examples-2 -->

### Příklady

Podle uživatelského ID v Loomio:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Podle externí identity:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Vrátí aktualizovaného uživatele:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Deaktivovat uživatele

Deaktivuj uživatelský účet vyhledaný podle jeho uživatelského ID v Loomio nebo externí identity.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Příklady

Podle ID uživatele v Loomiu:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Podle externí identity:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Vrací:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Opětovná aktivace uživatele

Znovu aktivuj deaktivovaný uživatelský účet vyhledaný podle ID uživatele v Loomiu nebo externí identity.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Příklady

Podle ID uživatele v Loomiu:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Podle externí identity:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Vrací:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Anonymizace uživatele

Anonymizace zachová komentáře a další obsah uživatele v jeho skupinách, ale odstraní známé osobní identifikační údaje, jako jsou jméno, medailonek, profilová fotka, e-mailová adresa, přihlašovací údaje, identity a aktivní relace.

Toto je doporučený způsob odstranění uživatele z Loomia.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Příklady

Podle ID uživatele v Loomiu:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Podle externí identity:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Vrací:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Smazání uživatele

Smazání odstraní uživatele i záznamy vytvořené tímto uživatelem. Komentáře se odstraní z vláken, hlasy z anket a prostřednictvím databázových vazeb se mohou smazat i skupiny, diskuse, ankety a další záznamy vytvořené tímto uživatelem.

Tato operace odstraňuje velké množství dat. Důrazně doporučujeme místo ní použít anonymizaci.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Příklady

Podle ID uživatele v Loomiu:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Podle externí identity:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Vrací:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## Nastavení synchronizace profilu přes SSO

Použij tato nastavení, pokud pole profilu v Loomiu spravuje jiný systém.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` zabrání uživatelům samostatně upravovat tato pole:

| Pole | Poznámky |
| --- | --- |
| `name` | Spravováno externí synchronizací |
| `username` | Spravováno externí synchronizací |
| `email` | Spravováno externí synchronizací |
| `avatar_kind` / `uploaded_avatar` | Spravováno externí synchronizací |

Uživatelé mohou nadále upravovat místní pole Loomia, například `short_bio` a `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` aktualizuje `name` a `email` z údajů při přihlášení přes SSO. Pokud má být jediným zdrojem těchto aktualizací externí synchronizační skript, ponech toto nastavení zakomentované nebo nenastavené.

`LOOMIO_SSO_FORCE_USER_ATTRS` nadále funguje ve stávajících instalacích. Zároveň zakazuje úpravy uživateli a při přihlášení přes SSO aktualizuje `name` a `email`.
