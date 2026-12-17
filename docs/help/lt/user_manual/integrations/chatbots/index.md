---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: f554e4711be89a12
  what-it-looks-like-in-chat: b5a00876deb6782b
  generate-a-webhook-url: 84b9110e4c5e2ece
  set-up-a-chat-integration: 866c495b9fdb5a41
  invite-to-poll: e165faf56df37e6d
  automatic-notifications: a9ca367fd8e56ebd
title: Pokalbių integracijos
title_source: 0eca19d30c6d7d3c
title_generated: e8de1ece5a8d180b
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Pokalbių integracijos

„Loomio“ gali siųsti pranešimus į tavo pokalbių kambarį.

Pokalbių įrankiai ir „Loomio“ puikiai dera tarpusavyje. Naudok pokalbius greitam bendravimui ir savalaikiams atnaujinimams. Svarbias temas perkelk į „Loomio“, kai žmonėms reikia laiko dalyvauti, kai reikia priimti sprendimą arba kai grupei reikalingas išliekantis įrašas.

„Loomio“ palaiko „Slack“, „Discord“, „Microsoft Teams“, „Matrix“ ir „Mattermost“.

Pranešimus į pokalbių kambarį gali siųsti rankiniu būdu kiekvieną kartą, kai kvieti žmones į giją arba apklausą. Taip pat gali nustatyti automatinius pranešimus apie konkrečius įvykius, pavyzdžiui, kai kas nors pradeda diskusiją.

<!-- translation-section: what-it-looks-like-in-chat -->

## Kaip tai atrodo pokalbiuose

![„Loomio“ pranešimo, paskelbto „Slack“ kanale, pavyzdys](chatbot_in_slack.png)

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
2. Pridėk naują pokalbių integraciją savo paslaugai, įvesk pavadinimą (pavyzdžiui, „All Hands Sailing Club“ pokalbis) ir įklijuok žiniatinklio kablio URL.

   ![Pokalbių integracijos forma, kurioje rodomas pavadinimas, žiniatinklio kablio URL ir automatinių pranešimų žymimieji langeliai](loomio-chatbot-form.png)

3. Pasirink įvykius, kuriuos nori siųsti automatiškai, arba palik juos nepažymėtus, jei pranešimus nori siųsti tik rankiniu būdu, tada išsaugok. Šiuos nustatymus gali bet kada pakeisti.

<!-- translation-section: invite-to-poll -->

### Siųsk pranešimą rankiniu būdu

Kad praneštum savo pokalbių kambariui apie apklausą arba diskusiją, atidaryk elementą ir pasirink **Pakviesti** (arba kitą pranešimo veiksmą, pavyzdžiui, **Dalintis išvada**, **Priminti balsuoti** arba **Apklausa redaguota**). Gavėjų sąraše pasirink savo pokalbių integraciją ir išsiųsk pranešimą.

![Langas „Tvarkyti balsuotojus“, kuriame gavėju pasirinkta pokalbių integracija ir paruošta siųsti pranešimo žinutė](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automatiniai pranešimai

Kad pranešimas būtų siunčiamas kaskart įvykus konkrečiam įvykiui, redaguok pokalbių integraciją ir pažymėk tą įvykį.
