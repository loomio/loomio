---
title: Integrações de bate-papo
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: '09c06423f5f38dfd'
  what-it-looks-like-in-chat: 4ac7e3049e2ea18a
  generate-a-webhook-url: 0f64dcce5e57ea5b
  set-up-a-chat-integration: 9e651ee03af0a6f7
  invite-to-poll: f028e845aff92862
  automatic-notifications: 728f1501f5dce47c
title_source: 0eca19d30c6d7d3c
title_generated: e4e074d5772c2afb
---

<!-- translation-section: introduction -->

# Integrações de bate-papo

O Loomio pode enviar notificações para sua sala de bate-papo.

As ferramentas de bate-papo e o Loomio funcionam bem juntos. Use o bate-papo para conversas rápidas e atualizações oportunas. Leve assuntos importantes para o Loomio quando as pessoas precisarem de tempo para participar, quando for necessário tomar uma decisão ou quando o grupo precisar de um registro duradouro.

O Loomio oferece suporte a Slack, Discord, Microsoft Teams, Matrix e Mattermost.

Você pode enviar notificações manualmente para sua sala de bate-papo sempre que convidar pessoas para uma conversa ou enquete. Você também pode configurar notificações automáticas para eventos específicos, como quando alguém inicia uma discussão.

<!-- translation-section: what-it-looks-like-in-chat -->

## Como aparece no bate-papo

![Exemplo de uma notificação do Loomio publicada em um canal do Slack](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Conecte seu serviço de bate-papo

Siga o guia do seu serviço de bate-papo para obter uma URL de webhook (ou, no caso do Matrix, um token de acesso do bot e o ID da sala):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Você também pode conectar outros serviços que aceitam webhooks de entrada com formatação HTML ou Markdown, como Zapier ou Rocket.Chat. Escolha a integração de bate-papo **Mais importante** no Loomio e insira sua URL de webhook personalizada.

<!-- translation-section: set-up-a-chat-integration -->

## Configure uma integração de bate-papo

Você precisa ser admin do grupo para adicionar ou editar integrações de bate-papo.

1. Depois de configurar seu serviço de bate-papo (veja acima), abra **Configurações** na página do seu grupo no Loomio e selecione **Integrações de bate-papo**.
2. Adicione uma nova integração de bate-papo para seu serviço, insira um nome (como "Bate-papo do All Hands Sailing Club") e cole a URL de webhook.

   ![O formulário de integração de bate-papo mostrando o nome, a URL de webhook e as caixas de seleção de notificações automáticas](loomio-chatbot-form.png)

3. Selecione os eventos que você deseja enviar automaticamente ou deixe todos desmarcados se quiser enviar notificações apenas manualmente e salve. Você pode alterar essas configurações a qualquer momento.

<!-- translation-section: invite-to-poll -->

### Envie uma notificação manualmente

Para notificar sua sala de bate-papo sobre uma enquete ou discussão, abra o item e selecione **Convidar** (ou outra ação de notificação, como **Compartilhar conclusão**, **Lembrar de votar** ou **Enquete editada**). Selecione sua integração de bate-papo na lista de destinatários e envie a notificação.

![O modal Gerenciar eleitores com uma integração de bate-papo selecionada como destinatária e uma mensagem de notificação pronta para envio](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Notificações automáticas

Para enviar uma notificação sempre que um evento específico ocorrer, edite a integração de bate-papo e selecione esse evento.
