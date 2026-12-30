---
title: Subgrupos
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/subgroups/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 49a0477eb751de0d
  add-a-subgroup: 8a631b3b657f6deb
  subgroup-settings: 737225cc4bebe7e8
  privacy: 07ec94be54263e88
  permissions: f1ac4d6f3caafbf5
  find-subgroups: 227cfafaa888bf28
  invite-to-a-subgroup: 62cbfc6751a7c65a
  simultaneously-invite-people-to-subgroups-and-parent-group: 34753576900578d3
  administer-a-subgroup: cc226f28a97b90cf
  delete-a-subgroup: 4cc93cd908d342b9
generated:
  introduction: '018bd5a91c6f8d66'
  add-a-subgroup: 075276e4530661fb
  subgroup-settings: 8cd85ca7ab755581
  privacy: 362b28fe465c8636
  permissions: 1d093f0a839229ea
  find-subgroups: 5755f771692d7a16
  invite-to-a-subgroup: 943808772cb7811d
  simultaneously-invite-people-to-subgroups-and-parent-group: 373ea6168c5980f5
  administer-a-subgroup: 13be230d2057156e
  delete-a-subgroup: 5ca9f2796a69c741
title_source: 9f81e728f70cae3e
title_generated: d54ff4541651eb81
---

<!-- translation-section: introduction -->

# Subgrupos

Os subgrupos oferecem a comitês, conselhos ou equipes de trabalho um espaço próprio dentro de um grupo principal. Use um **subgrupo** quando uma equipe precisar de sua própria lista de membros ou limite de privacidade; use [tags de categoria](/en/user_manual/discussions/tags) para organizar temas que todos no grupo podem ver, ou [eleitores delegados](/en/user_manual/groups/delegated_voters) quando todos discutem juntos, mas apenas um subconjunto vota.

Os subgrupos funcionam como os grupos comuns e têm a maioria dos mesmos recursos e configurações. Uma pessoa pode fazer parte de um subgrupo, como um conselho, sem fazer parte do grupo principal.

<!-- translation-section: add-a-subgroup -->

## Adicionar um subgrupo

>[!Note]
>Quem pode adicionar subgrupos é definido pelas [configurações de permissões](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) do grupo principal. Por padrão, apenas admins do grupo principal podem criar subgrupos.

Para criar um subgrupo, abra a página do seu grupo principal, selecione **Novo subgrupo** na barra lateral, digite um nome, escolha uma configuração de privacidade e selecione **Iniciar subgrupo**.

![Formulário de novo subgrupo para a Equipe de Corrida e Segurança](subgroups_new.png)

Quando o subgrupo estiver pronto, [convide pessoas](/en/user_manual/groups/member_management) para entrar nele. Você pode alterar o [perfil](/en/user_manual/groups/settings/profile), a [privacidade](/en/user_manual/groups/settings/privacy) e as [permissões](/en/user_manual/groups/settings/permissions) do subgrupo em **Configurações** na página do subgrupo, e atribuir [funções](/en/user_manual/groups/roles) na aba **Membros**.

<!-- translation-section: subgroup-settings -->

## Configurações do subgrupo

<!-- translation-section: privacy -->

### Privacidade

Os subgrupos oferecem as mesmas opções de privacidade e entrada que os grupos principais (consulte [Privacidade dos grupos](/en/user_manual/groups/settings/privacy) para definições completas), além de uma opção específica para subgrupos: **Visível para o grupo principal**, na qual os membros do grupo principal podem encontrar o subgrupo enquanto suas conversas permanecem privadas para membros do subgrupo e convidados.

Quando o grupo principal é privado, os subgrupos só podem ser **Visível para o grupo principal** ou **Secreto**. Altere a privacidade ou as regras de entrada de um subgrupo a qualquer momento em **Configurações → Privacidade**.

<!-- translation-section: permissions -->

### Permissões

Ative [Membros do grupo principal podem ver conversas privadas](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads) em **Permissões** para permitir que membros do grupo principal leiam as conversas do subgrupo sem entrar nele. Esses leitores não ganham direito a voto nem se tornam membros do subgrupo.

![Configuração que permite aos membros do grupo principal ver conversas privadas do subgrupo](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## Encontrar subgrupos

Selecione o nome do seu grupo principal na barra lateral para ver os subgrupos dele. Nas páginas **Conversas**, **Enquetes**, **Membros**, **Arquivos**, **Tarefas** e **Favoritos** do grupo principal, use o filtro **Subgrupos** para alternar entre **Só este grupo**, **Meus subgrupos** e **Todos os subgrupos**, ou acesse diretamente um subgrupo.

![Subgrupos do Clube de Vela All Hands listados na barra lateral](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## Convidar para um subgrupo

Você pode [convidar pessoas para um subgrupo](/en/user_manual/groups/member_management) da mesma forma que as convida para um grupo principal. Se elas já fizerem parte do grupo principal ou de outro subgrupo do qual você também faz parte, digite o nome delas ou selecione esse grupo. Depois, expanda o grupo em pessoas individuais e remova quem você não deseja convidar.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### Convidar pessoas para subgrupos e para o grupo principal ao mesmo tempo

Ao selecionar **Convidar** na aba **Membros** do seu grupo principal, marque os subgrupos nos quais você deseja que as pessoas convidadas entrem ao mesmo tempo.

![Seleção do grupo principal e do subgrupo no formulário de convite](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## Administrar um subgrupo

Os subgrupos podem ter seus próprios admins de grupo, diferentes dos admins do grupo principal.

Um admin do grupo principal pode entrar em qualquer subgrupo que não seja secreto e se tornar admin desse subgrupo. Selecione **Entrar no grupo** na página do subgrupo, depois selecione seu avatar na aba **Membros** e escolha **Função → Admin**.

>[!Note]
>Isso não se aplica a [subgrupos com privacidade **Secreto**](#privacy).

<!-- translation-section: delete-a-subgroup -->

## Excluir um subgrupo

Admins do grupo podem excluir um subgrupo da mesma forma que [excluem um grupo](/en/user_manual/groups/deleting_your_group). Antes de excluir, certifique-se de que você está na página do subgrupo, e não na página do grupo principal.
