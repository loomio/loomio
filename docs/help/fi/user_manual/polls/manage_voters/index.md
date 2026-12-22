---
title: Hallitse äänestäjiä
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 66785f81be423184
  invite-people-to-vote-in-a-poll: 20e7a590d23bffb5
  invite-guests-or-experts: 7ff7e08080a9d401
  remove-people-from-the-poll: 58c4a3833822cb59
  remind-people-to-vote: caef8727f60bd6ae
  view-notification-history: f2daba80e1b050a3
  choose-an-audience: 3642787e7ee1ca4e
  check-your-recipients: b22a0ab2e5332dea
  new-members-setting: 9ceb2769ac17c63a
  manage-voters-after-saving: 98c9fd4f7f24d96c
  adding-voters-before-vs-after-opening: d9d263737ab349c6
  remind: ca9fa80452a284b5
title_source: 10858faa0464257e
title_generated: 731ba3b8553d08e4
---

<!-- translation-section: introduction -->

# Hallitse äänestäjiä

Valitse ehdotusta tai kyselyä luodessasi vaiheessa 2 (**Äänestäjät**), ketkä voivat äänestää, ja avaa **Hallitse äänestäjiä** -ikkuna kyselystä milloin tahansa myöhemmin tarkistaaksesi äänestäjät, lisätäksesi tai poistaaksesi henkilöitä tai säätääksesi äänipainoja.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Valitse äänestäjät

Kun luot kyselyn, vaihe 2 (**Äänestäjät**) on valmiiksi esitäytetty mallin oletusäänestäjäryhmällä – ryhmälläsi (tai ketjulla), sen [edustajilla](/en/user_manual/groups/delegated_voters) tai tyhjänä, jotta voit valita tietyt henkilöt. Mitään ei tallenneta eikä lähetetä ennen vaihetta 3 (**Avaa ja sulje**).

<!-- translation-section: choose-an-audience -->

### Valitse vastaanottajat

Valitse tyhjä **Etsi tai kutsu äänestäjiä** -kenttä nähdäksesi ehdotukset. Ne näkyvät tässä järjestyksessä:

- oma ryhmäsi
- ryhmäsi **edustajat**, jos ryhmälläsi on [valtuutettuja äänestäjiä](/en/user_manual/groups/delegated_voters)
- yhdistetyt keskustelukanavat, kuten Slack tai Microsoft Teams
- alaryhmät ja pääryhmä
- yksittäiset jäsenet

[Suorassa ketjussa](/en/user_manual/discussions/direct_discussions) luettelo tarjoaa ryhmän sijaan vaihtoehdon **Kaikki ketjussa**.

![Hallitse äänestäjiä -ikkunan ehdotuksissa ryhmä, sen edustajat, keskustelukanava ja alaryhmä](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Valitse vastaanottajajoukko sisällyttääksesi sen henkilöt kerralla. Esimerkiksi valitsemalla **All Hands Sailing Club** sisällytät mukaan kaikki kyseisen ryhmän henkilöt. Voit myös valita yhdistetyn keskustelukanavan julkaistaksesi kutsun siellä – kutsun julkaiseminen keskustelukanavalla ei lisää sen jäseniä äänestäjiksi.

<!-- translation-section: check-your-recipients -->

### Tarkista, ketkä ovat mukana

Kun valitset vastaanottajajoukon, kentässä näkyvät sen nimi ja mukana olevien henkilöiden määrä. Tarkista määrä ennen jatkamista.

Valitse vastaanottajajoukon nimi nähdäksesi yksittäiset henkilöt. Voit sitten jättää henkilön pois tästä kyselystä valitsemalla hänen nimensä vierestä **×**. Tämä ei poista häntä ryhmästä.

![Ryhmän vastaanottajat avattuina nimetyiksi henkilöiksi, joista jokaisen vieressä on poistopainike](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Lisää henkilöitä nimellä tai sähköpostiosoitteella

Voit myös kirjoittaa henkilön nimen ja valita hänet ehdotuksista tai kutsua uuden henkilön kirjoittamalla hänen sähköpostiosoitteensa. Voit lisätä useita henkilöitä kerralla.

![Ryhmän jäsenelle ja sähköpostiosoitteella lisätylle vieraalle osoitettu kutsu, jonka viesti on valmis lähetettäväksi](proposal_invite_guest.png)

Vieraat saavat pääsyn tähän kyselyyn. Jos kysely on ketjussa, he voivat myös lukea ketjun ja sen kommentit. Kutsu ei anna heille oikeutta kommentoida ketjussa, äänestää sen muissa kyselyissä tai nähdä ryhmän muita ketjuja.

<!-- translation-section: new-members-setting -->

### Automaattiset äänet uusille jäsenille

Kun kyselyn oma ryhmä (tai suorassa ketjussa ketju) on valittuna, **Anna ääni myös tähän ryhmään myöhemmin liittyville** (tai **tähän ketjuun myöhemmin liittyville**) on oletuksena valittuna, jotta tulevat jäsenet saavat äänen automaattisesti. Poista valinta, kun haluat kiinteän äänestäjäluettelon esimerkiksi määräpäivään sidottua vaalia varten. Kun kutsut edustajia tai yksittäisiä henkilöitä, uudet ryhmän jäsenet eivät saa ääntä automaattisesti.

Kun luot kyselyn, valitse **Seuraava: Avaa ja sulje** avataksesi äänestyksen nyt, ajastaaksesi avautumisajan tai valitaksesi **Tallenna luonnoksena (avaa myöhemmin)** (esimerkiksi jos haluat säätää mukautettuja [äänipainoja](/en/user_manual/polls/weighted_voting) ennen äänestyksen avautumista). Katso [Vaihe 3: Avaa ja sulje](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Hallitse äänestäjiä tallennetussa kyselyssä

Valitse **Hallitse äänestäjiä** missä tahansa luonnos-, ajastetussa tai avoimessa kyselyssä tarkastellaksesi nykyistä äänestäjäluetteloa, lisätäksesi tai poistaaksesi äänestäjiä tai säätääksesi äänipainoja. Nykyiset äänestäjät näkyvät niin, että viimeksi lisätyt ovat ensin; kirjoita nimi **Etsi tai kutsu äänestäjiä** -kenttään suodattaaksesi luetteloa tai selaa pidempiä luetteloita sivunvaihtopainikkeilla.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Äänestäjien lisääminen ennen äänestyksen avaamista ja sen aikana

- **Ennen äänestyksen avaamista (luonnos tai ajastettu):** Henkilöiden lisääminen **Hallitse äänestäjiä** -ikkunassa lisää heidät hiljaisesti ilman ilmoitusten lähettämistä (**Lisää äänestäjiä**). Kun olet valmis ilmoittamaan äänestäjille ja aloittamaan äänestyksen, käytä kyselyssä toimintoa **Avaa äänestys** tai **Avaa ja sulje**.
- **Äänestyksen ollessa avoinna:** Valitse henkilöt tai vastaanottajajoukot, lisää valinnainen viesti, joka kertoo mistä päätetään, ja valitse **Kutsu**. Jätä **Lähetä ilmoituksia** valituksi ilmoittaaksesi kutsutuille henkilöille tai poista valinta lisätäksesi heidät ilman ilmoitusta.

Kun uusien jäsenten automaattinen äänioikeus on käytössä, ketjun ylläpitäjät voivat myös poistaa sen käytöstä **Hallitse äänestäjiä** -ikkunassa.

<!-- translation-section: remove-people-from-the-poll -->

### Poista äänestäjiä ja muokkaa äänipainoja

Valitse henkilön vieressä oleva roskakoripainike ja vahvista valitsemalla **Poista äänestäjä**, jolloin hän menettää oikeutensa äänestää tässä kyselyssä. Esimerkiksi hallituksen äänestystä valmisteleva henkilö voi poistaa itsensä, jos hänellä ei ole äänioikeutta.

![Hallitse äänestäjiä -ikkunassa nykyiset äänestäjät ja korostettuna yhden äänestäjän roskakoripainike](proposal_invite_remove.png)

Anonyymistä kyselystä ei voi poistaa äänestäjiä sen jälkeen, kun äänestys on avattu.

Kyselyissä, joissa on käytössä [painotettu äänestys](/en/user_manual/polls/weighted_voting), ketjun ylläpitäjät voivat muokata äänipainoa valitsemalla sen äänestäjän nimen vierestä tai palauttaa kaikkien äänipainot valitsemalla **Aseta kaikki äänipainotukset**. Anonyymeissä painotetuissa kyselyissä äänipainoja voi muokata vain ennen äänestyksen avaamista.

<!-- translation-section: remind-people-to-vote -->

## Muistuta äänestäjiä ja tarkista historia

<!-- translation-section: remind -->

### Muistuta ihmisiä äänestämään

Valitse avoimesta kyselystä **Muistuta**, valitse vastaanottajat (esimerkiksi **Äänestämättä olevat**), lisää viesti ja lähetä muistutus valitsemalla **Muistuta**.

Jos haluat muistuttaa äänestäjiä useasta avoimesta kyselystä kerralla, avaa **Kyselyt**-välilehti, valitse mukaan otettavien kyselyjen kuvakkeet ja valitse **Muistuta**. Voit muistuttaa äänestämättä olevia tai kaikkia äänestämään kutsuttuja; jos yksikin valituista kyselyistä on anonyymi, muistutuksen voi lähettää vain kaikille äänestämään kutsutuille.

![Äänestämättä oleville osoitettu muistutus, jonka viestissä kerrotaan päätöksen määräajasta](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Tarkastele ilmoitushistoriaa

Avaa kyselyn kolmen pisteen valikko (**⋯**) ja valitse **Ilmoitushistoria**. Näet, ketkä kutsuttiin, milloin kukin kutsu lähetettiin ja onko se luettu, jos tämä tieto on saatavilla.

![Ilmoitushistoriassa näkyvät kyselykutsun vastaanottajat](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Lisätietoja kyselyn avaamisesta, ajastamisesta uudelleen, sulkemisesta etuajassa tai avaamisesta uudelleen löydät sivulta [Kyselyn hallinta](../settings/#open-reschedule-close-or-reopen).
