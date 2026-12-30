---
title: Käyttöoikeudet
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 90dd90e1e328af18
  who-can-invite-members-and-approve-requests: 3d3bb8b504fe04c6
  members-can-invite-guests: edb4242331cba0fd
  members-can-notify-everyone-in-the-group: f78ac91ee22687e7
  members-can-create-subgroups: e462b7bc1dfe9ce1
  members-can-start-new-discussions: 013e59224b4627a8
  non-members-can-start-discussions: 620fcfcd9ef2d414
  members-can-manage-discussions-and-comments: 0d7945052ed75116
  members-can-create-tags: d9dfaae5e4195432
  members-can-edit-their-own-comments: 166249d401224a1e
  members-can-delete-their-own-comments: 6f7c572ff87eb0cf
  members-can-start-polls: a540274778af64c3
  members-can-create-templates: 2e829312cd443718
  admins-can-edit-members-comments: 2e5797e65ee6290b
  parent-group-members-can-see-private-threads: ec9f7afd8a8279ca
title_source: abccc78cc93c0793
title_generated: 1d72200ffa693445
---

<!-- translation-section: introduction -->

# Ryhmän käyttöoikeudet

Ryhmän käyttöoikeudet määrittävät, kuka voi kutsua jäseniä, mitä jäsenet voivat luoda tai hallita sekä (muissa kuin salaisissa ryhmissä) voivatko ryhmän ulkopuoliset aloittaa keskusteluja. Avaa ryhmän sivulla **asetukset** ja valitse **Käyttöoikeudet**.

![Ryhmän käyttöoikeusasetukset](group_group_settings_permissions.png)

Ryhmän ylläpitäjillä säilyy aina täysi hallintaoikeus, ja moderaattoreilla säilyy aina fasilitointi- ja ketjujen moderointioikeus. Katso [Ryhmän roolit](/en/user_manual/groups/roles) vertaillaksesi rooleja **ryhmän ylläpitäjä**, **moderaattori**, **jäsen**, **ketjun ylläpitäjä** ja **vieras**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Kuka voi kutsua jäseniä ja hyväksyä pyyntöjä

Määrittää, kuka voi kutsua uusia ihmisiä liittymään ryhmään, jakaa tai nollata uudelleenkäytettävän ryhmän kutsulinkin sekä hyväksyä, hylätä tai ohittaa liittymispyyntöjä:

- **Vain ryhmän ylläpitäjät:** Vain ryhmän ylläpitäjät voivat kutsua jäseniä ja käsitellä liittymispyyntöjä.
- **Moderaattorit ja ryhmän ylläpitäjät:** Myös moderaattorit voivat kutsua jäseniä, käsitellä liittymispyyntöjä, poistaa tavallisia jäseniä ja peruuttaa minkä tahansa odottavan kutsun. Vain ryhmän ylläpitäjät voivat poistaa ryhmän ylläpitäjiä tai muita moderaattoreita, lähettää odottavia kutsuja uudelleen tai tarkastella kutsujen toimitushistoriaa.
- **Kaikki jäsenet:** Kuka tahansa jäsen voi kutsua uusia ihmisiä, käsitellä liittymispyyntöjä ja peruuttaa itse lähettämiään odottavia kutsuja. Moderaattorit voivat lisäksi poistaa tavallisia jäseniä ja peruuttaa minkä tahansa odottavan kutsun.

Katso [Jäsenet](/en/user_manual/groups/member_management) lisätietoja kutsujen ja liittymispyyntöjen käsittelystä.

<!-- translation-section: members-can-invite-guests -->

## Jäsenet voivat kutsua vieraita

Antaa jäsenille mahdollisuuden kutsua ryhmän ulkopuolisia ihmisiä vieraiksi tiettyihin keskusteluihin tai kyselyihin, kun ryhmän tilaus tukee vieraspääsyä. Vieraat voivat osallistua vain niihin ketjuihin tai kyselyihin, joihin heidät on kutsuttu, eivätkä he näe muita ryhmän yksityisiä keskusteluja.

Ryhmän ylläpitäjät ja moderaattorit voivat aina kutsua vieraita, kun tilaus tukee sitä. Katso [Vieras](/en/user_manual/groups/roles#guest) ja [Ihmisten kutsuminen keskusteluun](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Jäsenet voivat ilmoittaa kaikille ryhmässä

Antaa jäsenille mahdollisuuden lähettää ilmoituksen kaikille ryhmän jäsenille aloittaessaan tai muokatessaan keskustelua, käyttäessään ketjussa **Kutsu ihmisiä** -toimintoa tai tehdessään ryhmästä `@mentioning`-maininnan kommentissa. Ryhmän ylläpitäjät ja moderaattorit voivat aina ilmoittaa koko ryhmälle.

Tämä asetus ei koske kyselyjä: kuka tahansa kyselyn aloittamaan oikeutettu voi kutsua äänestäjiä ja ilmoittaa heille kyseisestä kyselystä.

<!-- translation-section: members-can-create-subgroups -->

## Jäsenet voivat luoda alaryhmiä

Käytettävissä vain pääryhmissä. Antaa jäsenille ja moderaattoreille mahdollisuuden luoda uusia alaryhmiä pääryhmän alle ja tulla luomiensa alaryhmien ylläpitäjiksi. Kun asetus on pois päältä, vain pääryhmän ylläpitäjät voivat luoda alaryhmiä. Katso [Alaryhmät](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Jäsenet voivat aloittaa uusia keskusteluja

Antaa jäsenille mahdollisuuden aloittaa uusia keskusteluja ryhmässä ja siirtää ketjuja ryhmään muualta. Kun asetus on pois päältä, vain ryhmän ylläpitäjät ja moderaattorit voivat aloittaa uusia keskusteluja, mutta jäsenet voivat edelleen lukea, kommentoida ja äänestää olemassa olevissa ketjuissa.

<!-- translation-section: non-members-can-start-discussions -->

## Ryhmän ulkopuoliset voivat aloittaa keskusteluja

Käytettävissä vain avoimissa ja suljetuissa ryhmissä (ei käytettävissä salaisissa ryhmissä). Antaa sisäänkirjautuneille ryhmän ulkopuolisille Loomio-käyttäjille mahdollisuuden aloittaa keskustelu käyttämällä jotakin ryhmän keskustelumalleista. Lähettäjä liittyy kyseiseen ketjuun vieraana tulematta ryhmän jäseneksi tai saamatta pääsyä muihin yksityisiin keskusteluihin. Katso [Kerää yksityisiä lähetyksiä](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Jäsenet voivat hallita keskusteluja ja kommentteja

Antaa jäsenille mahdollisuuden muokata minkä tahansa ryhmän lukitsemattoman keskustelun otsikkoa ja kontekstia, lisätä tai poistaa kategoriatunnisteita missä tahansa ketjussa, kommentissa, kyselyssä tai johtopäätöksessä sekä jakaa tai muokata suljettujen kyselyjen johtopäätöksiä.

Ketjujen kiinnittäminen, siirtäminen, lukitseminen, lukituksen avaaminen ja poistaminen, ketjun asetusten muuttaminen, kohteiden siirtäminen ketjujen välillä sekä muiden kommenttien hylkääminen tai poistaminen on edelleen sallittu vain ryhmän ylläpitäjille, moderaattoreille ja [ketjun ylläpitäjille](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Jäsenet voivat luoda tunnisteita

Antaa jäsenille mahdollisuuden luoda uusia kategoriatunnisteita lisätessään tunnisteita ketjuihin, kyselyihin, johtopäätöksiin tai kommentteihin. Kun asetus on pois päältä, jäsenet voivat käyttää vain olemassa olevia organisaation tunnisteita ja ryhmän mallien oletustunnisteita, kun taas ryhmän ylläpitäjät ja moderaattorit voivat edelleen luoda tunnisteita.

Organisaation tunnisteiden uudelleennimeäminen, värin vaihtaminen, yhdistäminen ja poistaminen on aina sallittu vain pääryhmän ylläpitäjille. Katso [Kategoriatunnisteet](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Jäsenet voivat muokata omia kommenttejaan

Antaa jäsenille mahdollisuuden muokata omia kommenttejaan lukitsemattomissa ketjuissa milloin tahansa, ja jokaisesta muutoksesta tallentuu muokkaushistoria. Ota tämä pois päältä, jos ryhmäsi haluaa kommenttien pysyvän muuttumattomina lähettämisen jälkeen. Katso [Kommentit](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Jäsenet voivat poistaa omia kommenttejaan

Antaa jäsenille mahdollisuuden poistaa pysyvästi omat hylätyt kommenttinsa, joihin kukaan ei ole vastannut. Vaikka asetus olisi pois päältä, jäsenet voivat edelleen hylätä ja palauttaa omia kommenttejaan, ja ryhmän ylläpitäjät, moderaattorit sekä ketjun ylläpitäjät voivat poistaa pysyvästi minkä tahansa hylätyn kommentin, johon ei ole vastauksia. Katso [Kommentit](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Jäsenet voivat aloittaa kyselyjä

Antaa jäsenille mahdollisuuden aloittaa ehdotuksia ja kyselyjä ryhmän keskusteluissa tai suoraan ryhmässä. Ryhmän ylläpitäjät, moderaattorit ja ketjun ylläpitäjät (omissa ketjuissaan) voivat aina aloittaa kyselyjä.

<!-- translation-section: members-can-create-templates -->

## Jäsenet voivat luoda malleja

Sallii jäsenten luoda keskustelu- ja kyselymalleja – mukaan lukien olemassa olevan keskustelun tai kyselyn tallentamisen malliksi – sekä muokata, piilottaa tai poistaa itse luomiaan malleja. Ryhmän ylläpitäjät ja moderaattorit voivat aina luoda ja hallita mukautettuja malleja, kun taas vain ryhmän ylläpitäjät voivat muuttaa mallien järjestystä tai piilottaa sisäänrakennettuja oletuskyselymalleja. Katso [Keskustelumallit](/en/user_manual/discussions/templates) ja [Kyselymallit](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Ylläpitäjät voivat muokata jäsenten kommentteja

Sallii ryhmän ylläpitäjien, moderaattoreiden ja ketjun ylläpitäjien muokata muiden kirjoittamia kommentteja lukitsemattomissa ketjuissa niin, että jokainen muutos tallentuu kommentin muokkaushistoriaan. Poista tämä käytöstä, jos ryhmäsi sopii, että vain alkuperäinen kirjoittaja saa muokata kommenttinsa tekstiä.

Vaikka asetus olisi pois käytöstä, ryhmän ylläpitäjät, moderaattorit ja ketjun ylläpitäjät voivat silti hylätä, palauttaa tai poistaa kommentteja.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Pääryhmän jäsenet voivat nähdä yksityisiä ketjuja

Käytettävissä alaryhmissä, joiden yksityisyysasetus on **Suljettu** tai **Näkyy pääryhmälle**. Sallii pääryhmän jäsenten lukea alaryhmän yksityisiä ketjuja ja kyselyitä liittymättä alaryhmään. Pääryhmän lukijoista ei tule alaryhmän jäseniä, eivätkä he saa kommentointi- tai äänestysoikeutta, ellei heitä kutsuta. Katso [Alaryhmät](/en/user_manual/groups/subgroups#permissions).
