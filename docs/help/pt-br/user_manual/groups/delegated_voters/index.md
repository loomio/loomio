---
title: Votantes delegados
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/delegated_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 8112fb2a271c7dd6
generated:
  introduction: 8e350df4f6c4598b
title_source: 71bebf9802e7d67d
title_generated: 29ba657b9117d7ae
---

<!-- translation-section: introduction -->

# Eleitores delegados

Use delegados quando todos em um grupo devem compartilhar o mesmo espaço de discussão, mas apenas um conjunto definido de membros — como diretores ou representantes eleitos — deve votar. Isso é mais simples do que manter um subgrupo separado apenas para separar eleitores de pessoas sem direito a voto.

Use um subgrupo privado quando esses membros também precisarem de discussões, arquivos ou uma lista de membros que os demais membros não devem ver.

Somente um admin do grupo pode atribuir ou remover a condição de delegado. Na aba **Membros** da página do seu grupo, selecione um ou mais membros clicando nos avatares deles e escolha **Fazer delegado** (ou **Remover delegado** para remover a designação).

![Ação Fazer delegado na barra de ferramentas de seleção de membros](member_make_delegate.png)

Para tornar os delegados os eleitores padrão de um processo recorrente de decisão, defina **Quem pode votar?** como **Delegados** em um [modelo de enquete](/en/user_manual/polls/poll_templates). Sempre que alguém iniciar uma votação a partir desse modelo, **Delegados de [nome do grupo]** ficará pré-selecionado em **Gerenciar eleitores**.

![Quem pode votar definido como Delegados em um modelo de enquete](poll_invited_people_only.png)

Para qualquer enquete individual, quando **Gerenciar eleitores** abrir após iniciar a enquete, remova o público do grupo pré-selecionado e selecione **Delegados de [nome do grupo]**.

![Opção Delegados de All Hands Sailing Club em Gerenciar eleitores](poll_invite_delegates_group.png)

Para ver todos os delegados de um grupo, abra a aba **Membros** e selecione **Delegados** no menu de filtros.
