---
sections:
  introduction: d7b020cbed90ea35
  open-invite-people: 14c56fa23c82d320
  choose-an-audience: 2566d18a119bc261
  check-your-recipients: d0c0086f072a82c9
  invite-by-name-or-email: 2d5b006d863d7491
  guest-access: 542a733af0be1ca3
  send-invitations-and-notifications: 9a2b42b6479c7241
  manage-thread-members: 30d7c1bf9ac4ab84
generated:
  introduction: ff410442b0c41bae
  open-invite-people: 859def5ac9513130
  choose-an-audience: 1cbfb76de4585b34
  check-your-recipients: e490bb83efc667db
  invite-by-name-or-email: 64f9b47081265779
  guest-access: 74cf9aa47aec73a1
  send-invitations-and-notifications: 0a9f9929d0f8fa00
  manage-thread-members: 7a0661f17425d0d0
title: Ihmisten kutsuminen
title_source: b926eb8921d85971
title_generated: 0f5c8e72764c2a0a
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
---

<!-- translation-section: introduction -->

# Ihmisten kutsuminen keskusteluun

Kutsu ihmisiä kiinnittääksesi heidän huomionsa keskusteluun tai antaaksesi vieraille pääsyn tiettyyn ketjuun. Voit kutsua ryhmäsi, alaryhmän, pääryhmän tai yksittäisiä ihmisiä ja julkaista kutsuja yhdistetyissä keskustelukanavissa.

<!-- translation-section: open-invite-people -->

## Avaa Kutsu ihmisiä

Valitse ketjun oikeasta sivupalkista **Kutsu ihmisiä**, niin **Hallitse ketjun jäseniä** avautuu.

<!-- translation-section: choose-an-audience -->

## Valitse vastaanottajat

Napsauta tyhjää **Etsi tai kutsu ihmisiä** -kenttää nähdäksesi käytettävissä olevat ryhmät ja kanavat:

- ryhmä, johon keskustelu kuuluu
- ryhmän **Edustajat**, jos ryhmällä on [valtuutettuja äänestäjiä](/en/user_manual/groups/delegated_voters)
- yhdistetyt keskustelukanavat, kuten Slack tai Microsoft Teams
- alaryhmät ja pääryhmä

![Hallitse ketjun jäseniä sekä ehdotukset ryhmästä, sen edustajista, yhdistetystä keskustelukanavasta ja alaryhmästä](thread_invite.png)

### Kutsu ryhmäsi

Valitse ryhmäsi nimi ilmoittaaksesi sen jäsenille keskustelusta. Heillä on jo pääsy siihen ryhmän jäsenyyden kautta.

### Kutsu alaryhmä tai pääryhmä

Kun valitset toisen ryhmän, kutsut sen jäsenet tähän keskusteluun. Kaikki, jotka eivät kuulu keskustelun omaan ryhmään, liittyvät vieraina: he voivat lukea tätä ketjua ja osallistua siihen liittymättä ryhmään tai näkemättä sen muita yksityisiä keskusteluja.

Esimerkiksi **Committee**-alaryhmä voi kutsua pääryhmänsä **All Hands Sailing Club** tarkistamaan talviturvallisuusohjeen. Kerhon jäsenet, jotka eivät kuulu toimikuntaan, liittyvät vieraina vain kyseiseen ketjuun.

![Pääryhmä All Hands Sailing Club valittuna Committee-keskustelun kutsun vastaanottajaksi sekä vastaanottajien määrä ja kutsuviesti](thread_invite_parent_group.png)

### Kutsu edustajat

Valitse ryhmän **Edustajat** kutsuaksesi vain sen valtuutetut äänestäjät. Tästä on hyötyä, kun haluat pyytää päätöksestä vastaavia ihmisiä keskustelemaan asiasta ensin.

### Julkaise keskustelukanavassa

Valitse yhdistetty keskustelukanava julkaistaksesi kutsun sen chatbotin kautta. Kutsun julkaiseminen keskustelukanavassa ei anna sen jäsenille pääsyä yksityiseen keskusteluun. Kutsu heidät vieraiksi, jos he tarvitsevat pääsyn. Katso [Keskustelupalvelujen integraatiot](/en/user_manual/integrations/chatbots).

<!-- translation-section: check-your-recipients -->

## Tarkista vastaanottajat

Kun olet valinnut ryhmän tai kanavan, tarkista vastaanottajien määrä kentän alapuolelta. Napsauta ryhmän nimeä nähdäksesi siihen kuuluvat henkilöt ja valitse sitten **×** niiden henkilöiden vierestä, jotka haluat jättää pois kutsusta. Tämä ei poista heitä ryhmästään tai vie heiltä nykyisiä käyttöoikeuksia.

![Pääryhmän vastaanottajaluettelo avattuna yksittäisiksi kerhon jäseniksi sekä poistopainike kunkin nimen vieressä](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## Kutsu ihmisiä nimellä tai sähköpostiosoitteella

Kirjoita henkilön nimi ja valitse hänet luettelosta tai anna sähköpostiosoite kutsuaksesi uuden henkilön. Voit sisällyttää samaan kutsuun useita ihmisiä.

![Vieras valittuna sähköpostiosoitteen perusteella Hallitse ketjun jäseniä -näkymässä](invite_guest.png)

<!-- translation-section: guest-access -->

## Mitä vieraat voivat tehdä

Vieraat voivat lukea ketjun aiempine kommentteineen sekä lisätä kommentteja ja vastauksia. Henkilön kutsuminen ketjuun ei tee hänestä ryhmän jäsentä eikä anna hänelle pääsyä ryhmän muihin yksityisiin keskusteluihin.

Vieraat saavat automaattisesti äänen avoimissa kyselyissä, jotka on määritetty antamaan ääni uusille ketjun jäsenille. Lisää heidät muihin kyselyihin erikseen [Hallitse äänestäjiä](/en/user_manual/polls/manage_voters) -toiminnolla.

Ryhmän ylläpitäjät ja moderaattorit voivat kutsua vieraita, kun ryhmän tilaus sallii vieraiden pääsyn. Myös ryhmän jäsenet voivat kutsua vieraita, kun [Jäsenet voivat kutsua vieraita](/en/user_manual/groups/settings/permissions#members-can-invite-guests) on käytössä.

<!-- translation-section: send-invitations-and-notifications -->

## Lähetä kutsut ja ilmoitukset

Lisää halutessasi viesti, jossa kerrot, miksi kutsut ihmisiä, ja valitse sitten **Kutsu tai ilmoita**. Uudet henkilöt saavat kutsun. Henkilöt, joilla on jo pääsy ketjuun, saavat ilmoituksen ja viestisi.

Vastaanottajat saavat ilmoituksen Loomiossa. Sähköposti- ja push-ilmoitusten toimitus riippuu heidän [ilmoitusasetuksistaan](/en/user_manual/users/email_settings). Kutsuminen ei tilaa heille sähköposti-ilmoituksia jokaisesta myöhemmästä kommentista. He voivat valita itse ketjun ilmoitusasetuksen.

Avaa ketjun sivupalkista **Ilmoitettu** nähdäksesi, kenelle ilmoitus lähetettiin ja onko kukin ilmoitus luettu tai avattu, kun nämä tiedot ovat saatavilla. **Nähnyt** näyttää, ketkä ovat avanneet ketjun. Katso [Ilmoitukset ja jäsenet](/en/user_manual/discussions/using_discussions#notifications-and-members).

<!-- translation-section: manage-thread-members -->

## Etsi tai poista ketjun jäsen

Suodata ketjun nykyisten jäsenten luetteloa **Etsi tai kutsu ihmisiä** -kentän avulla. Tyhjennä kenttä näyttääksesi koko luettelon uudelleen ja selaa pidempiä luetteloita sivutuspainikkeilla. Kun valitset vastaanottajia, kutsuviesti korvaa jäsenluettelon väliaikaisesti, kunnes lähetät kutsun tai tyhjennät valinnan.

Ryhmän ylläpitäjät, moderaattorit ja ketjun ylläpitäjät voivat poistaa vieraan avaamalla tämän nimen vieressä olevan kolmen pisteen valikon (**⋯**) ja valitsemalla **Poista keskustelusta**. Ryhmän jäsenet säilyttävät pääsyn ryhmän jäsenyyden kautta.
