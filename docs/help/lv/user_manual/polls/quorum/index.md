---
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: 4a40242094da24cb
  example-scenario: 10b4a8e3e903072a
title: Kvorums
title_source: 18ed8b6c5ab90343
title_generated: 424e60611df6ddd0
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Kvorums

Kvorums ir minimālais balsstiesīgo balsotāju īpatsvars procentos, kuriem jāpiedalās, lai aptauja būtu derīga. Izmanto to, ja tavs lēmumu pieņemšanas process prasa minimālu dalības līmeni.

Izmantojot [svērto balsošanu](/en/user_manual/polls/weighted_voting), kvorums izmanto balsu svaru. Piemēram, Mateo ir svars `2`, Raienam ir svars `1` un Džo ir svars `1`. Ja balso tikai Mateo, ir piedalījusies puse no kopējā balsstiesīgā balss svara. Ja balso arī Raiens, dalība sasniedz 75 procentus, izpildot 60 procentu kvorumu.

Veidojot aptauju, sadaļā **Kvorums** izvēlies **Vismaz** vai **Vairāk nekā** un ievadi nepieciešamo procentu. Izmanto **Vismaz**, ja precīza procenta sasniegšana izpilda kvorumu (piemēram, 60 procenti vai vairāk), vai **Vairāk nekā**, ja dalībai jābūt stingri virs norādītā procenta (piemēram, vairāk nekā 50 procenti stingram vairākumam). Atstāj procenta lauku tukšu, ja kvorums nav nepieciešams.

![Kvoruma iestatījums ar 60 procentu dalības kvorumu](./quorum-section.png)

Kvorumu vari iestatīt arī [aptaujas veidnē](/en/user_manual/polls/poll_templates/), lai no šīs veidnes izveidotās aptaujas to izmantotu pēc noklusējuma.

Ja aptauja tiek slēgta, nesasniedzot kvorumu, Loomio parāda, ka kvorums netika sasniegts. Aptauja netiek automātiski pagarināta vai atcelta — pavediena administrators var atvērt aptauju no jauna (ja tas ir atļauts) vai kopīgot secinājumu, paskaidrojot, kas notiks tālāk.

<!-- translation-section: example-scenario -->

## Piemēra scenārijs

All Hands Sailing Club balso par 2800 $ no kluba regates rezerves reģionālajam piekrastes čempionātam.

Mateo atlasa **Sākt balsošanu**, izvēlas priekšlikuma veidni, aizpilda nosaukumu, detaļas un variantus, sadaļā **Kvorums** ievada **60** ar **Vismaz**, sadaļā **Pārvaldīt balsotājus** uzaicina piecus komitejas dalībniekus, kuri ir atbildīgi par regates finansējumu, un sadaļā **Atvēršana un slēgšana** iestata balsošanas laikus.

Mateo un Raiens piekrīt. Diagramma tiek atjaunināta, taču divi no pieciem balsstiesīgajiem balsotājiem ir tikai 40 procentu dalība, tāpēc kvorums vēl nav sasniegts.

![Nodotas divas no piecām balsīm, un kvorums vēl nav sasniegts](pie-chart-40.png)

Pēc tam piekrīt arī Džo. Ir piedalījušies trīs no pieciem balsstiesīgajiem balsotājiem, sasniedzot 60 procentu kvorumu. Pie prasības tagad redzama zaļa atzīme. Mateo var slēgt aptauju priekšlaicīgi vai gaidīt pārējos balsotājus.

![Nodotas trīs no piecām balsīm, un 60 procentu kvorums ir sasniegts](pie-chart-60.png)
