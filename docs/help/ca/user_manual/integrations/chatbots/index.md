---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: afae7fdf8083279b
  what-it-looks-like-in-chat: 83646e47a7e019d5
  generate-a-webhook-url: ecddc54391c90243
  set-up-a-chat-integration: af9d163303a51cbc
  invite-to-poll: 2146be5b24136ec3
  automatic-notifications: 9757836170db6517
title: Integracions de xat
title_source: 0eca19d30c6d7d3c
title_generated: 6db79fc5c2f7b4aa
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Integracions de xat

Loomio pot enviar notificacions a la teva sala de xat.

Les eines de xat i Loomio funcionen bé juntes. Fes servir el xat per a converses ràpides i actualitzacions puntuals. Trasllada els temes importants a Loomio quan les persones necessitin temps per participar, quan calgui prendre una decisió o quan el grup necessiti un registre durador.

Loomio és compatible amb Slack, Discord, Microsoft Teams, Matrix i Mattermost.

Pots enviar notificacions a la teva sala de xat manualment sempre que convidis persones a un fil o una enquesta. També pots configurar notificacions automàtiques per a esdeveniments concrets, com ara quan algú inicia una discussió.

<!-- translation-section: what-it-looks-like-in-chat -->

## Com es veu al xat

![](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Connecta el teu servei de xat

Segueix la guia del teu servei de xat per obtenir un URL de webhook (o, en el cas de Matrix, un testimoni d'accés del bot i un identificador de sala):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

També pots connectar altres serveis que acceptin webhooks entrants amb format HTML o Markdown, com ara Zapier o Rocket.Chat. Tria la integració de xat **El més important** a Loomio i introdueix el teu URL de webhook personalitzat.

<!-- translation-section: set-up-a-chat-integration -->

## Configura una integració de xat

Has de ser admin del grup per afegir o editar integracions de xat.

1. Després de configurar el teu servei de xat (vegeu més amunt), obre **Configuració** a la pàgina del teu grup a Loomio i tria **Integracions de xat**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Afegeix una integració de xat per al teu servei, introdueix un nom (com ara "Discord #general") i enganxa-hi l'URL del webhook.

   ![](loomio-chatbot-form.png)

3. Selecciona els esdeveniments que vulguis que s'enviïn automàticament, o deixa'ls sense seleccionar si només vols enviar notificacions manualment, i desa els canvis. Pots canviar aquesta configuració en qualsevol moment.

<!-- translation-section: invite-to-poll -->

### Envia una notificació manualment

Per notificar a la teva sala de xat una enquesta o una discussió, obre-la i tria **Convida** (o una altra acció de notificació, com ara **Comparteix la conclusió**, **Recorda votar** o **Enquesta editada**). Selecciona la teva integració de xat a la llista de destinataris i envia la notificació.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Notificacions automàtiques

Per enviar una notificació cada vegada que es produeixi un esdeveniment concret, edita la integració de xat i selecciona aquest esdeveniment.

![](chatbot_enable_automatic_notifications.png)
