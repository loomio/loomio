---
title: Quórum
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: 76896a36464ef354
  example-scenario: 5a62424af53fba32
title_source: 18ed8b6c5ab90343
title_generated: 87368b7c44ece4c1
---

<!-- translation-section: introduction -->

# Quórum

O quórum é a porcentagem mínima de eleitores aptos a votar que devem participar para que uma enquete seja aprovada. Use esse recurso quando seu processo de decisão exigir um nível mínimo de participação.

Com a [votação ponderada](/en/user_manual/polls/weighted_voting), o quórum usa os pesos dos votos. Por exemplo, Mateo tem peso `2`, Ryan tem peso `1` e Jo tem peso `1`. Se apenas Mateo votar, a participação corresponde à metade do peso total dos votos dos eleitores aptos a votar. Se Ryan também votar, a participação chega a 75 por cento, atingindo um quórum de 60 por cento.

Ao criar uma enquete, escolha **Pelo menos** ou **Mais de** em **Quorum** e informe a porcentagem exigida. Use **Pelo menos** quando atingir a porcentagem exata satisfizer o quórum (por exemplo, 60 por cento ou mais) ou **Mais de** quando a participação precisar ficar estritamente acima da porcentagem (por exemplo, mais de 50 por cento para uma maioria estrita). Deixe a porcentagem em branco quando não houver exigência de quórum.

![A configuração de quórum com um quórum de participação de 60 por cento](./quorum-section.png)

Você também pode definir um quórum em um [modelo de enquete](/en/user_manual/polls/poll_templates/) para que as enquetes criadas a partir desse modelo usem esse quórum por padrão.

Se uma enquete for encerrada sem atingir o quórum, o Loomio mostra que o quórum não foi atingido. A enquete não é prorrogada nem cancelada automaticamente. Um admin da conversa pode reabrir a enquete (se permitido) ou compartilhar uma conclusão explicando o que acontece a seguir.

<!-- translation-section: example-scenario -->

## Exemplo de cenário

O All Hands Sailing Club está votando a alocação de US$ 2.800 da Reserva de Regatas do Clube para o Campeonato Costeiro Regional.

Mateo seleciona **Iniciar uma votação**, escolhe um modelo de proposta, preenche o título, os detalhes e as opções, informa **60** com **Pelo menos** em **Quorum**, convida os cinco membros do comitê responsáveis pelo financiamento das regatas em **Gerenciar eleitores** e define os horários de votação em **Abertura e encerramento**.

Mateo e Ryan concordam. O gráfico é atualizado, mas a participação de dois dos cinco eleitores aptos a votar corresponde a apenas 40 por cento, então o quórum ainda não foi atingido.

![Dois dos cinco votos registrados e o quórum ainda não atingido](pie-chart-40.png)

Jo então concorda. Três dos cinco eleitores aptos a votar participaram, atingindo o quórum de 60 por cento. A exigência agora aparece com uma marca de seleção verde. Mateo pode encerrar a enquete antecipadamente ou aguardar os demais eleitores.

![Três dos cinco votos registrados e o quórum de 60 por cento atingido](pie-chart-60.png)
