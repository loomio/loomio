---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 6ba5ff2b5c8a06de
  what-it-looks-like-in-chat: 0eebf30320b8e721
  generate-a-webhook-url: 9c3757835ceda99f
  set-up-a-chat-integration: e5e7b6e77155c1dc
  invite-to-poll: 9cb07f53ec2e3c5d
  automatic-notifications: 9f362d82d5dab56e
title: Chatintegrasjoner
title_source: 0eca19d30c6d7d3c
title_generated: 63c1d1d94563530b
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Chatintegrasjoner

Loomio kan sende varsler til chatterommet ditt.

Chatverktøy og Loomio fungerer godt sammen. Bruk chat til raske samtaler og løpende oppdateringer. Flytt viktige temaer til Loomio når folk trenger tid til å delta, når en beslutning må tas, eller når gruppen trenger varig dokumentasjon.

Loomio støtter Slack, Discord, Microsoft Teams, Matrix og Mattermost.

Du kan sende varsler til chatterommet ditt manuelt når du inviterer folk til en tråd eller avstemning. Du kan også sette opp automatiske varsler for bestemte hendelser, for eksempel når noen starter en diskusjon.

<!-- translation-section: what-it-looks-like-in-chat -->

## Slik ser det ut i chatten

![Eksempel på et Loomio-varsel publisert i en Slack-kanal](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Koble til chattjenesten din

Følg veiledningen for chattjenesten din for å få en webhook-URL (eller, for Matrix, et tilgangstoken for en bot og en rom-ID):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Du kan også koble til andre tjenester som tar imot innkommende webhooks med HTML- eller Markdown-formatering, som Zapier eller Rocket.Chat. Velg chatintegrasjonen **Mattermost** i Loomio og skriv inn din egen webhook-URL.

<!-- translation-section: set-up-a-chat-integration -->

## Sett opp en chatintegrasjon

Du må være gruppeadmin for å legge til eller redigere chatintegrasjoner.

1. Når du har satt opp chattjenesten din (se ovenfor), åpne **Innstillinger** på gruppesiden din i Loomio og velg **Chatintegrasjoner**.
2. Legg til en ny chatintegrasjon for tjenesten din, skriv inn et navn (for eksempel "All Hands Sailing Club chat"), og lim inn webhook-URL-en.

   ![Skjemaet for chatintegrasjon som viser navn, webhook-URL og avkrysningsbokser for automatiske varsler](loomio-chatbot-form.png)

3. Velg hendelsene du vil sende varsler om automatisk, eller la dem være uvalgt hvis du bare vil sende varsler manuelt. Lagre deretter. Du kan endre disse innstillingene når som helst.

<!-- translation-section: invite-to-poll -->

### Send et varsel manuelt

For å varsle chatterommet ditt om en avstemning eller diskusjon, åpne avstemningen eller diskusjonen og velg **Inviter** (eller en annen varslingshandling, som **Del konklusjon**, **Minn på å stemme** eller **Avstemning redigert**). Velg chatintegrasjonen din fra mottakerlisten og send varselet.

![Dialogboksen for å administrere velgere med en chatintegrasjon valgt som mottaker og en varslingsmelding klar til å sendes](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automatiske varsler

For å sende et varsel hver gang en bestemt hendelse skjer, rediger chatintegrasjonen og velg hendelsen.
