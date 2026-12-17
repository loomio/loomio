---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: '08e75e2a46bfb43f'
  what-it-looks-like-in-chat: 2d3f15f4dc17edda
  generate-a-webhook-url: fec4de083bcb21cf
  set-up-a-chat-integration: 6d756c8ea7d62735
  invite-to-poll: 43bc34ead161f957
  automatic-notifications: b491880084d02369
title: Vestluse integratsioonid
title_source: 0eca19d30c6d7d3c
title_generated: fc503af2394e54b5
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Vestluse integratsioonid

Loomio saab saata teavitusi sinu jututuppa.

Vestlustööriistad ja Loomio töötavad hästi koos. Kasuta vestlust kiireks suhtluseks ja ajakohasteks uuendusteks. Vii olulised teemad Loomiosse, kui inimesed vajavad osalemiseks aega, kui tuleb teha otsus või kui grupp vajab püsivat ülevaadet.

Loomio toetab teenuseid Slack, Discord, Microsoft Teams, Matrix ja Mattermost.

Saad saata teavitusi oma jututuppa käsitsi alati, kui kutsud inimesi lõime või hääletusse. Samuti saad seadistada automaatsed teavitused kindlate sündmuste jaoks, näiteks kui keegi alustab arutelu.

<!-- translation-section: what-it-looks-like-in-chat -->

## Kuidas see vestluses välja näeb

![Näide Slacki kanalisse postitatud Loomio teavitusest](chatbot_in_slack.png)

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

## Seadista vestlusliidestus

Vestlusliidestuste lisamiseks või muutmiseks pead olema grupi administraator.

1. Pärast oma vestlusteenuse seadistamist (vt ülal) ava Loomios oma grupi lehel **Seaded** ja vali **Vestlusliidestused**.
2. Lisa oma teenuse jaoks uus vestlusliidestus, sisesta nimi (näiteks "All Hands Sailing Club chat") ja kleebi veebihaagi URL.

   ![Vestlusliidestuse vorm, millel on nimi, veebihaagi URL ja automaatsete teavituste märkeruudud](loomio-chatbot-form.png)

3. Vali sündmused, mida soovid automaatselt saata, või jäta need valimata, kui soovid teavitusi saata ainult käsitsi, ning salvesta. Saad neid seadeid igal ajal muuta.

<!-- translation-section: invite-to-poll -->

### Saada teavitus käsitsi

Jututoa teavitamiseks hääletusest või arutelust ava see ja vali **Kutsu** (või mõni muu teavitustoiming, näiteks **Jaga järeldust**, **Tuleta meelde hääletada** või **Hääletust muudeti**). Vali saajate loendist oma vestlusliidestus ja saada teavitus.

![Hääletajate haldamise aken, kus saajaks on valitud vestlusliidestus ja teavitussõnum on saatmiseks valmis](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automaatsed teavitused

Teavituse saatmiseks alati, kui toimub kindel sündmus, muuda vestlusliidestust ja vali see sündmus.
