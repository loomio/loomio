---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: e21f04ac6e462d6d
  user-api: 9b1cbe2af3036b04
  server-api: caf7fa92f517512e
title: API
title_source: c8e5998f6a3955c2
title_generated: c8e5998f6a3955c2
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/integrations/api/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Loomio API

Bruk Loomio API til å koble Loomio til annen programvare og automatiserte arbeidsflyter.

[OpenAPI 3.1-kontrakten](openapi.yaml) beskriver alle offentlige operasjoner i bruker-API-et og server-API-et i et maskinlesbart format. Importer den til en API-klient, eller bruk den til å generere klientkode med typer. Veiledningene nedenfor forklarer arbeidsflyter, tillatelser og virkemåter som ikke er fullt ut beskrevet i kontrakten.

<!-- translation-section: user-api -->

## Bruker-API

[Bruker-API-et](/en/user_manual/integrations/api/user-api) utfører handlinger som en Loomio-bruker. Det kan liste opp grupper og opprette eller administrere tråder, kommentarer, avstemninger og gruppemedlemskap i henhold til brukerens tillatelser.

For push-baserte integrasjoner sender [gruppewebhooker](/en/user_manual/integrations/api/user-api#webhooks) utvalgte Loomio-hendelser til et webendepunkt som JSON. Bruk REST-endepunktene til å lese eller endre Loomio-data, og en webhook når en integrasjon skal motta hendelser uten å spørre etter dem regelmessig.

<!-- translation-section: server-api -->

## Server-API

[Server-API-et](/en/user_manual/integrations/api/server-api) lar driftsansvarlige for Loomio-installasjoner på egen server opprette og administrere brukerkontoer, finne grupper og administrere gruppemedlemskap og roller. Det bruker en hemmelig nøkkel som gjelder for hele serveren, og krever verken en botkonto eller medlemskap i hver gruppe.
