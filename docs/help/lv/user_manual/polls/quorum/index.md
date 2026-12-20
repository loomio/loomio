---
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: 2015d55c790a26b3
  example-scenario: 4a8a1b70c280a571
title: Kvorums
title_source: 18ed8b6c5ab90343
title_generated: 424e60611df6ddd0
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Kvorums

Kvorums ir minimālais balsstiesīgo balsotāju īpatsvars procentos, kuriem jāpiedalās, lai aptauja būtu derīga. Izmanto to, ja tavs lēmumu pieņemšanas process prasa minimālu dalības līmeni.

Izmantojot [svērto balsošanu](/en/user_manual/polls/weighted_voting), kvorums izmanto balsu svaru. Piemēram, Mateo ir svars `2`, Raienam ir svars `1` un Džo ir svars `1`. Ja balso tikai Mateo, ir piedalījusies puse no kopējā balsstiesīgā balss svara. Ja balso arī Raiens, dalība sasniedz 75 procentus, izpildot 60 procentu kvorumu.

Veidojot aptauju, atver **Vairāk iestatījumu**, sadaļā **Kvorums** izvēlies **Vismaz** vai **Vairāk nekā** un ievadi nepieciešamo procentu. Izmanto **Vismaz**, ja precīza procenta sasniegšana izpilda kvorumu (piemēram, 60 procenti vai vairāk), vai **Vairāk nekā**, ja dalībai jābūt stingri virs norādītā procenta (piemēram, vairāk nekā 50 procenti stingram vairākumam). Atstāj procenta lauku tukšu, ja kvorums nav nepieciešams.

![Kvoruma iestatījums ar 60 procentu dalības kvorumu](./quorum-section.png)

Kvorumu vari iestatīt arī [aptaujas veidnē](/en/user_manual/polls/poll_templates/), lai no šīs veidnes izveidotās aptaujas to izmantotu pēc noklusējuma.

Ja aptauja tiek slēgta, nesasniedzot kvorumu, Loomio parāda, ka kvorums netika sasniegts. Aptauja netiek automātiski pagarināta vai atcelta — pavediena administrators var atvērt aptauju no jauna (ja tas ir atļauts) vai kopīgot secinājumu, paskaidrojot, kas notiks tālāk.

<!-- translation-section: example-scenario -->

## Piemēra scenārijs

All Hands Sailing Club balso par 2800 $ no kluba regates rezerves reģionālajam piekrastes čempionātam.

Mateo atlasa **Sākt balsošanu**, izvēlas priekšlikuma veidni, aizpilda nosaukumu, detaļas, variantus un ilgumu, sadaļā **Vairāk iestatījumu** laukā **Kvorums** ievada **60** ar **Vismaz**, sāk priekšlikumu un sadaļā **Pārvaldīt balsotājus** uzaicina piecus komitejas dalībniekus, kuri ir atbildīgi par regates finansējumu.

Mateo un Raiens piekrīt. Diagramma tiek atjaunināta, taču divi no pieciem balsstiesīgajiem balsotājiem ir tikai 40 procentu dalība, tāpēc kvorums vēl nav sasniegts.

![Nodotas divas no piecām balsīm, un kvorums vēl nav sasniegts](pie-chart-40.png)

Pēc tam piekrīt arī Džo. Ir piedalījušies trīs no pieciem balsstiesīgajiem balsotājiem, sasniedzot 60 procentu kvorumu. Pie prasības tagad redzama zaļa atzīme. Mateo var slēgt aptauju priekšlaicīgi vai gaidīt pārējos balsotājus.

![Nodotas trīs no piecām balsīm, un 60 procentu kvorums ir sasniegts](pie-chart-60.png)
