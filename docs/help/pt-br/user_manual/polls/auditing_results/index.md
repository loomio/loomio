---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 8703333a65e826af
  before-voting-opens: 9f3916ea16295ab8
  who-can-audit: feee317b9322ba36
  named-polls: ea34a89cb6c40ac5
  anonymous-unweighted-polls: 83a55de07bc32436
  anonymous-weighted-polls: 2a9aeaf398d015e5
  stv-elections: df01cd5008a33205
  scope-of-audit: 8fd1b20ada7a5026
  auditing-tools: eca028a3bef15d3e
title: Auditoria de resultados de enquetes
title_source: e2e498696f185576
title_generated: 7cf111bae73b22de
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditoria de resultados de enquetes

<!-- seo-description: Como verificar eleitores elegíveis, pesos de voto bloqueados, totais de participação e resultados em enquetes nominais, anônimas, ponderadas e eleições STV no Loomio. -->

O Loomio oferece a membros e administradores ferramentas integradas para verificar quem estava elegível para votar, confirmar se os totais emitidos, votados e não votados conferem e verificar os resultados publicados.

O alcance de uma auditoria depende de a enquete ser nominal ou [anônima](/en/user_manual/polls/anonymous_voting), de a [votação ponderada](/en/user_manual/polls/weighted_voting) estar ativada e de a enquete ser uma [Eleição (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Ferramentas de auditoria

A maioria das auditorias usa dois lugares no Loomio — a página **Votos** e as exportações em planilha da enquete — junto com duas exportações opcionais para revisão pré-votação e eleições STV:

- **A página Votos (`View votes`):** Mostra os totais emitidos, votados e que não votaram (incluindo os totais de peso do voto em enquetes ponderadas), lista cada eleitor elegível com quem o convidou e quando ingressou, marca qualquer pessoa adicionada após a abertura da votação (**Adicionado após a abertura**) e permite pesquisar ou filtrar por **Votou** e **Não votou**.
- **Exportações em planilha (`XLSX` e `CSV`):** Disponíveis em **Ver votos** ou no menu da enquete após o encerramento da votação (ou enquanto os resultados estiverem visíveis em enquetes nominais). Cada arquivo contém três seções ou abas: **Enquete** (configurações, horários de abertura e encerramento, quórum e totais emitidos, votados e não votados), **Opções** (os resultados calculados) e **Votos** (enquetes nominais) ou **Eleitores** (enquetes anônimas encerradas) para que você possa conferir as somas diretamente no Excel ou no Planilhas Google.
- **Exportação da lista de eleitores pré-votação (`XLSX` e `CSV`):** Disponível para admins da enquete em **Gerenciar eleitores** antes do encerramento da enquete, para que um escrutinador ou segundo administrador possa revisar os eleitores elegíveis e os pesos de voto configurados antes do início da votação. Ela nunca inclui se alguém votou nem quaisquer resultados.
- **Exportação de cédulas BLT (somente Eleição / STV):** Disponível em **Ver votos** ou no menu da enquete após o encerramento de uma eleição STV. Lista as classificações de candidatos agrupadas sem identidades de eleitores para que qualquer pessoa possa recontar a eleição em uma ferramenta independente de contagem STV.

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
2. Abra **Gerenciar eleitores** para verificar os eleitores elegíveis e ajustar qualquer peso do voto individual.
3. Selecione **Exportar lista de eleitores (XLSX)** ou **Exportar lista de eleitores (CSV)** para salvar uma cópia dos eleitores elegíveis e de seus pesos configurados antes do início da votação.
4. Peça a um escrutinador ou a um segundo administrador para revisar a lista exportada e confirmar o peso total de voto emitido.
5. Abra a votação quando a lista estiver acordada.

Em enquetes anônimas, o anonimato, a votação ponderada, a remoção de eleitores e os pesos de voto existentes são bloqueados permanentemente assim que a votação é aberta. Admins ainda podem adicionar eleitores enquanto a votação estiver aberta e podem exportar a lista de eleitores atual a qualquer momento antes do encerramento; a lista de eleitores antes do encerramento nunca inclui se alguém votou nem quaisquer resultados.

<!-- translation-section: named-polls -->

## Auditoria de enquetes nominais

Enquetes nominais registram a identidade de cada eleitor junto com suas escolhas, carimbos de data e hora e peso do voto.

1. Baixe a exportação **XLSX** (ou **CSV**) após o encerramento da enquete.
2. Na aba **Votos**, confirme que cada linha corresponde a um eleitor elegível e verifique seu `vote_weight` (para enquetes ponderadas).
3. Conte as linhas com um carimbo de data e hora `cast_at` e confirme que o total corresponde a `vote_count_cast` na aba **Enquete**. Para enquetes ponderadas, some `vote_weight` das linhas votadas e não votadas e confirme que correspondem a `vote_weight_cast` e `vote_weight_uncast`.
4. Recalcule o total de cada opção diretamente a partir das colunas por opção na aba **Votos** (multiplicando cada escolha por `vote_weight` em enquetes ponderadas) e compare com a aba **Opções**.

<!-- translation-section: anonymous-unweighted-polls -->

## Auditoria de enquetes anônimas não ponderadas

Enquetes anônimas não ponderadas armazenam cédulas desvinculadas, sem identidades de eleitores, carimbos de data e hora ou ordem de envio. As exportações incluem a lista de participação e os totais agregados por opção, sem cédulas individuais.

1. Baixe a exportação **XLSX** (ou **CSV**) após o encerramento da enquete.
2. Na aba **Eleitores**, confirme o eleitorado elegível e verifique se há eleitores marcados com `added_after_open`.
3. Quando o limite de participação for atingido, conte as linhas com `vote_cast = TRUE` e `vote_cast = FALSE` e verifique se elas correspondem a `vote_count_cast`, `vote_count_uncast` e `vote_count_eligible` na aba **Enquete**.
4. Na aba **Opções**, reconcilie os totais das opções com `vote_count_cast`:
   - **Proposta** e **Múltipla escolha de seleção única:** A soma das contagens de votos das opções mais **Nenhuma das acima** (se ativada) é igual a `vote_count_cast`.
   - **Múltipla escolha de seleção múltipla:** A contagem de cada opção é no máximo `vote_count_cast`, e o total de seleções fica dentro dos limites mínimo e máximo de escolhas da enquete multiplicados por `vote_count_cast`.
   - **Enquete de distribuição:** O total de pontos em todas as opções é no máximo `points_per_voter × vote_count_cast`.
   - **Enquete de avaliação:** A pontuação total de cada opção fica entre `score_min × vote_count_cast` e `score_max × vote_count_cast`.
   - **Enquete de classificação:** Quando todos os eleitores classificam o mesmo número de opções `n`, o total de pontos em todas as opções é igual a `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Auditoria de enquetes anônimas ponderadas

Em enquetes anônimas ponderadas, o Loomio nunca armazena cédulas ponderadas individuais nem contagens de eleitores por opção. Armazenar uma cédula junto com um peso distinto (como `12.375`) ou combinar contagens de eleitores por opção com totais ponderados poderia revelar como eleitores específicos votaram. Em vez disso, cada voto é somado diretamente aos totais ponderados das opções escolhidas no momento do envio.

1. Compare a lista de eleitores anterior à abertura (se exportada antes do início da votação) com a aba **Eleitores** na exportação **XLSX** ou **CSV** encerrada para confirmar que os pesos existentes não mudaram e identificar quaisquer eleitores adicionados posteriormente (`added_after_open = TRUE`).
2. Na aba **Eleitores**, verifique tanto a contagem de pessoas quanto as somas de pesos:
   - Conte as linhas com `vote_cast = TRUE` e `vote_cast = FALSE` e compare com `vote_count_cast` e `vote_count_uncast` na aba **Enquete**.
   - Some `vote_weight` onde `vote_cast = TRUE` e confirme que é igual a `vote_weight_cast`.
   - Some `vote_weight` onde `vote_cast = FALSE` e confirme que é igual a `vote_weight_uncast`.
   - Confirme que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Na aba **Opções**, reconcilie a coluna ponderada `score` com `vote_weight_cast`:
   - **Proposta** e **Múltipla escolha de seleção única:** A soma das pontuações ponderadas das opções mais `vote_weight_none_of_the_above` (se ativada) é igual a `vote_weight_cast`.
   - **Múltipla escolha de seleção múltipla:** A pontuação ponderada de cada opção é no máximo `vote_weight_cast`, e a soma das pontuações ponderadas das opções fica dentro de `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Enquete de distribuição:** A soma das pontuações ponderadas das opções é no máximo `points_per_voter × vote_weight_cast`.
   - **Enquete de avaliação:** A média ponderada `average` de cada opção fica entre `score_min` e `score_max`, e sua pontuação ponderada `score` fica entre `score_min × vote_weight_cast` e `score_max × vote_weight_cast`.
   - **Enquete de classificação:** Quando todos os eleitores classificam o mesmo número de opções `n`, a soma das pontuações ponderadas das opções é igual a `vote_weight_cast × n × (n + 1) ÷ 2`.

Por exemplo, se três eleitores com pesos `2`, `1` e `1` votarem em uma Proposta (e um eleitor com peso `2` não votar), a aba **Eleitores** soma `4` de peso votado e `2` de peso não votado (`6` elegíveis), e os votos ponderados da aba **Opções** entre Concordo, Discordo e Me abstenho somam `4`.

<!-- translation-section: stv-elections -->

## Auditoria de enquetes de Eleição (STV)

Enquetes de [Eleição (STV)](/en/user_manual/polls/stv) são sempre não ponderadas e podem ser auditadas em duas etapas: verifique a lista do eleitorado e, em seguida, reconte as cédulas de forma independente.

1. Baixe a exportação **XLSX** (ou **CSV**) e verifique a aba **Eleitores** (ou a aba **Votos** para eleições nominais) para confirmar a elegibilidade e verificar `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Baixe a exportação **BLT** em **Ver votos** ou no menu da enquete. O arquivo BLT lista as classificações de candidatos agrupadas por padrão idêntico com as contagens de cédulas, sem identidades de eleitores, IDs de cédulas ou ordem de envio.
3. Confirme que a soma das contagens de cédulas no arquivo BLT é igual a `vote_count_cast` na aba **Enquete**.
4. Carregue o arquivo BLT em uma ferramenta independente de apuração STV configurada com as mesmas vagas, o mesmo método de contagem (Scottish STV ou Meek STV) e a mesma cota (Droop ou Hare) para verificar os candidatos eleitos e as transferências rodada a rodada.

<!-- translation-section: scope-of-audit -->

## O que uma auditoria do Loomio comprova e o que não comprova

Uma auditoria do Loomio permite que admins e membros verifiquem de forma independente:

- quem estava elegível para votar, quem os convidou e se alguém foi adicionado após a abertura;
- os pesos de voto exatos bloqueados para cada eleitor;
- que as contagens de eleitores e os pesos de voto emitidos, votados e não votados conferem;
- que os totais das opções e os cálculos de quórum conferem com a participação votada; e
- para eleições STV, que uma recontagem independente das classificações BLT exportadas produz os mesmos vencedores.

Em enquetes anônimas, o Loomio oferece separação em nível de aplicação entre as identidades dos eleitores e as escolhas enviadas. Ele não fornece provas criptográficas (como recibos verificáveis de ponta a ponta) que protejam contra um operador de servidor com acesso direto ao banco de dados, aos backups ou ao código em execução. Organizações com requisitos legais para verificação criptográfica precisam de um sistema de votação desenvolvido especificamente para esse modelo.
