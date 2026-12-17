---
title: Requisitos de percentual de votos
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: 20f476845c65dde0
  eligible-voters-and-votes-cast: c9513a9993cb6937
  different-vote-share-requirements: 25ab431a467f86bb
  detailed-example: d26fa9094f475697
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

O percentual pode se basear em **Votos lançados** ou **Eleitores elegíveis**.

**Eleitores elegíveis** são todas as pessoas que podem votar na proposta. **Votos lançados** são apenas os votos que foram enviados.

Um requisito de 75 por cento de concordância entre os eleitores elegíveis só é atendido quando pelo menos 75 por cento de todos os eleitores elegíveis escolhem essa opção.

Um requisito de 60 por cento de concordância entre os votos lançados é atendido quando 60 por cento dos votos enviados apoiam a opção, independentemente da participação total. Adicione um quórum quando seu processo também exigir um nível mínimo de participação.

Com a [votação ponderada](/en/user_manual/polls/weighted_voting), ambas as bases usam os pesos dos votos. **Peso dos votos emitidos** compara o total ponderado da opção com o peso total de todos os votos lançados. **Peso dos votos elegíveis** compara esse total com o peso de todos os eleitores elegíveis, incluindo as pessoas que não votaram. Por exemplo, um eleitor com peso do voto de 70, de um total elegível de 100, pode atender a um requisito de 60 por cento de concordância baseado no peso dos votos elegíveis.

<!-- translation-section: different-vote-share-requirements -->

## Diferentes requisitos de percentual de votos

Uma proposta pode ter requisitos para mais de uma opção. Por exemplo:

- A concordância deve corresponder a pelo menos 75 por cento dos eleitores elegíveis.
- A abstenção deve corresponder a no máximo 30 por cento dos votos lançados.
- O bloqueio deve corresponder a no máximo 0 por cento dos votos lançados.

Definir uma opção como **No máximo 0%** é uma prática comum. Isso significa que a proposta não pode ser aprovada se alguém escolher essa opção. Use esse requisito em **Bloqueio** para que um único bloqueio impeça a aprovação da proposta.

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
