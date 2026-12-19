---
title: Ääniosuusvaatimukset
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: 59fa7db70b8a8d2c
  eligible-voters-and-votes-cast: 274a57145a5d91f6
  different-vote-share-requirements: 193f63d7b17e6492
  detailed-example: 88ddf1a0b7697b25
  exclude-from-votes-cast: abebfbe79f59ada5
title_source: a654891ca817844e
title_generated: 49e9c181193d6bed
---

<!-- translation-section: introduction -->

# Ääniosuusvaatimukset

Aseta vaihtoehdolle ääniosuusvaatimus, kun ehdotuksen hyväksyminen edellyttää vähimmäiskannatusta tai sitä, että vastustus jää enimmäisrajan alle.

Voit yhdistää ääniosuusvaatimukset [päätösvaltaisuuteen](/en/user_manual/polls/quorum/), jolloin vaaditaan sekä riittävää osallistumista että tiettyä äänten jakaumaa.

Valitse ehdotuslomakkeessa vaihtoehdon vieressä oleva muokkauskuvake.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Äänestäjäoikeutetut ja annetut äänet

Prosenttiosuus voi perustua joko **Annettuihin ääniin** tai **Äänestäjäoikeutettuihin**, käyttäen yhtä neljästä vertailusta: **Vähintään**, **Yli**, **Enintään** tai **Alle**.

**Äänestäjäoikeutetut** tarkoittaa kaikkia, jotka voivat äänestää ehdotuksessa. **Annetut äänet** tarkoittaa vain jo annettuja ääniä.

Vaatimus **Vähintään 75 %** äänestäjäoikeutetuista täyttyy, kun vähintään 75 prosenttia kaikista äänestäjäoikeutetuista valitsee kyseisen vaihtoehdon. Vaatimus **Yli 50 %** annetuista äänistä edellyttää selvästi yli puolta annetuista äänistä, joten tasan 50–50-jakauma ei riitä.

Annettuihin ääniin perustuva vaatimus arvioi vain annettuja ääniä kokonaisosallistumisesta riippumatta. Lisää [päätösvaltaisuus](/en/user_manual/polls/quorum/), jos toimintatapasi edellyttää myös tiettyä vähimmäisosallistumista.

[Painotetussa äänestyksessä](/en/user_manual/polls/weighted_voting) molemmat laskentatavat käyttävät äänipainoja. **Annettujen äänten äänipaino** vertaa vaihtoehdon painotettua yhteismäärää kaikkien annettujen äänten äänipainoon. **Äänioikeutettujen äänipaino** vertaa sitä kaikkien äänestäjäoikeutettujen äänipainoon, mukaan lukien ne, jotka eivät ole äänestäneet. Esimerkiksi yksi äänestäjä, jonka äänipaino on 70 äänestäjäoikeutettujen kokonaisäänipainosta 100, voi täyttää 60 prosentin kannatusvaatimuksen, joka perustuu äänioikeutettujen äänipainoon.

<!-- translation-section: exclude-from-votes-cast -->

## Jätä vaihtoehto pois annetuista äänistä

Valitse **Jätä pois annetuista äänistä** vastausvaihtoehdolle – yleisimmin **Pidättäydyn**-vaihtoehdolle – kun sääntöjesi mukaan tyhjät äänet lasketaan mukaan osallistumiseen ja päätösvaltaisuuteen, mutta ne jätetään pois annettujen äänten prosenttiosuudesta.

Esimerkiksi ehdotuksessa, jonka vaihtoehdot ovat **Kyllä**, **Ei** ja **Pidättäydyn**, **Pidättäydyn**-vaihtoehdon jättäminen pois annetuista äänistä ja **Kyllä**-vaihtoehdon asettaminen arvoon **Yli 50 % annetuista äänistä** tarkoittaa, että ehdotus menee läpi aina, kun useampi äänestää **Kyllä** kuin **Ei**, riippumatta siitä, kuinka moni valitsee vaihtoehdon **Pidättäydyn**. Jokainen **Pidättäydyn**-vaihtoehtoa äänestävä lasketaan silti mukaan osallistumiseen ja päätösvaltaisuuteen.

Annetuista äänistä pois jätettyä vaihtoehtoa ei voi itsessään verrata perusteeseen **Annetut äänet** (tai **Annettujen äänten äänipaino**), mutta sitä voi silti verrata perusteeseen **Äänestäjäoikeutetut** (tai **Äänioikeutettujen äänipaino**).

<!-- translation-section: different-vote-share-requirements -->

## Erilaiset ääniosuusvaatimukset

Ehdotuksessa voi olla vaatimuksia usealle vaihtoehdolle. Esimerkiksi:

- Samaa mieltä on oltava vähintään 75 prosenttia äänestäjäoikeutetuista.
- Tyhjiä ääniä saa olla enintään 30 prosenttia annetuista äänistä.
- Vetoääniä saa olla enintään 0 prosenttia annetuista äänistä.

Vaihtoehdon asettaminen arvoon **Enintään 0 %** on yleinen käytäntö. Se tarkoittaa, ettei ehdotusta voi hyväksyä, jos yksikin henkilö valitsee kyseisen vaihtoehdon. Käytä tätä **Veto**-vaihtoehdossa, jotta yksikin veto estää ehdotuksen hyväksymisen. Sisäänrakennettu **Enemmistö**-malli käyttää **Kyllä**-vaihtoehdossa vaatimusta **Yli 50 % annetuista äänistä**.

Painotetussa äänestyksessä vain vetoääni, jonka äänipaino on positiivinen, ylittää 0 prosentin vaatimuksen. Vetoääni, jonka äänipaino on `0`, ei lisää tulokseen äänipainoa.

Voit lisätä vaatimuksia myös [kyselymalliin](/en/user_manual/polls/poll_templates/), jolloin mallista luodut uudet ehdotukset käyttävät niitä oletusarvoisesti.

<!-- translation-section: detailed-example -->

## Yksityiskohtainen esimerkki

All Hands Sailing Club äänestää sääntömuutosehdotuksesta, jossa kauden 2026–27 vuosimaksuksi asetetaan 165 $ (perusmaksu) ja 75 $ (opiskelija- ja alennusmaksu). Viidellä toimikunnan jäsenellä on äänioikeus.

Seuran säännöt edellyttävät, että vähintään 75 prosenttia äänestäjäoikeutetuista on samaa mieltä. Ryan muokkaa ehdotuksen **Samaa mieltä** -vaihtoehtoa, ottaa sen ääniosuusvaatimuksen käyttöön ja asettaa sen arvoon **Vähintään 75 % äänestäjäoikeutetuista**.

![Samaa mieltä -vaihtoehto, joka edellyttää vähintään 75 prosentin kannatusta äänestäjäoikeutetuilta ja näyttää Äänestäjäoikeutetut- ja Annetut äänet -valitsimen](./agree-vote-option.png)

Ryan asettaa myös 60 prosentin päätösvaltaisuusvaatimuksen. Ryan ja Jo äänestävät Samaa mieltä -vaihtoehtoa. Kaikki annetut äänet tukevat ehdotusta, mutta ne edustavat vain 40 prosenttia äänestäjäoikeutetuista, joten kumpikaan vaatimus ei täyty.

![Kaksi viidestä henkilöstä on äänestänyt Samaa mieltä -vaihtoehtoa, eikä kumpikaan vaatimus täyty](./first-vote-breakdown.png)

Seuraavaksi Hannah ja Tessa äänestävät Samaa mieltä -vaihtoehtoa ja Liam Eri mieltä -vaihtoehtoa. Kaikki viisi henkilöä ovat äänestäneet, joten päätösvaltaisuusvaatimus täyttyy, ja neljä viidestä äänestäjäoikeutetusta on samaa mieltä. 80 prosentin kannatus ylittää 75 prosentin ääniosuusvaatimuksen, joten kummankin vaatimuksen kohdalla näkyy vihreä valintamerkki.

![Kaikki viisi henkilöä ovat äänestäneet, ja molemmat vaatimukset täyttyvät](./final-vote-breakdown.png)
