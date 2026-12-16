---
title: Gestão de membros
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: ace5fda76252ad17
  administering-your-group: 3c7f95e9c1714e8d
  managing-subgroups: 8d3e2bcf3676e9f1
  removing-members: dc65677f3cfc2cd7
  leaving-group: c4bd989a7b26a293
  set-title: 5a665487a9e8f7d8
  member-email-addresses: 9428295fb6e1655d
title_source: 23ac3a7fe9ee72a2
title_generated: 01e14267068e4466
---

<!-- translation-section: introduction -->

# Gestão de membros

A aba **Membros** na página do grupo é onde você visualiza o diretório de membros, filtra e busca pessoas e gerencia as configurações de participação:

- **[Funções e permissões](/en/user_manual/groups/settings/permissions):** Atribua **Admin**, **Moderador** ou **Membro** no menu de ações de uma pessoa e compare o que cada função pode fazer.
- **[Convidar pessoas](/en/user_manual/groups/inviting_people):** Convide novos membros por email ou link compartilhável, reenvie convites pendentes e analise pedidos de entrada.
- **[Eleitores delegados](/en/user_manual/groups/delegated_voters):** Marque membros como delegados para que possam ser convidados como público votante.
- **[Votação ponderada](/en/user_manual/polls/weighted_voting):** Use **Editar pesos de voto** para definir os pesos de voto padrão dos membros.
- **Cargos, emails e remoção:** Defina cargos de membros, busque por endereço de email ou remova pessoas do grupo usando as ações abaixo.

![Menu de ações de um membro na página de membros da Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Administração do seu grupo

Um grupo do Loomio tem três funções: **admin do grupo**, **moderador** e **membro**. Consulte [Funções e permissões](/en/user_manual/groups/settings/permissions) para uma comparação completa do que cada função pode fazer.

Os admins do grupo podem adicionar e remover membros, gerenciar as permissões dos membros, alterar as configurações de privacidade do grupo, gerenciar assinaturas, ver os endereços de email dos membros e exportar os dados do grupo. Os moderadores podem iniciar conversas e enquetes e moderar qualquer conversa ou comentário no grupo sem ter acesso à administração do grupo.

A pessoa que cria um grupo se torna admin do grupo por padrão. Recomendamos ter pelo menos dois admins do grupo para que sempre haja alguém que possa gerenciar o grupo. Um grupo pode ter quantos admins do grupo e moderadores você precisar.

Para alterar a função de alguém, abra o menu de ações ao lado do nome da pessoa na aba **Membros** e escolha **Membro**, **Moderador** ou **Admin**.

![Ação Tornar Admin no menu de um membro](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Gestão de subgrupos

Admins do grupo principal podem entrar em qualquer subgrupo não secreto e depois se tornar admins desse subgrupo.

Selecione **Entrar no grupo** na página do subgrupo.

![Botão Entrar no grupo em um subgrupo fechado da Oatmilk Cooperative](member_join_subgroup.png)

Depois que você se tornar membro do subgrupo, abra o menu de ações ao lado do seu nome na aba **Membros** e selecione **Admin**.

>[!Note]
>Isso não se aplica a [subgrupos definidos como **Secreto**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Remoção de membros

Os admins do grupo podem remover qualquer pessoa do grupo. Moderadores com permissão para convidar membros e aprovar pedidos de entrada também podem remover membros comuns e cancelar convites pendentes, mas apenas admins do grupo podem remover admins do grupo ou moderadores.

Para remover alguém, abra o menu de ações ao lado do nome da pessoa e selecione **Eliminar do grupo**.

![Ação Eliminar do grupo no menu de um membro](member_remove.png)

Quando uma pessoa é removida de um grupo:

- Ela perde o acesso ao grupo e aos seus subgrupos e deixa de receber notificações do grupo.
- Seus comentários e votos existentes permanecem intactos.
- As enquetes privadas desaparecem do painel e da lista de votação da pessoa. As enquetes públicas continuam disponíveis para leitura, mas ela só pode votar se for convidada a voltar. Sair enquanto uma enquete está encerrada não preserva o direito de votar caso ela seja reaberta.

Você pode adicionar os membros removidos novamente mais tarde. Ao retornar ao grupo, eles recuperam o acesso e seus votos existentes nas enquetes ativas.

<!-- translation-section: leaving-group -->

## Sair do grupo

Para sair de um grupo, abra **Configurações** na página do grupo e selecione **Sair do grupo**.

Sair do grupo tem o mesmo efeito sobre o acesso ao grupo e aos subgrupos que a remoção por um admin do grupo.

![Ação Sair do grupo na página de configurações da Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Configurar o título

O cargo de um membro indica sua função no grupo ou a organização que ele representa. Você ou um admin do grupo pode definir ou alterar seu cargo selecionando **Configurar o título** no menu de ações ao lado do seu nome na aba **Membros**.

![Ação Configurar o título no menu de um membro](member_set_title.png)

Você pode ter cargos diferentes em subgrupos diferentes.

<!-- translation-section: member-email-addresses -->

## Endereços de email dos membros

Somente os admins do grupo podem ver os endereços de email dos membros.

Para conferir todos os endereços de email dos membros do grupo e dos seus subgrupos, [exporte os dados do grupo](/en/user_manual/groups/data_export) como um arquivo CSV e abra o arquivo no Microsoft Excel ou no Google Sheets.

Você também pode buscar membros pelo endereço de email na aba **Membros** para encontrar e gerenciar uma pessoa específica.
