---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: 712b6080abb2bb48
  what-it-looks-like-in-chat: b3066ea5867d611d
  generate-a-webhook-url: edc80f3983fb90d6
  set-up-a-chat-integration: de3b52db404c529d
  invite-to-poll: f4948c4af6e77eb2
  automatic-notifications: 54e385cef708f814
title: Integrace s chatem
title_source: 0eca19d30c6d7d3c
title_generated: b6329e5a9b157f44
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Integrace s chatem

Loomio může posílat oznámení do tvé chatovací místnosti.

Chatovací nástroje a Loomio se dobře doplňují. Chat používej pro rychlou komunikaci a aktuální informace. Důležitá témata přesuň do Loomia, když lidé potřebují čas na zapojení, když je potřeba přijmout rozhodnutí nebo když skupina potřebuje trvalý záznam.

Loomio podporuje Slack, Discord, Microsoft Teams, Matrix a Mattermost.

Oznámení do chatovací místnosti můžeš posílat ručně pokaždé, když zveš lidi do vlákna nebo ankety. Můžeš také nastavit automatická oznámení pro konkrétní události, například když někdo zahájí diskusi.

<!-- translation-section: what-it-looks-like-in-chat -->

## Jak to vypadá v chatu

![](chatbot_in_slack.png)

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

1. Po nastavení chatovací služby (viz výše) otevři na stránce své skupiny v Loomiu **Nastavení** a vyber **Integrace s chatem**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Přidej novou integraci s chatem pro svou službu, zadej název (například "Discord #general") a vlož URL webhooku.

   ![](loomio-chatbot-form.png)

3. Vyber události, pro které chceš automaticky posílat oznámení, nebo je nech nevybrané, pokud chceš oznámení posílat jen ručně. Pak nastavení ulož. Tato nastavení můžeš kdykoli změnit.

<!-- translation-section: invite-to-poll -->

### Pošli oznámení ručně

Pokud chceš do chatovací místnosti poslat oznámení o anketě nebo diskusi, otevři ji a vyber **Pozvat** (nebo jinou akci pro oznámení, například **Sdílet závěr**, **Připomenout hlasování** nebo **Anketa upravena**). V seznamu příjemců vyber svou integraci s chatem a pošli oznámení.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automatická oznámení

Pokud chceš posílat oznámení pokaždé, když nastane konkrétní událost, uprav integraci s chatem a vyber tuto událost.

![](chatbot_enable_automatic_notifications.png)
