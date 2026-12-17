---
title: Checklists
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: bba7e74d52ef29ed
  add-a-checklist: 6a1c07b3c2188895
  checklists-views: aef9fdc4a9b0b657
  working-with-items: 11697c661afbb3ce
  intended-limits: deb57678229c0b7d
title_source: 4d03ed9d62c879a9
title_generated: 4d03ed9d62c879a9
---

<!-- translation-section: introduction -->

# Checklists

Os checklists permitem adicionar caixas de seleção interativas em discussões, comentários, enquetes e conclusões, e depois ver itens abertos em um grupo ou atribuídos a você.

Os checklists ficam dentro das suas publicações em vez de em um gerenciador de tarefas separado. O ponto forte deles é manter os próximos passos combinados junto ao contexto em que foram decididos — como atas de reunião, próximos passos na conclusão de uma enquete, listas de preparação de eventos ou o registro de quem se voluntariou para uma ação.

<!-- translation-section: add-a-checklist -->

## Adicionar um checklist

Ao escrever uma discussão, enquete, conclusão ou comentário, expanda a barra de formatação e selecione **Checklist**; depois, digite cada item ao lado da respectiva caixa de seleção.

![](tasklist1.png)

Se você escreve em Markdown, pode criar checklists diretamente usando a sintaxe padrão de caixas de seleção:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mencione um membro do grupo com **@** dentro de um item do checklist para atribuí-lo a essa pessoa. Mencionar alguém envia uma notificação como de costume e adiciona o item à visualização pessoal de **Checklists** dessa pessoa.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Visualizações de Checklists

O Loomio reúne itens de checklist de conversas desbloqueadas em duas visualizações, agrupados pela conversa, enquete ou comentário a que pertencem:

- **Todos os grupos → Checklists** mostra itens de checklist em todos os seus grupos nos quais você recebeu uma **@menção**.
- **Página do grupo → Checklists** mostra itens de checklist de todo o grupo (e opcionalmente de subgrupos), com filtros por status (**A fazer**, **Concluídas**, **Dispensadas** ou **Todos**), pessoa, subgrupo, tag de categoria e busca.

Cada item leva diretamente de volta à publicação de origem para que você possa ler o contexto ao redor. Quando uma conversa é bloqueada, seus itens de checklist saem automaticamente das visualizações ativas de Checklists, mas permanecem intactos na conversa.

Admins do grupo podem ativar ou desativar a aba Checklists em **Configurações → Recursos**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Concluir, dispensar e editar itens

![](taskdone.png)

Os itens de checklist têm três estados, todos armazenados diretamente no conteúdo da publicação:

- **Aberto (`[ ]`):** aparece em **A fazer** e conta para o indicador de itens abertos.
- **Concluído (`[x]`):** selecione a caixa de seleção ao lado de um item ao editar, ao ler a publicação ou na visualização **Checklists**. Selecione novamente para reabrir o item.
- **Dispensado (`[-]`):** selecione **Dispensar** em um item aberto na visualização **Checklists** quando ele não for mais necessário. O item continua visível na publicação como tachado em vez de apagar notas de reunião, e não conta mais como aberto. Selecione **Restaurar** na visualização **Checklists** (ou selecione a caixa dispensada na publicação) para reabri-lo.

### Permissões e histórico

- **Marcar ou dispensar:** Qualquer pessoa que possa editar a publicação — ou qualquer pessoa que recebeu uma **@menção** naquele item do checklist — pode marcá-lo como concluído, reabri-lo ou dispensá-lo. Isso significa que alguém a quem um item foi atribuído no comentário de outro membro pode concluí-lo ou dispensá-lo sem precisar de permissão para editar esse comentário.
- **Editar ou excluir:** Na visualização **Checklists**, selecione **Editar** em um cartão para modificar ou excluir itens do checklist na discussão, enquete ou comentário de origem. O botão **Editar** aparece apenas quando você tem permissão para editar essa publicação.
- **Histórico de revisões:** Como os estados do checklist ficam no conteúdo da publicação, marcar, dispensar, editar ou excluir um item fica registrado no histórico de revisões da publicação.

Os checklists também aparecem em notificações por e-mail (`☐`, `☑`, `⊘`), integrações de chat e exportações em Markdown.

<!-- translation-section: intended-limits -->

## Limites intencionais

Os checklists são intencionalmente leves para que o Loomio continue focado em discussão e tomada de decisão, em vez de se tornar um sistema de gerenciamento de projetos.

- Não há datas de vencimento, e-mails automáticos de lembrete, prioridades, dependências, quadros Kanban ou fluxos de tarefas recorrentes.
- Os checklists funcionam melhor para listas curtas de encaminhamentos concretos ligados a uma conversa ou decisão.
- Se a sua equipe precisa de acompanhamento de projetos ou sprints, mantenha a decisão e a conclusão de alto nível no Loomio e adicione um link para a sua ferramenta dedicada de gerenciamento de projetos. Veja [Integrações](/en/user_manual/integrations) para saber como o Loomio funciona junto com outras ferramentas.
