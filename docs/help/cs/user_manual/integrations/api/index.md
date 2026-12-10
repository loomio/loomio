---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: 6e27d61e66777b6e
  user-api: 6b6f578e02681860
  server-api: 17fc8b6961345f22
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

# API Loomio

Pomocí API Loomio propoj Loomio s dalším softwarem a automatizovanými pracovními postupy.

[Specifikace OpenAPI 3.1](openapi.yaml) popisuje všechny veřejné operace uživatelského a serverového API ve strojově čitelném formátu. Importuj ji do klienta API nebo ji použij k vygenerování typovaného klientského kódu. Návody níže vysvětlují pracovní postupy, oprávnění a chování, které specifikace plně nezachycuje.

<!-- translation-section: user-api -->

## Uživatelské API

[Uživatelské API](/en/user_manual/integrations/api/user-api) provádí akce jménem uživatele Loomio. Podle jeho oprávnění může vypisovat skupiny a vytvářet nebo spravovat vlákna, komentáře, ankety a členství ve skupinách.

Pro integrace založené na odesílání událostí posílají [webhooky skupiny](/en/user_manual/integrations/api/user-api#webhooks) vybrané události Loomio na webový koncový bod ve formátu JSON. Ke čtení nebo změnám dat v Loomio použij koncové body REST. Pokud má integrace přijímat události bez pravidelného dotazování, použij webhook.

<!-- translation-section: server-api -->

## Serverové API

[Serverové API](/en/user_manual/integrations/api/server-api) umožňuje provozovatelům instalací Loomio na vlastním serveru vytvářet a spravovat uživatelské účty, vyhledávat skupiny a spravovat členství a role ve skupinách. Používá tajný klíč platný pro celý server a nevyžaduje účet bota ani členství v jednotlivých skupinách.
