---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: 7779f170e3f885e6
  example-scenario: 8992724e55c48ce5
title: Kvorums
title_source: 18ed8b6c5ab90343
title_generated: 424e60611df6ddd0
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Kvorums

Kvorums ir minimālais balsstiesīgo balsotāju īpatsvars procentos, kuriem jāpiedalās, lai aptauja būtu derīga. Izmanto to, ja tavs lēmumu pieņemšanas process prasa minimālu dalības līmeni.

Izmantojot [svērto balsošanu](/en/user_manual/polls/weighted_voting), kvorums izmanto balsu svaru. Piemēram, Džeimijam ir svars `2`, Samirai ir svars `1` un Aleksam ir svars `1`. Ja balso tikai Džeimijs, ir piedalījusies puse no kopējā balsstiesīgā balss svara. Ja balso arī Samira, dalība sasniedz 75 procentus, izpildot 60 procentu kvorumu.

Veidojot aptauju, atver **Vairāk iestatījumu** un ievadi nepieciešamo procentu laukā **Kvorums**. Atstāj lauku tukšu, ja kvorums nav nepieciešams.

![Kvoruma iestatījums ar 60 procentu dalības kvorumu](./quorum-section.png)

Kvorumu vari iestatīt arī [aptaujas veidnē](/en/user_manual/polls/poll_templates/), lai no šīs veidnes izveidotās aptaujas to izmantotu pēc noklusējuma.

Ja aptauja tiek slēgta, nesasniedzot kvorumu, Loomio parāda, ka kvorums netika sasniegts. Aptauja netiek automātiski pagarināta vai atcelta — pavediena administrators var atvērt aptauju no jauna (ja tas ir atļauts) vai kopīgot secinājumu, paskaidrojot, kas notiks tālāk.

<!-- translation-section: example-scenario -->

## Piemēra scenārijs

Oatmilk Cooperative apspriež sešu nedēļu atgriežamo pudeļu izmēģinājumu un tai jāapstiprina izmēģinājuma budžets.

Džeimijs atlasa **Sākt balsošanu**, izvēlas priekšlikuma veidni un aizpilda nosaukumu, detaļas, variantus, ilgumu un balsotāju iestatījumus.

![Priekšlikuma nosaukums, detaļas, varianti, ilgums un balsotāju iestatījumi](proposal-options.png)

Džeimijs ierobežo balsošanu pieciem cilvēkiem, kuri ir atbildīgi par izmēģinājuma budžetu. Tā kā kooperatīvs nozīmīgiem lēmumiem pieprasa 60 procentu dalību, Džeimijs laukā **Kvorums** ievada **60** un sāk priekšlikumu.

Pirms kāds ir nobalsojis, rezultātu panelī ir redzams, ka kvorums nav sasniegts.

![Nav nodota neviena balss, un 60 procentu kvorums vēl nav sasniegts](pie-chart-0.png)

Džeimijs piekrīt, bet Samira nepiekrīt. Diagramma tiek atjaunināta, taču divi no pieciem balsstiesīgajiem balsotājiem ir tikai 40 procentu dalība, tāpēc kvorums joprojām nav sasniegts.

![Nodotas divas no piecām balsīm, un kvorums vēl nav sasniegts](pie-chart-40.png)

Pēc tam piekrīt arī Alekss. Ir piedalījušies trīs no pieciem balsstiesīgajiem balsotājiem, sasniedzot 60 procentu kvorumu. Pie prasības tagad redzama zaļa atzīme. Džeimijs var slēgt aptauju priekšlaicīgi vai gaidīt pārējos balsotājus.

![Nodotas trīs no piecām balsīm, un 60 procentu kvorums ir sasniegts](pie-chart-60.png)
