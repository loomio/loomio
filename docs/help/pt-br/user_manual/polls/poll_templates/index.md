---
title: Modelos de enquetes
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: c2a55b2c0f589e31
  who-can-manage-templates: 2f0ab3bdaf9d093a
  create-a-poll-template: 0fafc6275b6c9153
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: ebecce52dbc94749
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: 23c2535aeeb6fe69
  duration-and-settings: 97c3efd93eddffa0
  manage-the-template-list: 6cf67eb9842fc1b3
  save-a-poll-as-a-template: f7ef585046189deb
  start-a-new-template: 2befd7a648b200f3
  configure-the-template: 3c475f5b34fb061d
  edit-a-default-template: 1b5ee9581264bcc9
generated:
  introduction: 56994e849494cffe
  who-can-manage-templates: 156bfa0d0c5d84ed
  create-a-poll-template: fee35008f18fdd60
  template-title-subtitle-and-help: 89cb319a83033fa1
  voting-method: 5f082b755032af73
  example-title-details-and-tags: 4af49d802094a864
  response-options: 1730af364f50e6bd
  duration-and-settings: 353c384877ef305c
  manage-the-template-list: f86688e5e5ce33bb
  save-a-poll-as-a-template: b36818285e5cfca1
  start-a-new-template: 2be4d6c7a7adfac3
  configure-the-template: 7d05a8391644e340
  edit-a-default-template: 8b4afdcda0fc4d8f
title_source: 114cca246e357304
title_generated: 38127cb43d236492
---

<!-- translation-section: introduction -->

# Modelos de enquetes

Modelos de enquetes são pontos de partida reutilizáveis exibidos quando alguém seleciona **Iniciar uma votação** ou **Nova enquete**. Um modelo combina um método de votação com orientações, opções de resposta e configurações predefinidas.

Use esta página para configurar quais modelos estão disponíveis para um grupo ou criar um modelo para seu próprio processo. Para escolher um modelo para uma votação específica, consulte [Propostas](../proposals/) ou [Enquetes](../proposal_types/). Para facilitar um processo completo de decisão, consulte [Como tomar decisões](/guides/making-decisions/).

Ao iniciar uma votação, escolha um modelo na seção **Propostas** ou **Enquetes**.

O modelo preenche uma introdução, conteúdo de exemplo, opções e configurações. Revise e edite esses elementos para sua decisão antes de iniciar a votação. Editar uma nova votação não altera o modelo.

<!-- translation-section: create-a-poll-template -->

## Crie um modelo de enquete

<!-- translation-section: save-a-poll-as-a-template -->

### Salve como modelo

Para reutilizar uma proposta ou enquete existente, abra seu menu de ações e selecione **Salvar como modelo**.

As datas de votação, os eleitores, os votos, os resultados e a conclusão da enquete não são salvos no modelo.

<!-- translation-section: start-a-new-template -->

### Inicie um novo modelo

Abra a lista de modelos e selecione **Novo modelo**. Comece com um exemplo ou um modelo em branco e escolha o grupo que vai usá-lo.

![A lista de modelos de enquete com o botão Novo modelo em destaque](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Editar um modelo padrão

Para adaptar um modelo padrão como **Consentimento**, abra o menu de ações dele e selecione **Editar modelo**. Essa opção está disponível para admins do grupo. Ao salvar, você cria um modelo personalizado para seu grupo e oculta a versão padrão da lista de modelos dele.

<!-- translation-section: configure-the-template -->

## Configurações do modelo

Dê ao modelo um nome e um subtítulo que descrevam quando usá-lo. Ajuste os outros campos para que o modelo esteja pronto para reutilização e selecione **Salvar modelo**. O modelo aparecerá quando as pessoas iniciarem uma nova proposta ou enquete.

![O formulário do modelo de enquete da moção de financiamento da Regata mostrando título, subtítulo, texto de ajuda e método de votação](poll_template_new.png)

Para enquetes independentes, **Só admins podem adicionar anexos** restringe a adição de novos arquivos e imagens no corpo do texto (inclusive em respostas à enquete e a comentários) aos admins da conversa e aos admins do grupo. Enquetes dentro de uma conversa existente seguem a configuração de anexos dessa conversa. Alterar um modelo afeta apenas enquetes futuras.

<!-- translation-section: template-title-subtitle-and-help -->

### Título, subtítulo e ajuda do modelo

Use o título e o subtítulo para explicar quando escolher o modelo. Inclua orientações sobre o processo, regras de decisão e links para recursos em **Ajuda de modelo**.

<!-- translation-section: voting-method -->

### Método de votação

Escolha o que os participantes precisam expressar e como o resultado deve ser calculado:

- **Proposta**: responder a uma afirmação usando posicionamentos definidos;
- **Múltipla escolha**: selecionar uma ou mais opções;
- **Enquete de horário**: indicar disponibilidade;
- **Confirmação de presença**: agendar um evento e confirmar quem vai participar;
- **Enquete de distribuição**: distribuir uma quantidade limitada de pontos;
- **Enquete de avaliação**: avaliar cada opção em uma escala;
- **Enquete de classificação**: ordenar as opções por preferência; e
- **Eleição**: classificar candidatos em uma eleição por Voto Único Transferível (STV).

Alterar o método de votação muda os campos e o cálculo do resultado disponíveis no modelo.

<!-- translation-section: example-title-details-and-tags -->

### Título, detalhes e tags de exemplo

Use orientações para o título e os detalhes de exemplo quando cada votação precisar de conteúdo diferente. Adicione tags de categoria padrão apenas quando elas se aplicarem a todos os usos do modelo.

<!-- translation-section: response-options -->

### Opções de resposta

Métodos como Proposta e Múltipla escolha permitem configurar opções de resposta. Selecione o ícone de lápis ao lado de uma opção para editar:

- **Nome da opção**: o rótulo curto da resposta;
- **Ícone**: seu marcador visual;
- **Significado**: o que a seleção da opção comunica; e
- **Motivo do prompt**: a pergunta exibida quando alguém explica seu voto.

Defina as opções para que os participantes possam distinguir umas das outras sem precisar adivinhar. Os significados devem corresponder às regras de decisão que seu grupo usa.

<!-- translation-section: duration-and-settings -->

### Duração e configurações

Defina uma duração padrão adequada para a maioria dos usos do modelo. O autor pode alterar o horário de encerramento de uma votação específica.

Use **Quem pode votar?** para escolher qual público fica pré-selecionado na etapa 2 (**Eleitores**) sempre que alguém iniciar uma votação a partir deste modelo: **Todos no grupo**, **Delegados** ou **Somente pessoas selecionadas**. Consulte [Gerenciar eleitores](../manage_voters/).

Outras configurações padrão controlam a visibilidade dos resultados, a votação anônima, a [votação ponderada](../weighted_voting/), a exigência de motivos para os votos, os lembretes, o [quórum](../quorum/), os [requisitos de proporção de votos](../vote_share_requirements/) e o comportamento específico de cada método. Consulte [Configurações de propostas e enquetes](../settings/) para mais detalhes.

<!-- translation-section: manage-the-template-list -->

## Gerencie os modelos

Use o menu de ações ao lado de um modelo para:

- **Editar** seu conteúdo reutilizável e suas configurações padrão;
- **Mover** o modelo para outra posição na lista;
- **Esconder** o modelo das pessoas que iniciam votações; ou
- **Deletar** um modelo personalizado que não é mais necessário.

![A lista de modelos do grupo com o menu de ações da moção de financiamento da Regata aberto](template_manage.png)

Selecione **Mostrar modelos ocultos** para revisar ou restaurar modelos ocultos. Você pode ocultar ou adaptar modelos padrão para seu grupo, mas não pode deletá-los.

Alterar um modelo não modifica as propostas ou enquetes que já foram iniciadas a partir dele.

<!-- translation-section: who-can-manage-templates -->

### Quem pode gerenciar modelos

Os admins do grupo podem criar e gerenciar todos os modelos de enquetes do seu grupo. Eles podem ativar **Os membros podem criar modelos.** em **Configurações do grupo** → **Permissões**. Quando essa opção está ativada, os membros podem criar modelos e gerenciar os modelos que criaram.
