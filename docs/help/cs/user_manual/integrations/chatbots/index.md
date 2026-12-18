---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 712b6080abb2bb48
  what-it-looks-like-in-chat: 4796d8b9c3777705
  generate-a-webhook-url: edc80f3983fb90d6
  set-up-a-chat-integration: 958a5cb04788831d
  invite-to-poll: ac339e3fa38bff77
  automatic-notifications: '089f61881559f15a'
title: Integrace s chatem
title_source: 0eca19d30c6d7d3c
title_generated: b6329e5a9b157f44
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Integrace s chatem

Loomio může posílat oznámení do tvé chatovací místnosti.

Chatovací nástroje a Loomio se dobře doplňují. Chat používej pro rychlou komunikaci a aktuální informace. Důležitá témata přesuň do Loomia, když lidé potřebují čas na zapojení, když je potřeba přijmout rozhodnutí nebo když skupina potřebuje trvalý záznam.

Loomio podporuje Slack, Discord, Microsoft Teams, Matrix a Mattermost.

Oznámení do chatovací místnosti můžeš posílat ručně pokaždé, když zveš lidi do vlákna nebo ankety. Můžeš také nastavit automatická oznámení pro konkrétní události, například když někdo zahájí diskusi.

<!-- translation-section: what-it-looks-like-in-chat -->

## Jak to vypadá v chatu

![Ukázka oznámení z Loomia zveřejněného v kanálu na Slacku](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Připoj svou chatovací službu

Podle návodu pro svou chatovací službu získej URL webhooku (nebo v případě Matrixu přístupový token bota a ID místnosti):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Můžeš připojit i další služby, které přijímají příchozí webhooky s formátováním HTML nebo Markdown, například Zapier nebo Rocket.Chat. V Loomiu vyber integraci s chatem **Mattermost** a zadej vlastní URL webhooku.

<!-- translation-section: set-up-a-chat-integration -->

## Nastav integraci s chatem

K přidávání nebo úpravám integrací s chatem musíš mít roli správce skupiny.

1. Po nastavení chatovací služby (viz výše) otevři na stránce své skupiny v Loomiu **Nastavení** a vyber **Propojení s chatem**.
2. Přidej novou integraci s chatem pro svou službu, zadej název (například „All Hands Sailing Club chat“) a vlož URL webhooku.

   ![Formulář pro integraci s chatem s poli pro název, URL webhooku a zaškrtávacími políčky pro automatická oznámení](loomio-chatbot-form.png)

3. Vyber události, pro které chceš automaticky posílat oznámení, nebo je nech nevybrané, pokud chceš oznámení posílat jen ručně. Pak nastavení ulož. Tato nastavení můžeš kdykoli změnit.

<!-- translation-section: invite-to-poll -->

### Pošli oznámení ručně

Pokud chceš do chatovací místnosti poslat oznámení o anketě nebo diskusi, otevři ji a vyber **Pozvat** (nebo jinou akci pro oznámení, například **Sdílet závěr**, **Připomenout hlasování** nebo **Anketa upravena**). V seznamu příjemců vyber svou integraci s chatem a pošli oznámení.

![Okno pro správu hlasujících s vybranou integrací s chatem jako příjemcem a připravenou zprávou oznámení k odeslání](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automatická oznámení

Pokud chceš posílat oznámení pokaždé, když nastane konkrétní událost, uprav integraci s chatem a vyber tuto událost.
