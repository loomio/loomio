---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: da3069e94acf6854
  user-api: c23c5fa68508d8aa
  server-api: b3acc2231e097938
title: API
title_source: c8e5998f6a3955c2
title_generated: c8e5998f6a3955c2
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/api/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Loomio API

Brug Loomios API til at forbinde Loomio med anden software og automatiserede arbejdsgange.

[OpenAPI 3.1-kontrakten](openapi.yaml) beskriver alle offentlige operationer i bruger-API'et og server-API'et i et maskinlæsbart format. Importer den i en API-klient, eller brug den til at generere klientkode med typer. Vejledningerne nedenfor forklarer arbejdsgange, rettigheder og adfærd, som ikke er fuldt beskrevet i kontrakten.

<!-- translation-section: user-api -->

## Bruger-API

[Bruger-API'et](/en/user_manual/integrations/api/user-api) udfører handlinger som en Loomio-bruger. Det kan vise grupper og oprette eller administrere tråde, kommentarer, afstemninger og gruppemedlemskaber i overensstemmelse med brugerens rettigheder.

Til push-baserede integrationer sender [gruppewebhooks](/en/user_manual/integrations/api/user-api#webhooks) udvalgte Loomio-hændelser til et webendepunkt som JSON. Brug REST-endepunkterne til at læse eller ændre Loomio-data og en webhook, når en integration skal modtage hændelser uden løbende at forespørge efter dem.

<!-- translation-section: server-api -->

## Server-API

[Server-API'et](/en/user_manual/integrations/api/server-api) giver dem, der driver selvhostede Loomio-installationer, mulighed for at oprette og administrere brugerkonti, finde grupper og administrere gruppemedlemskaber og roller. Det bruger en hemmelig nøgle, der gælder for hele serveren, og kræver hverken en botkonto eller medlemskab af hver gruppe.
