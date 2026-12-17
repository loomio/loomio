---
title: Exportação de dados
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 4dd2c50e26f0889f
  export-data: 629825373f63436b
  export-group-data-as-csv: ce8e2ad1578e4c76
  export-group-data-as-html: ac3014f8122a5cee
  export-group-data-as-json: a8bbf55d806baecb
  print-thread-to-pdf: 89db8ad3f48c8145
  import-your-group-data-on-another-loomio-server: b69f9d45e7d523d1
  export-members-as-csv: 84fa68711b763fe1
  export-polls-as-csv: b8b140cc660345e3
  export-group-data-as-xlsx: 6a36486f2a658951
  what-group-exports-exclude: de89f371ca778495
  export-individual-poll: 9ec6fb12f24c6ebc
title_source: 29049648f87b87f5
title_generated: cceaafbceacf5faf
---

<!-- translation-section: introduction -->

# Backup ou exportação dos dados do grupo

<!-- seo-description: Exporte membros e enquetes de grupos do Loomio, arquivos completos em XLSX e CSV, arquivos em HTML, backups em JSON e resultados individuais de enquetes. -->

Com a exportação dos dados do grupo, você pode:

- Auditar a lista de membros do seu grupo, funções, cargos, status de delegado e pesos do voto em uma planilha.
- Exportar um registro de decisões de todas as enquetes e conclusões do seu grupo e subgrupos.
- Arquivar ou analisar as conversas, os comentários, as enquetes e os votos do seu grupo como uma pasta de trabalho XLSX, tabelas CSV separadas ou um arquivo HTML.
- Exportar os resultados de uma enquete individual em XLSX, CSV ou BLT.
- [Imprimir ou salvar uma conversa ou enquete em PDF para seus registros.](#print-thread-to-pdf)
- Transferir seu grupo, incluindo seus usuários, conversas, enquetes e arquivos, para outro servidor Loomio.

Você pode usar esse recurso para migrar do serviço de hospedagem do Loomio para um [servidor hospedado por você](https://github.com/loomio/loomio). Se você administra seu próprio servidor e quer migrar para a hospedagem gerenciada do Loomio nos EUA, na União Europeia ou na Austrália, [entre em contato conosco](/contact).

[Entre em contato conosco](/contact) se quiser transferir um grupo de loomio.com para um serviço regional (loomio.eu para a Europa ou loomio.nz para a Austrália e a Nova Zelândia).

<!-- translation-section: export-data -->

## Exportar dados do grupo

Somente um admin do grupo pode exportar os dados do grupo. Abra **Configurações** na página do grupo e selecione **Exportar data do grupo**.

![Ação de exportar dados do grupo na página de configurações da Oatmilk Cooperative](group_export_group_data.png)

O Loomio prepara as exportações do grupo em segundo plano e envia a você um link para download por e-mail quando o arquivo estiver pronto. Os links ficam ativos por uma semana.

| Formato | Saída | Ideal para |
| --- | --- | --- |
| **Membros (CSV)** | Arquivo `.csv` único | Auditar membros, funções, cargos, delegados e pesos do voto antes de uma votação ou assembleia geral |
| **Enquetes (CSV)** | Arquivo `.csv` único | Revisar um registro de decisões de enquetes, contagens de participação, configurações e conclusões |
| **Todos os dados do grupo (XLSX)** | Pasta de trabalho `.xlsx` única (7 abas) | Abrir todas as tabelas do grupo no LibreOffice, Google Sheets, Numbers ou Excel sem descompactar |
| **Todos os dados do grupo (CSV zip)** | `.zip` com um `.csv` por tabela | Analisar o histórico completo do grupo em scripts ou planilhas sem limite de tamanho de célula |
| **HTML** | Arquivo `.html` único | Salvar um arquivo legível no navegador das discussões e enquetes do seu grupo |
| **JSON** | Arquivo `.json` único | Transferir seu grupo para um servidor Loomio hospedado por você ou fazer um backup completo |

<!-- translation-section: export-members-as-csv -->

### Exportar membros como CSV

Selecione **Exportar membros como CSV** para gerar um único arquivo `.csv` listando cada adesão ativa no grupo e em quaisquer subgrupos incluídos, com uma linha de membro por grupo. Quando estiver pronto, o Loomio envia a você um link para download por e-mail válido por uma semana.

Colunas incluídas:

- `Group ID` e `Group name`
- `User ID`, `User name` e `User email`
- `Admin` e `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` e `Accepted at`

Isso é útil ao se preparar para uma eleição ou [votação ponderada](/en/user_manual/polls/weighted_voting) quando você quer verificar o status de delegado, a função e o peso do voto de cada pessoa em uma planilha antes de abrir a enquete.

<!-- translation-section: export-polls-as-csv -->

### Exportar enquetes como CSV

Selecione **Exportar enquetes como CSV** para gerar um único arquivo `.csv` de registro de decisões cobrindo todas as enquetes exportáveis no grupo e em quaisquer subgrupos incluídos. Quando estiver pronto, o Loomio envia a você um link para download por e-mail válido por uma semana.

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

Selecione **Exportar todos os dados do grupo como XLSX** para gerar uma única pasta de trabalho `.xlsx` em segundo plano. Quando estiver pronta, o Loomio envia a você um link para download por e-mail válido por uma semana.

A pasta de trabalho contém sete abas (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` e `Outcomes`) com as mesmas colunas da exportação CSV zip, linhas de cabeçalho congeladas em negrito e células de texto gravadas com segurança para que o texto dos usuários nunca seja avaliado como fórmula. Como o formato XLSX limita células individuais a 32.767 caracteres, publicações muito longas são truncadas em `.xlsx`; use a exportação CSV zip ou JSON quando precisar do texto completo sem truncamento.

<!-- translation-section: export-group-data-as-csv -->

### Exportar todos os dados do grupo como CSV (zip)

Selecione **Exportar todos os dados do grupo como CSV (zip)** para preparar uma exportação em segundo plano. Quando terminar, o Loomio envia a você um link por e-mail (válido por uma semana) para baixar um arquivo `.zip` contendo um arquivo `.csv` separado para cada tabela:

- `groups.csv` — o grupo e os subgrupos incluídos (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — adesões ativas nos grupos incluídos, com as mesmas colunas de **Exportar membros como CSV**
- `discussions.csv` — conversas de discussão mantidas (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); enquetes independentes aparecem em `polls.csv` em vez de aqui
- `comments.csv` — comentários mantidos (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — enquetes exportáveis (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — votos individuais (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — conclusões registradas de enquetes (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` vincula linhas que pertencem à mesma conversa entre `discussions.csv`, `polls.csv` e `comments.csv`. Como cada tabela está em seu próprio arquivo CSV com uma única linha de cabeçalho, você pode abrir qualquer arquivo diretamente no LibreOffice, Google Sheets, Numbers, Excel ou em um script de dados e ordenar ou filtrar sem limpeza manual.

<!-- translation-section: export-group-data-as-html -->

### Exportar dados do grupo como HTML

Selecione **Exportar dados do grupo como HTML** para gerar um único arquivo HTML legível em segundo plano. Quando estiver pronto, o Loomio envia a você um link para download por e-mail válido por uma semana. Você pode abrir o arquivo offline em qualquer navegador web.

<!-- translation-section: export-group-data-as-json -->

### Exportar dados do grupo em JSON

Use JSON para fazer um backup completo ou transferir os dados do seu grupo para um servidor Loomio hospedado por você. O Loomio gera a exportação em segundo plano e envia a você um link para download por e-mail válido por uma semana.

A exportação em JSON inclui:

- O grupo, seus membros e pedidos de adesão
- Conversas, comentários, reações, tags, modelos, notificações e registros relacionados dos grupos incluídos
- Enquetes, opções, votos e conclusões; uma enquete anônima só é incluída depois de encerrada
- Subgrupos dos quais você faz parte
- Subgrupos abertos, fechados e visíveis para o grupo principal quando você exporta o grupo principal como admin desse grupo, mesmo que você não faça parte desses subgrupos
- Referências a arquivos e imagens anexados ao conteúdo incluído

<!-- translation-section: what-group-exports-exclude -->

### O que as exportações do grupo excluem

Para proteger a privacidade dos membros e a integridade da votação, as exportações do grupo (CSV, XLSX, HTML e JSON) não incluem:

- Subgrupos secretos dos quais você não faz parte, incluindo seus membros e conteúdo
- Subgrupos ou registros que foram excluídos ou aguardam exclusão
- Enquetes anônimas que ainda não foram encerradas
- Votos ou conclusões de enquetes abertas configuradas para ocultar os resultados até o encerramento da votação (nas exportações CSV, XLSX e HTML)
- Motivos de voto ocultados
- Conversas diretas e enquetes que não pertencem ao grupo

<!-- translation-section: export-individual-poll -->

## Exportar uma enquete individual

Para exportar resultados detalhados e todos os votos de uma única enquete, abra o menu de ações da enquete (`...`) e selecione **Exportar resultados (XLSX)** ou **Exportar resultados (CSV)**. Qualquer pessoa que possa ver a enquete pode exportá-la assim que os resultados estiverem disponíveis; enquetes configuradas para ocultar os resultados até o encerramento da votação só podem ser exportadas depois de encerradas.

**Exportar resultados (XLSX)** baixa imediatamente uma única pasta de trabalho `.xlsx` com três abas organizadas:

- `Poll` — resumo chave-valor dos metadados da enquete, contagens de participação, contexto do grupo e da conversa, conclusão e URL
- `Options` — classificação de cada opção, contagem de votos, pontuação não ponderada, pontuação ponderada, porcentagens e média
- `Votes` — uma linha por eleitor com `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` e uma coluna por opção da enquete (`cast_at` fica em branco para pessoas que foram convidadas a votar mas não votaram; carimbos de data/hora identificadores e pesos do voto são omitidos em enquetes anônimas)

**Exportar resultados (CSV)** baixa as mesmas três seções (`poll`, `poll_options`, `votes`) em um único arquivo `.csv`.

Para eleições de Voto Único Transferível (STV), você também pode selecionar **Cédulas de exportação (BLT)** no menu de ações da enquete para baixar os padrões de cédulas no formato OpenSTV `.blt` para verificação independente.

<!-- translation-section: print-thread-to-pdf -->

## Imprimir conversa em PDF

Para salvar uma única conversa para seus registros, abra o menu de ações da conversa e selecione **Imprimir**. O Loomio gera uma página HTML com os comentários, enquetes, votos, conclusões e a formatação da conversa. Use a ferramenta de impressão do seu navegador para imprimir a página ou salvá-la como PDF, ou copie o conteúdo para outro documento.

![Ação de imprimir a discussão sobre garrafas retornáveis](discussion_print_discussion.png#width-90)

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
