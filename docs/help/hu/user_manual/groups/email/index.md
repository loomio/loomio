---
title: E-mail-cím
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: fd1957bdb871f379
  preventing-unauthorized-emails: 57b5fefdeea263fe
title_source: f2488fd4ef4adbc6
title_generated: '032933089746e946'
---

<!-- translation-section: introduction -->

# A csoport e-mail-címe

Minden Loomio-csoportnak saját e-mail-címe van. Erre a címre küldhetsz vagy továbbíthatsz e-mailt, hogy új szálat indíts a csoportban.

A csoport e-mail-címét a csoport oldalán, a **Beállítások** alatt találod:

![Az e-mail-cím helye a csoport oldalán, a Beállítások alatt](email_email_button.png)

Ha e-mailt küldesz erre a címre, a Loomio új szálat hoz létre. Az e-mail tárgya lesz a szál címe, a szövege lesz a szál leírása, a csatolt fájlok pedig a szálhoz kerülnek.

Az e-mail „Feladó” címe alapján a Loomio azonosítja a feladót a csoport tagjai között, és őt állítja be a szál szerzőjeként.

<!-- translation-section: preventing-unauthorized-emails -->

## Jogosulatlan e-mailek megakadályozása

Hogy csak a csoport tagjai indíthassanak szálakat, a Loomio megköveteli, hogy a beérkező e-mail „Feladó” címe megegyezzen valamelyik csoporttag e-mail-címével.

Ha egy tag ismeretlen címről küld e-mailt, a Loomio visszatartja az e-mailt, és értesíti a csoportadminokat. A csoport **Beérkezett e-mailek** oldalán kattints egy visszatartott e-mailre a kijelöléséhez, majd válaszd az **Érvényesítés** lehetőséget, hogy aliasként hozzáadd a címet az adott taghoz, vagy jelölj ki egy vagy több e-mailt, és válaszd a **Cím letiltása** lehetőséget, hogy elutasítsd az ezekről a címekről érkező további e-maileket.

Az alias hozzáadása után az erről a címről érkező e-mailek azonnal szálakat indítanak.

![Az Érvényesítés és a Cím letiltása gombok egy kijelölt, ismeretlen címről érkező e-mail műveletsávjában](email_unreleased_emails.png)
