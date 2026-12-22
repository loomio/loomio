---
title: Requisitos de percentual de votos
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: 20f476845c65dde0
  eligible-voters-and-votes-cast: b1f19f309c2e98e7
  different-vote-share-requirements: f232651ad65ae078
  detailed-example: 1be59662023b978a
  exclude-from-votes-cast: b5571138d7e6b6ad
title_source: a654891ca817844e
title_generated: 4b196ba8657cc416
---

<!-- translation-section: introduction -->

# Requisitos de percentual de votos

Defina um requisito de percentual de votos para uma opção quando uma proposta precisar de um percentual mínimo de apoio, ou precisar ficar abaixo de um percentual máximo de oposição, para ser aprovada.

Você pode combinar requisitos de percentual de votos com um [quórum](/en/user_manual/polls/quorum/) para exigir tanto uma participação suficiente quanto uma distribuição específica dos votos.

No formulário da proposta, selecione o ícone de edição ao lado de uma opção.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Eleitores elegíveis e votos lançados

O percentual pode se basear em **Votos lançados** ou **Eleitores elegíveis**, usando uma das quatro comparações: **Pelo menos**, **Mais de**, **Não mais que** ou **Menos de**.

**Eleitores elegíveis** são todas as pessoas que podem votar na proposta. **Votos lançados** são apenas os votos que foram enviados.

Um requisito de **Pelo menos 75%** dos eleitores elegíveis é atendido quando 75 por cento ou mais de todos os eleitores elegíveis escolhem essa opção. Um requisito de **Mais de 50%** dos votos lançados exige estritamente mais da metade dos votos enviados, portanto um empate exato de 50–50 não é aprovado.

Um requisito baseado nos votos lançados avalia apenas os votos enviados, independentemente da participação total. Adicione um [quórum](/en/user_manual/polls/quorum/) quando seu processo também exigir um nível mínimo de participação.

Com a [votação ponderada](/en/user_manual/polls/weighted_voting), ambas as bases usam os pesos dos votos. **Peso dos votos emitidos** compara o total ponderado da opção com o peso total de todos os votos lançados. **Peso dos votos elegíveis** compara esse total com o peso de todos os eleitores elegíveis, incluindo as pessoas que não votaram. Por exemplo, um eleitor com peso do voto de 70, de um total elegível de 100, pode atender a um requisito de 60 por cento de concordância baseado no peso dos votos elegíveis.

<!-- translation-section: exclude-from-votes-cast -->

## Excluir uma opção dos votos lançados

Marque **Contar apenas para o quórum** em uma opção **Abstenção** quando suas regras contarem as abstenções para a participação e o quórum sem diluir o percentual de votos lançados para outras opções.

Por exemplo, em uma proposta com **Sim**, **Não** e **Abstenção**, excluir **Abstenção** dos votos lançados e definir **Sim** como **Mais de 50% de Votos lançados** significa que a proposta é aprovada sempre que mais pessoas votam **Sim** do que **Não**, independentemente de quantas escolhem **Abstenção**. Quem vota **Abstenção** continua contando para a participação e o quórum.

Uma opção excluída dos votos lançados não pode ser avaliada em relação a **Votos lançados** (ou **Peso dos votos emitidos**), mas ainda pode ser avaliada em relação a **Eleitores elegíveis** (ou **Peso dos votos elegíveis**).

<!-- translation-section: different-vote-share-requirements -->

## Diferentes requisitos de percentual de votos

Uma proposta pode ter requisitos para mais de uma opção. Por exemplo:

- A concordância deve corresponder a pelo menos 75 por cento dos eleitores elegíveis.
- A abstenção deve corresponder a não mais que 30 por cento dos votos lançados.
- O bloqueio deve corresponder a não mais que 0 por cento dos votos lançados.

Definir uma opção como **Não mais que 0%** é uma prática comum. Isso significa que a proposta não pode ser aprovada se alguém escolher essa opção. Use esse requisito em **Bloqueio** para que um único bloqueio impeça a aprovação da proposta. O modelo integrado **Maioria** usa **Mais de 50% de Votos lançados** em **Sim**.

Com a votação ponderada, apenas um bloqueio com peso do voto positivo ultrapassa um requisito de 0 por cento. Um bloqueio com peso `0` não acrescenta peso ao resultado.

Você também pode adicionar requisitos a um [modelo de enquete](/en/user_manual/polls/poll_templates/) para que novas propostas criadas a partir desse modelo os usem por padrão.

<!-- translation-section: detailed-example -->

## Exemplo detalhado

O All Hands Sailing Club está votando uma proposta estatutária para definir a anuidade de 2026–27 em US$ 165 na tarifa padrão e US$ 75 para estudantes e casos de dificuldade financeira. Cinco membros do comitê podem votar.

O estatuto do clube exige um **quórum de 60 por cento** (pelo menos três dos cinco membros votando) e **pelo menos 75 por cento dos votos lançados** em concordância. Ryan edita a opção **Concordar** da proposta, ativa seu requisito de percentual de votos e o define como **Pelo menos 75% dos Votos lançados**.

![A opção Concordo exigindo pelo menos 75 por cento dos votos lançados, mostrando o seletor de Votos lançados e Eleitores elegíveis](./agree-vote-option.png)

Ryan também define um quórum de 60 por cento. Ryan e Jo votam em Concordo. **Concordar** atinge 100 por cento dos votos lançados — superando o requisito de percentual de votos de 75 por cento —, mas a participação é de apenas 40 por cento, então o quórum de 60 por cento ainda não foi atingido.

![Duas das cinco pessoas votaram em Concordo, atendendo ao requisito de percentual de votos de 75 por cento, mas não ao quórum de 60 por cento](./first-vote-breakdown.png)

Hannah e Tessa também votam em Concordo, enquanto Liam vota em Discordo. Todas as cinco pessoas votaram (100 por cento de participação, atingindo o quórum de 60 por cento), e quatro dos cinco votos lançados concordam (80 por cento, superando o requisito de percentual de votos de 75 por cento), então os dois requisitos exibem marcas de verificação verdes.

![Todas as cinco pessoas votaram e os dois requisitos são atendidos](./final-vote-breakdown.png)
