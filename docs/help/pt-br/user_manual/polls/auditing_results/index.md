---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 8ee11c0b25bb17e6
  before-voting-opens: 70c90c374beb7415
  who-can-audit: feee317b9322ba36
  scope-of-audit: 8fd1b20ada7a5026
  auditing-tools: 913123e9195b7663
  checking-eligibility-and-weights: bb8767378c99366f
  reconciling-totals: 81e9e0f943c6d547
  checking-the-vote-count: 22f3dc37a362b9eb
title: Auditoria de resultados de enquetes
title_source: e2e498696f185576
title_generated: 7cf111bae73b22de
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditoria de resultados de enquetes

<!-- seo-description: Como verificar eleitores elegíveis, pesos de voto bloqueados, totais de participação e resultados em enquetes nominais, anônimas, ponderadas e eleições STV no Loomio. -->

Uma auditoria ajuda um grupo, conselho ou escrutinador a verificar se uma votação foi conduzida de forma justa e se o resultado publicado fecha corretamente. No Loomio, uma auditoria responde a quatro perguntas práticas:

- **Elegibilidade:** As pessoas certas estavam na lista de eleitores e alguém foi adicionado após a abertura da votação?
- **Pesos:** Cada eleitor tinha o peso do voto correto e os pesos foram bloqueados assim que a votação começou?
- **Conciliação:** Os totais emitidos, votados e não votados (tanto de eleitores quanto de peso do voto) fecham corretamente?
- **Conferência da contagem:** O que você pode verificar por conta própria em uma planilha ou contador STV e o que o Loomio oculta para proteger o anonimato dos eleitores?

O alcance de uma auditoria depende de a enquete ser nominal ou [anônima](/en/user_manual/polls/anonymous_voting), de a [votação ponderada](/en/user_manual/polls/weighted_voting) estar ativada e de a enquete ser uma [Eleição (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Ferramentas de auditoria

A maioria das auditorias usa dois lugares no Loomio — a página **Votos** e as exportações em planilha da enquete — junto com duas exportações opcionais para revisão pré-votação e eleições STV:

- **A página Votos (`View votes`):** Mostra os totais emitidos, votados e que não votaram (incluindo os totais de peso do voto em enquetes ponderadas), lista cada eleitor elegível com quem o convidou e quando ingressou, marca qualquer pessoa adicionada após a abertura da votação (**Adicionado após a abertura**) e permite pesquisar ou filtrar por **Votou** e **Não votou**.
- **Exportações em planilha (`XLSX` e `CSV`):** Disponíveis em **Exportar resultados** em **Ver votos** ou no menu **...** da enquete após o encerramento da votação (ou enquanto os resultados estiverem visíveis em enquetes nominais). Cada arquivo contém três seções ou abas: **Enquete** (configurações, horários de abertura e encerramento, quórum e totais emitidos, votados e não votados), **Opções** (os resultados calculados) e **Votos** (enquetes nominais) ou **Eleitores** (enquetes anônimas encerradas) para que você possa conferir as somas diretamente no Excel ou no Planilhas Google.
- **Exportação da lista de eleitores pré-votação (`XLSX` e `CSV`):** Disponível para admins da enquete em **Exportar lista de eleitores** no menu **...** da enquete em enquetes anônimas ou ponderadas antes de os resultados serem abertos, para que um escrutinador ou segundo administrador possa revisar os eleitores elegíveis e os pesos de voto configurados antes do início da votação. Ela nunca inclui se alguém votou nem quaisquer resultados.
- **Exportação de cédulas BLT (somente Eleição / STV):** Disponível em **Exportar resultados** em **Ver votos** ou no menu **...** da enquete após o encerramento de uma eleição STV. Lista as classificações de candidatos agrupadas sem identidades de eleitores para que qualquer pessoa possa recontar a eleição em uma ferramenta independente de contagem STV.

![Cartão de uma enquete ponderada encerrada com Ver votos e Exportar resultados destacados no menu da enquete](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Quem pode auditar

Qualquer pessoa que possa visualizar os resultados de uma enquete encerrada pode abrir **Ver votos** e baixar sua exportação **XLSX** ou **CSV** (e a exportação **BLT** para eleições STV).

- **Status de participação (quem votou):** Em enquetes anônimas, a informação sobre se cada pessoa votou (`vote_cast`) só é exibida depois que um número suficiente de pessoas distintas participou: pelo menos o quórum da enquete (medido em eleitores), caso contrário pelo menos metade dos eleitores elegíveis, e nunca menos de três eleitores.
- **Pesos de voto individuais:** Em enquetes ponderadas nominais, todas as pessoas que podem ver os votos veem o peso de cada eleitor. Em enquetes ponderadas anônimas encerradas, admins e membros têm o mesmo acesso aos resultados e dados de auditoria: assim que o limite de participação é atingido, todo membro do grupo, eleitor da enquete e admin da enquete vê o peso bloqueado de cada eleitor para que qualquer pessoa possa atuar como escrutinador e verificar as somas ponderadas. Abaixo desse limite, cada eleitor vê apenas o próprio peso. Visitantes que não são membros do grupo nem eleitores em uma enquete pública veem apenas os nomes.
- **Endereços de e-mail:** Exibidos apenas para admins do grupo, para distinguir pessoas com o mesmo nome.

<!-- translation-section: before-voting-opens -->

## Antes da abertura da votação

Para votações formais, comitês ou assembleias gerais anuais, prepare e salve a lista de eleitores antes do início da votação:

1. Crie a enquete e escolha **Salvar como rascunho (abrir depois)** ou agende um horário futuro de abertura na etapa 3 (**Abertura e encerramento**).
2. Abra **Gerenciar eleitores** para verificar os eleitores elegíveis, ajustar qualquer peso do voto individual e confirmar o peso total de voto emitido.
3. Abra o menu **...** da enquete, selecione **Exportar lista de eleitores** e baixe o arquivo **XLSX** ou **CSV** para salvar uma cópia dos eleitores elegíveis e de seus pesos configurados antes do início da votação.
4. Peça a um escrutinador ou a um segundo administrador para revisar a lista exportada e confirmar o peso total de voto emitido.
5. Abra a votação quando a lista estiver acordada.

![Janela Exportar lista de eleitores mostrando as opções de download em XLSX e CSV para revisão pré-votação](pre-vote-voter-roll.png)

Em enquetes anônimas, o anonimato, a votação ponderada, a remoção de eleitores e os pesos de voto existentes são bloqueados permanentemente assim que a votação é aberta. Admins ainda podem adicionar eleitores enquanto a votação estiver aberta e podem exportar a lista de eleitores atual a qualquer momento antes do encerramento; a lista de eleitores antes do encerramento nunca inclui se alguém votou nem quaisquer resultados.

<!-- translation-section: checking-eligibility-and-weights -->

## Verificando elegibilidade e pesos de voto

A verificação da lista de eleitores funciona da mesma maneira em todas as enquetes — nominais ou anônimas, ponderadas ou não ponderadas.

Abra **Ver votos** ou baixe a exportação **XLSX** (ou **CSV**) da enquete encerrada e revise a aba **Votos** (enquetes nominais) ou a aba **Eleitores** (enquetes anônimas):

- Confirme que cada linha corresponde a um eleitor elegível e verifique quem o convidou e quando ele foi adicionado.
- Revise qualquer pessoa marcada como **Adicionado após a abertura** (`added_after_open = TRUE` na exportação) para confirmar que as inclusões tardias eram esperadas.
- Em enquetes ponderadas, confirme o `vote_weight` de cada eleitor. Se você exportou uma lista de eleitores pré-votação antes de a votação abrir, compare-a com a exportação encerrada para confirmar que os pesos dos eleitores existentes não mudaram.

![Página Votos de uma enquete ponderada anônima encerrada mostrando totais emitidos, votados e não votados, Exportar resultados, pesos de voto bloqueados e um selo Adicionado após a abertura](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Conciliando totais emitidos, votados e não votados

A conciliação da participação funciona da mesma maneira em todos os tipos de enquete. Na exportação **XLSX** ou **CSV**, compare a aba **Votos** (ou **Eleitores**) com as linhas de resumo na aba **Enquete**:

- **Contagem de eleitores (todas as enquetes):** Conte as linhas que votaram — linhas com um carimbo de data/hora `cast_at` em enquetes nominais ou `vote_cast = TRUE` em enquetes anônimas encerradas após o limite de participação ser atingido — e as linhas que não votaram. Confirme que elas correspondem a `vote_count_cast` e `vote_count_uncast`, e que `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Pesos de voto (enquetes ponderadas):** Some `vote_weight` para as linhas votadas e não votadas, confirme que correspondem a `vote_weight_cast` e `vote_weight_uncast`, e confirme que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Por exemplo, se três eleitores com pesos `2`, `1` e `1` votarem e um eleitor com peso `2` não votar, a aba de eleitores soma `4` de peso votado e `2` de peso não votado (`6` elegíveis), correspondendo a `vote_weight_cast = 4`, `vote_weight_uncast = 2` e `vote_weight_eligible = 6` na aba **Enquete**.

<!-- translation-section: checking-the-vote-count -->

## Conferindo a contagem de votos

A forma de verificar os totais das opções na aba **Opções** depende de a enquete ser nominal, anônima ou uma Eleição (STV).

### Enquetes nominais (não ponderadas e ponderadas)

Enquetes nominais registram a identidade de cada eleitor junto com suas escolhas, horários e peso do voto na aba **Votos**. Você pode recontar a enquete inteira diretamente em uma planilha: recalcule o total de cada opção a partir das colunas por opção na aba **Votos** (multiplicando cada escolha por `vote_weight` em enquetes ponderadas) e compare seus totais com a aba **Opções**.

### Enquetes anônimas (não ponderadas e ponderadas)

Enquetes anônimas não incluem cédulas individuais nas exportações. Em enquetes anônimas não ponderadas, as cédulas são armazenadas sem identidades de eleitores, horários ou ordem de envio. Em enquetes anônimas ponderadas, o Loomio nunca armazena cédulas ponderadas individuais nem contagens de eleitores por opção — armazenar uma cédula junto a um peso distinto (como `12.375`) ou combinar contagens de eleitores por opção com totais ponderados poderia revelar como eleitores específicos votaram. Em vez disso, cada voto é somado diretamente aos totais ponderados das opções escolhidas no momento do envio.

Em vez de recontar cédulas individuais, concilie a aba **Opções** com o **total votado** da enquete — `vote_count_cast` em enquetes não ponderadas ou `vote_weight_cast` em enquetes ponderadas (comparando com a coluna ponderada `score`):

- **Proposta e Múltipla escolha de escolha única:** A soma dos totais das opções mais **Nenhuma das acima** (`vote_weight_none_of_the_above` em enquetes ponderadas, se ativado) é igual ao total votado.
- **Múltipla escolha com várias opções:** O total de cada opção é no máximo o total votado, e a soma de todas as opções fica entre `choice_count_min × cast total` e `choice_count_max × cast total`.
- **Enquete de distribuição:** A soma de todas as opções é no máximo `points_per_voter × cast total`.
- **Enquete de avaliação:** A pontuação total de cada opção fica entre `score_min × cast total` e `score_max × cast total` (e em enquetes ponderadas, sua média ponderada `average` fica entre `score_min` e `score_max`).
- **Enquete de classificação:** Quando todos os eleitores classificam o mesmo número de opções `n`, a soma de todas as opções é igual a `cast total × n × (n + 1) ÷ 2`.

Continuando o exemplo ponderado acima, se `vote_weight_cast` for `4` em uma Proposta, os votos ponderados entre Concordo, Discordo e Me abstenho na aba **Opções** somarão `4`.

### Enquetes de Eleição (STV)

Enquetes de [Eleição (STV)](/en/user_manual/polls/stv) são sempre não ponderadas e podem ser recontadas de forma independente a partir das cédulas exportadas:

1. Selecione **Exportar resultados** em **Ver votos** ou no menu **...** da enquete e baixe a exportação **BLT**. O arquivo BLT lista classificações de candidatos agrupadas por padrão idêntico com contagens de cédulas, sem identidades de eleitores, IDs de cédulas ou ordem de envio.
2. Confirme que a soma das contagens de cédulas no arquivo BLT é igual a `vote_count_cast` na aba **Enquete**.
3. Carregue o arquivo BLT em uma ferramenta independente de contagem STV configurada com as mesmas vagas, o mesmo método de contagem (STV Escocês ou STV Meek) e a mesma cota (Droop ou Hare) para verificar os candidatos eleitos e as transferências rodada a rodada.

<!-- translation-section: scope-of-audit -->

## O que uma auditoria do Loomio comprova e o que não comprova

Uma auditoria do Loomio permite que admins e membros verifiquem de forma independente:

- quem estava elegível para votar, quem os convidou e se alguém foi adicionado após a abertura;
- os pesos de voto exatos bloqueados para cada eleitor;
- que as contagens de eleitores e os pesos de voto emitidos, votados e não votados conferem;
- que os totais das opções e os cálculos de quórum conferem com a participação votada; e
- para eleições STV, que uma recontagem independente das classificações BLT exportadas produz os mesmos vencedores.

Em enquetes anônimas, o Loomio oferece separação em nível de aplicação entre as identidades dos eleitores e as escolhas enviadas. Ele não fornece provas criptográficas (como recibos verificáveis de ponta a ponta) que protejam contra um operador de servidor com acesso direto ao banco de dados, aos backups ou ao código em execução. Organizações com requisitos legais para verificação criptográfica precisam de um sistema de votação desenvolvido especificamente para esse modelo.
