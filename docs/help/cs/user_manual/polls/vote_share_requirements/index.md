---
sections:
  introduction: cbaf41b11886d669
  eligible-voters-and-votes-cast: 1eace7b24593e671
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: bd9380153211ad27
generated:
  introduction: a187d6037ac1ae61
  eligible-voters-and-votes-cast: 0b0928e64e4da69d
  different-vote-share-requirements: 0c87286cf44e3cbe
  detailed-example: 7296aa26094aaa4c
title: Požadavky na podíl hlasů
title_source: a654891ca817844e
title_generated: 56cb31e94e155413
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Požadavky na podíl hlasů

Nastav u možnosti požadavek na podíl hlasů, pokud návrh ke schválení potřebuje minimální procento podpory nebo nesmí překročit maximální procento nesouhlasu.

Požadavky na podíl hlasů můžeš kombinovat s [kvórem](/en/user_manual/polls/quorum/), aby byla vyžadována dostatečná účast i konkrétní rozložení hlasů.

Ve formuláři návrhu vyber ikonu úprav vedle možnosti.

![Ikona úprav vedle možnosti Souhlasím](edit-highlight-on-option.png)

<!-- translation-section: eligible-voters-and-votes-cast -->

## Oprávnění hlasující a odevzdané hlasy

Procento lze počítat buď z **odevzdaných hlasů**, nebo z **oprávněných hlasujících**.

![Volba, zda se požadavek na podíl hlasů počítá z odevzdaných hlasů, nebo z oprávněných hlasujících](./eligible-vs-cast.png)

**Oprávnění hlasující** jsou všichni, kdo mohou o návrhu hlasovat. **Odevzdané hlasy** zahrnují pouze hlasy, které už byly odevzdány.

Požadavek na souhlas 75 procent oprávněných hlasujících je splněn pouze tehdy, když danou možnost zvolí alespoň 75 procent všech oprávněných hlasujících.

Požadavek na souhlas 60 procent odevzdaných hlasů je splněn, když danou možnost podpoří 60 procent odevzdaných hlasů, bez ohledu na celkovou účast. Pokud váš postup vyžaduje také minimální účast, přidej kvórum.

Při [váženém hlasování](/en/user_manual/polls/weighted_voting) se v obou případech používají váhy hlasů. **Váha odevzdaných hlasů** porovnává součet vah hlasů pro danou možnost s celkovou váhou všech odevzdaných hlasů. **Váha hlasů oprávněných hlasujících** jej porovnává s celkovou váhou hlasů všech oprávněných hlasujících včetně těch, kdo dosud nehlasovali. Například jeden hlasující s váhou hlasu 70 z celkové váhy 100 všech oprávněných hlasujících může splnit požadavek na 60procentní souhlas počítaný z váhy hlasů oprávněných hlasujících.

<!-- translation-section: different-vote-share-requirements -->

## Různé požadavky na podíl hlasů

Návrh může mít požadavky u více možností. Například:

- Souhlasit musí alespoň 75 procent oprávněných hlasujících.
- Zdržení se hlasování nesmí tvořit více než 30 procent odevzdaných hlasů.
- Hlasy pro možnost Blokuji nesmí tvořit více než 0 procent odevzdaných hlasů.

Nastavení možnosti na **Nejvýše 0 %** se používá běžně. Znamená to, že návrh nemůže být schválen, pokud tuto možnost kdokoli zvolí. Použij toto nastavení u možnosti **Blokuji**, aby jediný blokující hlas zastavil schválení návrhu.

Při váženém hlasování překročí hranici 0 procent pouze blokující hlas s kladnou váhou hlasu. Blokující hlas s váhou `0` nepřidává výsledku žádnou váhu.

Požadavky můžeš přidat také do [šablony ankety](/en/user_manual/polls/poll_templates/), aby je nové návrhy vytvořené z této šablony používaly ve výchozím nastavení.

<!-- translation-section: detailed-example -->

## Podrobný příklad

Družstvo Oatmilk Cooperative rozhoduje, zda na šest týdnů vyzkouší používání vratných lahví. Hlasovat může pět lidí.

Postup družstva vyžaduje souhlas alespoň 75 procent oprávněných hlasujících. Jamie upraví možnost **Souhlasím** v návrhu, zapne u ní požadavek na podíl hlasů a nastaví jej na **Alespoň 75 % oprávněných hlasujících**.

![Možnost Souhlasím vyžadující alespoň 75 procent oprávněných hlasujících](./agree-vote-option.png)

Jamie také nastaví kvórum na 60 procent. Jamie a Samira hlasují pro možnost Souhlasím. Všechny odevzdané hlasy podporují návrh, ale představují pouze 40 procent oprávněných hlasujících, takže není splněn ani jeden požadavek.

![Dva z pěti lidí hlasují pro možnost Souhlasím a není splněn ani jeden požadavek](./first-vote-breakdown.png)

Alex a Morgan poté hlasují pro možnost Souhlasím, zatímco Taylor zvolí Nesouhlasím. Nyní už hlasovalo všech pět lidí, takže je dosaženo kvóra, a čtyři z pěti oprávněných hlasujících souhlasí. Souhlas 80 procent překračuje požadovaný podíl hlasů 75 procent, takže se u obou požadavků zobrazí zelené zaškrtnutí.

![Všech pět lidí už hlasovalo a oba požadavky jsou splněny](./final-vote-breakdown.png)
