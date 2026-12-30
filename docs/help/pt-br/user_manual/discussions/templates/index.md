---
title: Modelos de discussão
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
generated:
  introduction: e825802bcd936f98
  how-templates-are-used: 955bb69a36fca66b
  choose-who-is-notified-by-default: c125df0013ee009f
  template-settings: 57f5767a019eeb89
  example-bottle-trial-review: 1dc88b400912d308
  create-a-template: 2fa9efbde1604fd1
  manage-the-template-list: 64f7ae279751c2d4
  share-templates-between-groups: 7ca58085cbc6e17c
  let-members-create-templates: 3dc29c8c82d251ee
  templates-for-non-members: c86a480a0e890115
  related: 11038cb6350e41bc
  save-an-existing-discussion-as-a-template: 33c8fe5705fb6a68
title_source: 5ac608aa42806d13
title_generated: 8c7c97249e5996da
---

<!-- translation-section: introduction -->

# Modelos de discussão

Os modelos de discussão ajudam seu grupo a iniciar discussões da mesma maneira a cada vez. Um modelo pode fornecer um título, contexto, tags e instruções para a pessoa que inicia a discussão. Ele também define configurações padrão, como notificar ou não todo o grupo e quais enquetes sugerir.

Toda nova discussão em um grupo começa a partir de um modelo. Quando alguém seleciona **Iniciar discussão**, o Loomio mostra os modelos do grupo. Até o **Modelo em branco** é um modelo, então seu grupo também pode alterar suas configurações padrão.

Os modelos funcionam bem para processos que seu grupo repete, como revisões de projetos, processos de aconselhamento, preparação de reuniões, decisões de financiamento ou aprovações de documentos. A pessoa que inicia a discussão ainda pode editar tudo antes de iniciá-la.

<!-- translation-section: how-templates-are-used -->

## Como os modelos são usados

1. Um membro seleciona **Iniciar discussão** na página do grupo.
2. O Loomio lista os modelos visíveis do grupo. Cada um mostra seu título e subtítulo.
3. O membro seleciona um modelo. O Loomio abre o formulário de nova discussão, preenchido com os dados do modelo.
4. A ajuda do modelo aparece no topo do formulário como orientação.
5. O membro edita o título, contexto, tags e lista de convidados e, em seguida, seleciona **Iniciar discussão**.

![Lista de modelos de discussão do grupo mostrando o modelo de solicitação de financiamento para regata](list.png)

Alterar um modelo afeta apenas as discussões iniciadas após a alteração. As discussões já iniciadas a partir dele mantêm seu conteúdo e suas configurações.

<!-- translation-section: choose-who-is-notified-by-default -->

## Escolha quem recebe notificações por padrão

A configuração **Convidar** controla quem o formulário de nova discussão convida por padrão. Ela tem duas opções:

- **Todos no grupo**: o grupo aparece no campo **Convidar** do formulário de discussão, e todos os membros recebem uma notificação quando a discussão começa.
- **Nenhum**: o campo **Convidar** começa vazio. Ninguém recebe uma notificação, a menos que o autor adicione pessoas.

Os modelos incluídos no Loomio, inclusive o **Modelo em branco**, usam **Todos no grupo**. Se seu grupo não quiser que toda nova discussão notifique todos os membros, edite os modelos que seu grupo usa e defina **Convidar** como **Nenhum**.

![Formulário de nova discussão preenchido com os dados do modelo de solicitação de financiamento para regata](use.png)

O autor sempre pode alterar a lista de convidados antes de iniciar a discussão. Ele pode remover o grupo para não notificar ninguém ou adicionar pessoas específicas. Essa configuração afeta apenas as notificações. Os membros do grupo ainda podem encontrar e ler a discussão no grupo, independentemente da opção que você escolher.

O grupo só é adicionado à lista de convidados quando o autor tem permissão para notificar todo o grupo. Os admins do grupo e os moderadores sempre podem fazer isso. Os membros podem fazer isso quando [Os membros podem notificar todos no grupo](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group) está ativado.

<!-- translation-section: template-settings -->

## Configurações do modelo

Os admins do grupo e os moderadores podem editar um modelo pelo menu de ações ao lado dele na lista de modelos. O formulário tem estas configurações:

![Formulário de configurações do modelo de discussão para solicitação de financiamento para regata](form.png)

- **Título do modelo**: o nome curto mostrado na lista de modelos.
- **Modelo de legenda**: uma linha explicando quando usar o modelo.
- **Ajuda de modelo**: instruções mostradas no topo do formulário de nova discussão. Use esse campo para explicar o processo e incluir links para recursos. Ele não faz parte da discussão.
- **Grupo**: define se o modelo inicia uma discussão no grupo ou uma discussão direta. Uma discussão direta fica visível apenas para as pessoas convidadas.
- **Título padrão**: um título preenchido em cada nova discussão. O autor pode editá-lo.
- **Título de exemplo**: um exemplo mostrado em um campo de título vazio. Use esse campo quando um título padrão não for adequado para todas as discussões.
- **Tags**: tags aplicadas a cada nova discussão. O autor pode removê-las.
- **Contexto**: o texto inicial da discussão. Use títulos, perguntas ou links para orientar o que as pessoas escrevem.
- **Convidar**: define se todos no grupo são convidados por padrão. Veja [Escolha quem recebe notificações por padrão](#choose-who-is-notified-by-default).
- **Modelos de enquete**: enquetes sugeridas para esse processo. Elas são listadas no formulário de nova discussão. Também aparecem primeiro quando alguém inicia uma enquete na discussão. Elas não começam automaticamente.
- **Só uma enquete por vez**: impede que outra enquete seja iniciada até que a enquete atual seja encerrada. Essa opção fica desmarcada por padrão em novos modelos.
- **Limite de comprimento do comentário**: um limite máximo opcional para o comprimento dos comentários.
- **Só admins podem adicionar anexos**: restringe a adição de novos arquivos e imagens no corpo do texto aos admins do grupo, moderadores e admins da conversa nas discussões iniciadas a partir deste modelo.

Use um título padrão apenas quando ele continuar sendo adequado. Caso contrário, escreva um título de exemplo que incentive o autor a identificar a revisão, o período, o documento ou a decisão em questão.

<!-- translation-section: example-bottle-trial-review -->

## Exemplo: solicitação de financiamento para regata

O All Hands Sailing Club usa um modelo padrão sempre que uma frota solicita financiamento para regata. Seu modelo se chama "Solicitação de financiamento para regata" e tem um título padrão. Ele adiciona a tag "Regata e Financiamento". Seu contexto inclui uma tabela de resumo do orçamento e pede uma verificação de reserva da Tesouraria antes da votação. Ele recomenda uma verificação de opinião seguida de Consentimento.

Isso funciona como modelo porque o objetivo e as evidências permanecem os mesmos em cada ciclo. Apenas as observações e decisões mudam.

<!-- translation-section: create-a-template -->

## Crie um modelo

Os admins do grupo e os moderadores podem selecionar **Novo modelo** na lista de modelos. Escolha um exemplo da galeria do Loomio ou comece com um modelo em branco, depois adapte-o e salve-o.

Você pode pesquisar ou filtrar a galeria. Um exemplo só é adicionado ao seu grupo quando você o salva.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Salve uma discussão existente como modelo

Selecione **Salvar como modelo** no menu de ações abaixo do contexto de uma discussão. O novo modelo mantém o título, o contexto, as tags e as configurações da conversa. Adicione um subtítulo ao modelo, revise o conteúdo e selecione **Salvar modelo**. O modelo salvo aparece na lista de modelos do grupo.

Os admins do grupo e os moderadores podem usar essa ação. Os membros também podem usá-la quando [Os membros podem criar modelos](/en/user_manual/groups/settings/permissions#members-can-create-templates) está ativado. A ação está disponível para discussões em um grupo.

<!-- translation-section: manage-the-template-list -->

## Gerencie a lista de modelos

Quando um grupo é criado, o Loomio adiciona um conjunto de modelos adequado ao tipo de grupo. Apenas **Modelo em branco** e **Discussão prática** ficam visíveis inicialmente. Os outros ficam ocultos, e os admins podem torná-los visíveis.

Os admins do grupo e os moderadores podem usar o menu de ações ao lado de um modelo para:

- editar seu conteúdo e suas configurações;
- ocultá-lo da lista de modelos;
- torná-lo visível a partir de **Modelos ocultos**;
- reorganizar a ordem dos modelos visíveis (apenas admins do grupo);
- exportá-lo como um arquivo JSON; ou
- excluí-lo.

Ocultar um modelo mantém o modelo disponível para uso posterior. Excluir um modelo não exclui as discussões iniciadas a partir dele.

<!-- translation-section: share-templates-between-groups -->

## Compartilhe modelos entre grupos

Selecione **Exportar JSON** no menu de ações de um modelo para baixá-lo como arquivo. Para usá-lo em outro grupo, selecione **Novo modelo** e depois **Importar JSON**. O formulário abre com o conteúdo importado para que você possa revisá-lo antes de salvar.

Os links para modelos de enquete personalizados não são incluídos no arquivo. Exporte e importe esses modelos de enquete separadamente.

<!-- translation-section: let-members-create-templates -->

## Permita que os membros criem modelos

Por padrão, apenas os admins do grupo e os moderadores podem criar e editar modelos. Um admin do grupo pode ativar [Os membros podem criar modelos](/en/user_manual/groups/settings/permissions#members-can-create-templates) em **Configurações do grupo** → **Permissões**.

Quando essa permissão está ativada, os membros podem criar modelos de discussão e de enquete e gerenciar os modelos que criaram. Os admins do grupo e os moderadores podem gerenciar qualquer modelo personalizado no grupo. O modelo de um membro aparece na lista de modelos do grupo assim que é salvo, então combine práticas de nomeação e revisão antes de ativar essa permissão.

<!-- translation-section: templates-for-non-members -->

## Modelos para quem não é membro

Se **Quem não é membro pode iniciar discussões.** estiver ativado, as pessoas de fora do grupo escolhem na mesma lista de modelos. O formulário de discussão dessas pessoas nunca convida o grupo por padrão. Veja [Receba contribuições privadas](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Veja também

- [Modelos de enquete](/en/user_manual/polls/poll_templates)
