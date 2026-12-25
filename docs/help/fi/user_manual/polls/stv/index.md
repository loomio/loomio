---
title: Vaali
source_revision: 1de7c0a3b40114e2b45d8096cc3ef0799fd05ab7
source_file: docs/help/en/user_manual/polls/stv/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  exporting-ballots: e8609ddd8913e9c6
  share-an-outcome: fb4f8a3fd4f4322a
generated:
  introduction: be5307846518a7a6
  when-to-use-stv: c24a05554b7078d5
  creating-an-stv-election: e9d9b6a29523f534
  number-of-seats: bdd6aab84899e0fc
  counting-method: f2ce1d1650138002
  quota-type: e63140a9d1894713
  how-voting-works: 529fa0ef96589c38
  how-counting-works: 68feaac7e24776ca
  understanding-results: d160652bafe161b3
  method-and-quota: 67344bd4b5a1542e
  elected-candidates: b1c501489ee425e1
  round-by-round-details: ddf31a0c232d1f9d
  exporting-ballots: 45ffa955ab860f81
  share-an-outcome: fd8a4bd35d814934
title_source: 4e5c805d417e4c1e
title_generated: 592ffaff6ceb6dd3
---

<!-- translation-section: introduction -->

# Vaali

Loomion **Vaali**-kysely käyttää **siirtoäänivaalia (STV)**, joka on mieltymysjärjestykseen perustuva äänestystapa yhden tai useamman voittajan valitsemiseksi ehdokkaiden joukosta. Kun valitaan useita voittajia, se tuottaa suhteellisen edustuksen ja varmistaa, että valitut ehdokkaat edustavat äänestäjien erilaisia näkemyksiä. Kun valitaan yksi voittaja, se toimii siirtoäänimenettelynä, jossa vähiten ääniä saaneet ehdokkaat putoavat kierros kerrallaan.

<!-- translation-section: when-to-use-stv -->

## Milloin Vaali-kyselyä kannattaa käyttää

Käytä Vaali-kyselyä, kun haluat:

- Valita **toimikunnan, hallituksen tai edustajajoukon** ehdokkaiden joukosta
- Varmistaa **suhteellisen edustuksen**, jossa vähemmistöryhmät voivat saada paikkoja kannatuksensa suhteessa
- Valita **yhden voittajan** siirtoäänimenettelyllä, jossa vähiten ääniä saaneen vaihtoehdon äänet siirtyvät äänestäjien seuraaville valinnoille, kunnes jokin vaihtoehto saa enemmistön

>[!NOTE]
>STV **ei** ole sama kuin Loomion [etusijajärjestyskysely](/en/user_manual/polls/rank). Etusijajärjestys laskee kaikkien valintojen pisteet yhteen ja muodostaa niiden perusteella vaihtoehtojen mieltymysjärjestyksen. STV käyttää pudotuskierroksia ja äänten siirtoja, ja se sopii sekä yhden että usean voittajan vaaleihin.

<!-- translation-section: creating-an-stv-election -->

## Vaalin luominen

Kun aloitat kyselyn, valitse kyselytyypiksi **Vaali** ja lisää sitten ehdokkaat kyselyn vaihtoehdoiksi. Voit mukauttaa vaalia määrittämällä **paikkojen määrän**, **laskentamenetelmän** ja **kiintiötyypin**.

Tässä esimerkissä All Hands Sailing Club valitsee kolme toimikunnan jäsentä kaksivuotiskaudeksi. Lomakkeessa kuvataan tehtävä, luetellaan viisi ehdokasta ja käytetään skotlantilaista STV-menetelmää sekä Droopin kiintiötä.

![Vaalilomake, jossa näkyvät kolme paikkaa, skotlantilainen STV, Droopin kiintiö ja viisi ehdokasta](form.png)

<!-- translation-section: number-of-seats -->

### Paikkojen määrä

Kuinka monta voittajaa valitaan. Määrän on oltava vähintään 1 ja pienempi kuin ehdokkaiden määrä. Aseta määräksi 1, kun haluat valita yhden voittajan siirtoäänimenettelyllä.

<!-- translation-section: counting-method -->

### Laskentamenetelmä

Äänten laskemiseen on käytettävissä kaksi menetelmää:

Skotlantilainen STV
  : Suositeltu. Painotettu kattava Gregoryn menetelmä (Weighted Inclusive Gregory Method, WIGM), jota on käytetty Skotlannin paikallisvaaleissa vuodesta 2007. Säännöt ovat täsmälliset ja selkeät. Sopii parhaiten useimmille organisaatioille.
  
Meekin STV
  : Tarkempi menetelmä, jossa äänten laskeminen vaatii tietokoneen. Kun ehdokas on valittu, Meekin menetelmä siirtää jatkuvasti sen osan kustakin äänestä, jota ehdokas ei tarvitse, äänestäjän seuraaville mieltymyksille. Tämä koskee myös ääniä, jotka siirtyvät ehdokkaalle myöhemmin laskennassa. Kun ehdokas putoaa, äänet lasketaan uudelleen kuin hän ei olisi koskaan ollut ehdolla. Ääniä menee hukkaan vähemmän kuin skotlantilaisessa STV-menetelmässä, mutta laskentaa ei voi tarkistaa käsin.

<!-- translation-section: quota-type -->

### Kiintiötyyppi

Kiintiö on vähimmäisäänimäärä, jonka ehdokas tarvitsee saadakseen paikan. Vaihtoehdot ovat:

Droop
  : Suositeltu. STV-vaalien tavallinen kiintiö, jota käytetään Irlannissa, Australiassa ja Skotlannissa. Se on pienin kiintiö, jonka voi saavuttaa enintään yhtä moni ehdokas kuin paikkoja on. Äänestäjäjoukko, joka asettaa omat ehdokkaansa ensimmäisiksi, saa vähintään yhtä monta paikkaa kuin sen äänimäärään sisältyy kokonaisia kiintiöitä. Se lasketaan näin:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Suurempi kiintiö. Suuren äänimäärän saaneet joukot käyttävät enemmän ääniään kuhunkin saamaansa paikkaan, joten pienemmät joukot saavat todennäköisemmin viimeiset paikat. Se lasketaan näin:
    \\[ \frac{votes}{seats}\\]

Molemmissa kaavoissa *votes* tarkoittaa niiden äänestyslippujen määrää, joissa vähintään yksi ehdokas on asetettu mieltymysjärjestykseen.

Meekin STV laskee kiintiön ilman pyöristystä. Droopin kiintiön kaava on votes ÷ (seats + 1). Menetelmä laskee kiintiön uudelleen jokaisella kierroksella ehdokkailla yhä olevien äänten perusteella, ja ehdokkaan on ylitettävä kiintiö tullakseen valituksi.
  
  >[!TIP]
  > Droopin kiintiö on aina äänimäärältään pienempi kuin Haren kiintiö. Kun ääniä on 100 ja paikkoja neljä, Droopin kiintiö on 21 ja Haren kiintiö 25. Kun ääniä on 100 ja paikkoja yksi, Droopin kiintiö on 51 (enemmistö eli yli 50 %) ja Haren kiintiö 100, joten Droop on oikea valinta yhden voittajan vaaleihin.

<!-- translation-section: how-voting-works -->

## Miten äänestäminen toimii

Tässä esimerkissä All Hands Sailing Club valitsee kolme jäsentä vapaaehtoistoimikuntaansa. Äänestäjät vetävät ehdokkaat viivan yläpuolelle ja asettavat heidät mieltymysjärjestykseen:

![STV-äänestyslippu, jossa ehdokkaat on vedetty viivan yläpuolelle mieltymysjärjestykseen](stv-vote-in-progress.png)

- **Järjestys 1** = mieluisin ehdokas
- **Järjestys 2** = toiseksi mieluisin ehdokas
- Jatka asettamalla järjestykseen niin monta ehdokasta kuin haluat

Äänestäjien on asetettava järjestykseen vähintään yksi ehdokas, mutta kaikkia ehdokkaita ei tarvitse järjestää. Paikkojen määrä ei rajoita sitä, kuinka monta ehdokasta äänestäjä voi asettaa järjestykseen: myös yhden voittajan vaaleissa äänestäjä voi asettaa seuraaviksi valinnoikseen vaikka kaikki muut ehdokkaat. Järjestämättä jätetyt ehdokkaat eivät saa lainkaan kyseisen äänestäjän tukea.

STV-kyselyissä ei ole valmista Pidättäydyn-vaihtoehtoa. Jäsenet, jotka haluavat pidättäytyä, voivat jättää äänensä antamatta. Vältä lisäämästä ehdokasvaihtoehtoa ”Pidättäydyn”, ellei pidättäytymisiä tarvitse kirjata äänestyslipuille, sillä Loomio laskee sen kuten minkä tahansa muun ehdokkaan: sen järjestykseen asettavat äänestysliput lasketaan mukaan kiintiöön, ja jos riittävän moni äänestäjä asettaa sen ensimmäiseksi, se voi pysyä mukana muita vaihtoehtoja pidempään tai voittaa ne.

<!-- translation-section: how-counting-works -->

## Miten äänten laskenta toimii
Äänet lasketaan seuraavasti:

1. Lasketaan **kiintiö** eli paikan saamiseen tarvittava vähimmäisäänimäärä.
2. Lasketaan kunkin ehdokkaan **Ensimmäiset mieltymykset**.
3. Jokainen kiintiön saavuttanut ehdokas on **valittu**. Hänen ylijäämä-äänensä eli kiintiön ylittävä osuus **siirretään** äänestäjien seuraaville mieltymyksille murto-osan arvoisina, suurin ylijäämä ensin. Äänet siirtyvät vain ehdokkaille, jotka ovat yhä mukana laskennassa.
4. Jos siirrettävää ylijäämää ei ole jäljellä, **vähiten ääniä saanut ehdokas putoaa**. Hänen äänensä siirtyvät äänestäjien seuraaville mieltymyksille täysimääräisinä.
5. Kun jäljellä olevia ehdokkaita on yhtä monta kuin jäljellä olevia paikkoja, heidät kaikki valitaan, vaikka he eivät olisi saavuttaneet kiintiötä.
6. Muussa tapauksessa laskenta jatkuu kohdasta 3, kunnes kaikki paikat on täytetty.

Murto-osan arvoisina jaetaan vain ne äänet, joita voittaja ei tarvitse. Jos esimerkiksi kiintiö on 26 ja ehdokkaalla on 40 ääntä, hänen ylijäämänsä on 14. Jokainen hänen 40 äänestyslipustaan siirtyy seuraavalle mieltymykselle arvolla 14 ÷ 40 = 0,35 ääntä.

Skotlantilaisessa STV-menetelmässä jokaisen siirretyn äänen arvo pyöristetään alaspäin viiden desimaalin tarkkuuteen, kuten Skotlannin paikallisvaaleissa.

Jos kahdella tai useammalla ehdokkaalla on vähiten ääniä, heistä putoaa se, jolla oli vähemmän ääniä viimeisimmällä aiemmalla kierroksella, jolla heidän äänimääränsä erosivat.

>[!TIP]
>Äänestyslippu lasketaan mukaan vain niin kauan kuin siinä on asetettu mieltymysjärjestykseen ehdokas, joka on yhä mukana laskennassa. Kun yhtään tällaista ehdokasta ei ole jäljellä, äänestyslippu on "loppuun käytetty", eikä sitä enää lasketa mukaan.

<!-- translation-section: understanding-results -->

## Tulosten tulkitseminen

Kyselyn sulkeuduttua tulokset näkyvät useassa osiossa. Näissä vaaleissa Mei-Ling Zhou, Priya Nair ja Mateo Silva saavat toimikunnan kolme paikkaa:

![STV-tulosten yhteenveto, jossa näkyvät skotlantilainen STV, Droopin kiintiö ja kolme valittua ehdokasta](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Menetelmä ja kiintiö

Yläosassa näet laskentamenetelmän (skotlantilainen STV tai Meekin STV), kiintiötyypin (Droop tai Hare) sekä kiintiön eli äänimäärän, jonka ehdokas tarvitsi saadakseen paikan.

<!-- translation-section: elected-candidates -->

### Valitut ehdokkaat

Voittajien yhteenvetotaulukossa on viisi saraketta:

| Sarake | Merkitys |
|--------|---------|
| **Ehdokas** | Valitun ehdokkaan nimi |
| **Kierros valittu** | Millä laskentakierroksella ehdokas saavutti kiintiön ja sai paikan. Kierros 1 tarkoittaa, että hän tuli valituksi pelkillä ensimmäisillä mieltymyksillä. Myöhemmillä kierroksilla hän tarvitsi pudonneilta ehdokkailta tai valittujen ehdokkaiden ylijäämästä siirrettyjä ääniä. |
| **Ensimmäiset mieltymykset** | Kuinka moni äänestäjä asetti tämän ehdokkaan ensimmäiseksi. Tämä näyttää ehdokkaan suoran kannatuksen ennen äänten siirtoja. |
| **Loppusumma** | Ehdokkaan äänimäärä sillä hetkellä, kun hän tuli valituksi. Äänten siirtojen vuoksi se on usein suurempi kuin ensimmäisten mieltymysten määrä. |
| **Ylijäämä** | Kuinka paljon ehdokkaan loppusumma ylitti kiintiön (loppusumma miinus kiintiö). Suurempi ylijäämä tarkoittaa vahvempaa kannatusta yli valintaan tarvittavan määrän. Skotlantilaisessa STV-menetelmässä tämä ylijäämä jaetaan äänestäjien seuraaville mieltymyksille. |

Aiemmat kierrokset eivät aina ratkaise tasatilannetta. Jos tasatilanne ei vaikuta siihen, ketkä valitaan, laskenta jatkuu. Jos se vaikuttaa valintaan, laskenta pysähtyy kyseiselle kierrokselle. Ehdokkaat, jotka tulevat valituiksi riippumatta siitä, miten tasatilanne ratkaistaan, näytetään valittuina. Ehdokkaat, jotka voivat tulla valituiksi tai jäädä valitsematta tasatilanteen ratkaisusta riippuen, näytetään erillisessä taulukossa. Loomio näyttää heidät tasatilanteessa sen sijaan, että valitsisi yhden sattumanvaraisesti.

<!-- translation-section: round-by-round-details -->

### Kierros kierrokselta yksityiskohdat

Avaa **Kierros kierrokselta yksityiskohdat**, niin näet äänten siirrot ja ehdokkaiden putoamiset. Kukin rivi vastaa ehdokasta ja kukin sarake laskentakierrosta. Jokainen luku kertoo ehdokkaan äänimäärän kyseisen kierroksen alussa:

![Avattu STV-vaalien kierros kierrokselta -taulukko, jossa näkyvät ylijäämien siirrot ja putoamiskierrokset](stv-results.png)

Vihreä korostus näyttää, milloin ehdokas tuli valituksi, punainen näyttää, milloin hän putosi, ja oranssi näyttää, milloin hän oli tasatilanteessa.

<!-- translation-section: share-an-outcome -->

## Jaa johtopäätös

Kun vaalit suljetaan, jaa johtopäätös. Nimeä valitut henkilöt ja kerro, milloin heidän tehtävänsä alkaa. Lue johtopäätösten käytöstä kohdasta [Jaa johtopäätös](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome).

<!-- translation-section: exporting-ballots -->

## Äänestyslippujen vienti

Kun vaalit on suljettu, tulokset näkevät henkilöt voivat viedä äänestysliput BLT-muodossa riippumatonta uudelleenlaskentaa tai tarkastusta varten. Vienti sisältää ehdokkaiden suosituimmuusjärjestykset ja yhdistää samat järjestykset yhdeksi riviksi, jolla ilmoitetaan äänestyslippujen määrä. Anonyymeissä vaaleissa vienti ei sisällä äänestäjien henkilöllisyyksiä, äänestyslippujen tunnisteita, lähetysaikoja tai lähetysjärjestystä. Katso sivulta [Kyselyn tulosten tarkastaminen](/en/user_manual/polls/auditing_results#auditing-election-stv-polls), miten äänestäjäluettelo ja BLT-vienti yhdistetään tarkastuksessa.
