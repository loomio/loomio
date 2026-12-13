---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: '0013128a9d06135b'
  user-api: 63034ea5f78dc488
  server-api: 7bbb82c06fef8b06
title: API
title_source: c8e5998f6a3955c2
title_generated: c8e5998f6a3955c2
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/integrations/api/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# API Loomio

Użyj API Loomio, aby połączyć Loomio z innym oprogramowaniem i zautomatyzowanymi przepływami pracy.

[Specyfikacja OpenAPI 3.1](openapi.yaml) opisuje wszystkie publiczne operacje API użytkownika i API serwera w formacie czytelnym dla maszyn. Zaimportuj ją do klienta API lub użyj jej do wygenerowania kodu klienta z typowaniem. Poniższe przewodniki wyjaśniają przepływy pracy, uprawnienia i zachowania, których specyfikacja nie opisuje w pełni.

<!-- translation-section: user-api -->

## API użytkownika

[API użytkownika](/en/user_manual/integrations/api/user-api) wykonuje działania w imieniu użytkownika Loomio. Umożliwia wyświetlanie listy grup oraz tworzenie wątków, komentarzy i ankiet, a także zarządzanie nimi i członkostwem w grupach zgodnie z uprawnieniami tego użytkownika.

W integracjach opartych na wypychaniu danych [webhooki grupy](/en/user_manual/integrations/api/user-api#webhooks) wysyłają wybrane zdarzenia Loomio do punktu końcowego w sieci w formacie JSON. Używaj punktów końcowych REST do odczytywania lub zmieniania danych Loomio, a webhooka wtedy, gdy integracja ma otrzymywać zdarzenia bez cyklicznego odpytywania.

<!-- translation-section: server-api -->

## API serwera

[API serwera](/en/user_manual/integrations/api/server-api) umożliwia osobom utrzymującym instalacje Loomio na własnych serwerach tworzenie kont użytkowników i zarządzanie nimi, wyszukiwanie grup oraz zarządzanie członkostwem i rolami w grupach. Korzysta ze wspólnego dla całego serwera sekretu i nie wymaga konta bota ani członkostwa w każdej grupie.
