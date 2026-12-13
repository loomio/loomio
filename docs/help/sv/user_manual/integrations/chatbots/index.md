---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: 313054417529044c
  what-it-looks-like-in-chat: 777b6d1ded5d2b54
  generate-a-webhook-url: 2f68570569c27c63
  set-up-a-chat-integration: 46ecbc1664f14dea
  invite-to-poll: e39d9b54c5ea5736
  automatic-notifications: 3ae4dd6d9bdab01a
title: Chattintegrationer
title_source: 0eca19d30c6d7d3c
title_generated: 9bc178cbe44bc4ae
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Chattintegrationer

Loomio kan skicka notiser till ditt chattrum.

Chattverktyg och Loomio fungerar bra tillsammans. Använd chatten för snabba samtal och aktuella uppdateringar. Flytta viktiga ämnen till Loomio när deltagarna behöver tid att delta, när ett beslut måste fattas eller när gruppen behöver dokumentation att återkomma till.

Loomio stöder Slack, Discord, Microsoft Teams, Matrix och Mattermost.

Du kan skicka notiser till ditt chattrum manuellt när du bjuder in personer till en tråd eller omröstning. Du kan också ställa in automatiska notiser för specifika händelser, till exempel när någon startar en diskussion.

<!-- translation-section: what-it-looks-like-in-chat -->

## Så ser det ut i chatten

![](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Anslut din chattjänst

Följ guiden för din chattjänst för att få en webhook-URL (eller, för Matrix, en åtkomsttoken för en bot och ett rums-ID):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Du kan också ansluta andra tjänster som tar emot inkommande webhooks med HTML- eller Markdown-formatering, till exempel Zapier eller Rocket.Chat. Välj chattintegrationen **Det viktigaste** i Loomio och ange din anpassade webhook-URL.

<!-- translation-section: set-up-a-chat-integration -->

## Konfigurera en chattintegration

Du måste vara gruppadmin för att lägga till eller redigera chattintegrationer.

1. När du har konfigurerat din chattjänst (se ovan), öppna **Inställningar** på din gruppsida i Loomio och välj **Chattintegrationer**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Lägg till en ny chattintegration för din tjänst, ange ett namn (till exempel "Discord #general") och klistra in webhook-URL:en.

   ![](loomio-chatbot-form.png)

3. Välj de händelser som du vill ska skickas automatiskt, eller lämna dem omarkerade om du bara vill skicka notiser manuellt. Spara sedan. Du kan ändra dessa inställningar när som helst.

<!-- translation-section: invite-to-poll -->

### Skicka en notis manuellt

För att meddela ditt chattrum om en omröstning eller diskussion, öppna den och välj **Bjud in** (eller en annan notisåtgärd som **Dela slutsatset**, **Påminn om att rösta** eller **Omröstningen har redigerats**). Välj din chattintegration i mottagarlistan och skicka notisen.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automatiska notiser

För att skicka en notis varje gång en specifik händelse inträffar, redigera chattintegrationen och välj den händelsen.

![](chatbot_enable_automatic_notifications.png)
