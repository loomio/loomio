---
title: Chat-integraatiot
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 02f6dc825d340e35
  what-it-looks-like-in-chat: 0aa65de4a4d2696e
  generate-a-webhook-url: 501f3ba1dfaf32a4
  set-up-a-chat-integration: d6fcc08ef0033732
  invite-to-poll: 688b413e10e0d19b
  automatic-notifications: 50864860f0ac02f2
title_source: 0eca19d30c6d7d3c
title_generated: 28857b17fdd84c01
---

<!-- translation-section: introduction -->

# Chat-integraatiot

Loomio voi lähettää ilmoituksia chat-huoneeseesi.

Chat-työkalut ja Loomio toimivat hyvin yhdessä. Käytä chatia nopeaan keskusteluun ja ajankohtaisten tietojen jakamiseen. Siirrä tärkeät aiheet Loomioon, kun ihmiset tarvitsevat aikaa osallistumiseen, kun on tehtävä päätös tai kun ryhmä tarvitsee pysyvän kirjauksen asiasta.

Loomio tukee Slackia, Discordia, Microsoft Teamsia, Matrixia ja Mattermostia.

Voit lähettää ilmoituksia chat-huoneeseesi manuaalisesti aina, kun kutsut ihmisiä ketjuun tai kyselyyn. Voit myös määrittää automaattisia ilmoituksia tietyille tapahtumille, esimerkiksi kun joku aloittaa keskustelun.

<!-- translation-section: what-it-looks-like-in-chat -->

## Miltä ilmoitus näyttää chatissa

![Esimerkki Slack-kanavalle lähetetystä Loomio-ilmoituksesta](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Yhdistä chat-palvelusi

Noudata käyttämäsi chat-palvelun ohjeita saadaksesi webhook-URL:n (tai Matrixin tapauksessa botin käyttöoikeustunnuksen ja huoneen tunnisteen):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Voit yhdistää myös muita palveluja, jotka hyväksyvät saapuvia webhook-kutsuja HTML- tai Markdown-muodossa, kuten Zapierin tai Rocket.Chatin. Valitse Loomiossa **Tärkeintä**-chat-integraatio ja syötä oman palvelusi webhook-URL.

<!-- translation-section: set-up-a-chat-integration -->

## Ota chat-integraatio käyttöön

Sinun on oltava ryhmän ylläpitäjä, jotta voit lisätä tai muokata chat-integraatioita.

1. Kun olet määrittänyt chat-palvelusi (katso yllä), avaa ryhmäsi sivulla Loomiossa **asetukset** ja valitse **Chat-integraatiot**.
2. Lisää palvelullesi uusi chat-integraatio, syötä nimi (esimerkiksi "All Hands Sailing Club -chat") ja liitä webhook-URL.

   ![Chat-integraatiolomake, jossa näkyvät nimi, webhook-URL ja automaattisten ilmoitusten valintaruudut](loomio-chatbot-form.png)

3. Valitse tapahtumat, joista haluat lähettää ilmoituksia automaattisesti, tai jätä ne valitsematta, jos haluat lähettää ilmoituksia vain manuaalisesti. Tallenna sitten asetukset. Voit muuttaa näitä asetuksia milloin tahansa.

<!-- translation-section: invite-to-poll -->

### Lähetä ilmoitus manuaalisesti

Jos haluat ilmoittaa chat-huoneeseesi kyselystä tai keskustelusta, avaa kyseinen kysely tai keskustelu ja valitse **Kutsu** (tai jokin muu ilmoitustoiminto, kuten **Jaa johtopäätös**, **Muistuta äänestämään** tai **Kyselyä muokattu**). Valitse chat-integraatiosi vastaanottajaluettelosta ja lähetä ilmoitus.

![Hallitse äänestäjiä -ikkuna, jossa chat-integraatio on valittu vastaanottajaksi ja ilmoitusviesti on valmis lähetettäväksi](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automaattiset ilmoitukset

Jos haluat lähettää ilmoituksen aina, kun tietty tapahtuma toteutuu, muokkaa chat-integraatiota ja valitse kyseinen tapahtuma.
