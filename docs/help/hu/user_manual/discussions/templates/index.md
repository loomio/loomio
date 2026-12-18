---
title: Beszélgetési sablonok
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: 5eb3a1456e876bfd
  template-settings: d703f649231a8ada
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 223eee427ebb52bb
  manage-the-template-list: 9a4957687be2b34d
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 0cfd990ff48a1a09
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
  save-an-existing-discussion-as-a-template: f858067aab6e4b9b
generated:
  introduction: 7e9723081f24e3e2
  how-templates-are-used: d785610586cd5e83
  choose-who-is-notified-by-default: 1b0e12b9476d1584
  template-settings: 94b155a460eeb067
  example-bottle-trial-review: 2819b142b0ed0133
  create-a-template: 3c66eeee67cfb821
  manage-the-template-list: 59c330c041d44cc6
  share-templates-between-groups: cbf0ef07f239a2bd
  let-members-create-templates: 1758e3b5a9e5c568
  templates-for-non-members: 5508f8208a742556
  related: ddf6006b7540f500
  save-an-existing-discussion-as-a-template: 00f4cc0d074358ea
title_source: 5ac608aa42806d13
title_generated: b1d1b8868cc08b68
---

<!-- translation-section: introduction -->

# Beszélgetési sablonok

A beszélgetési sablonok segítenek a csoportodnak abban, hogy minden alkalommal ugyanúgy indítsatok beszélgetéseket. Egy sablon megadhatja a címet, a leírást, a címkéket és a beszélgetést indító személynek szóló útmutatót. Az alapbeállításokat is meghatározza, például azt, hogy kapjon-e értesítést az egész csoport, és milyen szavazásokat javasoljon a Loomio.

A csoport minden új beszélgetése egy sablonból indul. Amikor valaki a **Beszélgetés indítása** gombot választja, a Loomio megjeleníti a csoport sablonjait. Az **Üres sablon** is sablon, így a csoportod annak alapbeállításait is módosíthatja.

A sablonok jól használhatók a csoportod ismétlődő folyamataihoz, például projektek értékeléséhez, tanácskérési folyamatokhoz, találkozók előkészítéséhez, finanszírozási döntésekhez vagy dokumentumok jóváhagyásához. A beszélgetést indító személy az indítás előtt továbbra is mindent szerkeszthet.

<!-- translation-section: how-templates-are-used -->

## A sablonok használata

1. Egy tag a csoport oldalán kiválasztja a **Beszélgetés indítása** gombot.
2. A Loomio felsorolja a csoport látható sablonjait. Mindegyiknél megjelenik a cím és az alcím.
3. A tag kiválaszt egy sablont. A Loomio megnyitja az új beszélgetés űrlapját, a sablon alapján kitöltve.
4. A sablon súgója útmutatóként megjelenik az űrlap tetején.
5. A tag szerkeszti a címet, a leírást, a címkéket és a meghívottak listáját, majd kiválasztja a **Beszélgetés indítása** gombot.

![A csoport beszélgetési sablonjainak listája, benne a Regatta-finanszírozási kérelem sablonnal](list.png)

Egy sablon módosítása csak a módosítás után indított beszélgetésekre hat. A korábban abból indított beszélgetések megtartják a tartalmukat és a beállításaikat.

<!-- translation-section: choose-who-is-notified-by-default -->

## Válaszd ki, ki kapjon alapértelmezés szerint értesítést

A **Meghív** beállítás határozza meg, hogy az új beszélgetés űrlapja alapértelmezés szerint kiket hív meg. Két lehetőség közül választhatsz:

- **Mindenki a csoportban**: a csoport megjelenik a beszélgetés űrlapjának **Meghív** mezőjében, és a beszélgetés indításakor minden tag értesítést kap.
- **Egyik sem**: a **Meghív** mező kezdetben üres. Senki sem kap értesítést, hacsak a szerző nem ad hozzá embereket.

A Loomio beépített sablonjai, köztük az **Üres sablon**, a **Mindenki a csoportban** beállítást használják. Ha a csoportod nem szeretné, hogy minden új beszélgetésről minden tag értesítést kapjon, szerkeszd a csoport által használt sablonokat, és állítsd a **Meghív** mezőt az **Egyik sem** értékre.

![A Regatta-finanszírozási kérelem sablon alapján előre kitöltött új beszélgetés űrlapja](use.png)

A szerző a beszélgetés indítása előtt mindig módosíthatja a meghívottak listáját. Eltávolíthatja a csoportot, hogy senki se kapjon értesítést, vagy helyette hozzáadhat konkrét személyeket. Ez a beállítás csak az értesítésekre hat. A csoport tagjai bármelyik lehetőséget választod, továbbra is megtalálhatják és elolvashatják a beszélgetést a csoportban.

A csoport csak akkor kerül a meghívottak listájára, ha a szerző jogosult az egész csoport értesítésére. Az adminok ezt mindig megtehetik. A tagok akkor tehetik meg, ha a csoport engedélyei között be van kapcsolva az **A tagok mindenkit értesíthetnek a csoportban** beállítás.

<!-- translation-section: template-settings -->

## A sablon beállításai

A csoport adminjai a sablonlistában a sablon melletti műveleti menüből szerkeszthetik a sablont. Az űrlapon a következő beállítások találhatók:

![A Regatta-finanszírozási kérelem beszélgetési sablonjának beállítási űrlapja](form.png)

- **Sablon címe**: a sablonlistában megjelenő rövid név.
- **Sablon alcíme**: egy sor, amely elmagyarázza, mikor érdemes használni a sablont.
- **Sablon súgó**: az új beszélgetés űrlapjának tetején megjelenő útmutató. Itt magyarázd el a folyamatot, és adj meg hasznos hivatkozásokat. Ez nem része a beszélgetésnek.
- **Csoport**: azt határozza meg, hogy a sablon a csoportban indít-e beszélgetést, vagy közvetlen beszélgetést indít. A közvetlen beszélgetést csak a meghívott személyek láthatják.
- **Alapértelmezett cím**: minden új beszélgetéshez előre kitöltött cím. A szerző szerkesztheti.
- **Példa cím**: az üres címmezőben megjelenő példa. Akkor használd, ha egy alapértelmezett cím nem illene minden beszélgetéshez.
- **Címkék**: minden új beszélgetéshez hozzáadott címkék. A szerző eltávolíthatja őket.
- **Leírás**: a beszélgetés kezdőszövege. Használj címsorokat, kérdéseket vagy hivatkozásokat, hogy segíts az embereknek megfogalmazni a mondanivalójukat.
- **Meghív**: azt határozza meg, hogy alapértelmezés szerint meghívja-e a csoport minden tagját. Lásd: [Válaszd ki, ki kapjon alapértelmezés szerint értesítést](#choose-who-is-notified-by-default).
- **Szavazási sablonok**: az ehhez a folyamathoz javasolt szavazások. Az új beszélgetés űrlapján jelennek meg. Akkor is ezek jelennek meg először, amikor valaki szavazást indít a beszélgetésben. Nem indulnak el automatikusan.
- **Egyszerre csak egy szavazás**: megakadályozza újabb szavazás indítását, amíg az aktuális szavazás le nem zárult. Új sablonoknál alapértelmezés szerint nincs bejelölve.
- **Hozzászóláshossz-korlát**: a hozzászólások választható maximális hossza.
- **Csak adminok adhatnak hozzá mellékletet**: az ebből a sablonból indított beszélgetésekben csak a szál adminjai és a csoport adminjai adhatnak hozzá új fájlokat és szövegbe ágyazott képeket.

Csak akkor használj alapértelmezett címet, ha az minden alkalommal pontos marad. Egyébként írj olyan példacímet, amely arra ösztönzi a szerzőt, hogy nevezze meg az adott értékelést, időszakot, dokumentumot vagy döntést.

<!-- translation-section: example-bottle-trial-review -->

## Példa: regatta-finanszírozási kérelem

Az All Hands Sailing Club egységes sablont használ minden alkalommal, amikor egy flotta regatta-finanszírozást kér. A sablon címe „Regatta-finanszírozási kérelem”, és alapértelmezett címet is megad. Hozzáadja a „Regatta és finanszírozás” címkét. A leírás tartalmaz egy költségvetési összefoglaló táblázatot, és a szavazás előtt kéri a pénztárostól a tartalékok ellenőrzését. Először hangulatfelmérést, majd Beleegyezés típusú szavazást javasol.

Ez azért működik sablonként, mert a cél és az értékelés alapjául szolgáló adatok köre minden ciklusban ugyanaz. Csak a megfigyelések és a döntések változnak.

<!-- translation-section: create-a-template -->

## Hozz létre sablont

A csoport adminjai a sablonlistában kiválaszthatják az **Új sablon** lehetőséget. Válassz egy példát a Loomio galériájából, vagy kezdj egy üres sablonnal, majd alakítsd az igényeidhez, és mentsd el.

A galériában kereshetsz és szűrhetsz. Egy példa csak akkor kerül a csoportodba, amikor elmented.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Ments el egy meglévő beszélgetést sablonként

Válaszd ki a **Mentés sablonként** lehetőséget a beszélgetés leírása alatti műveleti menüből. Az új sablon megőrzi a beszélgetés címét, leírását, címkéit és a szál beállításait. Adj meg egy alcímet a sablonhoz, ellenőrizd a tartalmát, majd válaszd ki a **Sablon mentése** lehetőséget. Az elmentett sablon megjelenik a csoport sablonlistájában.

Ezt a műveletet a csoport adminjai használhatják. A tagok is használhatják, ha **A tagok sablonokat hozhatnak létre** engedély be van kapcsolva. A művelet a csoportban lévő beszélgetéseknél érhető el.

<!-- translation-section: manage-the-template-list -->

## A sablonlista kezelése

Egy csoport létrehozásakor a Loomio a csoport típusához illő sablonokat ad hozzá. Kezdetben csak az **Üres sablon** és a **Gyakorlati megbeszélés** látható. A többi rejtett, és az adminok megjeleníthetik őket.

A csoport adminjai a sablon melletti műveleti menüben:

- szerkeszthetik a tartalmát és a beállításait;
- elrejthetik a sablonlistából;
- újra megjeleníthetik a **Rejtett sablonok** közül;
- átrendezhetik a látható sablonok sorrendjét;
- exportálhatják JSON-fájlként; vagy
- törölhetik.

Az elrejtett sablon megmarad későbbi használatra. Egy sablon törlése nem törli az abból indított beszélgetéseket.

<!-- translation-section: share-templates-between-groups -->

## Ossz meg sablonokat csoportok között

Válaszd ki a sablon műveleti menüjében a **JSON exportálása** lehetőséget, hogy fájlként letöltsd. Ha egy másik csoportban szeretnéd használni, válaszd ki az **Új sablon**, majd a **JSON importálása** lehetőséget. Az űrlap az importált tartalommal nyílik meg, így mentés előtt átnézheted.

Az egyéni szavazási sablonokra mutató hivatkozások nem kerülnek bele a fájlba. Ezeket a szavazási sablonokat külön exportáld és importáld.

<!-- translation-section: let-members-create-templates -->

## Engedélyezd a tagoknak a sablonok létrehozását

Alapértelmezés szerint csak a csoport adminjai hozhatnak létre és szerkeszthetnek sablonokat. Egy admin bekapcsolhatja az **A tagok sablonokat hozhatnak létre** beállítást a **Csoport beállítások** → **Engedélyek** alatt.

Ha ez be van kapcsolva, a tagok beszélgetési és szavazási sablonokat hozhatnak létre, és szerkeszthetik az általuk létrehozott sablonokat. Az adminok a csoport minden sablonját szerkeszthetik. Egy tag sablonja a mentés után megjelenik a csoport sablonlistájában, ezért az engedély bekapcsolása előtt állapodjatok meg az elnevezés és az ellenőrzés módjában.

<!-- translation-section: templates-for-non-members -->

## Sablonok nem tagok számára

Ha a **Nem tagok is indíthatnak beszélgetéseket** beállítás be van kapcsolva, a csoporton kívüli emberek ugyanabból a sablonlistából választhatnak. A beszélgetési űrlapjuk alapértelmezés szerint soha nem hívja meg a csoportot. Lásd: [Privát beküldések gyűjtése](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Kapcsolódó oldalak

- [Szavazási sablonok](/en/user_manual/polls/poll_templates)
