---
title: Szálak indítása e-mailben
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: d97678d1e443d29c
  preventing-unauthorized-emails: 6eb70c457d5ed41f
title_source: 237fd6ba6dc97991
title_generated: 595585e5e484b3bb
---

<!-- translation-section: introduction -->

# Szálak indítása e-mailben

Minden Loomio-csoportnak van egy e-mail-címe, amelyre e-mailt küldhetsz vagy továbbíthatsz új szál indításához.

Nyisd meg a **Beállítások** menüt a csoport oldalán, és válaszd a **Szálak indítása e-mailben** lehetőséget (vagy keresd fel a `/<your-group-handle>/settings/email` oldalt) a cím megtekintéséhez és másolásához.

![A Szálak indítása e-mailben helye a csoport oldalán, a Beállítások alatt](email_email_button.png)

Ha e-mailt küldesz vagy továbbítasz erre a címre, a Loomio új beszélgetési szálat hoz létre a csoportban. Az e-mail tárgya lesz a szál címe, a szövege lesz a szál leírása, a csatolt fájlok pedig bekerülnek a szálba. Ha erre a címre küldesz e-mailt, az mindig beszélgetési szálat indít, nem szavazást.

A Loomio az e-mail „Feladó” címét összeveti a csoport tagjaival, és az adott tagot állítja be a szál szerzőjeként.

A cím módosításához vagy lerövidítéséhez a csoportadmin szerkesztheti a csoport azonosítóját a [Csoportprofil](/en/user_manual/groups/settings/profile#handle) oldalon.

<!-- translation-section: preventing-unauthorized-emails -->

## Jogosulatlan e-mailek megakadályozása

Annak megakadályozására, hogy nem tagok is indíthassanak szálakat, a Loomio megköveteli, hogy a beérkező e-mail „Feladó” címe megegyezzen valamelyik csoporttag e-mail-címével vagy a csoporthoz jóváhagyott álnévvel.

Ha valaki ismeretlen címről küld e-mailt, a Loomio visszatartja az e-mailt, és értesíti a csoportadminokat. A csoport **Beállítások** → **Szálak indítása e-mailben** oldalán a csoportadminok látják a **Kiadatlan e-mailek** és az **Álnevek és figyelmen kívül hagyott címek** részt. Jelölj ki egy visszatartott e-mailt, és válaszd az **Érvényesítés** lehetőséget a kiadásához és ahhoz, hogy a feladó címét álnévként hozzáadd egy csoporttaghoz, vagy jelölj ki egy vagy több e-mailt, és válaszd a **Cím letiltása** lehetőséget az ezekről a címekről érkező későbbi e-mailek elutasításához.

Miután egy álnevet jóváhagytak a csoporthoz, az erről a címről érkező későbbi e-mailek azonnal szálakat indítanak. A csoportadminok bármikor eltávolíthatnak egy álnevet vagy feloldhatják egy cím tiltását ugyanazon az oldalon, az **Álnevek és figyelmen kívül hagyott címek** résznél.

![Az Érvényesítés és a Cím letiltása gombok egy kijelölt, ismeretlen címről érkező e-mail műveletsávjában](email_unreleased_emails.png)
