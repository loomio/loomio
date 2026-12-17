---
title: Checklists
source_revision: bcff84cbbb66218abcdfc5cfc1fd59d5f051347c
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: f115b641c3808867
  checklists-views: 1e818eb79103c275
  working-with-items: d74545d03e449a0c
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 7ea99d2f2f64dff5
  add-a-checklist: 955bf844487fc66d
  checklists-views: 1dc14a1f7f061fc3
  working-with-items: a394e43d9ec80762
  intended-limits: 6cdae0d014c02c54
title_source: 4d03ed9d62c879a9
title_generated: 4d03ed9d62c879a9
---

<!-- translation-section: introduction -->

# Checklists

Checklists permitem adicionar caixas de seleção interativas em discussões, comentários, enquetes e conclusões, e depois visualizar itens em aberto em todo o grupo ou atribuídos a você.

Checklists ficam dentro das suas publicações, em vez de em um gerenciador de tarefas separado. Elas funcionam melhor para manter os encaminhamentos combinados junto ao contexto em que foram decididos — como atas de reunião, próximos passos na conclusão de uma enquete, listas de preparação de eventos ou o registro de quem se voluntariou para uma ação.

<!-- translation-section: add-a-checklist -->

## Adicionar uma checklist

Ao escrever uma discussão, enquete, conclusão ou comentário, expanda a barra de ferramentas de formatação, selecione **Checklist** e digite cada item ao lado da caixa de seleção.

Se você escreve em Markdown, pode criar checklists diretamente usando a sintaxe padrão de caixas de seleção:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mencione um membro do grupo com **@** dentro de um item de checklist para atribuí-lo a essa pessoa. Mencionar alguém envia uma notificação normalmente e adiciona o item à visualização pessoal de **Checklists** dessa pessoa.

![Barra de ferramentas do editor destacando Checklist com um item de checklist atribuído sobre a regata](tasklist2.png)

<!-- translation-section: checklists-views -->

## Visualizações de Checklists

O Loomio reúne itens de checklist de conversas desbloqueadas em duas visualizações, agrupados pela conversa, enquete ou comentário a que pertencem:

- **Todos os grupos → Checklists** mostra itens de checklist em todos os seus grupos nos quais você recebeu uma **@menção**.
- **Página do grupo → Checklists** mostra itens de checklist de todo o grupo (e, opcionalmente, de subgrupos), com filtros de status (**A fazer**, **Concluídas**, **Dispensadas** ou **Todos**), pessoa, subgrupo, tag de categoria e busca.

Cada item leva diretamente de volta à publicação de origem para que você possa ler o contexto ao redor. Quando uma conversa é bloqueada, seus itens de checklist saem automaticamente das visualizações ativas de Checklists, mas permanecem intactos na conversa.

Admins do grupo podem ativar ou desativar a aba Checklists em **Configurações → Recursos**.

![Página de Checklists no painel mostrando itens em aberto e concluídos da regata com filtros](task_list.png)

<!-- translation-section: working-with-items -->

## Concluir, dispensar e editar itens

![Contexto de conversa renderizado mostrando um item de checklist concluído e marcado](taskdone.png)

Os itens de checklist têm três estados, todos armazenados diretamente no conteúdo da publicação:

- **Em aberto (`[ ]`):** aparece em **A fazer** e conta para o indicador de itens em aberto.
- **Concluídas (`[x]`):** selecione a caixa de seleção ao lado de um item ao editar, ao ler a publicação ou na visualização **Checklists**. Selecione novamente para reabrir o item.
- **Dispensadas (`[-]`):** selecione **Dispensar** em um item em aberto na visualização **Checklists** quando o item não for mais necessário. O item permanece visível na publicação riscado, em vez de apagar anotações de reunião, e deixa de contar como em aberto. Selecione **Restaurar** na visualização **Checklists** (ou selecione a caixa dispensada na publicação) para reabri-lo.

### Permissões e histórico

- **Marcar ou dispensar:** Qualquer pessoa que possa editar a publicação — ou qualquer pessoa **@mencionada** naquele item de checklist — pode marcá-lo como concluído, reabri-lo ou dispensá-lo. Isso significa que alguém a quem um item foi atribuído no comentário de outro membro pode concluí-lo ou dispensá-lo sem precisar de permissão para editar esse comentário.
- **Editar ou excluir:** Na visualização **Checklists**, selecione **Editar** em um cartão para modificar ou excluir itens de checklist na discussão, enquete ou comentário de origem. O botão **Editar** aparece apenas quando você tem permissão para editar essa publicação.
- **Histórico de revisões:** Como os estados da checklist ficam no conteúdo da publicação, marcar, dispensar, editar ou excluir um item fica registrado no histórico de revisões da publicação.

Checklists também aparecem em notificações por e-mail (`☐`, `☑`, `⊘`), integrações de chat e exportações em Markdown.

<!-- translation-section: intended-limits -->

## Limites intencionais

As checklists são intencionalmente leves para que o Loomio mantenha o foco em discussões e tomadas de decisão, em vez de se tornar um sistema de gestão de projetos.

- Não há datas de vencimento, e-mails automáticos de lembrete, prioridades, dependências, quadros Kanban ou fluxos de tarefas recorrentes.
- Checklists funcionam melhor para listas curtas de encaminhamentos concretos ligados a uma conversa ou decisão.
- Se sua equipe precisa acompanhar projetos ou sprints, mantenha a decisão e a conclusão geral no Loomio e adicione um link para a sua ferramenta dedicada de gestão de projetos. Consulte [Integrações](/en/user_manual/integrations) para ver como o Loomio funciona junto com outras ferramentas.
