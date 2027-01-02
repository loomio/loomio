---
title: Aloita ketjuja sähköpostitse
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 77eb550eb07a8266
  preventing-unauthorized-emails: 6a4efad9094b4b07
title_source: 237fd6ba6dc97991
title_generated: 5f47bbb78835b739
---

<!-- translation-section: introduction -->

# Aloita ketjuja sähköpostitse

Jokaisella Loomio-ryhmällä on sähköpostiosoite, johon voit lähettää tai välittää sähköposteja aloittaaksesi uuden ketjun.

Avaa **asetukset** ryhmän sivulta ja valitse **Aloita ketjuja sähköpostitse** (tai siirry osoitteeseen `/<your-group-handle>/settings/email`) nähdäksesi ja kopioidaksesi osoitteen.

![Aloita ketjuja sähköpostitse -kohdan sijainti ryhmän sivun asetuksissa](email_email_button.png)

Kun lähetät tai välität sähköpostia tähän osoitteeseen, Loomio luo ryhmään uuden keskusteluketjun. Sähköpostin aiheesta tulee ketjun otsikko, viestin sisällöstä tulee ketjun kuvaus ja liitetiedostot sisällytetään mukaan. Tähän osoitteeseen lähetetty sähköposti aloittaa aina keskusteluketjun kyselyn sijaan.

Loomio yhdistää sähköpostin lähettäjän osoitteen ryhmän jäseneen ja asettaa hänet ketjun kirjoittajaksi.

Osoitteen muuttamiseksi tai lyhentämiseksi ryhmän ylläpitäjä voi muokata ryhmän tunnistetta kohdassa [Ryhmän profiili](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Luvattomien sähköpostien estäminen

Jotta muut kuin ryhmän jäsenet eivät voi aloittaa ketjuja, Loomio edellyttää, että saapuvan sähköpostin lähettäjän osoite vastaa ryhmän jäsenen sähköpostiosoitetta tai ryhmälle hyväksyttyä aliasta.

Jos joku lähettää sähköpostia tunnistamattomasta osoitteesta, Loomio jättää sähköpostin odottamaan ja ilmoittaa siitä ryhmän ylläpitäjille. Ryhmän **asetukset** → **Aloita ketjuja sähköpostitse** -sivulla ryhmän ylläpitäjät näkevät kohdat **Julkaisemattomat sähköpostit** ja **Aliakset ja huomiotta jätetyt osoitteet**. Valitse odottava sähköposti ja valitse **Hyväksyä** julkaistaksesi sen ja lisätäksesi lähettäjän osoitteen aliakseksi ryhmän jäsenelle, tai valitse yksi tai useampi sähköposti ja valitse **Estä osoite** hylätäksesi näistä osoitteista jatkossa saapuvat sähköpostit.

Kun alias on hyväksytty ryhmälle, tästä osoitteesta jatkossa lähetetyt sähköpostit aloittavat ketjun heti. Ryhmän ylläpitäjät voivat poistaa aliaksen tai poistaa osoitteen eston milloin tahansa saman sivun kohdasta **Aliakset ja huomiotta jätetyt osoitteet**.

![Hyväksyä- ja Estä osoite -painikkeet valitun tunnistamattoman sähköpostin toimintopalkissa](email_unreleased_emails.png)
