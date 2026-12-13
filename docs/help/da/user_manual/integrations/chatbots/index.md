---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: 5e9e27d1bb5e112f
  what-it-looks-like-in-chat: 1cbb2e46a0772bf3
  generate-a-webhook-url: 9dd1b5e853df7e35
  set-up-a-chat-integration: f0d8ee0611cf05d7
  invite-to-poll: 20363d34bd6618e1
  automatic-notifications: 8880b3aeb14394e0
title: Chatintegrationer
title_source: 0eca19d30c6d7d3c
title_generated: 9aaaeab11faa96e2
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Chatintegrationer

Loomio kan sende notifikationer til dit chatrum.

Chatværktøjer og Loomio fungerer godt sammen. Brug chat til hurtige samtaler og aktuelle opdateringer. Flyt vigtige emner til Loomio, når folk har brug for tid til at deltage, når der skal træffes en beslutning, eller når gruppen har brug for varig dokumentation.

Loomio understøtter Slack, Discord, Microsoft Teams, Matrix og Mattermost.

Du kan sende notifikationer til dit chatrum manuelt, når du inviterer folk til en tråd eller afstemning. Du kan også konfigurere automatiske notifikationer for bestemte hændelser, for eksempel når nogen starter en diskussion.

<!-- translation-section: what-it-looks-like-in-chat -->

## Sådan ser det ud i chatten

![](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Tilslut din chattjeneste

Følg vejledningen til din chattjeneste for at få en webhook-URL (eller, for Matrix, et adgangstoken til en bot og et rum-ID):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Du kan også tilslutte andre tjenester, der accepterer indgående webhooks med HTML- eller Markdown-formatering, såsom Zapier eller Rocket.Chat. Vælg chatintegrationen **Vigtigste** i Loomio, og indtast din egen webhook-URL.

<!-- translation-section: set-up-a-chat-integration -->

## Konfigurer en chatintegration

Du skal være gruppeadmin for at tilføje eller redigere chatintegrationer.

1. Når du har konfigureret din chattjeneste (se ovenfor), skal du åbne **Indstillinger** på din gruppeside i Loomio og vælge **Chatintegrationer**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Tilføj en ny chatintegration til din tjeneste, indtast et navn (såsom "Discord #general"), og indsæt webhook-URL'en.

   ![](loomio-chatbot-form.png)

3. Vælg de hændelser, du vil sende notifikationer om automatisk, eller lad dem være fravalgt, hvis du kun vil sende notifikationer manuelt. Gem derefter. Du kan ændre disse indstillinger når som helst.

<!-- translation-section: invite-to-poll -->

### Send en notifikation manuelt

Åbn afstemningen eller diskussionen, og vælg **Inviter** (eller en anden notifikationshandling såsom **Del konklusion**, **Mind om at stemme** eller **Afstemning redigeret**) for at give dit chatrum besked. Vælg din chatintegration fra modtagerlisten, og send notifikationen.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automatiske notifikationer

Rediger chatintegrationen, og vælg en bestemt hændelse for at sende en notifikation, hver gang den indtræffer.

![](chatbot_enable_automatic_notifications.png)
