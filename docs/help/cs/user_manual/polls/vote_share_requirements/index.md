---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: da418f9f585102e8
  eligible-voters-and-votes-cast: c2431fffde2ef572
  different-vote-share-requirements: 6a7ee48d297ec8b7
  detailed-example: 4cc7c37424ac7c85
  exclude-from-votes-cast: b6d50eca3042c3cb
title: Požadavky na podíl hlasů
title_source: a654891ca817844e
title_generated: 56cb31e94e155413
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Požadavky na podíl hlasů

Nastav u možnosti požadavek na podíl hlasů, pokud návrh ke schválení potřebuje minimální procento podpory nebo nesmí překročit maximální procento nesouhlasu.

Požadavky na podíl hlasů můžeš kombinovat s [kvórem](/en/user_manual/polls/quorum/), aby byla vyžadována dostatečná účast i konkrétní rozložení hlasů.

Ve formuláři návrhu vyber ikonu úprav vedle možnosti.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Oprávnění hlasující a odevzdané hlasy

Procento lze počítat buď z **odevzdaných hlasů**, nebo z **oprávněných hlasujících**, s využitím jednoho ze čtyř porovnání: **Alespoň**, **Více než**, **Nejvýše** nebo **Méně než**.

**Oprávnění hlasující** jsou všichni, kdo mohou o návrhu hlasovat. **Odevzdané hlasy** zahrnují pouze hlasy, které už byly odevzdány.

Požadavek **Alespoň 75 %** oprávněných hlasujících je splněn, když danou možnost zvolí 75 procent nebo více všech oprávněných hlasujících. Požadavek **Více než 50 %** odevzdaných hlasů vyžaduje ostře více než polovinu odevzdaných hlasů, takže přesná shoda 50 na 50 nestačí.

Požadavek založený na odevzdaných hlasech vyhodnocuje pouze odevzdané hlasy, bez ohledu na celkovou účast. Pokud tvůj postup vyžaduje také minimální úroveň účasti, přidej [kvórum](/en/user_manual/polls/quorum/).

Při [váženém hlasování](/en/user_manual/polls/weighted_voting) se v obou případech používají váhy hlasů. **Váha odevzdaných hlasů** porovnává součet vah hlasů pro danou možnost s celkovou váhou všech odevzdaných hlasů. **Váha hlasů oprávněných hlasujících** jej porovnává s celkovou váhou hlasů všech oprávněných hlasujících včetně těch, kdo dosud nehlasovali. Například jeden hlasující s váhou hlasu 70 z celkové váhy 100 všech oprávněných hlasujících může splnit požadavek na 60procentní souhlas počítaný z váhy hlasů oprávněných hlasujících.

<!-- translation-section: exclude-from-votes-cast -->

## Vyloučení možnosti z odevzdaných hlasů

Zaškrtni **Započítat jen do kvóra** u možnosti **Zdržuji se**, pokud vaše pravidla započítávají zdržení se hlasování do účasti a kvóra, aniž by snižovala procento odevzdaných hlasů pro ostatní možnosti.

Například v návrhu s možnostmi **Ano**, **Ne** a **Zdržuji se** znamená vyloučení možnosti **Zdržuji se** z odevzdaných hlasů a nastavení možnosti **Ano** na **Více než 50 %** ze základu **Odevzdané hlasy**, že návrh projde vždy, když více lidí hlasuje **Ano** než **Ne**, bez ohledu na to, kolik lidí zvolí **Zdržuji se**. Každý, kdo hlasuje **Zdržuji se**, se stále započítává do účasti a kvóra.

Možnost vyloučenou z odevzdaných hlasů nelze samotnou vyhodnocovat vůči základu **Odevzdané hlasy** (ani **Váha odevzdaných hlasů**), ale stále ji lze vyhodnocovat vůči základu **Oprávnění hlasující** (nebo **Váha hlasů oprávněných hlasujících**).

<!-- translation-section: different-vote-share-requirements -->

## Různé požadavky na podíl hlasů

Návrh může mít požadavky u více možností. Například:

- Souhlasit musí alespoň 75 procent oprávněných hlasujících.
- Zdržení se hlasování nesmí tvořit více než 30 procent odevzdaných hlasů.
- Hlasy pro možnost Blokuji nesmí tvořit více než 0 procent odevzdaných hlasů.

Nastavení možnosti na **Nejvýše 0 %** se používá běžně. Znamená to, že návrh nemůže být schválen, pokud tuto možnost kdokoli zvolí. Použij toto nastavení u možnosti **Blokuji**, aby jediný blokující hlas zastavil schválení návrhu. Vestavěná šablona **Většina** používá u možnosti **Ano** nastavení **Více než 50 % z odevzdaných hlasů**.

Při váženém hlasování překročí hranici 0 procent pouze blokující hlas s kladnou váhou hlasu. Blokující hlas s váhou `0` nepřidává výsledku žádnou váhu.

Požadavky můžeš přidat také do [šablony ankety](/en/user_manual/polls/poll_templates/), aby je nové návrhy vytvořené z této šablony používaly ve výchozím nastavení.

<!-- translation-section: detailed-example -->

## Podrobný příklad

Jachtařský klub All Hands Sailing Club hlasuje o návrhu na změnu stanov, který stanovuje roční členské příspěvky na rok 2026–27 na 165 USD v běžné sazbě a 75 USD pro studenty a členy ve finanční tísni. Hlasovat může pět členů výboru.

Stanovy klubu vyžadují **60procentní kvórum** (hlasovat musí alespoň tři z pěti členů) a souhlas **alespoň 75 procent odevzdaných hlasů**. Ryan upraví možnost **Souhlasím** v návrhu, zapne u ní požadavek na podíl hlasů a nastaví jej na **Alespoň 75 % odevzdaných hlasů**.

![Možnost Souhlasím vyžadující alespoň 75 procent odevzdaných hlasů, s volbou mezi odevzdanými hlasy a oprávněnými hlasujícími](./agree-vote-option.png)

Ryan také nastaví kvórum na 60 procent. Ryan a Jo hlasují pro možnost Souhlasím. Možnost **Souhlasím** dosáhne 100 procent odevzdaných hlasů – čímž splní 75procentní požadavek na podíl hlasů – ale účast je pouze 40 procent, takže 60procentní kvórum zatím není splněno.

![Dva z pěti lidí hlasují pro možnost Souhlasím, což splňuje 75procentní požadavek na podíl hlasů, ale ne 60procentní kvórum](./first-vote-breakdown.png)

Hannah a Tessa poté hlasují pro možnost Souhlasím, zatímco Liam zvolí Nesouhlasím. Hlasovalo všech pět lidí (100procentní účast, která splňuje 60procentní kvórum) a čtyři z pěti odevzdaných hlasů jsou pro souhlas (80 procent, což překračuje 75procentní požadavek na podíl hlasů), takže se u obou požadavků zobrazí zelené zaškrtnutí.

![Všech pět lidí už hlasovalo a oba požadavky jsou splněny](./final-vote-breakdown.png)
