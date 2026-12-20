---
title: Határozatképesség
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: dc22b165a38d7a63
  example-scenario: c3d08765adc22128
title_source: 18ed8b6c5ab90343
title_generated: 6c41db0de288697e
---

<!-- translation-section: introduction -->

# Határozatképesség

A határozatképesség a szavazásra jogosultak azon minimális százalékos aránya, akiknek részt kell venniük ahhoz, hogy a szavazás érvényes legyen. Használd, ha a döntéshozatali folyamatod meghatározott részvételi arányt követel meg.

[Súlyozott szavazás](/en/user_manual/polls/weighted_voting) esetén a határozatképesség számítása a szavazati súlyokon alapul. Például Mateo szavazati súlya `2`, Ryané `1`, Joé pedig `1`. Ha csak Mateo szavaz, a szavazásra jogosultak összesített szavazati súlyának fele vesz részt. Ha Ryan is szavaz, a részvétel eléri a 75 százalékot, így teljesül a 60 százalékos határozatképességi küszöb.

Szavazás létrehozásakor a **Határozatképesség** alatt válaszd a **Legalább** vagy a **Több mint** lehetőséget, és add meg a szükséges százalékot. Használd a **Legalább** lehetőséget, ha a pontos százalék elérése már elegendő a határozatképességhez (például 60 százalék vagy magasabb), vagy a **Több mint** lehetőséget, ha a részvételnek szigorúan a megadott százalék felett kell lennie (például több mint 50 százalék a szigorú többséghez). Hagyd üresen a mezőt, ha nincs határozatképességi követelmény.

![A határozatképesség beállítása 60 százalékos részvételi küszöbbel](./quorum-section.png)

Egy [szavazási sablonban](/en/user_manual/polls/poll_templates/) is beállíthatod a határozatképességi küszöböt, így az abból létrehozott szavazások alapértelmezés szerint ezt használják.

Ha egy szavazás a határozatképességi küszöb elérése nélkül zárul le, a Loomio jelzi, hogy a követelmény nem teljesült. A szavazás nem hosszabbodik meg és nem törlődik automatikusan. Egy száladmin újranyithatja a szavazást (ha ez engedélyezett), vagy megoszthat egy következtetést, amely leírja, mi történik ezután.

<!-- translation-section: example-scenario -->

## Példa

Az All Hands Sailing Club arról szavaz, hogy 2800 dollárt fordítson a klub regattatartalékából a regionális parti bajnokságra.

Mateo kiválasztja a **Szavazás indítása** gombot, választ egy javaslatsablont, megadja a címet, a részleteket és a lehetőségeket, a **Határozatképesség** alatt a **Legalább** lehetőséggel **60**-at ír be, a **Szavazók kezelése** részben meghívja a regatta finanszírozásáért felelős öt bizottsági tagot, majd a **Nyitás és lezárás** részben beállítja a szavazás időpontjait.

Mateo és Ryan az Egyetértek lehetőségre szavaz. A diagram frissül, de az öt jogosult szavazóból kettő csak 40 százalékos részvételt jelent, így a szavazás még nem érte el a határozatképességi küszöböt.

![Ötből két szavazatot adtak le, és a szavazás még nem érte el a határozatképességi küszöböt](pie-chart-40.png)

Ezután Jo is az Egyetértek lehetőségre szavaz. Az öt jogosult szavazóból hárman részt vettek, így a szavazás elérte a 60 százalékos határozatképességi küszöböt. A követelmény mellett most zöld pipa jelenik meg. Mateo azonnal lezárhatja a szavazást, vagy várhat a többi szavazóra.

![Ötből három szavazatot adtak le, és a szavazás elérte a 60 százalékos határozatképességi küszöböt](pie-chart-60.png)
