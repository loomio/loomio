---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: f554e4711be89a12
  what-it-looks-like-in-chat: b675775a81d9355d
  generate-a-webhook-url: 84b9110e4c5e2ece
  set-up-a-chat-integration: b76aaddc14618bdd
  invite-to-poll: fb52233c9951c142
  automatic-notifications: 4202ced63b251162
title: Pokalbių integracijos
title_source: 0eca19d30c6d7d3c
title_generated: e8de1ece5a8d180b
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Pokalbių integracijos

„Loomio“ gali siųsti pranešimus į tavo pokalbių kambarį.

Pokalbių įrankiai ir „Loomio“ puikiai dera tarpusavyje. Naudok pokalbius greitam bendravimui ir savalaikiams atnaujinimams. Svarbias temas perkelk į „Loomio“, kai žmonėms reikia laiko dalyvauti, kai reikia priimti sprendimą arba kai grupei reikalingas išliekantis įrašas.

„Loomio“ palaiko „Slack“, „Discord“, „Microsoft Teams“, „Matrix“ ir „Mattermost“.

Pranešimus į pokalbių kambarį gali siųsti rankiniu būdu kiekvieną kartą, kai kvieti žmones į giją arba apklausą. Taip pat gali nustatyti automatinius pranešimus apie konkrečius įvykius, pavyzdžiui, kai kas nors pradeda diskusiją.

<!-- translation-section: what-it-looks-like-in-chat -->

## Kaip tai atrodo pokalbiuose

![](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Prijunk savo pokalbių paslaugą

Vadovaukis savo pokalbių paslaugos gidu, kad gautum žiniatinklio kablio (webhook) URL (arba, jei naudoji „Matrix“, boto prieigos raktą ir kambario ID):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Taip pat gali prijungti kitas paslaugas, priimančias gaunamus žiniatinklio kablius (webhooks) su HTML arba „Markdown“ formatavimu, pavyzdžiui, „Zapier“ arba „Rocket.Chat“. „Loomio“ pasirink **Mattermost** pokalbių integraciją ir įvesk savo pasirinktinį žiniatinklio kablio URL.

<!-- translation-section: set-up-a-chat-integration -->

## Nustatyk pokalbių integraciją

Norint pridėti arba redaguoti pokalbių integracijas, reikia būti grupės administratoriumi.

1. Kai nustatysi savo pokalbių paslaugą (žr. aukščiau), „Loomio“ grupės puslapyje atidaryk **Nustatymai** ir pasirink **Pokalbių integracijos**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Pridėk naują pokalbių integraciją savo paslaugai, įvesk pavadinimą (pavyzdžiui, „Discord #general“) ir įklijuok žiniatinklio kablio URL.

   ![](loomio-chatbot-form.png)

3. Pasirink įvykius, kuriuos nori siųsti automatiškai, arba palik juos nepažymėtus, jei pranešimus nori siųsti tik rankiniu būdu, tada išsaugok. Šiuos nustatymus gali bet kada pakeisti.

<!-- translation-section: invite-to-poll -->

### Siųsk pranešimą rankiniu būdu

Kad praneštum savo pokalbių kambariui apie apklausą arba diskusiją, atidaryk elementą ir pasirink **Pakviesti** (arba kitą pranešimo veiksmą, pavyzdžiui, **Dalintis išvada**, **Priminti balsuoti** arba **Apklausa redaguota**). Gavėjų sąraše pasirink savo pokalbių integraciją ir išsiųsk pranešimą.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automatiniai pranešimai

Kad pranešimas būtų siunčiamas kaskart įvykus konkrečiam įvykiui, redaguok pokalbių integraciją ir pažymėk tą įvykį.

![](chatbot_enable_automatic_notifications.png)
