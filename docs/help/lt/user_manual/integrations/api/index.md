---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: cfd75ba9dd5e0159
  user-api: edc1c865e5e57353
  server-api: e561efc011ae0db7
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

Naudok Loomio API, kad sujungtum Loomio su kita programine įranga ir automatizuotomis darbo eigomis.

[OpenAPI 3.1 specifikacija](openapi.yaml) mašininiu būdu nuskaitomu formatu aprašo kiekvieną viešą Naudotojo API ir Serverio API operaciją. Importuok ją į API klientą arba naudok tipizuotam kliento kodui generuoti. Žemiau pateikti vadovai paaiškina darbo eigas, leidimus ir elgseną, kurie nėra visiškai išreikšti specifikacijoje.

<!-- translation-section: user-api -->

## Naudotojo API

[Naudotojo API](/en/user_manual/integrations/api/user-api) atlieka veiksmus kaip Loomio naudotojas. Jis gali pateikti grupių sąrašą ir kurti ar valdyti gijas, komentarus, apklausas bei narystes grupėse pagal to naudotojo leidimus.

Integracijoms, pagrįstoms tiesioginiu pranešimų siuntimu, [grupių webhook'ai](/en/user_manual/integrations/api/user-api#webhooks) siunčia pasirinktus Loomio įvykius į žiniatinklio galinį tašką JSON formatu. Naudok REST galinius taškus Loomio duomenims skaityti ar keisti, o webhook'ą – kai integracija turi gauti įvykius be periodinių užklausų.

<!-- translation-section: server-api -->

## Serverio API

[Serverio API](/en/user_manual/integrations/api/server-api) leidžia savarankiškai talpinamų Loomio diegimų operatoriams kurti ir valdyti naudotojų paskyras, atrasti grupes bei valdyti narystes grupėse ir vaidmenis. Jis naudoja visam serveriui bendrą slaptą raktą ir nereikalauja boto paskyros ar narystės kiekvienoje grupėje.
