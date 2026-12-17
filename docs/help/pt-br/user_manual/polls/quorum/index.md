---
title: Quórum
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 39d7c8a61679fc2e
  example-scenario: 0a153bb4271d7b84
title_source: 18ed8b6c5ab90343
title_generated: 87368b7c44ece4c1
---

<!-- translation-section: introduction -->

# Quórum

O quórum é a porcentagem mínima de eleitores aptos a votar que devem participar para que uma enquete seja aprovada. Use esse recurso quando seu processo de decisão exigir um nível mínimo de participação.

Com a [votação ponderada](/en/user_manual/polls/weighted_voting), o quórum usa os pesos dos votos. Por exemplo, Mateo tem peso `2`, Ryan tem peso `1` e Jo tem peso `1`. Se apenas Mateo votar, a participação corresponde à metade do peso total dos votos dos eleitores aptos a votar. Se Ryan também votar, a participação chega a 75 por cento, atingindo um quórum de 60 por cento.

Ao criar uma enquete, abra **Mais configurações** e informe a porcentagem exigida em **Quorum**. Deixe o campo em branco quando não houver exigência de quórum.

![A configuração de quórum com um quórum de participação de 60 por cento](./quorum-section.png)

Você também pode definir um quórum em um [modelo de enquete](/en/user_manual/polls/poll_templates/) para que as enquetes criadas a partir desse modelo usem esse quórum por padrão.

Se uma enquete for encerrada sem atingir o quórum, o Loomio mostra que o quórum não foi atingido. A enquete não é prorrogada nem cancelada automaticamente. Um admin da conversa pode reabrir a enquete (se permitido) ou compartilhar uma conclusão explicando o que acontece a seguir.

<!-- translation-section: example-scenario -->

## Exemplo de cenário

O All Hands Sailing Club está votando a alocação de US$ 2.800 da Reserva de Regatas do Clube para o Campeonato Costeiro Regional.

Mateo seleciona **Iniciar uma votação**, escolhe um modelo de proposta, preenche o título, os detalhes, as opções e a duração, e limita a votação aos cinco membros do comitê responsáveis pelo financiamento das regatas. Como o clube exige 60 por cento de participação para gastos da reserva, Mateo informa **60** em **Quorum**, em **Mais configurações**, e inicia a proposta.

Mateo e Ryan concordam. O gráfico é atualizado, mas a participação de dois dos cinco eleitores aptos a votar corresponde a apenas 40 por cento, então o quórum ainda não foi atingido.

![Dois dos cinco votos registrados e o quórum ainda não atingido](pie-chart-40.png)

Jo então concorda. Três dos cinco eleitores aptos a votar participaram, atingindo o quórum de 60 por cento. A exigência agora aparece com uma marca de seleção verde. Mateo pode encerrar a enquete antecipadamente ou aguardar os demais eleitores.

![Três dos cinco votos registrados e o quórum de 60 por cento atingido](pie-chart-60.png)
