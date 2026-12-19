---
title: Tarkistuslistat
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 2ae0fa31848ad513
  add-a-checklist: '092a579cf55faa93'
  checklists-views: 9ee5ee6eb0dad0c2
  working-with-items: f6cceb400336e932
  intended-limits: c56fbcc4373065a2
title_source: 4d03ed9d62c879a9
title_generated: '08f84ca5fcd44ab4'
---

<!-- translation-section: introduction -->

# Tarkistuslistat

Tarkistuslistojen avulla voit lisätä vuorovaikutteisia valintaruutuja keskusteluihin, kommentteihin, kyselyihin ja johtopäätöksiin sekä tarkastella ryhmän tai sinulle määrättyjä avoimia kohtia.

Tarkistuslistat sijaitsevat suoraan julkaisujesi sisällä erillisen tehtävienhallinnan sijaan. Ne sopivat parhaiten sovittujen jatkotoimien pitämiseen siinä kontekstissa, jossa niistä päätettiin — esimerkiksi kokousmuistioissa, kyselyn johtopäätöksen seuraavissa vaiheissa, tapahtuman valmistelulistoissa tai kirjaamassa, kuka ilmoittautui vapaaehtoiseksi johonkin toimeen.

<!-- translation-section: add-a-checklist -->

## Tarkistuslistan lisääminen

Kun kirjoitat keskustelua, kyselyä, johtopäätöstä tai kommenttia, laajenna muotoilutyökalupalkki, valitse **Tarkistuslista** ja kirjoita jokainen kohta valintaruudun viereen.

Jos kirjoitat Markdownilla, voit luoda tarkistuslistoja suoraan tavallisella valintaruutusyntaksilla:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mainitse ryhmän jäsen **@**-merkillä tarkistuslistan kohdassa määrätäksesi sen hänelle. Maininta lähettää hänelle ilmoituksen tavalliseen tapaan ja lisää kohdan hänen omaan **Tarkistuslistat**-näkymäänsä.

Sisällytä määrättyyn tarkistuslistan kohtaan yksi tai useampi päivämäärä muodossa `YYYY-MM-DD` (esimerkiksi `2026-12-18` tai sekä muistutuspäivä että määräpäivä), niin järjestelmä ajastaa ilmoituksen kullekin päivälle klo 7.00 käyttäjän omalla aikavyöhykkeellä, vain jos kohtaa ei ole merkitty tehdyksi tai ohitetuksi. Ilmoitukset noudattavat käyttäjän ketju-, ryhmä- ja tilitason ilmoitusasetuksia, muissa muodoissa kirjoitetut päivämäärät (kuten `Dec 18`) eivät ajasta muistutuksia, ja ryhmät, joissa Tarkistuslistat on poistettu käytöstä, jättävät päivämäärämuistutukset huomiotta.

![Muokkaimen työkalupalkki, jossa Tarkistuslista on korostettuna ja regatan tarkistuslistan kohta on määrätty jäsenelle](tasklist2.png)

<!-- translation-section: checklists-views -->

## Tarkistuslistat-näkymät

Loomio kokoaa tarkistuslistojen kohdat lukitsemattomista ketjuista kahteen näkymään ryhmiteltyinä sen ketjun, kyselyn tai kommentin mukaan, johon ne kuuluvat:

- **Kaikki ryhmät → Tarkistuslistat** näyttää oletuksena kaikista ryhmistäsi tarkistuslistojen kohdat, joissa sinut on **@mainittu**, ja suodattimella voit vaihtaa näkymäksi **Omista julkaisuistani** tai **Osoitetut tai omista julkaisuistani**.
- **Ryhmän sivu → Tarkistuslistat** näyttää tarkistuslistojen kohdat koko ryhmästä (ja haluttaessa alaryhmistä) sekä suodattimet tilalle (**Tekemättä**, **Tehty**, **Ohitettu** tai **Kaikki**), henkilölle, alaryhmälle, luokkatunnisteelle ja haulle.

Jokainen kohta linkittää suoraan takaisin alkuperäiseen julkaisuun, jotta voit lukea ympäröivän kontekstin. Ketjut ja julkaisut, joissa on tarkistuslistoja, näyttävät myös tiiviin edistymislaskurin (kuten **2/5**) ketjujen esikatseluissa, kohteiden otsikoissa ja Tarkistuslistat-korteissa; laskuri laskee avoimet ja tehdyt kohdat ja jättää ohitetut pois. Kun ketju lukitaan, sen tarkistuslistojen kohdat poistuvat automaattisesti aktiivisista Tarkistuslistat-näkymistä, mutta säilyvät ennallaan ketjussa.

Ryhmän ylläpitäjät voivat ottaa Tarkistuslistat-välilehden käyttöön tai poistaa sen käytöstä kohdassa **Asetukset → Ominaisuudet**.

![Yleiskatsauksen Tarkistuslistat-sivu, jossa näkyy avoimia ja tehtyjä regatan kohtia suodattimineen](task_list.png)

<!-- translation-section: working-with-items -->

## Kohtien merkitseminen tehdyiksi, ohittaminen ja muokkaaminen

![Renderöity ketjun konteksti, jossa näkyy tehdyksi merkitty tarkistuslistan kohta](taskdone.png)

Tarkistuslistan kohdilla on kolme tilaa, ja ne kaikki tallennetaan suoraan julkaisun sisältöön:

- **Avoin (`[ ]`):** näkyy **Tekemättä**-kohdassa ja lasketaan mukaan avoimien kohtien merkkiin.
- **Tehty (`[x]`):** valitse kohdan vieressä oleva valintaruutu muokatessasi tai lukiessasi julkaisua tai **Tarkistuslistat**-näkymässä. Valitse se uudelleen avataksesi kohdan uudelleen.
- **Ohitettu (`[-]`):** valitse avoimessa kohdassa **Ohita** **Tarkistuslistat**-näkymässä, kun kohtaa ei enää tarvita. Kohta pysyy näkyvissä julkaisussa yliviivattuna kokousmuistiinpanojen poistamisen sijaan, eikä sitä enää lasketa avoimeksi. Valitse **Tarkistuslistat**-näkymässä **Palauttaa** (tai valitse kohdan ohitettu ruutu julkaisussa) avataksesi sen uudelleen.

### Käyttöoikeudet ja historia

- **Merkitseminen tehdyksi tai ohittaminen:** Kuka tahansa, jolla on oikeus muokata julkaisua — tai kuka tahansa kyseisessä tarkistuslistan kohdassa **@mainittu** — voi merkitä sen tehdyksi, avata sen uudelleen tai ohittaa sen. Näin toisen jäsenen kommentissa kohdan saanut henkilö voi merkitä sen tehdyksi tai ohittaa sen ilman oikeutta muokata kyseistä kommenttia.
- **Muokkaaminen tai poistaminen:** Valitse **Tarkistuslistat**-näkymässä kortin **Muokkaa**-painike muokataksesi tai poistaaksesi tarkistuslistan kohtia alkuperäisessä keskustelussa, kyselyssä tai kommentissa. **Muokkaa**-painike näkyy vain, kun sinulla on oikeus muokata kyseistä julkaisua.
- **Muokkaushistoria:** Koska tarkistuslistan tilat tallentuvat julkaisun sisältöön, kohdan merkitseminen tehdyksi, ohittaminen, muokkaaminen tai poistaminen tallentuu julkaisun muokkaushistoriaan.

Tarkistuslistat välittyvät myös sähköposti-ilmoituksiin (`☐`, `☑`, `⊘`), chat-integraatioihin ja Markdown-vienteihin.

<!-- translation-section: intended-limits -->

## Tarkoitetut rajaukset

Tarkistuslistat ovat tarkoituksella kevyitä, jotta Loomio pysyy keskusteluun ja päätöksentekoon keskittyvänä työkaluna eikä muutu projektinhallintajärjestelmäksi.

- Käytössä ei ole päivämäärävalitsimia, mukautettuja muistutusaikatauluja, prioriteetteja, riippuvuuksia, Kanban-tauluja tai toistuvien tehtävien työnkulkuja.
- Tarkistuslistat toimivat parhaiten lyhyinä listoina konkreettisista jatkotoimista, jotka liittyvät ketjuun tai päätökseen.
- Jos tiimisi tarvitsee projektien tai sprinttien seurantaa, pidä päätös ja ylätason johtopäätös Loomiossa ja linkitä varsinaiseen projektinhallintatyökaluun. Katso [Integraatiot](/en/user_manual/integrations), miten Loomio toimii muiden työkalujen rinnalla.
