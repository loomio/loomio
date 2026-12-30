---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 4d2034489a1f39a2
  set-members-vote-weights: 97fe3cca5a41de0c
  use-weighted-voting-in-a-poll: 7ce77ff711edf8d8
  results: 525c7b817618db4f
title: Súlyozott szavazás
title_source: 0b971991dfcacbab
title_generated: 0d7fde4370c0d725
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Súlyozott szavazás

A súlyozott szavazás minden szavazóhoz szavazati súlyt rendel, így egyes szavazatok többet számíthatnak másoknál. Például:

- Egy lakóközösség minden ingatlannak egy szavazatot ad. A három ingatlant képviselő tag szavazati súlya `3`.
- Egy dolgozói szövetkezet meghatározott idejű tagság után ad szavazati jogot. Az újabb tagok szavazati súlya `0`, így részt vehetnek a beszélgetésben és kipróbálhatják a szavazást anélkül, hogy befolyásolnák az eredményt.
- Egy vállalat a tulajdoni részesedésük alapján ad szavazatokat a részvényeseknek. A részvények 12,5%-át birtokló személy szavazati súlya `12.5`.

<!-- translation-section: set-members-vote-weights -->

## A tagok szavazati súlyának beállítása

A csoport adminja megnyithatja a csoport **Tagok** fülét, kiválaszthatja a **Műveletek** menüt, majd a **Szavazati súlyok szerkesztése** lehetőséget. Add meg a szavazati súlyokat (`0` vagy nagyobb érték, legfeljebb három tizedesjeggyel) az egyes tagok mellett, majd válaszd ki a **Szavazati súlyok mentése** lehetőséget. Név vagy e-mail-cím alapján kereshetsz meg valakit, vagy válaszd ki **Az összes szavazati súly beállítása** lehetőséget, hogy beállítsd az alapértelmezett szavazati súlyt a csoport minden tagja számára.

![A csoport tagjainak szavazati súlyai](member-weights.png)

A tag szavazati súlya átmásolódik minden olyan szavazásba, amelyhez hozzáadják. Ha később megváltoztatod, az nem érinti a meglévő szavazásokat.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Súlyozott szavazás használata egy szavazásban

A szavazás űrlapján válaszd ki a **Súlyozott szavazás használata** lehetőséget. Név szerinti szavazásoknál a szavazás megnyitása után is be- vagy kikapcsolhatod a súlyozott szavazást (névtelen szavazásoknál a szavazás megnyitásakor zárolódik). A kikapcsolás a szavazásban minden szavazati súlyt `1`-re állít vissza, és az adott szavazás egyéni szavazati súlyai elvesznek.

Ha a csoportod egy rendszeres folyamatban súlyozott szavazást használ, kapcsold be a **Súlyozott szavazás használata** lehetőséget egy [szavazási sablonban](/en/user_manual/polls/poll_templates). Az ebből a sablonból indított szavazások alapértelmezés szerint súlyozott szavazást használnak.

![A Súlyozott szavazás használata beállítás egy szavazásban](poll-setting.png)

A súlyozott szavazás ezekkel a szavazástípusokkal használható: [Javaslat](/en/user_manual/polls/proposals), [Feleletválasztós](/en/user_manual/polls/choose), [Pontszavazás](/en/user_manual/polls/allocate), [Értékelő szavazás](/en/user_manual/polls/score) és [Rangsorolás](/en/user_manual/polls/rank).

Ugyanezeknél a szavazástípusoknál a súlyozott szavazást [névtelen szavazással](/en/user_manual/polls/anonymous_voting) is kombinálhatod. Ha mindkét beállítást bekapcsolod, állítsd be a szavazást a következőképpen:

1. Az 1. lépésben (**Részletek**) kapcsold be **A szavazatok névtelenek** és a **Súlyozott szavazás használata** beállítást is.
2. A 2. lépésben (**Szavazók**) válaszd ki, kik szavazhatnak.
3. A 3. lépésben (**Nyitás és lezárás**) válaszd ki a **Mentés piszkozatként (megnyitás később)** lehetőséget, ha a csoport alapértelmezéseitől eltérő egyéni szavazati súlyokat szeretnél beállítani.
4. A piszkozat szavazáson nyisd meg a **Szavazók kezelése** részt az egyéni súlyok módosításához, szavazók eltávolításához vagy a szavazói névsor exportálásához a szavazás megkezdése előtti ellenőrzéshez, majd válaszd ki a **Szavazás megnyitása** lehetőséget.

Amint a szavazás megnyílik, a szavazati súlyok véglegesen zárolódnak, és az egyéni szavazatok tárolása helyett minden szavazat közvetlenül a súlyozott összesítésekhez adódik hozzá. Az eredmények csak a súlyozott összesítéseket mutatják, az egyes lehetőségekre szavazók száma nélkül.

Amíg egy névtelen, súlyozott szavazás nyitva van, a **Szavazók kezelése** részben továbbra is hozzáadhatsz szavazókat. Minden megnyitás után hozzáadott szavazó az aktuális csoportbeli szavazati súlyát kapja meg (vagy `1`-et, ha nem tagja a csoportnak), és ezt a súlyt utólag nem lehet módosítani a szavazáson. Ha valaki a szavazás megnyitása után csatlakozik a csoporthoz, és egyéni súlyra van szüksége, állítsd be a szavazati súlyát a csoport **Tagok** oldalán, mielőtt hozzáadod a szavazáshoz, és hagyd bejelöletlenül a **Szavazat biztosítása a csoporthoz később csatlakozóknak is** lehetőséget, hogy ne kerüljön hozzáadásra automatikusan `1` súllyal.

Válaszd ki a **Szavazók kezelése** lehetőséget, majd egy szavazó szavazati súlyának módosításához a neve melletti súlyt, vagy mindenkiének módosításához **Az összes szavazati súly beállítása** lehetőséget. Átmásolhatod minden tag szavazati súlyát a csoportból, vagy mindenkinek ugyanazt az értéket adhatod meg. Azok a szavazók, akik nem tagjai a csoportnak, `1` szavazati súlyt kapnak. A névtelen, súlyozott szavazásoknál a szavazati súlyok csak a szavazás megnyitása előtt módosíthatók.

![Egy szavazás szavazói egyéni szavazati súlyokkal](poll-voter-weights.png)

<!-- translation-section: results -->

## Eredmények

Név szerinti szavazásoknál az eredmények egymás mellett mutatják a súlyozás nélküli és a súlyozott összesítéseket:

- A Javaslat és a Feleletválasztós típusú szavazások a **Szavazatok** és a **Súlyozott szavazatok** értékeit mutatják.
- A Pontszavazás, az Értékelő szavazás és a Rangsorolás típusú szavazások a **Pont** és a **Súlyozott pontok** értékeit mutatják.

Névtelen súlyozott szavazásoknál az eredmények csak a súlyozott összesítéseket és százalékokat mutatják, így az egyes lehetőségekre szavazók száma nem kombinálható a súlyozott összesítésekkel az egyes szavazók azonosításához. A Pontszavazás és a Rangsorolás típusú szavazások a lehetőségenkénti átlagokat is elhagyják; az Értékelő szavazások megőrzik a súlyozott átlagokat.

A diagram a súlyozott eredményt mutatja. Válaszd ki egy oszlop fejlécét, ha annak az oszlopnak az adatait szeretnéd megjeleníteni a diagramon. Név szerinti szavazásoknál aki láthatja a szavazatokat, az minden szavazó szavazati súlyát is láthatja. Lezárt névtelen, súlyozott szavazásoknál, amint elegendő különböző szavazó vett részt, minden csoporttag, a szavazás minden szavazója és a szavazás adminja látja minden szavazó zárolt szavazati súlyát, így bárki ellenőrizheti az összesítéseket; e küszöbérték alatt minden szavazó csak a saját szavazati súlyát látja. A kiadott, leadott és le nem adott szavazati súlyok ellenőrzéséhez lásd a [Szavazási eredmények ellenőrzése](/en/user_manual/polls/auditing_results) oldalt.

A Javaslat és a Feleletválasztós típusú szavazásoknál a **Nem szavazott** sor a **Szavazatok** oszlopban a még nem szavazók számát, a **Súlyozott szavazatok** oszlopban pedig a még le nem adott szavazati súlyt mutatja. Ezek az oszlopok és az **a jogosultak szavazati súlyának %-a** oszlop a diagramon azokat is tartalmazzák, akik még nem szavaztak. Az **a leadott szavazati súly %-a** oszlop üresen hagyja a **Nem szavazott** sort, és kihagyja azt a diagramból.

A szavazati súlyok a [határozatképességre](/en/user_manual/polls/quorum) és a [szavazati arányra vonatkozó követelményekre](/en/user_manual/polls/vote_share_requirements) is érvényesek.

Az alábbi példában Mateo az **Egyetért** lehetőségre szavaz `2` szavazati súllyal. Hárman a **Nem ért egyet** lehetőségre szavaznak, `1`, `0` és `0` szavazati súllyal. Két ember, akiknek a szavazati súlya `2` és `1`, még nem szavazott.

Az Egyetértek lehetőség a négy leadott szavazatból egyet kapott, de a leadott szavazati súly kétharmadát teszi ki. A jogosultak szavazati súlyának felét adták le, így a 60 százalékos határozatképességi küszöböt nem érték el.

![Egy javaslat eredménye szavazatokkal és súlyozott szavazatokkal](weighted-proposal-result.png)
