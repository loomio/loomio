---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: cc2f52e9d14415be
  user-api: 962d4ad93576832b
  server-api: 4584b8aed491c2f9
title: API
title_source: c8e5998f6a3955c2
title_generated: c8e5998f6a3955c2
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/api/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Loomio API

Kasuta Loomio API-t, et ühendada Loomio muu tarkvara ja automatiseeritud töövoogudega.

[OpenAPI 3.1 spetsifikatsioon](openapi.yaml) kirjeldab kõiki avalikke kasutaja API ja serveri API toiminguid masinloetavas vormingus. Impordi see API-klienti või kasuta seda tüübikindla kliendikoodi genereerimiseks. Allolevad juhendid selgitavad töövooge, õigusi ja käitumist, mida spetsifikatsioon täielikult ei kajasta.

<!-- translation-section: user-api -->

## Kasutaja API

[Kasutaja API](/en/user_manual/integrations/api/user-api) teeb toiminguid Loomio kasutajana. See saab kuvada gruppe ning luua või hallata lõimi, kommentaare, hääletusi ja grupi liikmelisusi vastavalt selle kasutaja õigustele.

Tõukepõhiste integratsioonide jaoks saadavad [grupi veebihaagid](/en/user_manual/integrations/api/user-api#webhooks) valitud Loomio sündmused JSON-vormingus veebi lõpp-punkti. Kasuta REST-lõpp-punkte Loomio andmete lugemiseks või muutmiseks ja veebihaaki siis, kui integratsioon peab saama sündmusi ilma pideva päringute tegemiseta.

<!-- translation-section: server-api -->

## Serveri API

[Serveri API](/en/user_manual/integrations/api/server-api) võimaldab oma serveris majutatud Loomio paigalduste haldajatel luua ja hallata kasutajakontosid, leida gruppe ning hallata grupi liikmelisusi ja rolle. See kasutab serveriülest saladust ega vaja botikontot ega liikmelisust igas grupis.
