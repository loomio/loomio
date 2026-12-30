---
title: Exportação de dados
source_revision: 91c24b9851f6fb6c8fa8c97c0aadb950becc05ca
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 812c7e397f7970b1
  export-data: 7e81f4bf0050bfbf
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 76fbe08863daa5ac
  export-data: f6116147c2a5d4e3
  export-group-data-as-csv: 0e50a6b753b87aea
  export-group-data-as-html: 6aa4b1b7d2c5b5f3
  export-group-data-as-json: e991e3daceecfdfd
  import-your-group-data-on-another-loomio-server: b69f9d45e7d523d1
  export-members-as-csv: 423465ab06d55542
  export-polls-as-csv: 1f9f562147ee92f4
  export-group-data-as-xlsx: fa07d461d3011cd3
  what-group-exports-exclude: 8f0ba8bbfd8606cb
  export-individual-poll: 713b26ff0b3fbbf9
title_source: 29049648f87b87f5
title_generated: cceaafbceacf5faf
---

<!-- translation-section: introduction -->

# Backup ou exportação dos dados do grupo

<!-- seo-description: Exporte membros de grupos do Loomio, enquetes, arquivos completos em XLSX e CSV, arquivos HTML, backups em JSON e resultados de enquetes individuais. -->

Com a exportação dos dados do grupo, você pode:

- Auditar a lista de membros do seu grupo, funções, títulos, status de delegado e pesos dos votos em uma planilha.
- Exportar um registro de decisões de todas as enquetes e conclusões do seu grupo e subgrupos.
- Arquivar ou analisar as conversas, os comentários, as enquetes e os votos do seu grupo como uma pasta de trabalho XLSX, tabelas CSV separadas ou um arquivo HTML.
- Exportar os resultados de uma enquete individual como XLSX, CSV ou BLT.
- [Imprimir ou salvar uma conversa como PDF ou Markdown](/en/user_manual/discussions/using_discussions#print) para seus registros.
- Transferir seu grupo, incluindo seus usuários, conversas, enquetes e arquivos, para outro servidor Loomio.

Você pode usar esse recurso para migrar entre **loomio.com** (o principal serviço hospedado do Loomio, hospedado na Alemanha, na UE), uma instância dedicada do [Private Loomio](/private-host/) na região de sua escolha ou o seu próprio [servidor hospedado por você](https://github.com/loomio/loomio).

Se você administra um servidor próprio e quer migrar para a hospedagem gerenciada do Loomio, ou se sua organização precisa de uma instância dedicada do Private Loomio ou de hospedagem para o Governo da Nova Zelândia em `loomio.nz`, [entre em contato conosco](/contact).

<!-- translation-section: export-data -->

## Exportar dados do grupo

Somente um admin do grupo pode exportar os dados do grupo. Abra **Configurações** na página do grupo e selecione **Exportar data do grupo**.

![Página de exportar dados do grupo mostrando as opções de download em CSV, XLSX, HTML e JSON](group_export_group_data.png)

O Loomio prepara as exportações do grupo em segundo plano e envia a você um link para download por e-mail quando o arquivo estiver pronto. Os links ficam ativos por uma semana.

| Formato | Saída | Melhor para |
| --- | --- | --- |
| **Membros (CSV)** | Arquivo `.csv` único | Auditar membros, funções, títulos, delegados e pesos dos votos antes de uma votação ou assembleia geral |
| **Enquetes (CSV)** | Arquivo `.csv` único | Revisar um registro de decisões de enquetes, contagens de participação, configurações e conclusões |
| **Todos os dados do grupo (XLSX)** | Pasta de trabalho `.xlsx` única (7 abas) | Abrir todas as tabelas do grupo no LibreOffice, Google Sheets, Numbers ou Excel sem descompactar |
| **Todos os dados do grupo (CSV zip)** | `.zip` com um `.csv` por tabela | Analisar o histórico completo do grupo em scripts ou planilhas sem limite de tamanho de célula |
| **HTML** | Arquivo `.html` único | Salvar um arquivo legível no navegador das discussões e enquetes do seu grupo |
| **JSON** | Arquivo `.json` único | Transferir seu grupo para um servidor Loomio hospedado por você ou fazer um backup completo |

<!-- translation-section: export-members-as-csv -->

### Exportar membros como CSV

Selecione **Exportar membros como CSV** para gerar um único arquivo `.csv` listando cada associação ativa no grupo e em quaisquer subgrupos incluídos, com uma linha de membro por grupo. Quando estiver pronto, o Loomio envia a você um link para download válido por uma semana.

Colunas incluídas:

- `Group ID` e `Group name`
- `User ID`, `User name` e `User email`
- `Admin` e `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` e `Accepted at`

Isso é útil ao se preparar para uma eleição ou [votação ponderada](/en/user_manual/polls/weighted_voting) quando você quer verificar o status de delegado, a função e o peso do voto de todos em uma planilha antes de abrir a enquete.

<!-- translation-section: export-polls-as-csv -->

### Exportar enquetes como CSV

Selecione **Exportar enquetes como CSV** para gerar um único registro de decisões `.csv` cobrindo todas as enquetes exportáveis do grupo e de quaisquer subgrupos incluídos. Quando estiver pronto, o Loomio envia a você um link para download válido por uma semana.

Colunas incluídas:

- `ID`, `Key`, `Group ID`, `Group name` e `Topic ID`
- `Title`, `Poll type`, `Author ID` e `Author name`
- `Opened at`, `Closing at` e `Closed at`
- `Vote count cast` e `Vote count eligible`
- `Weighted voting`, `Anonymous` e `Hide results`
- `Outcome statement` e `Poll URL`

Se uma enquete ocultar os resultados até o encerramento da votação e ainda estiver aberta, `Outcome statement` ficará em branco até que a enquete seja encerrada. Enquetes anônimas abertas são omitidas até serem encerradas.

<!-- translation-section: export-group-data-as-xlsx -->

### Exportar todos os dados do grupo como XLSX

Selecione **Exportar todos os dados do grupo como XLSX** para gerar uma única pasta de trabalho `.xlsx` em segundo plano. Quando estiver pronta, o Loomio envia a você um link para download válido por uma semana.

A pasta de trabalho contém sete abas (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` e `Outcomes`) com as mesmas colunas da exportação CSV zip, linhas de cabeçalho congeladas em negrito e células de texto gravadas com segurança para que o texto dos usuários nunca seja avaliado como uma fórmula. Como o formato XLSX limita células individuais a 32.767 caracteres, publicações muito longas são truncadas no `.xlsx`; use a exportação CSV zip ou JSON quando precisar do texto completo sem truncamento.

<!-- translation-section: export-group-data-as-csv -->

### Exportar todos os dados do grupo como CSV (zip)

Selecione **Exportar todos os dados do grupo como CSV (zip)** para preparar uma exportação em segundo plano. Quando terminar, o Loomio envia a você um link (válido por uma semana) para baixar um arquivo `.zip` contendo um arquivo `.csv` separado para cada tabela:

- `groups.csv` — o grupo e os subgrupos incluídos (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — associações ativas nos grupos incluídos, com as mesmas colunas de **Exportar membros como CSV**
- `discussions.csv` — conversas de discussão mantidas (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); enquetes independentes aparecem em `polls.csv` em vez daqui
- `comments.csv` — comentários mantidos (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — enquetes exportáveis (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — votos individuais (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — conclusões de enquetes registradas (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` vincula linhas que pertencem à mesma conversa em `discussions.csv`, `polls.csv` e `comments.csv`. Como cada tabela está em seu próprio arquivo CSV com uma única linha de cabeçalho, você pode abrir qualquer arquivo diretamente no LibreOffice, Google Sheets, Numbers, Excel ou em um script de dados e ordená-lo ou filtrá-lo sem limpeza manual.

<!-- translation-section: export-group-data-as-html -->

### Exportar dados do grupo como HTML

Selecione **Exportar dados do grupo como HTML** para gerar um único arquivo HTML legível em segundo plano. Quando estiver pronto, o Loomio envia a você um link para download válido por uma semana. Você pode abrir o arquivo offline em qualquer navegador web.

<!-- translation-section: export-group-data-as-json -->

### Exportar dados do grupo como JSON

Use JSON para fazer um backup completo ou transferir os dados do seu grupo para um servidor Loomio hospedado por você. O Loomio gera a exportação em segundo plano e envia a você um link para download válido por uma semana.

A exportação em JSON inclui:

- O grupo, seus membros e pedidos de adesão
- Conversas, comentários, reações, tags, modelos, notificações e registros relacionados dos grupos incluídos
- Enquetes, opções, votos e conclusões; uma enquete anônima só é incluída depois de encerrada
- Subgrupos dos quais você faz parte
- Subgrupos abertos, fechados e visíveis para o grupo principal quando você exporta o grupo principal como admin desse grupo, mesmo que você não faça parte desses subgrupos
- Referências a arquivos e imagens anexados ao conteúdo incluído

<!-- translation-section: what-group-exports-exclude -->

### O que as exportações de grupo excluem

Para proteger a privacidade dos membros e a integridade das votações, as exportações de grupo (CSV, XLSX, HTML e JSON) não incluem:

- Subgrupos secretos dos quais você não faz parte, incluindo seus membros e conteúdo
- Subgrupos ou registros que foram excluídos ou estão aguardando exclusão
- Enquetes anônimas que ainda não foram encerradas
- Votos ou conclusões de enquetes abertas configuradas para ocultar resultados até o encerramento da votação (nas exportações CSV, XLSX e HTML)
- Motivos de voto censurados
- Conversas diretas e enquetes que não pertencem ao grupo

<!-- translation-section: export-individual-poll -->

## Exportar uma enquete individual

Para exportar resultados detalhados e cada voto de uma única enquete, abra o menu de ações da enquete (`...`) e selecione **Exportar resultados (XLSX)** ou **Exportar resultados (CSV)**. Qualquer pessoa que possa ver a enquete pode exportá-la assim que os resultados estiverem disponíveis; enquetes configuradas para ocultar resultados até o encerramento da votação só podem ser exportadas após o encerramento.

**Exportar resultados (XLSX)** baixa imediatamente uma única pasta de trabalho `.xlsx` com três abas organizadas:

- `Poll` — resumo em chave-valor dos metadados da enquete, contagens de participação, contexto do grupo e da conversa, conclusão e URL
- `Options` — classificação, contagem de votos, pontuação não ponderada, pontuação ponderada, porcentagens e média de cada opção
- `Votes` — cada linha de eleitor com `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` e uma coluna por opção da enquete (`cast_at` fica em branco para pessoas convidadas a votar que ainda não votaram; carimbos de data/hora identificadores e pesos dos votos são omitidos em enquetes anônimas)

**Exportar resultados (CSV)** baixa as mesmas três seções (`poll`, `poll_options`, `votes`) em um único arquivo `.csv`.

Para eleições de Voto Único Transferível (STV), você também pode selecionar **Cédulas de exportação (BLT)** no menu de ações da enquete para baixar os padrões de cédulas no formato OpenSTV `.blt` para verificação independente.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importar os dados do seu grupo em outro servidor Loomio

Esta seção é para administradores que mantêm um servidor Loomio com hospedagem própria. Para obter instruções de configuração, consulte o [repositório do Loomio](https://github.com/loomio/loomio).

1. Copie o arquivo `.json` para a pasta `import` do contêiner:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Abra o console Rails no contêiner em execução:

```sh
docker exec -ti loomio-app rails console
```

3. Execute o serviço de importação:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
