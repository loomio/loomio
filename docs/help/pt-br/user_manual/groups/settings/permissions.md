---
title: Funções e permissões
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 8463175e575c7db0
  group-admin: 2e11e772cede5e3b
  moderator: 99c8b85c206b7541
  member: 443fac6c32b3c514
  comparing-roles: 032fdbea88352883
  group-permissions: f74bbf8f1cb08245
  changing-roles: d97594b9d42c4327
title_source: 17060310ffb1e91b
title_generated: 109b33f75ba86155
---

<!-- translation-section: introduction -->

# Funções e permissões

Os grupos têm três funções: **admin**, **moderador** e **membro**.

<!-- translation-section: group-admin -->

## Admin

Os admins têm controle total sobre o grupo: configurações, privacidade, permissões, funções, assinaturas, e-mails do diretório de membros, pesos dos votos, chatbots, exportação de dados e exclusão.

Recomendamos ter pelo menos dois admins para que sempre haja alguém capaz de gerenciar o grupo.

<!-- translation-section: moderator -->

## Moderador

Os moderadores podem sempre iniciar conversas e enquetes, enviar anúncios, convidar convidados, criar tags e modelos, além de editar, mover, fixar, encerrar ou remover qualquer conversa, comentário ou enquete no grupo — mesmo quando essas permissões estão desativadas para membros.

Os moderadores não podem editar configurações do grupo, ver endereços de e-mail dos membros, definir pesos dos votos, gerenciar cobranças, exportar ou excluir o grupo, nem tornar outras pessoas admins ou moderadores.

Em **Permissões** abaixo, os admins também podem permitir que moderadores convidem pessoas, analisem pedidos de entrada e removam membros. Apenas admins podem remover admins ou outros moderadores.

<!-- translation-section: member -->

## Membro

Os membros leem, comentam e votam em conversas e enquetes do grupo. Use as configurações de permissões abaixo para controlar o que os membros podem criar ou gerenciar.

<!-- translation-section: comparing-roles -->

## Comparação das funções

| Capacidade | Admin | Moderador | Membro |
| --- | --- | --- | --- |
| Editar configurações do grupo, funções, cobrança, pesos dos votos, chatbots ou exportar e excluir o grupo | Sempre | Não | Não |
| Remover admins ou moderadores | Sempre | Não | Não |
| Remover membros e cancelar convites pendentes | Sempre | Quando autorizado a convidar membros | Apenas os próprios convites |
| Convidar membros e aprovar pedidos de entrada | Sempre | Configurável abaixo | Configurável abaixo |
| Editar, mover, fixar, encerrar ou remover qualquer conversa, comentário ou enquete | Sempre | Sempre | Apenas as próprias conversas |
| Iniciar conversas e enquetes, enviar anúncios, convidar convidados, criar tags e modelos | Sempre | Sempre | Configurável abaixo |
| Ler, comentar e votar em conversas e enquetes do grupo | Sim | Sim | Sim |

<!-- translation-section: group-permissions -->

## Permissões do grupo

Na página do grupo, abra **Configurações** e escolha **Permissões** para controlar quem pode convidar membros, o que os membros podem fazer e (em grupos que não são secretos) se pessoas que não são membros podem iniciar discussões.

![Configurações de permissões do grupo](group_group_settings_permissions.png)

Use **Quem pode convidar membros e aprovar pedidos** para escolher se convites e pedidos de entrada são gerenciados por **Todos os membros**, **Moderadores e admins do grupo** ou **Apenas admins do grupo**. Quando os moderadores podem convidar membros, eles também podem remover membros e cancelar convites pendentes (apenas admins podem remover admins ou moderadores).

Outras permissões definem se os membros podem:

- Convidar convidados
- Notificar todos no grupo sobre uma conversa ou ao usar `@mentioning` no grupo (autores de enquetes sempre podem convidar e notificar eleitores nas enquetes que iniciam)
- Criar subgrupos
- Iniciar e gerenciar discussões
- Criar e gerenciar tags
- Editar ou excluir comentários quando a configuração permitir
- Iniciar propostas e enquetes
- Criar modelos de discussão e enquete

Em grupos que não são secretos, os admins também podem permitir que pessoas que não são membros iniciem discussões. Uma pessoa que não é membro e inicia uma discussão se torna convidada nessa conversa, mas não se torna membro do grupo nem ganha acesso a outras discussões privadas.

A configuração **Os administradores podem editar os comentários dos membros** permite que os admins editem conteúdo escrito por membros. Ative essa opção somente se seu grupo tiver concordado que os admins devem poder alterar os comentários dos membros.

<!-- translation-section: changing-roles -->

## Alterar a função de um membro

Para alterar a função de alguém, abra a aba **Membros** na página do grupo, selecione um ou mais membros clicando em seus avatares e escolha **Função → Admin**, **Moderador** ou **Membro**. Um grupo deve manter pelo menos um admin.

Os admins e os moderadores também podem selecionar seu próprio avatar e abrir **Função** para passar para uma função inferior. Em um subgrupo que não seja secreto, um admin do grupo principal que entrar no subgrupo pode selecionar seu próprio avatar e escolher **Função → Admin** para se tornar admin do subgrupo.
