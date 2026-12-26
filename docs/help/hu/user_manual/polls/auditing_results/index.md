---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 6609323b9f254e18
  before-voting-opens: 5548a424510a2a1c
  who-can-audit: 9e4a74e8bf5beb74
  scope-of-audit: 52c7ed43d355cf9b
  auditing-tools: bc1122b30a0c21a7
  checking-eligibility-and-weights: 59ae4b0d952a66b6
  reconciling-totals: 18049dde516900f3
  checking-the-vote-count: f2f4250d05e2627f
title: Szavazási eredmények auditálása
title_source: e2e498696f185576
title_generated: c633bdb96348ea55
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Szavazási eredmények auditálása

<!-- seo-description: Hogyan ellenőrizd a jogosult szavazókat, a rögzített szavazati súlyokat, a részvételi összesítéseket és az eredményeket névvel ellátott, névtelen, súlyozott és STV-szavazások esetén a Loomióban. -->

Az audit segít egy csoportnak, elnökségnek vagy szavazatszámlálónak ellenőrizni, hogy a szavazás tisztességesen zajlott-e, és hogy a közzétett eredmények egyeznek-e. A Loomióban az audit négy gyakorlati kérdésre ad választ:

- **Jogosultság:** A megfelelő személyek szerepeltek-e a szavazói névsorban, és hozzáadtak-e bárkit a szavazás megnyitása után?
- **Súlyok:** Minden szavazónak a megfelelő szavazati súlya volt-e, és zárolták-e a súlyokat a szavazás megkezdésekor?
- **Egyeztetés:** Összeadódnak-e a kiadott, leadott és le nem adott összesítések (mind a szavazók, mind a szavazati súlyok esetében)?
- **Számlálás ellenőrzése:** Mit tudsz magad ellenőrizni egy táblázatkezelőben vagy STV-számlálóban, és mit tart vissza a Loomio a szavazók névtelenségének védelme érdekében?

Az auditálás mélysége attól függ, hogy a szavazás névvel ellátott vagy [névtelen](/en/user_manual/polls/anonymous_voting), engedélyezve van-e a [súlyozott szavazás](/en/user_manual/polls/weighted_voting), illetve hogy a szavazás [STV-választás](/en/user_manual/polls/stv)-e.

<!-- translation-section: auditing-tools -->

## Auditálási eszközök

A legtöbb audit a Loomio két felületét – a **Szavazatok** oldalt és a szavazás táblázatexportjait – használja, két opcionális exporttal kiegészítve a szavazás előtti ellenőrzéshez és az STV-választásokhoz:

- **A Szavazatok oldal (`View votes`):** Megjeleníti a kiadott, leadott és nem szavazott összesítéseket (súlyozott szavazásoknál a szavazati súlyok összesítésével együtt), felsorol minden jogosult szavazót azzal együtt, hogy ki hívta meg őket és mikor csatlakoztak, megjelöli a szavazás megnyitása után hozzáadott személyeket (**Megnyitás után hozzáadva**), valamint lehetővé teszi a keresést és a szűrést a **Szavazott** és a **Nem szavazott** állapot alapján.
- **Táblázatexportok (`XLSX` és `CSV`):** A **Szavazatok megtekintése** oldalon található **Eredmények exportálása** lehetőséggel vagy a szavazás **...** menüjében érhetők el a szavazás lezárása után (vagy névvel ellátott szavazásoknál akkor is, amikor az eredmények láthatók). Minden fájl három szakaszt vagy munkalapot tartalmaz: **Szavazás** (beállítások, nyitási és lezárási időpontok, határozatképesség, valamint kiadott, leadott és le nem adott összesítések), **Lehetőségek** (a kiszámított eredmények), valamint **Szavazatok** (névvel ellátott szavazásoknál) vagy **Szavazók** (lezárt névtelen szavazásoknál), így közvetlenül ellenőrizheted az összegeket Excelben vagy Google Táblázatokban.
- **Szavazás előtti szavazói névsor exportja (`XLSX` és `CSV`):** A szavazás adminjai számára érhető el a szavazás **...** menüjében található **Szavazói névsor exportálása** lehetőséggel névtelen vagy súlyozott szavazásoknál az eredmények megnyitása előtt, hogy egy szavazatszámláló vagy egy másik adminisztrátor ellenőrizhesse a jogosult szavazókat és a beállított szavazati súlyokat a szavazás megkezdése előtt. Soha nem tartalmazza, hogy bárki szavazott-e, sem bármilyen eredményt.
- **BLT szavazólap-export (csak STV-választás esetén):** A **Szavazatok megtekintése** oldalon található **Eredmények exportálása** lehetőséggel vagy a szavazás **...** menüjében érhető el egy STV-választás lezárása után. A szavazók személyazonossága nélkül, csoportosítva listázza a jelöltek rangsorolását, így bárki újraszámolhatja a választást egy független STV-számláló eszközzel.

![Egy lezárt súlyozott szavazás kártyája, kiemelve a Szavazatok megtekintése gombot és az Eredmények exportálása lehetőséget a szavazás menüjében](poll-audit-entry.png)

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
2. Nyisd meg a **Szavazók kezelése** részt a jogosult szavazók ellenőrzéséhez, az egyéni szavazati súlyok beállításához és a kiadott szavazati súlyok összegének megerősítéséhez.
3. Nyisd meg a szavazás **...** menüjét, válaszd a **Szavazói névsor exportálása** lehetőséget, és töltsd le az **XLSX** vagy **CSV** fájlt, hogy elments egy másolatot a jogosult szavazókról és a beállított súlyaikról a szavazás megkezdése előtt.
4. Kérj meg egy szavazatszámlálót vagy egy másik adminisztrátort, hogy ellenőrizze az exportált névsort és erősítse meg a kiadott szavazati súlyok összegét.
5. Nyisd meg a szavazást, amint a névsort jóváhagytátok.

![A Szavazói névsor exportálása párbeszédablak az XLSX és CSV letöltési lehetőségekkel a szavazás előtti ellenőrzéshez](pre-vote-voter-roll.png)

Névtelen szavazásoknál a névtelenség, a súlyozott szavazás, a szavazók eltávolítása és a meglévő szavazati súlyok a szavazás megnyitásakor véglegesen zárolásra kerülnek. Az adminok a szavazás nyitva tartása alatt továbbra is hozzáadhatnak szavazókat, és a lezárás előtt bármikor exportálhatják az aktuális szavazói névsort; a lezárás előtti szavazói névsor soha nem tartalmazza, hogy bárki szavazott-e, sem bármilyen eredményt.

<!-- translation-section: checking-eligibility-and-weights -->

## A jogosultság és a szavazati súlyok ellenőrzése

A szavazói névsor ellenőrzése minden szavazásnál ugyanúgy működik – legyen az névvel ellátott vagy névtelen, súlyozott vagy súlyozatlan.

Nyisd meg a **Szavazatok megtekintése** oldalt, vagy töltsd le a lezárt szavazás **XLSX** (vagy **CSV**) exportját, és tekintsd át a **Szavazatok** munkalapot (névvel ellátott szavazásoknál) vagy a **Szavazók** munkalapot (névtelen szavazásoknál):

- Győződj meg róla, hogy minden sor egy jogosult szavazónak felel meg, és ellenőrizd, ki hívta meg őket és mikor adták hozzá őket.
- Ellenőrizz minden **Megnyitás után hozzáadva** jelölésű személyt (az exportban `added_after_open = TRUE`), hogy megerősítsd, a későbbi hozzáadások szándékosak voltak.
- Súlyozott szavazásoknál ellenőrizd minden szavazó `vote_weight` értékét. Ha a szavazás megnyitása előtt exportáltál egy szavazás előtti szavazói névsort, hasonlítsd össze a lezárt exporttal, hogy megbizonyosodj arról, a meglévő szavazók súlyai nem változtak.

![A Szavazatok oldal egy lezárt névtelen súlyozott szavazásnál, a kiadott, leadott és le nem adott összesítésekkel, az Eredmények exportálása lehetőséggel, a zárolt szavazati súlyokkal és a Megnyitás után hozzáadva jelvénnyel](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## A kiadott, leadott és le nem adott összesítések egyeztetése

A részvétel egyeztetése minden szavazástípusnál ugyanúgy működik. Az **XLSX** vagy **CSV** exportban hasonlítsd össze a **Szavazatok** (vagy **Szavazók**) munkalapot a **Szavazás** munkalap összesítő soraival:

- **Szavazók létszáma (minden szavazás):** Számold meg a szavazó sorokat – névvel ellátott szavazásoknál a `cast_at` időbélyeggel rendelkező sorokat, lezárt névtelen szavazásoknál pedig a részvételi küszöb elérése után a `vote_cast = TRUE` sorokat – és azokat a sorokat, amelyek nem szavaztak. Ellenőrizd, hogy megegyeznek-e a `vote_count_cast` és a `vote_count_uncast` értékekkel, valamint hogy `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Szavazati súlyok (súlyozott szavazások):** Add össze a `vote_weight` értékeket a leadott és a le nem adott sorokra, ellenőrizd, hogy megegyeznek-e a `vote_weight_cast` és a `vote_weight_uncast` értékekkel, valamint hogy `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Például ha három szavazó `2`, `1` és `1` súllyal szavaz, egy `2` súlyú szavazó pedig nem szavaz, a szavazói munkalap összege `4` leadott súly és `2` le nem adott súly (`6` jogosult), ami megegyezik a **Szavazás** munkalapon szereplő `vote_weight_cast = 4`, `vote_weight_uncast = 2` és `vote_weight_eligible = 6` értékekkel.

<!-- translation-section: checking-the-vote-count -->

## A szavazatszámlálás ellenőrzése

Az, hogy hogyan ellenőrizheted a lehetőségek összesítéseit a **Lehetőségek** munkalapon, attól függ, hogy a szavazás névvel ellátott, névtelen vagy STV-választás-e.

### Névvel ellátott szavazások (súlyozatlan és súlyozott)

A névvel ellátott szavazások minden szavazó személyazonosságát rögzítik a választásaikkal, az időbélyegekkel és a szavazati súlyukkal együtt a **Szavazatok** munkalapon. A teljes szavazást közvetlenül újraszámolhatod egy táblázatkezelőben: számold újra az egyes lehetőségek összesítését a **Szavazatok** munkalap lehetőségenkénti oszlopaiból (súlyozott szavazásoknál minden választást megszorozva a `vote_weight` értékkel), és hasonlítsd össze az összegeidet a **Lehetőségek** munkalappal.

### Névtelen szavazások (súlyozatlan és súlyozott)

A névtelen szavazások exportjai nem tartalmaznak egyéni szavazólapokat. A névtelen súlyozatlan szavazásoknál a szavazólapokat a szavazók személyazonossága, időbélyegei és beküldési sorrendje nélkül tárolja a rendszer. A névtelen súlyozott szavazásoknál a Loomio egyáltalán nem tárol egyéni súlyozott szavazólapokat vagy lehetőségenkénti szavazói létszámokat – egy szavazólap egyedi súllyal (például `12.375`) együtt történő tárolása vagy a lehetőségenkénti létszámok és a súlyozott összesítések összepárosítása felfedhetné, hogyan szavaztak az egyes szavazók. Ehelyett minden szavazat beküldéskor közvetlenül hozzáadódik a választott lehetőségek súlyozott összesítéséhez.

Az egyéni szavazólapok újraszámolása helyett egyeztesd a **Lehetőségek** munkalapot a szavazás **leadott összesítésével** – súlyozatlan szavazásoknál a `vote_count_cast`, súlyozott szavazásoknál a `vote_weight_cast` értékkel (a súlyozott `score` oszloppal összehasonlítva):

- **Javaslat és egyválasztós feleletválasztós szavazás:** A lehetőségek összesítéseinek összege plusz **A fentiek egyike sem** (súlyozott szavazásoknál `vote_weight_none_of_the_above`, ha engedélyezve van) megegyezik a leadott összesítéssel.
- **Többválasztós feleletválasztós szavazás:** Minden lehetőség összesítése legfeljebb a leadott összesítés, az összes lehetőség összege pedig a `choice_count_min × cast total` és a `choice_count_max × cast total` közé esik.
- **Pontszavazás:** Az összes lehetőség összege legfeljebb `points_per_voter × cast total`.
- **Értékelő szavazás:** Minden lehetőség összpontszáma `score_min × cast total` és `score_max × cast total` közé esik (súlyozott szavazásoknál pedig a súlyozott `average` értéke `score_min` és `score_max` közé esik).
- **Rangsorolás:** Ha minden szavazó ugyanannyi `n` lehetőséget rangsorol, az összes lehetőség összege megegyezik a `cast total × n × (n + 1) ÷ 2` értékkel.

A fenti súlyozott példát folytatva, ha a `vote_weight_cast` értéke `4` egy javaslatnál, az Egyetértek, Nem értek egyet és Tartózkodom súlyozott szavazatainak összege a **Lehetőségek** munkalapon `4` lesz.

### STV-választások

Az [STV-választások](/en/user_manual/polls/stv) mindig súlyozatlanok, és az exportált szavazólapokból függetlenül újraszámolhatók:

1. Válaszd az **Eredmények exportálása** lehetőséget a **Szavazatok megtekintése** oldalon vagy a szavazás **...** menüjében, és töltsd le a **BLT** exportot. A BLT fájl azonos mintázat szerint csoportosítva, szavazólap-darabszámokkal listázza a jelöltek rangsorolását, a szavazók személyazonossága, szavazólap-azonosítók és beküldési sorrend nélkül.
2. Ellenőrizd, hogy a BLT fájlban szereplő szavazólap-darabszámok összege megegyezik-e a **Szavazás** munkalapon lévő `vote_count_cast` értékkel.
3. Töltsd be a BLT fájlt egy független STV-számláló eszközbe ugyanazokkal a helyekkel, számlálási módszerrel (skót STV vagy Meek STV) és kvótával (Droop-kvóta vagy Hare-kvóta), hogy ellenőrizd a megválasztott jelölteket és a körönkénti szavazatátviteleket.

<!-- translation-section: scope-of-audit -->

## Mit bizonyít és mit nem bizonyít egy Loomio-audit

Egy Loomio-audit lehetővé teszi az adminok és a tagok számára, hogy függetlenül ellenőrizzék:

- ki volt jogosult szavazni, ki hívta meg, és hozzáadtak-e bárkit a megnyitás után;
- az egyes szavazókhoz rögzített pontos szavazati súlyokat;
- hogy a kiadott, leadott és le nem adott szavazói létszámok és szavazati súlyok egyeznek;
- hogy a lehetőségek összesítései és a határozatképességi számítások egyeznek a leadott részvétellel; valamint
- STV-választásoknál, hogy az exportált BLT-rangsorok független újraszámlálása ugyanazokat a győzteseket adja.

Névtelen szavazásoknál a Loomio alkalmazásszintű elválasztást biztosít a szavazók személyazonossága és a beküldött választások között. Nem nyújt olyan kriptográfiai bizonyítékokat (például végponttól végpontig ellenőrizhető nyugtákat), amelyek megvédenének az adatbázishoz, biztonsági mentésekhez vagy futó kódhoz közvetlen hozzáféréssel rendelkező szerverüzemeltetővel szemben. Azoknak a szervezeteknek, amelyeknél jogszabály írja elő a kriptográfiai hitelesítést, kifejezetten erre a modellre épített szavazási rendszerre van szükségük.
