---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 5e9e27d1bb5e112f
  what-it-looks-like-in-chat: f3911a8d0c63cffa
  generate-a-webhook-url: 9dd1b5e853df7e35
  set-up-a-chat-integration: e79d0931ee063ae8
  invite-to-poll: 4954a4b94bdc5aae
  automatic-notifications: 1fce357b7ac5b0a8
title: Chatintegrationer
title_source: 0eca19d30c6d7d3c
title_generated: 9aaaeab11faa96e2
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Chatintegrationer

Loomio kan sende notifikationer til dit chatrum.

Chatværktøjer og Loomio fungerer godt sammen. Brug chat til hurtige samtaler og aktuelle opdateringer. Flyt vigtige emner til Loomio, når folk har brug for tid til at deltage, når der skal træffes en beslutning, eller når gruppen har brug for varig dokumentation.

Loomio understøtter Slack, Discord, Microsoft Teams, Matrix og Mattermost.

Du kan sende notifikationer til dit chatrum manuelt, når du inviterer folk til en tråd eller afstemning. Du kan også konfigurere automatiske notifikationer for bestemte hændelser, for eksempel når nogen starter en diskussion.

<!-- translation-section: what-it-looks-like-in-chat -->

## Sådan ser det ud i chatten

![Eksempel på en Loomio-notifikation slået op i en Slack-kanal](chatbot_in_slack.png)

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
2. Tilføj en ny chatintegration til din tjeneste, indtast et navn (såsom "All Hands Sailing Club chat"), og indsæt webhook-URL'en.

   ![Formularen til chatintegration, der viser navn, webhook-URL og afkrydsningsfelter til automatiske notifikationer](loomio-chatbot-form.png)

3. Vælg de hændelser, du vil sende notifikationer om automatisk, eller lad dem være fravalgt, hvis du kun vil sende notifikationer manuelt. Gem derefter. Du kan ændre disse indstillinger når som helst.

<!-- translation-section: invite-to-poll -->

### Send en notifikation manuelt

Åbn afstemningen eller diskussionen, og vælg **Inviter** (eller en anden notifikationshandling såsom **Del konklusion**, **Mind om at stemme** eller **Afstemning redigeret**) for at give dit chatrum besked. Vælg din chatintegration fra modtagerlisten, og send notifikationen.

![Dialogboksen Administrer vælgere med en chatintegration valgt som modtager og en notifikationsbesked klar til afsendelse](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automatiske notifikationer

Rediger chatintegrationen, og vælg en bestemt hændelse for at sende en notifikation, hver gang den indtræffer.
