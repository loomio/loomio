---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 4ebf7355b4462a98
  example-scenario: 59b8a103f52635e8
title: Kvorums
title_source: 18ed8b6c5ab90343
title_generated: 424e60611df6ddd0
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Kvorums

Kvorums ir minimālais balsstiesīgo balsotāju īpatsvars procentos, kuriem jāpiedalās, lai aptauja būtu derīga. Izmanto to, ja tavs lēmumu pieņemšanas process prasa minimālu dalības līmeni.

Izmantojot [svērto balsošanu](/en/user_manual/polls/weighted_voting), kvorums izmanto balsu svaru. Piemēram, Mateo ir svars `2`, Raienam ir svars `1` un Džo ir svars `1`. Ja balso tikai Mateo, ir piedalījusies puse no kopējā balsstiesīgā balss svara. Ja balso arī Raiens, dalība sasniedz 75 procentus, izpildot 60 procentu kvorumu.

Veidojot aptauju, atver **Vairāk iestatījumu** un ievadi nepieciešamo procentu laukā **Kvorums**. Atstāj lauku tukšu, ja kvorums nav nepieciešams.

![Kvoruma iestatījums ar 60 procentu dalības kvorumu](./quorum-section.png)

Kvorumu vari iestatīt arī [aptaujas veidnē](/en/user_manual/polls/poll_templates/), lai no šīs veidnes izveidotās aptaujas to izmantotu pēc noklusējuma.

Ja aptauja tiek slēgta, nesasniedzot kvorumu, Loomio parāda, ka kvorums netika sasniegts. Aptauja netiek automātiski pagarināta vai atcelta — pavediena administrators var atvērt aptauju no jauna (ja tas ir atļauts) vai kopīgot secinājumu, paskaidrojot, kas notiks tālāk.

<!-- translation-section: example-scenario -->

## Piemēra scenārijs

All Hands Sailing Club balso par 2800 $ no kluba regates rezerves reģionālajam piekrastes čempionātam.

Mateo atlasa **Sākt balsošanu**, izvēlas priekšlikuma veidni, aizpilda nosaukumu, detaļas, variantus un ilgumu un ierobežo balsošanu pieciem komitejas dalībniekiem, kuri ir atbildīgi par regates finansējumu. Tā kā klubs rezerves tēriņiem pieprasa 60 procentu dalību, Mateo sadaļā **Vairāk iestatījumu** laukā **Kvorums** ievada **60** un sāk priekšlikumu.

Mateo un Raiens piekrīt. Diagramma tiek atjaunināta, taču divi no pieciem balsstiesīgajiem balsotājiem ir tikai 40 procentu dalība, tāpēc kvorums vēl nav sasniegts.

![Nodotas divas no piecām balsīm, un kvorums vēl nav sasniegts](pie-chart-40.png)

Pēc tam piekrīt arī Džo. Ir piedalījušies trīs no pieciem balsstiesīgajiem balsotājiem, sasniedzot 60 procentu kvorumu. Pie prasības tagad redzama zaļa atzīme. Mateo var slēgt aptauju priekšlaicīgi vai gaidīt pārējos balsotājus.

![Nodotas trīs no piecām balsīm, un 60 procentu kvorums ir sasniegts](pie-chart-60.png)
