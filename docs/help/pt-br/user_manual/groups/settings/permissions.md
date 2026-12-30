---
title: Permissões
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: fd2ac5e0afd755c9
  who-can-invite-members-and-approve-requests: c42c3bd08bebcc2b
  members-can-invite-guests: 1a37995d2a61e2c6
  members-can-notify-everyone-in-the-group: c960360f104d14b8
  members-can-create-subgroups: a042391c0784f2bf
  members-can-start-new-discussions: 10d0390359af9f54
  non-members-can-start-discussions: 243338a02f5ab7a1
  members-can-manage-discussions-and-comments: 8689436c58b5d40a
  members-can-create-tags: fcc214cbf0756316
  members-can-edit-their-own-comments: 27d59590042c05cd
  members-can-delete-their-own-comments: 844a275da26a3696
  members-can-start-polls: 9e87ff9245e84751
  members-can-create-templates: 9cb16039cab38039
  admins-can-edit-members-comments: 0bd5901a5ae97863
  parent-group-members-can-see-private-threads: eb1c0b1c8d56742a
title_source: abccc78cc93c0793
title_generated: e998327fd0a8c94d
---

<!-- translation-section: introduction -->

# Permissões do grupo

As permissões do grupo controlam quem pode convidar membros, o que os membros podem criar ou gerenciar e (para grupos não secretos) se não membros podem iniciar discussões. Na página do grupo, abra **Configurações** e escolha **Permissões**.

![Configurações de permissões do grupo](group_group_settings_permissions.png)

Os admins do grupo sempre mantêm acesso total de gerenciamento, e os moderadores sempre mantêm acesso de facilitação e moderação de conversas. Veja [Funções do grupo](/en/user_manual/groups/roles) para comparar as funções de **admin do grupo**, **moderador**, **membro**, **admin da conversa** e **convidado**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Quem pode convidar membros e aprovar solicitações

Controla quem pode convidar novas pessoas para entrar no grupo, compartilhar ou redefinir o link de convite reutilizável do grupo e aprovar, recusar ou ignorar solicitações de entrada:

- **Apenas admins do grupo:** Apenas admins do grupo podem convidar membros e analisar solicitações de entrada.
- **Moderadores e admins do grupo:** Moderadores também podem convidar membros, analisar solicitações de entrada, remover membros comuns e cancelar qualquer convite pendente. Apenas admins do grupo podem remover admins do grupo ou outros moderadores, reenviar convites pendentes ou ver o histórico de entrega de convites.
- **Todos os membros:** Qualquer membro pode convidar novas pessoas, analisar solicitações de entrada e cancelar convites pendentes que enviou. Moderadores também podem remover membros comuns e cancelar qualquer convite pendente.

Veja [Membros](/en/user_manual/groups/member_management) para os fluxos de convites e solicitações de entrada.

<!-- translation-section: members-can-invite-guests -->

## Membros podem convidar convidados

Permite que membros convidem pessoas de fora do grupo como convidados para discussões ou enquetes específicas quando o plano do grupo oferece suporte a acesso para convidados. Convidados podem participar apenas das conversas ou enquetes para as quais foram convidados e não podem ver outras discussões privadas do grupo.

Admins do grupo e moderadores sempre podem convidar convidados quando o plano oferece esse suporte. Veja [Convidado](/en/user_manual/groups/roles#guest) e [Convidar pessoas para uma discussão](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Membros podem notificar todos no grupo

Permite que membros notifiquem todos no grupo ao iniciar ou editar uma discussão, usar **Convidar pessoas** em uma conversa ou fazer `@mentioning` do grupo em um comentário. Admins do grupo e moderadores sempre podem notificar o grupo.

Essa configuração não se aplica a enquetes: qualquer pessoa que possa iniciar uma enquete pode convidar e notificar eleitores nessa enquete.

<!-- translation-section: members-can-create-subgroups -->

## Membros podem criar subgrupos

Disponível apenas em grupos principais. Permite que membros e moderadores criem novos subgrupos no grupo principal e se tornem admins do grupo dos subgrupos que criarem. Quando desativada, apenas admins do grupo principal podem criar subgrupos. Veja [Subgrupos](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Membros podem iniciar novas discussões

Permite que membros iniciem novas discussões no grupo e movam conversas de outros lugares para o grupo. Quando desativada, apenas admins do grupo e moderadores podem iniciar novas discussões, enquanto membros ainda podem ler, comentar e votar em conversas existentes.

<!-- translation-section: non-members-can-start-discussions -->

## Não membros podem iniciar discussões

Disponível apenas em grupos Abertos e Fechados (indisponível para grupos Secretos). Permite que usuários conectados no Loomio que não fazem parte do grupo iniciem uma discussão usando um dos modelos de discussão do grupo. Quem envia entra nessa conversa como convidado, sem se tornar membro do grupo nem obter acesso a outras discussões privadas. Veja [Coletar envios privados](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Membros podem gerenciar discussões e comentários

Permite que membros editem o título e o contexto de qualquer discussão desbloqueada no grupo, apliquem ou removam tags de categoria em qualquer conversa, comentário, enquete ou conclusão, e compartilhem ou editem conclusões em enquetes encerradas.

Fixar, mover, bloquear, desbloquear ou excluir conversas, alterar configurações da conversa, mover itens entre conversas e descartar ou excluir comentários de outras pessoas continuam restritos a admins do grupo, moderadores e [admins da conversa](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Membros podem criar tags

Permite que membros criem novas tags de categoria ao adicionar tags a conversas, enquetes, conclusões ou comentários. Quando desativada, membros só podem aplicar tags existentes da organização e tags padrão dos modelos do grupo, enquanto admins do grupo e moderadores ainda podem criar tags ao aplicar tags.

Renomear, alterar a cor, mesclar e excluir tags da organização é sempre restrito a admins do grupo principal. Veja [Tags de categoria](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Membros podem editar seus próprios comentários

Permite que membros editem seus próprios comentários em conversas desbloqueadas a qualquer momento, mantendo um histórico de revisões de cada alteração. Desative esta opção se seu grupo quiser que os comentários permaneçam inalterados após a publicação. Veja [Comentários](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Membros podem excluir seus próprios comentários

Permite que membros excluam permanentemente seus próprios comentários descartados quando ninguém respondeu a eles. Mesmo quando desativada, membros ainda podem descartar e restaurar seus próprios comentários, e admins do grupo, moderadores e admins da conversa podem excluir permanentemente qualquer comentário descartado sem respostas. Veja [Comentários](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Membros podem iniciar enquetes

Permite que membros iniciem propostas e enquetes dentro de discussões do grupo ou diretamente no grupo. Admins do grupo, moderadores e admins da conversa (dentro de suas conversas) sempre podem iniciar enquetes.

<!-- translation-section: members-can-create-templates -->

## Membros podem criar modelos

Permite que membros criem modelos de discussão e de enquete — incluindo salvar uma discussão ou enquete existente como modelo — e editem, ocultem ou excluam os modelos que criaram. Admins do grupo e moderadores sempre podem criar e gerenciar modelos personalizados, enquanto apenas admins do grupo podem reordenar modelos ou ocultar os modelos padrão integrados de enquete. Consulte [Modelos de discussão](/en/user_manual/discussions/templates) e [Modelos de enquete](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Admins podem editar comentários de membros

Permite que admins do grupo, moderadores e admins da conversa editem comentários escritos por outras pessoas em conversas desbloqueadas, com cada alteração registrada no histórico de edições do comentário. Desative esta opção se o seu grupo concordar que apenas o autor original deve poder editar o texto do próprio comentário.

Mesmo quando desativada, admins do grupo, moderadores e admins da conversa ainda podem descartar, restaurar ou excluir comentários.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Membros do grupo principal podem ver conversas privadas

Disponível em subgrupos com privacidade **Fechado** ou **Visível para o grupo principal**. Permite que membros do grupo principal leiam as conversas e enquetes privadas do subgrupo sem entrar no subgrupo. Leitores do grupo principal não se tornam membros do subgrupo e não recebem permissão para comentar ou votar, a menos que sejam convidados. Consulte [Subgrupos](/en/user_manual/groups/subgroups#permissions).
