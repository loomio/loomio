---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 2f6c9bb66c3b1bc3
  what-it-looks-like-in-chat: c862b960c302abbf
  generate-a-webhook-url: 1d2380b4446cf234
  set-up-a-chat-integration: a3aa71b1cacaf4ca
  invite-to-poll: 9744660debb0660b
  automatic-notifications: f7b0072ff672ecd1
title: Tērzēšanas integrācijas
title_source: 0eca19d30c6d7d3c
title_generated: 46b9874111298505
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Tērzēšanas integrācijas

Loomio var sūtīt paziņojumus uz tavu tērzētavu.

Tērzēšanas rīki un Loomio labi darbojas kopā. Izmanto tērzēšanu ātrām sarunām un savlaicīgiem jaunumiem. Pārcel svarīgas tēmas uz Loomio, kad cilvēkiem vajadzīgs laiks dalībai, kad jāpieņem lēmums vai kad grupai nepieciešams paliekošs pieraksts.

Loomio atbalsta Slack, Discord, Microsoft Teams, Matrix un Mattermost.

Tu vari sūtīt paziņojumus uz savu tērzētavu manuāli ikreiz, kad uzaicini cilvēkus uz pavedienu vai aptauju. Vari arī iestatīt automātiskus paziņojumus noteiktiem notikumiem, piemēram, kad kāds sāk diskusiju.

<!-- translation-section: what-it-looks-like-in-chat -->

## Kā tas izskatās tērzēšanā

![Loomio paziņojuma piemērs, kas publicēts Slack kanālā](chatbot_in_slack.png)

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

1. Kad esi iestatījis savu tērzēšanas pakalpojumu (skatīt iepriekš), atver **Iestatījumi** savas grupas lapā pakalpojumā Loomio un izvēlies **Čata integrācijas**.
2. Pievieno jaunu tērzēšanas integrāciju savam pakalpojumam, ievadi nosaukumu (piemēram, "All Hands Sailing Club chat") un ielīmē tīmekļa aizķeres URL.

   ![Tērzēšanas integrācijas forma ar nosaukumu, tīmekļa aizķeres URL un automātisko paziņojumu izvēles rūtiņām](loomio-chatbot-form.png)

3. Atzīmē notikumus, par kuriem vēlies sūtīt paziņojumus automātiski, vai atstāj tos neatzīmētus, ja vēlies sūtīt paziņojumus tikai manuāli, un pēc tam saglabā. Šos iestatījumus vari mainīt jebkurā laikā.

<!-- translation-section: invite-to-poll -->

### Sūti paziņojumu manuāli

Lai paziņotu savai tērzētavai par aptauju vai diskusiju, atver to un izvēlies **Uzaicināt** (vai citu paziņojuma darbību, piemēram, **Kopīgot secinājumu**, **Atgādināt balsot** vai **Aptauja rediģēta**). Izvēlies savu tērzēšanas integrāciju no saņēmēju saraksta un nosūti paziņojumu.

![Logs Balsotāju pārvaldība ar tērzēšanas integrāciju, kas atlasīta kā saņēmējs, un nosūtīšanai gatavu paziņojuma ziņojumu](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automātiskie paziņojumi

Lai sūtītu paziņojumu ikreiz, kad notiek noteikts notikums, rediģē tērzēšanas integrāciju un atzīmē šo notikumu.
