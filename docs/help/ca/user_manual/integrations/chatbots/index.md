---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: afae7fdf8083279b
  what-it-looks-like-in-chat: 7a8d1fe71116ba97
  generate-a-webhook-url: ecddc54391c90243
  set-up-a-chat-integration: aee2290a1a811284
  invite-to-poll: 8aee656456b9e6b0
  automatic-notifications: 0ef36213028497be
title: Integracions de xat
title_source: 0eca19d30c6d7d3c
title_generated: 6db79fc5c2f7b4aa
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Integracions de xat

Loomio pot enviar notificacions a la teva sala de xat.

Les eines de xat i Loomio funcionen bé juntes. Fes servir el xat per a converses ràpides i actualitzacions puntuals. Trasllada els temes importants a Loomio quan les persones necessitin temps per participar, quan calgui prendre una decisió o quan el grup necessiti un registre durador.

Loomio és compatible amb Slack, Discord, Microsoft Teams, Matrix i Mattermost.

Pots enviar notificacions a la teva sala de xat manualment sempre que convidis persones a un fil o una enquesta. També pots configurar notificacions automàtiques per a esdeveniments concrets, com ara quan algú inicia una discussió.

<!-- translation-section: what-it-looks-like-in-chat -->

## Com es veu al xat

![Exemple d'una notificació de Loomio publicada dins d'un canal de Slack](chatbot_in_slack.png)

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
2. Afegeix una integració de xat per al teu servei, introdueix un nom (com ara "Xat d'All Hands Sailing Club") i enganxa-hi l'URL del webhook.

   ![El formulari d'integració de xat que mostra el nom, l'URL del webhook i les caselles de verificació de notificacions automàtiques](loomio-chatbot-form.png)

3. Selecciona els esdeveniments que vulguis que s'enviïn automàticament, o deixa'ls sense seleccionar si només vols enviar notificacions manualment, i desa els canvis. Pots canviar aquesta configuració en qualsevol moment.

<!-- translation-section: invite-to-poll -->

### Envia una notificació manualment

Per notificar a la teva sala de xat una enquesta o una discussió, obre-la i tria **Convida** (o una altra acció de notificació, com ara **Comparteix la conclusió**, **Recorda votar** o **Enquesta editada**). Selecciona la teva integració de xat a la llista de destinataris i envia la notificació.

![La finestra modal Gestiona els votants amb una integració de xat seleccionada com a destinatari i un missatge de notificació a punt per enviar](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Notificacions automàtiques

Per enviar una notificació cada vegada que es produeixi un esdeveniment concret, edita la integració de xat i selecciona aquest esdeveniment.
