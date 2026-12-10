---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: c64ce175743fc94c
  user-api: a299145c537e065e
  server-api: 9e3f8745722ce046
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

Izmanto Loomio API, lai savienotu Loomio ar citu programmatūru un automatizētām darbplūsmām.

[OpenAPI 3.1 līgums](openapi.yaml) mašīnlasāmā formātā apraksta katru publisko Lietotāja API un Servera API operāciju. Importē to API klientā vai izmanto, lai ģenerētu tipizētu klienta kodu. Tālāk esošajās pamācībās ir izskaidrotas darbplūsmas, atļaujas un uzvedība, kas līgumā nav pilnībā atspoguļota.

<!-- translation-section: user-api -->

## Lietotāja API

[Lietotāja API](/en/user_manual/integrations/api/user-api) veic darbības kā Loomio lietotājs. Tas var uzskaitīt grupas un izveidot vai pārvaldīt pavedienus, komentārus, aptaujas un dalību grupās atbilstoši šī lietotāja atļaujām.

Notikumu sūtīšanas integrācijām [grupu tīmekļa aizķeres](/en/user_manual/integrations/api/user-api#webhooks) nosūta atlasītos Loomio notikumus uz tīmekļa galapunktu JSON formātā. Izmanto REST galapunktus, lai lasītu vai mainītu Loomio datus, un tīmekļa aizķeri, kad integrācijai jāsaņem notikumi bez regulāras vaicāšanas.

<!-- translation-section: server-api -->

## Servera API

[Servera API](/en/user_manual/integrations/api/server-api) ļauj pašmitinātu Loomio instalāciju operatoriem izveidot un pārvaldīt lietotāju kontus, atrast grupas un pārvaldīt dalību grupās un lomas. Tas izmanto visa servera noslēpumu un neprasa bota kontu vai dalību katrā grupā.
