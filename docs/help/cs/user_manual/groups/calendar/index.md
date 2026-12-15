---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: ac7af301ed72b00e
  subscribe: 44ddd66ec4e36a72
  privacy-and-updates: 4e88d5bbf4d62f07
  views: d57e517874ea0efe
  dashboard-calendar: 7308ff6daf8ea135
  external-calendars: f00c72cfe90d1382
title: Kalendář
title_source: d5d0a30b517e3bea
title_generated: 9ed33e5641fdd2d7
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Kalendář skupiny

Karta **Kalendář** soustřeďuje nadcházející události tvé skupiny, termíny hlasování, data revize závěrů a všechny externí kalendáře, které připojí správci skupiny. Otevřením jakékoli položky Loomio přejdeš přímo na danou anketu nebo závěr.

![Kalendář skupiny v zobrazení Měsíc](group_calendar.png)

Kalendář je ve výchozím nastavení vypnutý, aby si skupiny, které ho nepotřebují, zachovaly jednodušší rozhraní. Správci skupiny ho mohou kdykoli zapnout v části **Nastavení → Funkce** (viz [Nastavení skupiny](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Zobrazení kalendáře a vytváření událostí

Na panelu nástrojů můžeš přepínat mezi zobrazeními **Měsíc**, **Týden**, **Den**, **Rok** a **Nadcházející**.

- **Měsíc, Týden a Den** zobrazují časově určené i celodenní položky ve tvém osobním časovém pásmu.
- **Rok** zobrazuje všech 12 měsíců najednou s barevnými tečkami u dnů, které obsahují položky; vyber libovolný měsíc nebo den pro přiblížení.
- **Nadcházející** zobrazuje nadcházející položky chronologicky v seznamu.

![Kalendář skupiny v zobrazení Rok](group_calendar_year.png)

Členové, kteří mohou zakládat ankety, mohou přímo na panelu nástrojů kalendáře vybrat **Vytvořit událost** a naplánovat novou [událost](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Kalendář v přehledu

Pokud patříš alespoň do jedné skupiny se zapnutým Kalendářem, zobrazí se karta **Kalendář** také na tvé stránce **Přehled**. Spojuje události, termíny hlasování, data revize závěrů a připojené externí kalendáře ze všech tvých skupin se zapnutým kalendářem do jednoho zobrazení, označené názvem skupiny.

![Kalendář v přehledu napříč skupinami](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Odběr v kalendářové aplikaci

V kalendáři skupiny vyber **Odebírat** a zkopíruj svůj osobní odkaz na kalendář, který přidáš jako živý odběr do své kalendářové aplikace:

![Odběr kalendáře skupiny](group_calendar_subscribe.png)

- **Kalendář Google:** Na webu vyber **Jiné kalendáře → Pomocí adresy URL** a vlož odkaz.
- **Outlook:** Vyber **Přidat kalendář → Přihlásit se k odběru z webu** a vlož odkaz.
- **Kalendář Apple:** Vyber **Soubor → Nový odběr kalendáře** a vlož odkaz.

Přihlas se k odběru pomocí odkazu, aby se budoucí změny synchronizovaly automaticky. Import staženého souboru `.ics` vytvoří pouze jednorázovou kopii, která se nebude aktualizovat.

Kanál odběru je pouze pro čtení. Jeho položky odkazují zpět do Loomio, kde se můžeš zapojit do diskusí a rozhodnutí. Pro potvrzení účasti na události odpověz na její kalendářovou pozvánku nebo [hlasuj v anketě k události](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Externí kalendáře

Správci skupiny mohou v kalendáři skupiny i v kalendáři na Přehledu zobrazovat události z externích kalendářů (například sdílený Kalendář Google, rezervace komunitního sálu nebo kanály státních svátků) společně s obsahem z Loomio.

Na panelu nástrojů kalendáře vyber **Externí kalendáře**, zadej název a barvu kanálu a vlož odkaz `.ics` začínající `https://` nebo `webcal://`.

![Správa externích kalendářů](group_calendar_external.png)

- Externí kalendáře se na pozadí automaticky obnovují každých 30 minut a správci mohou kdykoli spustit ruční obnovení.
- Adresy URL kanálů často obsahují soukromé tokeny, proto jsou viditelné pouze správcům skupiny. Běžní členové vidí název kalendáře a jeho události.
- Události z externích kalendářů jsou v kalendářovém rozhraní Loomio pouze pro čtení a nikdy se znovu neexportují v odchozím odběrovém kanálu `.ics` tvé skupiny.

<!-- translation-section: privacy-and-updates -->

## Soukromí a aktualizace

Uchovávej svůj osobní odkaz na odběr kalendáře v soukromí: kdokoli s tímto odkazem může číst údaje z kalendáře, které exportuje, včetně tvého poskytovatele kalendáře. Kanál obsahuje pouze položky, ke kterým máš v dané skupině aktuálně přístup, a nezahrnuje e-mailové adresy účastníků, hlasy ani texty diskusí.

Odkaz můžeš kdykoli obnovit v dialogovém okně **Odebírat**. Starý odkaz okamžitě přestane fungovat a bude potřeba se k odběru přihlásit znovu pomocí nového odkazu. Odchod ze skupiny, ztráta přístupu nebo vypnutí Kalendáře zastaví další načítání kanálu; kopie již uložené v mezipaměti tvé kalendářové aplikace tam mohou zůstat, dokud nebudou odstraněny.

Jak často se odebírané kanály obnovují, řídí tvá kalendářová aplikace, takže zobrazení změn může chvíli trvat. Pro časově citlivé aktualizace se nadále spoléhej na pozvánky k událostem a oznámení z Loomio.
