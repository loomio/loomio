---
title: Sähköpostiosoite
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: 71c449d1a8779554
  preventing-unauthorized-emails: d515035732d02186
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

Jos jäsen lähettää sähköpostia osoitteesta, jota Loomio ei tunnista, Loomio jättää viestin odottamaan hyväksyntää ja ilmoittaa siitä ryhmän ylläpitäjille. Ryhmän ylläpitäjä voi hyväksyä sähköpostin ja lisätä osoitteen jäsenen rinnakkaisosoitteeksi tai hylätä tästä osoitteesta jatkossa saapuvat sähköpostit.

Kun rinnakkaisosoite on lisätty, tästä osoitteesta jatkossa lähetetyt sähköpostit aloittavat ketjun heti.

![Tunnistamattomasta osoitteesta saapuneen sähköpostin hyväksymis- ja hylkäyspainikkeet](email_unreleased_emails.png)
