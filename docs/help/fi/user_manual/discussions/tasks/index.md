---
title: Tarkistuslistat
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 945de59035233d58
  add-a-checklist: 1843441b3bf0e6dd
  checklists-views: ce3c0bd2df136a54
  working-with-items: c10159843ce8d253
  intended-limits: fb0a20d3aabe6f99
title_source: 4d03ed9d62c879a9
title_generated: '08f84ca5fcd44ab4'
---

<!-- translation-section: introduction -->

# Tarkistuslistat

Tarkistuslistojen avulla voit lisätä interaktiivisia valintaruutuja keskusteluihin, kommentteihin, kyselyihin ja johtopäätöksiin sekä tarkastella avoimia kohtia koko ryhmässä tai sinulle osoitettuina.

Tarkistuslistat sijaitsevat suoraan julkaisuissasi erillisen tehtävienhallinnan sijaan. Ne sopivat parhaiten sovittujen jatkotoimien pitämiseen lähellä kontekstia, jossa niistä päätettiin — kuten kokousmuistioissa, kyselyn johtopäätöksen jatkotoimissa, tapahtuman valmistelulistoissa tai kirjattaessa, kuka ilmoittautui vapaaehtoiseksi johonkin toimeen.

<!-- translation-section: add-a-checklist -->

## Tarkistuslistan lisääminen

Kun kirjoitat keskustelua, kyselyä, johtopäätöstä tai kommenttia, laajenna muotoilutyökalupalkki, valitse **Tarkistuslista** ja kirjoita sitten kukin kohta valintaruudun viereen.

![](tasklist1.png)

Jos kirjoitat Markdownilla, voit luoda tarkistuslistoja suoraan tavallisella valintaruutusyntaksilla:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mainitse ryhmän jäsen **@**-merkillä tarkistuslistan kohdassa osoittaaksesi kohdan hänelle. Maininta lähettää hänelle ilmoituksen tavalliseen tapaan ja lisää kohdan hänen henkilökohtaiseen **Tarkistuslistat**-näkymäänsä.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Tarkistuslistat-näkymät

Loomio kokoaa lukitsemattomien ketjujen tarkistuslistojen kohdat kahteen näkymään ryhmiteltyinä sen ketjun, kyselyn tai kommentin mukaan, johon ne kuuluvat:

- **Kaikki ryhmät → Tarkistuslistat** näyttää ryhmistäsi ne tarkistuslistojen kohdat, joissa sinut on **@mainittu**.
- **Ryhmän sivu → Tarkistuslistat** näyttää tarkistuslistojen kohdat koko ryhmästä (ja valinnaisesti alaryhmistä) sekä suodattimet tilalle (**Tekemättä**, **Tehty**, **Ohitettu** tai **Kaikki**), henkilölle, alaryhmälle, luokkatunnisteelle ja haulle.

Jokainen kohta linkittää suoraan alkuperäiseen julkaisuun, jotta voit lukea ympäröivän kontekstin. Kun ketju lukitaan, sen tarkistuslistojen kohdat poistuvat aktiivisista Tarkistuslistat-näkymistä automaattisesti, mutta säilyvät ennallaan ketjussa.

Ryhmän ylläpitäjät voivat ottaa Tarkistuslistat-välilehden käyttöön tai poistaa sen käytöstä kohdassa **Asetukset → Ominaisuudet**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Kohtien merkitseminen tehdyiksi, ohittaminen ja muokkaaminen

![](taskdone.png)

Tarkistuslistan kohdilla on kolme tilaa, jotka kaikki tallennetaan suoraan julkaisun sisältöön:

- **Avoin (`[ ]`):** näkyy kohdassa **Tekemättä** ja lasketaan mukaan avointen kohtien merkkiin.
- **Tehty (`[x]`):** valitse kohdan vieressä oleva valintaruutu muokatessasi, lukiessasi julkaisua tai **Tarkistuslistat**-näkymästä. Valitse se uudelleen avataksesi kohdan uudelleen.
- **Ohitettu (`[-]`):** valitse **Ohita** avoimelle kohdalle **Tarkistuslistat**-näkymässä, kun kohtaa ei enää tarvita. Kohta pysyy näkyvissä julkaisussa yliviivattuna sen sijaan, että kokousmuistiinpanoja poistettaisiin, eikä sitä enää lasketa avoimeksi. Valitse **Palauttaa** **Tarkistuslistat**-näkymässä (tai valitse sen ohitettu ruutu julkaisussa) avataksesi sen uudelleen.

### Oikeudet ja historia

- **Merkitseminen tehdyksi tai ohittaminen:** Kuka tahansa, joka voi muokata julkaisua — tai kuka tahansa kyseisessä tarkistuslistan kohdassa **@mainittu** — voi merkitä sen tehdyksi, avata sen uudelleen tai ohittaa sen. Tämä tarkoittaa, että toisen jäsenen kommentissa kohdan saanut henkilö voi merkitä sen tehdyksi tai ohittaa sen ilman oikeutta muokata kyseistä kommenttia.
- **Muokkaaminen tai poistaminen:** Valitse **Tarkistuslistat**-näkymässä kortin **Muokkaa**-painike muokataksesi tai poistaaksesi tarkistuslistan kohtia alkuperäisessä keskustelussa, kyselyssä tai kommentissa. **Muokkaa**-painike näkyy vain, kun sinulla on oikeus muokata kyseistä julkaisua.
- **Muutoshistoria:** Koska tarkistuslistojen tilat sijaitsevat julkaisun sisällössä, kohdan merkitseminen tehdyksi, ohittaminen, muokkaaminen tai poistaminen tallentuu julkaisun muutoshistoriaan.

Tarkistuslistat välittyvät myös sähköposti-ilmoituksiin (`☐`, `☑`, `⊘`), chat-integraatioihin ja Markdown-vienteihin.

<!-- translation-section: intended-limits -->

## Tarkoitukselliset rajat

Tarkistuslistat ovat tarkoituksella kevyitä, jotta Loomio pysyy keskittyneenä keskusteluun ja päätöksentekoon sen sijaan, että siitä tulisi projektinhallintajärjestelmä.

- Eräpäiviä, automaattisia muistutussähköposteja, prioriteetteja, riippuvuuksia, Kanban-tauluja tai toistuvien tehtävien työnkulkuja ei ole.
- Tarkistuslistat toimivat parhaiten lyhyinä listoina konkreettisista jatkotoimista, jotka liittyvät ketjuun tai päätökseen.
- Jos tiimisi tarvitsee projekti- tai sprinttiseurantaa, pidä päätös ja ylätason johtopäätös Loomiossa ja linkitä erilliseen projektinhallintatyökaluun. Katso [Integraatiot](/en/user_manual/integrations), miten Loomio toimii muiden työkalujen rinnalla.
