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
  introduction: fc3bcfee38b0f3ff
  authentication: f400bccea563e4d9
  provisioning: c49c8fbc15cb5c88
  user-object: 9608ad0ef5581ea4
  list-users: 0dd25322f7c6bd62
  example: bcd5749bb4b7bd13
  show-user: d9f3c5f68ff83fd4
  examples: 44915f5842e84344
  update-user: 727a9a72306365ae
  params: da86f311250aa1db
  examples-2: 3d2a7891c1f28db9
  deactivate-user: 51ec6fe5f4b54862
  examples-3: be79a4f7d24c4df6
  reactivate-user: d23b929872b7c549
  examples-4: 860fd518b22bc77a
  redact-user: 5827d840717d4290
  examples-5: c07c9236a7243a74
  delete-user: a89b6c81591855b9
  examples-6: 78f5356c6920558c
  sso-profile-sync-settings: 0dbf407da8be8d28
title: API serwera
title_source: 370e81eb20eece44
title_generated: cc0314aabd3ab4d7
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/integrations/api/server-api.md
---

<!-- translation-section: introduction -->

# Dokumentacja API serwera Loomio

<!-- seo-description: Użyj API serwera Loomio, aby tworzyć konta użytkowników, wyszukiwać grupy i zarządzać członkostwem we własnej instalacji Loomio. -->

`/api/server0` służy do operacji na poziomie serwera. Użyj `/api/user0` do działań wykonywanych z konta użytkownika Loomio.

Użyj jednego klucza serwera, aby tworzyć konta i nimi zarządzać, wyszukiwać grupy w całej instalacji oraz zarządzać członkostwem i rolami w tych grupach. Nie potrzebujesz konta bota, klucza API użytkownika ani członkostwa w grupach. Klucze API użytkownika nadal podlegają uprawnieniom tego użytkownika w grupach.

<!-- translation-section: authentication -->

## Uwierzytelnianie

Klucz jest określony przez ustawienie `SERVER_API_KEY` w środowisku serwera. Skrypt `create_env.sh` generuje go dla nowych instalacji.

Wyślij klucz jako token typu bearer:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Wysyłaj dane uwierzytelniające wyłącznie w nagłówku `Authorization`. Klucze API w parametrach zapytania lub treści żądania są odrzucane.

<!-- translation-section: provisioning -->

## Tworzenie kont i zarządzanie członkostwem

| Metoda | Punkt końcowy | Cel |
| --- | --- | --- |
| `POST` | `/api/server0/users` | Utwórz konto |
| `GET` | `/api/server0/groups` | Wyszukaj grupy w całej instalacji |
| `GET` | `/api/server0/memberships` | Wyświetl listę członkostw w grupie |
| `POST` | `/api/server0/memberships` | Zaproś członków lub zsynchronizuj pełną listę członków |
| `PATCH` | `/api/server0/memberships/:id` | Zmień role administratora grupy i delegata |
| `DELETE` | `/api/server0/memberships/:id` | Odbierz jedno członkostwo |

Punkty końcowe służące do aktualizacji, dezaktywacji, ponownej aktywacji, anonimizacji i usuwania istniejących kont opisano poniżej.

### Utwórz konto

`POST /api/server0/users`

Wyślij obiekt `user` z wymaganym polem `email`. Białe znaki na początku i końcu adresów e-mail są usuwane, a litery zamieniane na małe. Opcjonalne pola to `name`, `username` i `is_admin`.

Tutaj `is_admin` oznacza administratora instancji; rolami administratora grupy zarządza się w rekordach członkostwa. Pomiń `username`, aby nazwa użytkownika została wygenerowana automatycznie. Nieznane pola są odrzucane.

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

Odpowiedź ma kod HTTP `201` i zawiera obiekt `user`. Nieprawidłowe pola lub zajęty adres e-mail bądź nazwa użytkownika powodują zwrócenie kodu HTTP `422`. Utworzenie konta nie wysyła zaproszenia, nie loguje osoby ani nie oznacza jej adresu e-mail jako zweryfikowanego. Zaproś tę osobę do grupy za pomocą punktu końcowego członkostwa, aby wysłać zaproszenie zgodnie ze standardowym mechanizmem powiadomień.

### Wyszukaj grupy

`GET /api/server0/groups`

Wyświetl wszystkie grupy, które nie zostały usunięte, w tym grupy prywatne i grupy z wygasłymi subskrypcjami. Wyniki są uporządkowane rosnąco według identyfikatora. Użyj `limit` (wartość domyślna i maksymalna: `50`) oraz `offset` (domyślnie `0`), aby przeglądać kolejne strony wyników.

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

### Wyświetl listę członkostw

`GET /api/server0/memberships?group_id=123`

Pole `group_id` jest wymagane. Wyniki obejmują zaakceptowane członkostwa i oczekujące zaproszenia, uporządkowane rosnąco według identyfikatora członkostwa. Odebrane członkostwa są pomijane. Użyj `limit` (wartość domyślna i maksymalna: `50`) oraz `offset` (domyślnie `0`) do stronicowania wyników.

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

`admin` i `delegate` to role w grupie. Pole `accepted_at` zawiera znacznik czasu akceptacji lub `null`, gdy zaproszenie oczekuje na akceptację. Ten punkt końcowy nie ujawnia tokenów zaproszeń, danych logowania ani głosów.

### Zaproś członków lub zsynchronizuj ich listę

`POST /api/server0/memberships`

Wyślij wymagane pole `group_id` i tablicę `emails`. Domyślnie dodaje to wymienione osoby, które nie mają jeszcze aktywnego członkostwa, pozostawiając członkostwo pozostałych osób bez zmian. Białe znaki na początku i końcu adresów e-mail są usuwane, litery zamieniane na małe, a duplikaty usuwane.

Dla nowych adresów tworzone są konta i oczekujące zaproszenia. Istniejący, zweryfikowani członkowie innej aktywnej grupy w tej samej organizacji są akceptowani automatycznie, zgodnie z mechanizmem zaproszeń w API użytkownika.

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

Aby zsynchronizować pełną listę członków, jawnie ustaw `remove_absent` na `true`. Każda osoba nieobecna na liście zostanie usunięta z tej grupy i jej podgrup. Pusta tablica z `remove_absent: true` usuwa wszystkich, w tym administratorów grupy. Pomiń `remove_absent` lub ustaw je na `false`, jeśli tylko dodajesz osoby. Akceptowane są też starsze wartości `1` i `0`.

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

Ponowienie tego samego żądania nie tworzy zduplikowanych członkostw ani nie wysyła ponownie zaproszeń. Ponowne zaproszenie osoby, której odebrano członkostwo, przywraca jej dostęp do grupy bez przywracania wcześniejszej roli administratora grupy. Nowe zaproszenia i zmiany ról korzystają ze standardowego mechanizmu powiadomień, bez zapisywania użytkownika jako wykonawcy działania.

Brak listy adresów e-mail, jej nieprawidłowy format lub nieprawidłowe wartości logiczne powodują zwrócenie kodu HTTP `400`. Jeśli na liście znajduje się dezaktywowane konto, zwracany jest kod HTTP `422`; przed dodaniem jawnie aktywuj to konto ponownie.

Nieprawidłowe dane konta, limity subskrypcji lub inne błędy powodują wycofanie całej synchronizacji, w tym nowych kont i usunięć członkostwa. Dodawanie członków wymaga aktywnej grupy i podlega limitom liczby członków określonym w subskrypcji.

### Zaktualizuj role członka

`PATCH /api/server0/memberships/:id`

Wyślij obiekt `membership` zawierający jedno lub oba pola logiczne `admin` i `delegate`. Pominięte role pozostają bez zmian. Nieznane pola są odrzucane; ten punkt końcowy nie umożliwia przeniesienia członkostwa, zaakceptowania zaproszenia ani zmiany wag głosów.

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

Zwraca obiekt `membership` z tymi samymi polami co członkostwo na liście. Nadanie roli tworzy standardowe powiadomienie o roli; ponowne przesłanie niezmienionej roli nie wysyła kolejnego powiadomienia. Zmiany ról wymagają aktywnej grupy. Odebrane członkostwa powodują zwrócenie kodu HTTP `404`.

### Usuń jedno członkostwo

`DELETE /api/server0/memberships/:id`

```bash
curl https://loomio.example.org/api/server0/memberships/456 \
  -X DELETE \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY'
```

Zwraca `{"success": true}`. Usunięcie odbiera dostęp do grupy i jej podgrup, w tym dostęp do tematów i prawo do głosowania w aktywnych ankietach. Nie usuwa konta, nie zmienia niezwiązanych grup ani nie odbiera bezpośredniego dostępu do wątków.

Ponowienie usunięcia kończy się powodzeniem. Możesz usuwać członkostwa z grup z wygasłymi subskrypcjami; usunięte grupy powodują zwrócenie kodu HTTP `404`.

<!-- translation-section: user-object -->

## Obiekt użytkownika

Odpowiedzi zawierające dane użytkownika mają następującą strukturę:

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

## Wyświetl listę użytkowników

Wyświetl wszystkie konta użytkowników w instalacji Loomio.

`GET /api/server0/users`

<!-- translation-section: example -->

### Przykład

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users
```

Zwraca:

```json
{
  "users": []
}
```

<!-- translation-section: show-user -->

## Wyświetl użytkownika

Znajdź użytkownika według jego identyfikatora w Loomio lub tożsamości zewnętrznej.

`GET /api/server0/users/:id`

`GET /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples -->

### Przykłady

Według identyfikatora użytkownika w Loomio:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Według tożsamości zewnętrznej:

```bash
curl -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Zwraca:

```json
{
  "user": {}
}
```

<!-- translation-section: update-user -->

## Zaktualizuj użytkownika

Zaktualizuj pola profilu użytkownika znalezionego według jego identyfikatora w Loomio lub tożsamości zewnętrznej.

`PATCH /api/server0/users/:id`

`PATCH /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: params -->

### Parametry

| Pole | Opis |
| --- | --- |
| `name` | Nazwa wyświetlana |
| `username` | Nazwa użytkownika w Loomio |
| `email` | Adres e-mail |

<!-- translation-section: examples-2 -->

### Przykłady

Według identyfikatora użytkownika w Loomio:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/123
```

Według tożsamości zewnętrznej:

```bash
curl -X PATCH \
  -H 'Authorization: Bearer YOUR_SERVER_API_KEY' \
  -H 'Content-Type: application/json' \
  -d '{"user":{"name":"Ada Lovelace","username":"ada","email":"ada@example.org"}}' \
  https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Zwraca zaktualizowanego użytkownika:

```json
{
  "user": {}
}
```

<!-- translation-section: deactivate-user -->

## Dezaktywuj użytkownika

Dezaktywuj konto użytkownika znalezione według jego identyfikatora w Loomio lub tożsamości zewnętrznej.

`POST /api/server0/users/:id/deactivate`

`POST /api/server0/users/identity/:identity_type/:uid/deactivate`

<!-- translation-section: examples-3 -->

### Przykłady

Według identyfikatora użytkownika Loomio:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/deactivate
```

Według tożsamości zewnętrznej:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/deactivate
```

Zwraca:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: reactivate-user -->

## Ponownie aktywuj użytkownika

Ponownie aktywuj nieaktywne konto użytkownika, wyszukując je według identyfikatora użytkownika Loomio lub tożsamości zewnętrznej.

`POST /api/server0/users/:id/reactivate`

`POST /api/server0/users/identity/:identity_type/:uid/reactivate`

<!-- translation-section: examples-4 -->

### Przykłady

Według identyfikatora użytkownika Loomio:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/reactivate
```

Według tożsamości zewnętrznej:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/reactivate
```

Zwraca:

```json
{
  "success": true,
  "user": {}
}
```

<!-- translation-section: redact-user -->

## Usuń dane osobowe użytkownika

Usunięcie danych osobowych zachowuje komentarze i inne treści użytkownika w jego grupach, ale usuwa znane informacje umożliwiające identyfikację osoby, takie jak imię i nazwisko, biogram, zdjęcie profilowe, adres e-mail, dane logowania, tożsamości i aktywne sesje.

To zalecany sposób usunięcia użytkownika z Loomio.

`POST /api/server0/users/:id/redact`

`POST /api/server0/users/identity/:identity_type/:uid/redact`

<!-- translation-section: examples-5 -->

### Przykłady

Według identyfikatora użytkownika Loomio:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123/redact
```

Według tożsamości zewnętrznej:

```bash
curl -X POST -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123/redact
```

Zwraca:

```json
{
  "success": true
}
```

<!-- translation-section: delete-user -->

## Usuń użytkownika

Usunięcie obejmuje użytkownika i utworzone przez niego rekordy. Komentarze są usuwane z wątków, a głosy z ankiet. Grupy, dyskusje, ankiety i inne rekordy utworzone przez użytkownika również mogą zostać usunięte wskutek powiązań w bazie danych.

Ta operacja usuwa wiele danych. Zdecydowanie zalecamy usunięcie danych osobowych użytkownika zamiast niej.

`DELETE /api/server0/users/:id`

`DELETE /api/server0/users/identity/:identity_type/:uid`

<!-- translation-section: examples-6 -->

### Przykłady

Według identyfikatora użytkownika Loomio:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/123
```

Według tożsamości zewnętrznej:

```bash
curl -X DELETE -H 'Authorization: Bearer YOUR_SERVER_API_KEY' https://loomio.example.org/api/server0/users/identity/oauth/external-123
```

Zwraca:

```json
{
  "success": true
}
```

<!-- translation-section: sso-profile-sync-settings -->

## Ustawienia synchronizacji profilu przez SSO

Użyj tych ustawień, gdy inny system zarządza polami profilu Loomio.

```env
LOOMIO_DISABLE_EDIT_USER_PROFILE=1
# LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1
```

`LOOMIO_DISABLE_EDIT_USER_PROFILE=1` uniemożliwia użytkownikom samodzielną edycję tych pól:

| Pole | Uwagi |
| --- | --- |
| `name` | Zarządzane przez zewnętrzną synchronizację |
| `username` | Zarządzane przez zewnętrzną synchronizację |
| `email` | Zarządzane przez zewnętrzną synchronizację |
| `avatar_kind` / `uploaded_avatar` | Zarządzane przez zewnętrzną synchronizację |

Użytkownicy nadal mogą edytować pola lokalne Loomio, takie jak `short_bio` i `location`.

`LOOMIO_SSO_UPDATE_USER_PROFILE_ON_LOGIN=1` aktualizuje `name` i `email` na podstawie danych logowania SSO. Pozostaw to ustawienie w komentarzu lub nie ustawiaj go, jeśli zewnętrzny skrypt synchronizacji ma być jedynym źródłem tych aktualizacji.

`LOOMIO_SSO_FORCE_USER_ATTRS` nadal działa w istniejących instalacjach. Zarówno blokuje edycję przez użytkowników, jak i aktualizuje `name` i `email` podczas logowania przez SSO.
