---
title: Határozatképesség
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: b226c8f4f68f513f
  example-scenario: 33b8e6d913eb21b2
title_source: 18ed8b6c5ab90343
title_generated: 6c41db0de288697e
---

<!-- translation-section: introduction -->

# Határozatképesség

A határozatképesség a szavazásra jogosultak azon minimális százalékos aránya, akiknek részt kell venniük ahhoz, hogy a szavazás érvényes legyen. Használd, ha a döntéshozatali folyamatod meghatározott részvételi arányt követel meg.

[Súlyozott szavazás](/en/user_manual/polls/weighted_voting) esetén a határozatképesség számítása a szavazati súlyokon alapul. Például Mateo szavazati súlya `2`, Ryané `1`, Joé pedig `1`. Ha csak Mateo szavaz, a szavazásra jogosultak összesített szavazati súlyának fele vesz részt. Ha Ryan is szavaz, a részvétel eléri a 75 százalékot, így teljesül a 60 százalékos határozatképességi küszöb.

Szavazás létrehozásakor nyisd meg a **További beállítások** részt, és add meg a szükséges százalékot a **Határozatképesség** mezőben. Hagyd üresen a mezőt, ha nincs határozatképességi követelmény.

![A határozatképesség beállítása 60 százalékos részvételi küszöbbel](./quorum-section.png)

Egy [szavazási sablonban](/en/user_manual/polls/poll_templates/) is beállíthatod a határozatképességi küszöböt, így az abból létrehozott szavazások alapértelmezés szerint ezt használják.

Ha egy szavazás a határozatképességi küszöb elérése nélkül zárul le, a Loomio jelzi, hogy a követelmény nem teljesült. A szavazás nem hosszabbodik meg és nem törlődik automatikusan. Egy száladmin újranyithatja a szavazást (ha ez engedélyezett), vagy megoszthat egy következtetést, amely leírja, mi történik ezután.

<!-- translation-section: example-scenario -->

## Példa

Az All Hands Sailing Club arról szavaz, hogy 2800 dollárt fordítson a klub regattatartalékából a regionális parti bajnokságra.

Mateo kiválasztja a **Szavazás indítása** gombot, választ egy javaslatsablont, megadja a címet, a részleteket, a lehetőségeket és az időtartamot, majd a regatta finanszírozásáért felelős öt bizottsági tagra korlátozza a szavazást. Mivel a klub a tartalék felhasználásához 60 százalékos részvételt követel meg, Mateo a **További beállítások** alatt **60**-at ír a **Határozatképesség** mezőbe, és elindítja a javaslatot.

Mateo és Ryan az Egyetértek lehetőségre szavaz. A diagram frissül, de az öt jogosult szavazóból kettő csak 40 százalékos részvételt jelent, így a szavazás még nem érte el a határozatképességi küszöböt.

![Ötből két szavazatot adtak le, és a szavazás még nem érte el a határozatképességi küszöböt](pie-chart-40.png)

Ezután Jo is az Egyetértek lehetőségre szavaz. Az öt jogosult szavazóból hárman részt vettek, így a szavazás elérte a 60 százalékos határozatképességi küszöböt. A követelmény mellett most zöld pipa jelenik meg. Mateo azonnal lezárhatja a szavazást, vagy várhat a többi szavazóra.

![Ötből három szavazatot adtak le, és a szavazás elérte a 60 százalékos határozatképességi küszöböt](pie-chart-60.png)
