---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: 58be14c0bb7d9fa4
  user-api: 58dc11d5627816b7
  server-api: 3fbb6752af880658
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

# Loomio API

Använd Loomios API för att koppla ihop Loomio med annan programvara och automatiserade arbetsflöden.

[OpenAPI 3.1-kontraktet](openapi.yaml) beskriver alla publika operationer i användar-API:et och server-API:et i ett maskinläsbart format. Importera det till en API-klient eller använd det för att generera typad klientkod. Guiderna nedan förklarar arbetsflöden, behörigheter och beteenden som inte beskrivs fullt ut i kontraktet.

<!-- translation-section: user-api -->

## Användar-API

[Användar-API:et](/en/user_manual/integrations/api/user-api) utför åtgärder som en Loomio-användare. Det kan lista grupper och skapa eller hantera trådar, kommentarer, omröstningar och gruppmedlemskap utifrån användarens behörigheter.

För pushbaserade integrationer skickar [gruppwebhooks](/en/user_manual/integrations/api/user-api#webhooks) utvalda Loomio-händelser till en webbändpunkt som JSON. Använd REST-ändpunkterna för att läsa eller ändra data i Loomio och en webhook när en integration ska ta emot händelser utan att regelbundet fråga efter dem.

<!-- translation-section: server-api -->

## Server-API

[Server-API:et](/en/user_manual/integrations/api/server-api) låter dig som driver en Loomio-installation på egen server skapa och hantera användarkonton, hitta grupper och hantera gruppmedlemskap och roller. Det använder en gemensam hemlighet för hela servern och kräver varken ett botkonto eller medlemskap i varje grupp.
