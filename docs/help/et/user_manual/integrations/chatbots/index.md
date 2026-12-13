---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: '08e75e2a46bfb43f'
  what-it-looks-like-in-chat: 85114613ba9ecf9d
  generate-a-webhook-url: fec4de083bcb21cf
  set-up-a-chat-integration: 245a57102e56fe5c
  invite-to-poll: b059fbaeab00c938
  automatic-notifications: 3e029d6445b2ef39
title: Vestluse integratsioonid
title_source: 0eca19d30c6d7d3c
title_generated: fc503af2394e54b5
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Vestluse integratsioonid

Loomio saab saata teavitusi sinu jututuppa.

Vestlustööriistad ja Loomio töötavad hästi koos. Kasuta vestlust kiireks suhtluseks ja ajakohasteks uuendusteks. Vii olulised teemad Loomiosse, kui inimesed vajavad osalemiseks aega, kui tuleb teha otsus või kui grupp vajab püsivat ülevaadet.

Loomio toetab teenuseid Slack, Discord, Microsoft Teams, Matrix ja Mattermost.

Saad saata teavitusi oma jututuppa käsitsi alati, kui kutsud inimesi lõime või hääletusse. Samuti saad seadistada automaatsed teavitused kindlate sündmuste jaoks, näiteks kui keegi alustab arutelu.

<!-- translation-section: what-it-looks-like-in-chat -->

## Kuidas see vestluses välja näeb

![](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Ühenda oma vestlusteenus

Järgi oma vestlusteenuse juhendit, et saada veebihaagi URL (või Matrixi puhul boti juurdepääsuluba ja toa ID):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Saad ühendada ka teisi teenuseid, mis võtavad vastu sissetulevaid veebihaake HTML- või Markdown-vormingus, näiteks Zapier või Rocket.Chat. Vali Loomios vestluse integratsioon **Mattermost** ja sisesta oma kohandatud veebihaagi URL.

<!-- translation-section: set-up-a-chat-integration -->

## Seadista vestluse integratsioon

Vestluse integratsioonide lisamiseks või muutmiseks pead olema grupi administraator.

1. Pärast oma vestlusteenuse seadistamist (vt ülal) ava Loomios oma grupi lehel **Seaded** ja vali **Vestluse integratsioonid**.

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Lisa oma teenuse jaoks uus vestluse integratsioon, sisesta nimi (näiteks "Discord #general") ja kleebi veebihaagi URL.

   ![](loomio-chatbot-form.png)

3. Vali sündmused, mida soovid automaatselt saata, või jäta need valimata, kui soovid teavitusi saata ainult käsitsi, ning salvesta. Saad neid seadeid igal ajal muuta.

<!-- translation-section: invite-to-poll -->

### Saada teavitus käsitsi

Jututoa teavitamiseks hääletusest või arutelust ava see ja vali **Kutsu** (või mõni muu teavitustoiming, näiteks **Jaga järeldust**, **Tuleta meelde hääletada** või **Hääletust muudeti**). Vali saajate loendist oma vestluse integratsioon ja saada teavitus.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automaatsed teavitused

Teavituse saatmiseks alati, kui toimub kindel sündmus, muuda vestluse integratsiooni ja vali see sündmus.

![](chatbot_enable_automatic_notifications.png)
