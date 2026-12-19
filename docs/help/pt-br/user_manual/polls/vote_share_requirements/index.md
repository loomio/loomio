---
title: Requisitos de percentual de votos
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: 20f476845c65dde0
  eligible-voters-and-votes-cast: b1f19f309c2e98e7
  different-vote-share-requirements: f232651ad65ae078
  detailed-example: d26fa9094f475697
  exclude-from-votes-cast: 65d5acceb0de4db3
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

Marque **Excluir dos votos emitidos** em uma opção de resposta — mais comumente **Abstenção** — quando suas regras contarem as abstenções para a participação e o quórum, mas as deixarem fora do percentual de votos lançados.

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

O estatuto do clube exige que pelo menos 75 por cento dos eleitores elegíveis concordem. Ryan edita a opção **Concordar** da proposta, ativa seu requisito de percentual de votos e o define como **Pelo menos 75% dos Eleitores elegíveis**.

![A opção Concordo exigindo pelo menos 75 por cento dos eleitores elegíveis, mostrando o seletor de Eleitores elegíveis e Votos lançados](./agree-vote-option.png)

Ryan também define um quórum de 60 por cento. Ryan e Jo votam em Concordo. Todos os votos enviados apoiam a proposta, mas representam apenas 40 por cento dos eleitores elegíveis, então nenhum dos requisitos é atendido.

![Duas das cinco pessoas votaram em Concordo e nenhum dos requisitos é atendido](./first-vote-breakdown.png)

Hannah e Tessa também votam em Concordo, enquanto Liam vota em Discordo. Todas as cinco pessoas votaram, atingindo o quórum, e quatro dos cinco eleitores elegíveis concordam. A concordância de 80 por cento supera o requisito de percentual de votos de 75 por cento, então os dois requisitos exibem marcas de verificação verdes.

![Todas as cinco pessoas votaram e os dois requisitos são atendidos](./final-vote-breakdown.png)
