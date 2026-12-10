---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: 2f6c9bb66c3b1bc3
  what-it-looks-like-in-chat: e4893bf409a56e17
  generate-a-webhook-url: 1d2380b4446cf234
  set-up-a-chat-integration: f0e54f95162fae8f
  invite-to-poll: 9d9bfc1a9deecc81
  automatic-notifications: e9024050d11d790b
title: Tērzēšanas integrācijas
title_source: 0eca19d30c6d7d3c
title_generated: 46b9874111298505
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Tērzēšanas integrācijas

Loomio var sūtīt paziņojumus uz tavu tērzētavu.

Tērzēšanas rīki un Loomio labi darbojas kopā. Izmanto tērzēšanu ātrām sarunām un savlaicīgiem jaunumiem. Pārcel svarīgas tēmas uz Loomio, kad cilvēkiem vajadzīgs laiks dalībai, kad jāpieņem lēmums vai kad grupai nepieciešams paliekošs pieraksts.

Loomio atbalsta Slack, Discord, Microsoft Teams, Matrix un Mattermost.

Tu vari sūtīt paziņojumus uz savu tērzētavu manuāli ikreiz, kad uzaicini cilvēkus uz pavedienu vai aptauju. Vari arī iestatīt automātiskus paziņojumus noteiktiem notikumiem, piemēram, kad kāds sāk diskusiju.

<!-- translation-section: what-it-looks-like-in-chat -->

## Kā tas izskatās tērzēšanā

![](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Pievieno savu tērzēšanas pakalpojumu

Izpildi sava tērzēšanas pakalpojuma ceļvedi, lai iegūtu tīmekļa aizķeres (webhook) URL (vai Matrix gadījumā — bota piekļuves pilnvaru un istabas ID):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Vari arī pievienot citus pakalpojumus, kas pieņem ienākošās tīmekļa aizķeres ar HTML vai Markdown formatējumu, piemēram, Zapier vai Rocket.Chat. Izvēlies **Mattermost** tērzēšanas integrāciju pakalpojumā Loomio un ievadi savu pielāgoto tīmekļa aizķeres URL.

<!-- translation-section: set-up-a-chat-integration -->

## Iestati tērzēšanas integrāciju

Tev jābūt grupas administratoram, lai pievienotu vai rediģētu tērzēšanas integrācijas.

1. Kad esi iestatījis savu tērzēšanas pakalpojumu (skatīt iepriekš), atver **Iestatījumi** savas grupas lapā pakalpojumā Loomio un izvēlies **Tērzēšanas integrācijas**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Pievieno jaunu tērzēšanas integrāciju savam pakalpojumam, ievadi nosaukumu (piemēram, "Discord #general") un ielīmē tīmekļa aizķeres URL.

   ![](loomio-chatbot-form.png)

3. Atzīmē notikumus, par kuriem vēlies sūtīt paziņojumus automātiski, vai atstāj tos neatzīmētus, ja vēlies sūtīt paziņojumus tikai manuāli, un pēc tam saglabā. Šos iestatījumus vari mainīt jebkurā laikā.

<!-- translation-section: invite-to-poll -->

### Sūti paziņojumu manuāli

Lai paziņotu savai tērzētavai par aptauju vai diskusiju, atver to un izvēlies **Uzaicināt** (vai citu paziņojuma darbību, piemēram, **Kopīgot secinājumu**, **Atgādināt balsot** vai **Aptauja rediģēta**). Izvēlies savu tērzēšanas integrāciju no saņēmēju saraksta un nosūti paziņojumu.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automātiskie paziņojumi

Lai sūtītu paziņojumu ikreiz, kad notiek noteikts notikums, rediģē tērzēšanas integrāciju un atzīmē šo notikumu.

![](chatbot_enable_automatic_notifications.png)
