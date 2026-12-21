---
title: Sähköpostiosoite
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 71c449d1a8779554
  preventing-unauthorized-emails: 91129baeeadca872
title_source: f2488fd4ef4adbc6
title_generated: c326de2e675782c3
---

<!-- translation-section: introduction -->

# Ryhmän sähköpostiosoite

Jokaisella Loomio-ryhmällä on oma sähköpostiosoite. Voit aloittaa uuden ketjun ryhmässä lähettämällä tai välittämällä sähköpostia tähän osoitteeseen.

Löydät ryhmän sähköpostiosoitteen ryhmän sivun kohdasta **asetukset**:

![Sähköpostiosoitteen sijainti ryhmän sivun asetuksissa](email_email_button.png)

Kun lähetät sähköpostia tähän osoitteeseen, Loomio luo uuden ketjun. Sähköpostin aiheesta tulee ketjun otsikko, viestin sisällöstä tulee ketjun kuvaus ja liitetiedostot lisätään ketjuun.

Loomio tunnistaa lähettäjän ryhmän jäseneksi sähköpostin lähettäjän osoitteen perusteella ja asettaa hänet ketjun kirjoittajaksi.

<!-- translation-section: preventing-unauthorized-emails -->

## Luvattomien sähköpostien estäminen

Jotta muut kuin ryhmän jäsenet eivät voi aloittaa ketjuja, Loomio edellyttää, että saapuvan sähköpostin lähettäjän osoite vastaa jonkun ryhmän jäsenen sähköpostiosoitetta.

Jos jäsen lähettää sähköpostia osoitteesta, jota Loomio ei tunnista, Loomio jättää viestin odottamaan hyväksyntää ja ilmoittaa siitä ryhmän ylläpitäjille. Napsauta ryhmän **Vastaanotetut sähköpostit** -sivulla hyväksyntää odottavaa sähköpostia valitaksesi sen ja valitse sitten **Hyväksyä** lisätäksesi osoitteen jäsenen rinnakkaisosoitteeksi, tai valitse yksi tai useampi sähköposti ja valitse **Estä osoite** hylätäksesi näistä osoitteista jatkossa saapuvat sähköpostit.

Kun rinnakkaisosoite on lisätty, tästä osoitteesta jatkossa lähetetyt sähköpostit aloittavat ketjun heti.

![Hyväksyä- ja Estä osoite -painikkeet valitun tunnistamattoman sähköpostin toimintopalkissa](email_unreleased_emails.png)
