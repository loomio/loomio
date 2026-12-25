---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 2e24c2a2604710c4
  before-voting-opens: 5cd597fb48d412cc
  who-can-audit: 9e4a74e8bf5beb74
  named-polls: 5a5a4d8630674b9a
  anonymous-unweighted-polls: 7c79f0d9ff990684
  anonymous-weighted-polls: 1bc01ffd36234cf8
  stv-elections: 87143fff2d6d7775
  scope-of-audit: 52c7ed43d355cf9b
  auditing-tools: ff3a21a07493fc17
title: Szavazási eredmények auditálása
title_source: e2e498696f185576
title_generated: c633bdb96348ea55
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Szavazási eredmények auditálása

<!-- seo-description: Hogyan ellenőrizd a jogosult szavazókat, a rögzített szavazati súlyokat, a részvételi összesítéseket és az eredményeket névvel ellátott, névtelen, súlyozott és STV-szavazások esetén a Loomióban. -->

A Loomio beépített eszközöket biztosít a tagok és az adminisztrátorok számára annak ellenőrzésére, hogy ki volt jogosult szavazni, a kiadott, leadott és le nem adott összesítések egyezésének megerősítésére, valamint a közzétett eredmények hitelesítésére.

Az auditálás mélysége attól függ, hogy a szavazás névvel ellátott vagy [névtelen](/en/user_manual/polls/anonymous_voting), engedélyezve van-e a [súlyozott szavazás](/en/user_manual/polls/weighted_voting), illetve hogy a szavazás [STV-választás](/en/user_manual/polls/stv)-e.

<!-- translation-section: auditing-tools -->

## Auditálási eszközök

A legtöbb audit a Loomio két felületét – a **Szavazatok** oldalt és a szavazás táblázatexportjait – használja, két opcionális exporttal kiegészítve a szavazás előtti ellenőrzéshez és az STV-választásokhoz:

- **A Szavazatok oldal (`View votes`):** Megjeleníti a kiadott, leadott és nem szavazott összesítéseket (súlyozott szavazásoknál a szavazati súlyok összesítésével együtt), felsorol minden jogosult szavazót azzal együtt, hogy ki hívta meg őket és mikor csatlakoztak, megjelöli a szavazás megnyitása után hozzáadott személyeket (**Megnyitás után hozzáadva**), valamint lehetővé teszi a keresést és a szűrést a **Szavazott** és a **Nem szavazott** állapot alapján.
- **Táblázatexportok (`XLSX` és `CSV`):** A **Szavazatok megtekintése** oldalról vagy a szavazás menüjéből érhetők el a szavazás lezárása után (vagy névvel ellátott szavazásoknál akkor is, amikor az eredmények láthatók). Minden fájl három szakaszt vagy munkalapot tartalmaz: **Szavazás** (beállítások, nyitási és lezárási időpontok, határozatképesség, valamint kiadott, leadott és le nem adott összesítések), **Lehetőségek** (a kiszámított eredmények), valamint **Szavazatok** (névvel ellátott szavazásoknál) vagy **Szavazók** (lezárt névtelen szavazásoknál), így közvetlenül ellenőrizheted az összegeket Excelben vagy Google Táblázatokban.
- **Szavazás előtti szavazói névsor exportja (`XLSX` és `CSV`):** A szavazás adminok számára érhető el a **Szavazók kezelése** részben a szavazás lezárása előtt, hogy egy szavazatszámláló vagy egy másik adminisztrátor ellenőrizhesse a jogosult szavazókat és a beállított szavazati súlyokat a szavazás megkezdése előtt. Soha nem tartalmazza, hogy bárki szavazott-e, sem bármilyen eredményt.
- **BLT szavazólap-export (csak STV-választás esetén):** A **Szavazatok megtekintése** oldalról vagy a szavazás menüjéből érhető el egy STV-választás lezárása után. A szavazók személyazonossága nélkül, csoportosítva listázza a jelöltek rangsorolását, így bárki újraszámolhatja a választást egy független STV-számláló eszközzel.

<!-- translation-section: who-can-audit -->

## Ki végezhet auditot

Bárki, aki megtekintheti egy lezárt szavazás eredményeit, megnyithatja a **Szavazatok megtekintése** oldalt, és letöltheti annak **XLSX** vagy **CSV** exportját (STV-választásoknál pedig a **BLT** exportot is).

- **Részvételi állapot (ki szavazott):** Névtelen szavazásoknál az, hogy az egyes személyek szavaztak-e (`vote_cast`), csak akkor jelenik meg, ha elegendő különböző személy vett részt: legalább a szavazás határozatképességi küszöbe (szavazók számában mérve), egyébként a jogosult szavazók legalább fele, de soha nem kevesebb mint három szavazó.
- **Egyéni szavazati súlyok:** Névvel ellátott súlyozott szavazásoknál mindenki, aki láthatja a szavazatokat, látja az egyes szavazók súlyát is. Lezárt névtelen súlyozott szavazásoknál az adminok és a tagok azonos hozzáféréssel rendelkeznek az eredményekhez és az auditadatokhoz: amint a részvételi küszöb teljesül, minden csoporttag, szavazó és szavazás admin látja minden szavazó rögzített súlyát, így bárki eljárhat szavazatszámlálóként és ellenőrizheti a súlyozott összegeket. E küszöb alatt minden szavazó csak a saját súlyát látja. Azok a látogatók, akik egy nyilvános szavazáson sem nem csoporttagok, sem nem szavazók, csak a neveket látják.
- **E-mail-címek:** Csak a csoport adminok számára jelennek meg, az azonos nevű személyek megkülönböztetéséhez.

<!-- translation-section: before-voting-opens -->

## A szavazás megnyitása előtt

Hivatalos szavazások, bizottságok vagy éves közgyűlések esetén készítsd elő és mentsd el a szavazói névsort a szavazás megkezdése előtt:

1. Hozd létre a szavazást, és válaszd a **Mentés piszkozatként (megnyitás később)** lehetőséget, vagy ütemezz egy jövőbeli nyitási időpontot a 3. lépésben (**Nyitás és lezárás**).
2. Nyisd meg a **Szavazók kezelése** részt a jogosult szavazók ellenőrzéséhez és az egyéni szavazati súlyok beállításához.
3. Válaszd a **Szavazói névsor exportálása (XLSX)** vagy a **Szavazói névsor exportálása (CSV)** lehetőséget, hogy elments egy másolatot a jogosult szavazókról és a beállított súlyaikról a szavazás megkezdése előtt.
4. Kérj meg egy szavazatszámlálót vagy egy másik adminisztrátort, hogy ellenőrizze az exportált névsort és erősítse meg a kiadott szavazati súlyok összegét.
5. Nyisd meg a szavazást, amint a névsort jóváhagytátok.

Névtelen szavazásoknál a névtelenség, a súlyozott szavazás, a szavazók eltávolítása és a meglévő szavazati súlyok a szavazás megnyitásakor véglegesen zárolásra kerülnek. Az adminok a szavazás nyitva tartása alatt továbbra is hozzáadhatnak szavazókat, és a lezárás előtt bármikor exportálhatják az aktuális szavazói névsort; a lezárás előtti szavazói névsor soha nem tartalmazza, hogy bárki szavazott-e, sem bármilyen eredményt.

<!-- translation-section: named-polls -->

## Névvel ellátott szavazások auditálása

A névvel ellátott szavazások rögzítik minden szavazó személyazonosságát a választásaikkal, időbélyegeikkel és szavazati súlyukkal együtt.

1. Töltsd le az **XLSX** (vagy **CSV**) exportot a szavazás lezárása után.
2. A **Szavazatok** munkalapon ellenőrizd, hogy minden sor egy jogosult szavazónak felel meg, és nézd meg a `vote_weight` értékét (súlyozott szavazásoknál).
3. Számold meg a `cast_at` időbélyeggel rendelkező sorokat, és ellenőrizd, hogy az összeg megegyezik a **Szavazás** munkalapon szereplő `vote_count_cast` értékkel. Súlyozott szavazásoknál add össze a `vote_weight` értékeket a leadott és le nem adott soroknál, és ellenőrizd, hogy megegyeznek a `vote_weight_cast` és `vote_weight_uncast` értékekkel.
4. Számold újra az egyes lehetőségek összegét közvetlenül a **Szavazatok** munkalap lehetőségenkénti oszlopaiból (súlyozott szavazásoknál minden választást szorozz meg a `vote_weight` értékkel), és hasonlítsd össze a **Lehetőségek** munkalappal.

<!-- translation-section: anonymous-unweighted-polls -->

## Névtelen, súlyozatlan szavazások auditálása

A névtelen, súlyozatlan szavazások különválasztott szavazólapokat tárolnak szavazói azonosítók, időbélyegek vagy beküldési sorrend nélkül. Az exportok a részvételi névsort és az összesített lehetőség-eredményeket tartalmazzák, egyéni szavazólapok nélkül.

1. Töltsd le az **XLSX** (vagy **CSV**) exportot a szavazás lezárása után.
2. A **Szavazók** munkalapon ellenőrizd a jogosult szavazók körét, és vizsgáld meg az `added_after_open` jelöléssel ellátott szavazókat.
3. Ha a részvételi küszöb teljesült, számold meg a `vote_cast = TRUE` és `vote_cast = FALSE` sorokat, és ellenőrizd, hogy megegyeznek a **Szavazás** munkalapon szereplő `vote_count_cast`, `vote_count_uncast` és `vote_count_eligible` értékekkel.
4. A **Lehetőségek** munkalapon egyeztesd a lehetőségek összesítéseit a `vote_count_cast` értékkel:
   - **Javaslat** és **egyválasztásos feleletválasztós szavazás:** A lehetőségek szavazatszámainak összege plusz **A fentiek egyike sem** (ha engedélyezve van) egyenlő a `vote_count_cast` értékkel.
   - **Többválasztásos feleletválasztós szavazás:** Minden lehetőség szavazatszáma legfeljebb `vote_count_cast`, a választások összszáma pedig a szavazás minimális és maximális választási korlátjának `vote_count_cast` értékkel való szorzata közé esik.
   - **Pontszavazás:** Az összes lehetőségre adott pontok összege legfeljebb `points_per_voter × vote_count_cast`.
   - **Értékelő szavazás:** Minden lehetőség összpontszáma `score_min × vote_count_cast` és `score_max × vote_count_cast` közé esik.
   - **Rangsorolás:** Ha minden szavazó azonos számú `n` lehetőséget rangsorol, az összes lehetőségre adott pontok összege `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Névtelen, súlyozott szavazások auditálása

Névtelen, súlyozott szavazásoknál a Loomio soha nem tárol egyéni súlyozott szavazólapokat vagy lehetőségenkénti szavazói létszámokat. Egy szavazólap megkülönböztető súllyal (például `12.375`) való tárolása, vagy a lehetőségenkénti létszámok és a súlyozott összegek párosítása felfedhetné, hogyan szavaztak az egyes szavazók. Ehelyett minden szavazat beküldéskor közvetlenül hozzáadódik a választott lehetőségek súlyozott összegéhez.

1. Hasonlítsd össze a nyitás előtti szavazói névsort (ha a szavazás megnyitása előtt exportáltad) a lezárt **XLSX** vagy **CSV** export **Szavazók** munkalapjával, hogy meggyőződj róla, a meglévő súlyok nem változtak, és azonosítsd az utólag hozzáadott szavazókat (`added_after_open = TRUE`).
2. A **Szavazók** munkalapon ellenőrizd mind a létszámokat, mind a súlyösszegeket:
   - Számold meg a `vote_cast = TRUE` és `vote_cast = FALSE` sorokat a **Szavazás** munkalap `vote_count_cast` és `vote_count_uncast` értékeivel összevetve.
   - Add össze a `vote_weight` értékeket ott, ahol `vote_cast = TRUE`, és ellenőrizd, hogy megegyezik a `vote_weight_cast` értékkel.
   - Add össze a `vote_weight` értékeket ott, ahol `vote_cast = FALSE`, és ellenőrizd, hogy megegyezik a `vote_weight_uncast` értékkel.
   - Ellenőrizd, hogy `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. A **Lehetőségek** munkalapon egyeztesd a súlyozott `score` oszlopot a `vote_weight_cast` értékkel:
   - **Javaslat** és **egyválasztásos feleletválasztós szavazás:** A súlyozott lehetőség-pontszámok összege plusz `vote_weight_none_of_the_above` (ha engedélyezve van) egyenlő a `vote_weight_cast` értékkel.
   - **Többválasztásos feleletválasztós szavazás:** Minden lehetőség súlyozott pontszáma legfeljebb `vote_weight_cast`, a súlyozott lehetőség-pontszámok összege pedig a `[choice_count_min, choice_count_max] × vote_weight_cast` tartományba esik.
   - **Pontszavazás:** A súlyozott lehetőség-pontszámok összege legfeljebb `points_per_voter × vote_weight_cast`.
   - **Értékelő szavazás:** Minden lehetőség súlyozott `average` értéke `score_min` és `score_max` közé esik, súlyozott `score` értéke pedig `score_min × vote_weight_cast` és `score_max × vote_weight_cast` közé.
   - **Rangsorolás:** Ha minden szavazó azonos számú `n` lehetőséget rangsorol, a súlyozott lehetőség-pontszámok összege `vote_weight_cast × n × (n + 1) ÷ 2`.

Például ha három szavazó `2`, `1` és `1` súllyal szavaz egy javaslatra (egy `2` súlyú szavazó pedig nem szavaz), a **Szavazók** munkalapon a leadott súly összege `4`, a le nem adott súly `2` (a jogosult `6`), a **Lehetőségek** munkalapon pedig az Egyetértek, Nem értek egyet és Tartózkodom lehetőségekre adott súlyozott szavazatok összege `4`.

<!-- translation-section: stv-elections -->

## STV-választások auditálása

Az [STV-választások](/en/user_manual/polls/stv) mindig súlyozatlanok, és két lépésben auditálhatók: ellenőrizd a szavazói névsort, majd függetlenül számold újra a szavazólapokat.

1. Töltsd le az **XLSX** (vagy **CSV**) exportot, és ellenőrizd a **Szavazók** munkalapot (vagy névvel ellátott választásoknál a **Szavazatok** munkalapot) a jogosultság megerősítéséhez és a `vote_count_cast + vote_count_uncast = vote_count_eligible` egyezőség ellenőrzéséhez.
2. Töltsd le a **BLT** exportot a **Szavazatok megtekintése** oldalról vagy a szavazás menüjéből. A BLT-fájl az azonos sorrend szerint csoportosított jelöltrangsorokat sorolja fel a szavazólapok darabszámával, szavazói azonosítók, szavazólap-azonosítók és beküldési sorrend nélkül.
3. Ellenőrizd, hogy a BLT-fájlban szereplő szavazólapok darabszámának összege megegyezik a **Szavazás** munkalap `vote_count_cast` értékével.
4. Töltsd be a BLT-fájlt egy független STV-számláló eszközbe, amely azonos helyekkel, számlálási módszerrel (skót STV vagy Meek STV) és kvótával (Droop-kvóta vagy Hare-kvóta) van beállítva, hogy ellenőrizd a megválasztott jelölteket és a körönkénti szavazatátviteleket.

<!-- translation-section: scope-of-audit -->

## Mit bizonyít és mit nem bizonyít egy Loomio-audit

Egy Loomio-audit lehetővé teszi az adminok és a tagok számára, hogy függetlenül ellenőrizzék:

- ki volt jogosult szavazni, ki hívta meg, és hozzáadtak-e bárkit a megnyitás után;
- az egyes szavazókhoz rögzített pontos szavazati súlyokat;
- hogy a kiadott, leadott és le nem adott szavazói létszámok és szavazati súlyok egyeznek;
- hogy a lehetőségek összesítései és a határozatképességi számítások egyeznek a leadott részvétellel; valamint
- STV-választásoknál, hogy az exportált BLT-rangsorok független újraszámlálása ugyanazokat a győzteseket adja.

Névtelen szavazásoknál a Loomio alkalmazásszintű elválasztást biztosít a szavazók személyazonossága és a beküldött választások között. Nem nyújt olyan kriptográfiai bizonyítékokat (például végponttól végpontig ellenőrizhető nyugtákat), amelyek megvédenének az adatbázishoz, biztonsági mentésekhez vagy futó kódhoz közvetlen hozzáféréssel rendelkező szerverüzemeltetővel szemben. Azoknak a szervezeteknek, amelyeknél jogszabály írja elő a kriptográfiai hitelesítést, kifejezetten erre a modellre épített szavazási rendszerre van szükségük.
