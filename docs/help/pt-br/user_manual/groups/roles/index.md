---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: 998deac6b91ea865
  group-admin: db4f6b62de2a2b36
  moderator: 1bf23ac971c8e813
  member: e396d0e630eb07f3
  thread-admin: 3eda6e2bb07ae5bf
  guest: a193afc838bb6c0e
  comparing-roles: d160d38b06a3d2b4
  changing-roles: d47081e8e94fbd83
title: Funções
title_source: c25337055464f8d3
title_generated: af4d667426018737
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Funções do grupo

Os grupos têm três funções de participação: **admin do grupo**, **moderador** e **membro**. Discussões e enquetes individuais também podem envolver **admins da conversa** (que gerenciam uma única conversa) e **convidados** (não membros convidados para uma conversa ou enquete específica). As funções permitem que você compartilhe responsabilidades de facilitação e moderação sem dar a todos controle administrativo total sobre o grupo.

Use [Permissões do grupo](/en/user_manual/groups/settings/permissions) junto com as funções para configurar o que os membros comuns podem fazer e se os moderadores podem gerenciar a participação.

<!-- translation-section: group-admin -->

## Admin do grupo

Admins do grupo têm controle total sobre o grupo: perfil, privacidade, permissões, recursos, assinaturas, funções, remoção de membros, endereços de e-mail do diretório de membros, pesos dos votos, eleitores delegados, subgrupos, integrações de chat, exportação de dados e exclusão do grupo. Admins do grupo principal também gerenciam as tags de categoria da organização.

Admins do grupo também têm todos os recursos de moderador e de admin da conversa em cada conversa e enquete do grupo. Recomendamos ter pelo menos dois admins do grupo para que sempre haja alguém que possa gerenciá-lo.

<!-- translation-section: moderator -->

## Moderador

Moderadores cuidam da facilitação e da moderação do dia a dia em todo o grupo. Eles têm acesso de **admin da conversa** em cada conversa e enquete do grupo e podem sempre iniciar discussões e enquetes, notificar todos no grupo, convidar convidados (quando o plano do grupo oferece suporte a convidados), criar tags ao adicionar tags a itens e criar, editar, ocultar ou excluir modelos personalizados de discussão e de enquete — mesmo quando essas permissões estiverem desativadas para membros.

Moderadores não podem editar configurações do grupo, privacidade, permissões, funções, assinaturas, eleitores delegados, pesos dos votos ou integrações de chat; ver endereços de e-mail de membros; reenviar convites pendentes; exportar ou excluir o grupo; reordenar modelos ou ocultar modelos padrão integrados de enquete; nem renomear, mudar a cor, mesclar ou excluir tags de categoria. Moderadores também não podem criar subgrupos, a menos que [Membros podem criar subgrupos](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) esteja ativado, e moderadores do grupo principal não têm acesso elevado em subgrupos.

Moderadores podem descartar, restaurar ou excluir permanentemente qualquer comentário em uma conversa desbloqueada. Eles podem editar o comentário de outra pessoa apenas quando [Admins podem editar comentários de membros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) estiver ativado.

Em [Quem pode convidar membros e aprovar solicitações](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), admins do grupo também podem permitir que moderadores convidem pessoas, analisem solicitações de entrada, removam membros comuns e cancelem convites pendentes. Somente admins do grupo podem remover admins do grupo ou outros moderadores.

<!-- translation-section: member -->

## Membro

Membros leem, comentam e votam nas conversas e enquetes do grupo. Use [Permissões do grupo](/en/user_manual/groups/settings/permissions) para controlar o que os membros podem criar ou gerenciar, como iniciar discussões, iniciar enquetes, notificar todos no grupo, convidar convidados ou criar tags e modelos.

<!-- translation-section: thread-admin -->

## Admin da conversa

Um **admin da conversa** gerencia uma única discussão ou enquete sem ter uma função válida para todo o grupo. Iniciar uma conversa torna você admin dessa conversa, e admins do grupo, moderadores ou admins atuais da conversa podem promover outros participantes a admin da conversa na lista de membros da conversa.

Admins da conversa podem alterar configurações da conversa, fixar, mover, bloquear, desbloquear ou excluir essa conversa, mover itens entre conversas que administram, remover convidados, gerenciar enquetes na conversa e descartar, restaurar ou excluir permanentemente comentários nela (e editar comentários de outras pessoas quando [Admins podem editar comentários de membros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) estiver ativado).

Se você quiser apenas que alguém facilite uma discussão ou enquete específica em vez de todo o grupo, torne essa pessoa admin da conversa nessa conversa em vez de moderador.

<!-- translation-section: guest -->

## Convidado

Um **convidado** é alguém de fora do grupo que é convidado para uma discussão ou enquete específica — ou que inicia uma discussão quando [Não membros podem iniciar discussões](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) está ativado. Convidar convidados para uma conversa ou enquete do grupo exige um plano com suporte a acesso de convidados e depende de [Membros podem convidar convidados](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Convidados podem ler a conversa (incluindo comentários anteriores), publicar comentários e respostas e votar nas enquetes para as quais foram convidados (incluindo enquetes abertas configuradas para emitir votos para novos membros da conversa). A capacidade de editar ou excluir permanentemente os próprios comentários segue as permissões de comentários do grupo.

Convidados não se tornam membros do grupo, não podem ver outras conversas privadas nem o diretório de membros do grupo e não podem convidar pessoas, notificar todo o grupo, criar tags ou iniciar enquetes (a menos que sejam promovidos a admin da conversa nessa conversa). Admins do grupo, moderadores e admins da conversa podem remover um convidado de uma conversa a qualquer momento. Consulte [Convidando pessoas para uma discussão](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Comparação das funções

| Recurso | Admin do grupo | Moderador | Membro | Convidado |
| --- | --- | --- | --- | --- |
| Editar configurações do grupo, funções, cobrança, pesos dos votos, delegados, integrações de chat ou exportar e excluir o grupo | Sempre | Não | Não | Não |
| Renomear, mudar a cor, mesclar ou excluir tags de categoria | Admin do grupo principal | Não | Não | Não |
| Criar subgrupos | Sempre | Configurável em [Permissões do grupo](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Configurável em [Permissões do grupo](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Não |
| Remover admins do grupo ou moderadores | Sempre | Não | Não | Não |
| Remover membros comuns e cancelar convites pendentes | Sempre | Quando permitido convidar membros | Apenas os próprios convites pendentes | Não |
| Convidar membros e analisar solicitações de entrada | Sempre | Configurável em [Permissões do grupo](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Configurável em [Permissões do grupo](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Não |
| Fixar, mover, bloquear ou excluir conversas, gerenciar enquetes e descartar ou excluir comentários | Sempre | Sempre | Somente admins da conversa (incluindo conversas iniciadas por você) | Somente admins da conversa |
| Editar comentários de outra pessoa | Quando [Admins podem editar comentários de membros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) estiver ativado | Quando [Admins podem editar comentários de membros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) estiver ativado | Somente admins da conversa, quando a configuração estiver ativada | Somente admins da conversa, quando a configuração estiver ativada |
| Iniciar conversas e enquetes, notificar todos no grupo, convidar convidados, criar tags e modelos personalizados | Sempre | Sempre | Configurável em [Permissões do grupo](/en/user_manual/groups/settings/permissions) | Não (exceto enquetes, se for admin da conversa) |
| Ler, comentar e votar | Todas as conversas e enquetes do grupo | Todas as conversas e enquetes do grupo | Todas as conversas e enquetes do grupo | Somente conversas e enquetes para as quais foi convidado |

<!-- translation-section: changing-roles -->

## Como alterar a função de um membro

Para alterar a função de alguém, abra a aba **Membros** na página do grupo, selecione **Ações** (ou clique nos avatares dos membros), escolha um ou mais membros e selecione **Função → Admin**, **Moderador** ou **Membro**. Um grupo precisa manter pelo menos um admin do grupo.

Admins do grupo e moderadores também podem selecionar a si mesmos e abrir **Função** para mudar para uma função inferior. Em um subgrupo não secreto, um admin do grupo principal que entra no subgrupo pode selecionar a si mesmo e escolher **Função → Admin** para se tornar admin do subgrupo.
