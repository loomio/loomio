---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 16977f9bd761517a
  set-members-vote-weights: ef288c67bfcdd26c
  use-weighted-voting-in-a-poll: '092f8a486f1923a7'
  results: d40182a6c2283d61
title: Votação ponderada
title_source: 0b971991dfcacbab
title_generated: 217338839311fe74
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Votação ponderada

A votação ponderada permite que alguns votos contem mais do que outros ao atribuir um peso do voto a cada eleitor. Por exemplo:

- Uma comunidade residencial atribui um voto a cada imóvel. Um membro que representa três imóveis tem um peso do voto de `3`.
- Uma cooperativa de trabalhadores concede o direito de votar após um período definido de participação como membro. Os membros mais recentes recebem um peso do voto de `0`, para que possam participar da discussão e experimentar a votação sem afetar o resultado.
- Uma empresa atribui votos aos acionistas de acordo com sua participação no capital. Uma pessoa que possui 12,5% das ações tem um peso do voto de `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Defina os pesos de voto dos membros

Um admin do grupo pode abrir a aba **Membros** do grupo, selecionar **Ações** e escolher **Editar pesos de voto**. Insira os pesos (`0` ou mais, com até três casas decimais) ao lado de cada membro e selecione **Salvar pesos de voto**. Você pode buscar por nome ou email para encontrar alguém ou selecionar **Defina todos os pesos de voto** para definir o peso do voto padrão para todos no grupo.

![Pesos de voto dos membros do grupo](member-weights.png)

O peso do voto de um membro é copiado para cada enquete quando ele é adicionado. Alterá-lo depois não afeta as enquetes existentes.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Use votação ponderada em uma enquete

No formulário da enquete, selecione **Usar votação ponderada**. Em enquetes nominais, você pode ativar ou desativar a votação ponderada depois que a votação começar (em enquetes anônimas, essa configuração fica bloqueada quando a votação começa). Desativá-la redefine todos os pesos de voto da enquete como `1`, e quaisquer pesos personalizados dessa enquete são perdidos.

Se seu grupo usa votação ponderada em um processo regular, ative **Usar votação ponderada** em um [modelo de enquete](/en/user_manual/polls/poll_templates). As enquetes iniciadas a partir desse modelo usarão votação ponderada por padrão.

![A configuração Usar votação ponderada em uma enquete](poll-setting.png)

A votação ponderada funciona com estes tipos de enquete: [Proposta](/en/user_manual/polls/proposals), [Múltipla escolha](/en/user_manual/polls/choose), [Enquete de distribuição](/en/user_manual/polls/allocate), [Enquete de avaliação](/en/user_manual/polls/score) e [Enquete de classificação](/en/user_manual/polls/rank).

Você pode combinar a votação ponderada com a [votação anônima](/en/user_manual/polls/anonymous_voting) nesses mesmos tipos de enquete. Quando ambas as configurações estiverem ativadas, configure a enquete da seguinte forma:

1. Na etapa 1 (**Detalhes**), ative **Os votos são anônimos** e **Usar votação ponderada**.
2. Na etapa 2 (**Eleitores**), escolha quem vai votar.
3. Na etapa 3 (**Abertura e encerramento**), selecione **Salvar como rascunho (abrir depois)** se precisar ajustar pesos de voto individuais além dos padrões do seu grupo.
4. Abra **Gerenciar eleitores** no rascunho da enquete para ajustar pesos individuais, remover eleitores ou exportar a lista de eleitores para revisão antes do início da votação e, em seguida, selecione **Abrir votação**.

Assim que a votação começa, os pesos de voto ficam bloqueados permanentemente e cada voto é adicionado diretamente aos totais ponderados, em vez de ser armazenado como um voto individual. Os resultados mostram apenas os totais ponderados, sem a contagem de eleitores por opção.

Você ainda pode adicionar eleitores em **Gerenciar eleitores** enquanto uma enquete anônima ponderada estiver aberta. Cada eleitor adicionado após a abertura recebe o peso do voto atual que tem no grupo (ou `1` se não for membro do grupo), e esse peso não pode ser alterado na enquete depois. Se alguém entrar no grupo depois que a votação começar e precisar de um peso personalizado, defina o peso dessa pessoa na página **Membros** do grupo antes de adicioná-la à enquete e deixe desmarcada a opção **Também conceder voto a quem entrar neste grupo depois** para que ela não seja adicionada automaticamente com peso `1`.

Selecione **Gerenciar eleitores** e, em seguida, selecione o peso ao lado do nome de uma pessoa para alterar o peso do voto dela, ou selecione **Defina todos os pesos de voto** para alterar o de todos. Você pode copiar do grupo o peso do voto de cada membro ou atribuir o mesmo valor a todos. Os eleitores que não são membros do grupo recebem um peso de `1`. Em enquetes anônimas ponderadas, os pesos de voto só podem ser alterados antes que a votação comece.

![Eleitores em uma enquete com pesos de voto individuais](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultados

Em enquetes nominais, os resultados mostram os totais sem ponderação e os totais ponderados lado a lado:

- As enquetes dos tipos Proposta e Múltipla escolha mostram **Votos** e **Votos ponderados**.
- As enquetes de distribuição, de avaliação e de classificação mostram **Pontos** e **Pontos ponderados**.

Em enquetes anônimas ponderadas, os resultados mostram apenas os totais e percentuais ponderados, para que a contagem de eleitores por opção não possa ser combinada com os totais ponderados para identificar eleitores individuais. As enquetes de distribuição e de classificação também omitem as médias por opção; as enquetes de avaliação mantêm as médias ponderadas.

O gráfico mostra o resultado ponderado. Selecione o cabeçalho de uma coluna para mostrar os dados dessa coluna no gráfico. Em enquetes nominais, qualquer pessoa que possa ver os votos pode ver o peso do voto de cada eleitor. Em enquetes anônimas ponderadas encerradas, assim que um número suficiente de eleitores distintos tiver participado, todo membro do grupo, eleitor da enquete e admin da enquete vê o peso bloqueado de cada eleitor para que qualquer pessoa possa auditar os totais; abaixo desse limite, cada eleitor vê apenas o próprio peso. Consulte [Auditoria dos resultados de enquetes](/en/user_manual/polls/auditing_results) para saber como verificar os pesos dos votos concedidos, emitidos e não emitidos.

Nas enquetes dos tipos Proposta e Múltipla escolha, **Não votou** mostra o número de eleitores que ainda não votaram em **Votos** e a soma dos pesos dos votos desses eleitores em **Votos ponderados**. Essas colunas e **% do peso dos votos elegíveis** incluem no gráfico quem ainda não votou. **% do peso dos votos emitidos** deixa **Não votou** em branco e exclui essa categoria do gráfico.

Os pesos de voto também se aplicam ao [quórum](/en/user_manual/polls/quorum) e aos [requisitos de proporção de votos](/en/user_manual/polls/vote_share_requirements).

No exemplo abaixo, Mateo vota **Concordar** com peso `2`. Três pessoas votam **Discordo**, com pesos `1`, `0` e `0`. Duas pessoas, com pesos `2` e `1`, ainda não votaram.

Concordo tem um dos quatro votos emitidos, mas dois terços do peso dos votos emitidos. Metade do peso dos votos elegíveis participou, portanto o quórum de 60 por cento não foi atingido.

![Resultado de uma proposta com votos e votos ponderados](weighted-proposal-result.png)
