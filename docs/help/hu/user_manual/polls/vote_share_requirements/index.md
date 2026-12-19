---
title: Szavazati arányra vonatkozó követelmények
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
  introduction: 3b2e52b67498843d
  eligible-voters-and-votes-cast: d34ee034114ffefd
  different-vote-share-requirements: bddc34750b236dbc
  detailed-example: b43da3e11cde793a
  exclude-from-votes-cast: 40d887a915aa279e
title_source: a654891ca817844e
title_generated: 899d1458530748ec
---

<!-- translation-section: introduction -->

# Szavazati arányra vonatkozó követelmények

Állíts be egy lehetőséghez szavazati arányra vonatkozó követelményt, ha a javaslat elfogadásához egy minimális százalékú támogatás szükséges, vagy az ellenző szavazatok arányának egy maximális százalék alatt kell maradnia.

A szavazati arányra vonatkozó követelményeket [határozatképességi küszöbbel](/en/user_manual/polls/quorum/) is kombinálhatod, hogy elegendő részvételre és a szavazatok meghatározott megoszlására is szükség legyen.

A javaslat űrlapján válaszd ki az egyik lehetőség melletti szerkesztés ikont.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Jogosult szavazók és leadott szavazatok

A százalék alapja a **Leadott szavazatok** vagy a **Jogosult szavazók** száma lehet, négy összehasonlítási mód egyikével: **Legalább**, **Több mint**, **Legfeljebb** vagy **Kevesebb mint**.

A **Jogosult szavazók** közé mindenki beletartozik, aki szavazhat a javaslatról. A **Leadott szavazatok** csak a már beküldött szavazatokat jelentik.

A jogosult szavazókra vonatkozó **Legalább 75%** követelmény akkor teljesül, ha az összes jogosult szavazó legalább 75 százaléka ezt a lehetőséget választja. A leadott szavazatokra vonatkozó **Több mint 50%** követelmény szigorúan a beküldött szavazatok felénél többet ír elő, így a pontosan 50–50 százalékos megoszlás nem megy át.

A leadott szavazatokon alapuló követelmény csak a beküldött szavazatokat veszi figyelembe, a teljes részvételi aránytól függetlenül. Adj hozzá [határozatképességi küszöböt](/en/user_manual/polls/quorum/), ha a folyamatotok minimális részvételi arányt is megkövetel.

[Súlyozott szavazás](/en/user_manual/polls/weighted_voting) esetén mindkét számítási alap szavazati súlyokat használ. A **Leadott szavazati súly** az adott lehetőségre leadott szavazatok összesített súlyát viszonyítja az összes leadott szavazat súlyához. A **Jogosultak szavazati súlya** az adott lehetőségre szavazók összesített szavazati súlyát viszonyítja az összes jogosult szavazó szavazati súlyához, beleértve azokat is, akik még nem szavaztak. Például ha a jogosult szavazók összesített szavazati súlya 100, és ebből egy szavazó szavazati súlya 70, akkor ő egyedül is teljesítheti a jogosultak szavazati súlyán alapuló 60 százalékos egyetértési követelményt.

<!-- translation-section: exclude-from-votes-cast -->

## Lehetőség kizárása a leadott szavazatokból

Jelöld be a **Kizárás a leadott szavazatokból** jelölőnégyzetet egy lehetőségnél – leggyakrabban a **Tartózkodik** lehetőségnél –, ha a szabályaitok szerint a tartózkodások beleszámítanak a részvételbe és a határozatképességbe, de nem számítanak bele a leadott szavazatok százalékos arányába.

Például egy **Igen**, **Nem** és **Tartózkodik** lehetőségeket tartalmazó javaslatban, ha kizárod a **Tartózkodik** lehetőséget a leadott szavazatokból, és az **Igen** lehetőségnél a **Leadott szavazatok** **Több mint 50%** követelményét állítod be, a javaslat akkor megy át, ha többen szavaznak az **Igen** lehetőségre, mint a **Nem** lehetőségre, függetlenül attól, hányan választják a **Tartózkodik** lehetőséget. Aki a **Tartózkodik** lehetőségre szavaz, továbbra is beleszámít a részvételbe és a határozatképességbe.

A leadott szavazatokból kizárt lehetőség maga nem vizsgálható a **Leadott szavazatok** (vagy a **Leadott szavazati súly**) alapján, de továbbra is vizsgálható a **Jogosult szavazók** (vagy a **Jogosultak szavazati súlya**) alapján.

<!-- translation-section: different-vote-share-requirements -->

## Különböző szavazati arányra vonatkozó követelmények

Egy javaslat több lehetőségéhez is tartozhat követelmény. Például:

- Az egyetértő szavazatok arányának el kell érnie a jogosult szavazók 75 százalékát.
- A tartózkodó szavazatok aránya legfeljebb a leadott szavazatok 30 százaléka lehet.
- A vétók aránya legfeljebb a leadott szavazatok 0 százaléka lehet.

Gyakori beállítás a **Legfeljebb 0%** követelmény használata egy lehetőségnél. Ez azt jelenti, hogy a javaslat nem fogadható el, ha bárki ezt a lehetőséget választja. Használd a **Vétózom** lehetőségnél, hogy egyetlen vétó is megakadályozza a javaslat elfogadását. A beépített **Többség** sablon a **Leadott szavazatok** **Több mint 50%** követelményét használja az **Igen** lehetőségnél.

Súlyozott szavazás esetén csak a pozitív szavazati súlyú vétó lépi túl a 0 százalékos követelményt. A `0` szavazati súlyú vétó nem ad hozzá szavazati súlyt az eredményhez.

Egy [szavazási sablonhoz](/en/user_manual/polls/poll_templates/) is hozzáadhatsz követelményeket, így a sablonból létrehozott új javaslatok alapértelmezetten ezeket használják.

<!-- translation-section: detailed-example -->

## Részletes példa

Az All Hands Sailing Club egy alapszabály-módosító indítványról szavaz, amely a 2026–27-es éves tagdíjat 165 dollárban (normál) és 75 dollárban (diák- és szociális kedvezményes) állapítja meg. Öt bizottsági tag jogosult szavazni.

A klub alapszabálya a jogosult szavazók legalább 75 százalékának egyetértését követeli meg. Ryan szerkeszti a javaslat **Egyetért** lehetőségét, bekapcsolja a szavazati arányra vonatkozó követelményt, és **A Jogosult szavazók legalább 75%-a** értékre állítja.

![Az Egyetértek lehetőség, amelyhez a jogosult szavazók legalább 75 százalékának támogatása szükséges, a Jogosult szavazók és a Leadott szavazatok választójával](./agree-vote-option.png)

Ryan 60 százalékos határozatképességi küszöböt is beállít. Ryan és Jo egyetértő szavazatot ad le. Minden beküldött szavazat támogatja a javaslatot, de ezek a jogosult szavazók mindössze 40 százalékát képviselik, így egyik követelmény sem teljesül.

![Öt emberből ketten adtak le egyetértő szavazatot, és egyik követelmény sem teljesült](./first-vote-breakdown.png)

Ezután Hannah és Tessa egyetért, Liam pedig nem ért egyet. Mind az öt ember szavazott, így teljesült a határozatképességi követelmény, és az öt jogosult szavazóból négy egyetért. A 80 százalékos egyetértési arány meghaladja az előírt 75 százalékos szavazati arányt, ezért mindkét követelmény mellett zöld pipa jelenik meg.

![Mind az öt ember szavazott, és mindkét követelmény teljesült](./final-vote-breakdown.png)
