---
title: Funções e permissões
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 2d66f1bde7f43c2b
  group-admin: c381d8085a90404c
  moderator: 1dd88a5a1b497b93
  member: a0c7cb978380d781
  comparing-roles: 77c61a03ec1ce4fd
  group-permissions: 5b20728c70fc078d
  changing-roles: de5ba99fc3b38a2e
title_source: 17060310ffb1e91b
title_generated: 109b33f75ba86155
---

<!-- translation-section: introduction -->

# Funções e permissões

Os grupos têm três funções de participação: **admin do grupo**, **moderador** e **membro**. As funções e as permissões trabalham juntas para que você possa compartilhar tarefas de facilitação e moderação sem dar a todos controle administrativo total.

<!-- translation-section: group-admin -->

## Admin do grupo

Os admins do grupo têm controle total sobre o grupo, incluindo perfil, privacidade, permissões, assinaturas, funções dos membros, remoção de admins ou moderadores, endereços de e-mail do diretório de membros, pesos dos votos, chatbots, exportação de dados e exclusão. Os admins do grupo também podem realizar todas as ações disponíveis para moderadores e membros.

Recomendamos ter pelo menos dois admins do grupo para que sempre haja alguém capaz de gerenciar o grupo.

<!-- translation-section: moderator -->

## Moderador

Os moderadores facilitam as discussões e a tomada de decisões do dia a dia em todo o grupo. Um moderador tem permissões de **admin da conversa** em todas as conversas e enquetes do grupo, e pode sempre iniciar conversas, iniciar enquetes, enviar anúncios, convidar convidados, criar tags e criar modelos — mesmo quando essas permissões estão desativadas para membros comuns.

Os moderadores não podem alterar configurações ou permissões do grupo, mudar as funções de outras pessoas, remover admins do grupo ou outros moderadores, ver endereços de e-mail dos membros no diretório, definir pesos dos votos do grupo, gerenciar cobranças nem exportar ou excluir o grupo. A maioria das ações de remoção de conteúdo em conversas e enquetes descarta itens em vez de apagá-los permanentemente, mantendo a moderação com baixo risco.

Por padrão, apenas admins do grupo podem convidar novos membros, aprovar pedidos de entrada e remover membros. Os admins do grupo podem permitir que moderadores (ou todos os membros) lidem com convites e pedidos de entrada nas configurações de permissões abaixo; quando os moderadores têm essa permissão, eles também podem remover membros comuns e cancelar convites pendentes.

Se você quiser que alguém gerencie apenas uma única discussão ou enquete em vez do grupo inteiro, torne essa pessoa **admin da conversa** nessa conversa em vez de moderador do grupo.

<!-- translation-section: member -->

## Membro

Os membros participam de discussões, comentários e enquetes. O que os membros podem criar ou gerenciar — como iniciar conversas, iniciar enquetes, editar discussões ou enviar anúncios — é controlado pelas configurações de permissões abaixo.

<!-- translation-section: comparing-roles -->

## Comparação das funções

| Capacidade | Admin do grupo | Moderador | Membro |
| --- | --- | --- | --- |
| Gerenciar configurações do grupo, privacidade, permissões, funções, cobrança, chatbots, pesos dos votos ou exportar e excluir o grupo | Sempre | Não | Não |
| Remover admins do grupo ou moderadores | Sempre | Não | Não |
| Remover membros comuns e cancelar convites pendentes | Sempre | Quando autorizado a convidar membros | Apenas os próprios convites |
| Convidar membros e aprovar pedidos de entrada | Sempre | Configurável abaixo | Configurável abaixo |
| Moderar qualquer conversa, comentário ou enquete no grupo (admin da conversa em tudo) | Sempre | Sempre | Apenas as próprias conversas |
| Iniciar conversas e enquetes, enviar anúncios, adicionar convidados, criar tags e modelos | Sempre | Sempre | Configurável abaixo |
| Ler, comentar e votar em conversas e enquetes do grupo | Sim | Sim | Sim |

<!-- translation-section: group-permissions -->

## Permissões do grupo

Na página do grupo, abra **Configurações** e escolha **Permissões** para controlar quem pode convidar membros, o que os membros comuns podem fazer e (em grupos que não são secretos) se pessoas que não são membros podem iniciar discussões.

![Configurações de permissões do grupo](group_group_settings_permissions.png)

Use **Quem pode convidar membros e aprovar pedidos** para escolher se convites e pedidos de entrada são gerenciados por **Todos os membros**, **Moderadores e admins do grupo** ou **Apenas admins do grupo**. Quando os moderadores podem convidar membros, eles também podem remover membros comuns e cancelar convites pendentes (apenas admins do grupo podem remover admins do grupo ou moderadores).

Outras permissões definem se os membros comuns podem:

- Convidar convidados
- Enviar anúncios
- Criar subgrupos
- Iniciar e gerenciar discussões
- Criar e gerenciar tags
- Editar ou excluir comentários quando a configuração permitir
- Iniciar propostas e enquetes
- Criar modelos de discussão e enquete

Em grupos que não são secretos, os admins do grupo também podem permitir que pessoas que não são membros iniciem discussões. Uma pessoa que não é membro e inicia uma discussão se torna convidada nessa conversa, mas não se torna membro do grupo nem ganha acesso a outras discussões privadas.

A configuração **Os administradores podem editar os comentários dos membros** permite que os admins do grupo editem conteúdo escrito por membros. Ative essa opção somente se seu grupo tiver concordado que os admins do grupo devem poder alterar os comentários dos membros.

<!-- translation-section: changing-roles -->

## Alterar a função de um membro

Para alterar a função de alguém, abra a aba **Membros** na página do grupo, abra o menu de ações ao lado do nome da pessoa e escolha **Admin**, **Moderador** ou **Membro** em **Função**.

Os admins do grupo e os moderadores também podem abrir seu próprio menu de ações para passar para uma função inferior. Em um subgrupo que não seja secreto, um admin do grupo principal que entrar no subgrupo pode abrir seu próprio menu de ações e selecionar **Admin** para se tornar admin do subgrupo.
