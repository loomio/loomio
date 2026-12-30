---
title: サブグループ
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
  introduction: f2c80f63badbb54b
  add-a-subgroup: 60de9bce8e2ed2b5
  subgroup-settings: 4d1baea010b1b7e1
  privacy: bf57b5be5efb594a
  permissions: 74bc5e6b468729d5
  find-subgroups: b073a7cdac8bac1b
  invite-to-a-subgroup: 8eed80fdfe7a5c57
  simultaneously-invite-people-to-subgroups-and-parent-group: d169749511c2a527
  administer-a-subgroup: f1e7eac386d683e8
  delete-a-subgroup: 3f17782ee9e2a11f
title_source: 9f81e728f70cae3e
title_generated: 70b41aa1386d23c6
---

<!-- translation-section: introduction -->

# サブグループ

サブグループを使うと、委員会や理事会、作業チームなどに、親グループ内の専用スペースを設けることができます。チーム独自のメンバー一覧やプライバシーの範囲が必要な場合は**サブグループ**を使います。グループ全員が閲覧できるトピックを整理する場合は[カテゴリータグ](/en/user_manual/discussions/tags)を使い、全員でディスカッションを行いつつ一部のメンバーのみが投票する場合は[委任投票者](/en/user_manual/groups/delegated_voters)を使います。

サブグループは通常のグループと同じように機能し、ほとんどの機能や設定が共通しています。親グループに所属せずに、理事会などのサブグループに所属することもできます。

<!-- translation-section: add-a-subgroup -->

## サブグループを追加する

>[!Note]
>サブグループを追加できる人は、親グループの[権限設定](/en/user_manual/groups/settings/permissions#members-can-create-subgroups)で決まります。初期設定では、親グループの管理者のみがサブグループを作成できます。

サブグループを作成するには、親グループのページを開き、サイドバーの**新しいサブグループ**を選択して、名前を入力し、プライバシー設定を選択してから、**サブグループの開始**を選択します。

![Race and Safety Teamの新しいサブグループ作成フォーム](subgroups_new.png)

サブグループの準備ができたら、[参加する人を招待します](/en/user_manual/groups/member_management)。サブグループのページにある**設定**から、サブグループの[プロフィール](/en/user_manual/groups/settings/profile)、[プライバシー](/en/user_manual/groups/settings/privacy)、[権限](/en/user_manual/groups/settings/permissions)を変更でき、**メンバー**タブで[ロール](/en/user_manual/groups/roles)を割り当てられます。

<!-- translation-section: subgroup-settings -->

## サブグループの設定

<!-- translation-section: privacy -->

### プライバシー

サブグループでは、親グループと同じプライバシー設定と参加方法（詳しくは[グループのプライバシー](/en/user_manual/groups/settings/privacy)をご覧ください）に加えて、サブグループ専用の設定である**親グループに表示**を利用できます。この設定では、親グループのメンバーがサブグループを見つけられる一方、スレッドはサブグループのメンバーと招待されたゲストにのみ公開されます。

親グループが非公開の場合、サブグループで選択できる設定は**親グループに表示**と**秘密**のみです。サブグループのプライバシーや参加ルールは、**設定 → プライバシー**からいつでも変更できます。

<!-- translation-section: permissions -->

### 権限

親グループのメンバーがサブグループに参加せずにそのスレッドを閲覧できるようにするには、**権限**で[親グループのメンバーは非公開スレッドを閲覧できます](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads)を有効にします。閲覧できるようになっても、投票権は付与されず、サブグループのメンバーにもなりません。

![親グループのメンバーがサブグループの非公開スレッドを閲覧できるようにする設定](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## サブグループを見つける

サイドバーで親グループの名前を選択すると、そのサブグループが表示されます。親グループの**スレッド**、**アンケート**、**メンバー**、**ファイル**、**タスク**、**ブックマーク**の各ページでは、**サブグループ**フィルターを使って、**このグループのみ**、**参加中のサブグループ**、**すべてのサブグループ**を切り替えたり、サブグループに直接移動したりできます。

![サイドバーに表示されたAll Hands Sailing Clubのサブグループ](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## サブグループに招待する

親グループに招待するときと同じ方法で、[サブグループに招待できます](/en/user_manual/groups/member_management)。招待する人が、招待を送る人も所属している親グループや別のサブグループにすでに所属している場合は、名前を入力するか、そのグループを選択します。その後、グループを個々の人の一覧に展開し、招待しない人を一覧から削除します。

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### サブグループと親グループに同時に招待する

親グループの**メンバー**タブで**招待する**を選択したら、招待する人に同時に参加してもらいたいサブグループのチェックボックスを選択します。

![招待フォームで親グループとサブグループを選択する画面](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## サブグループを管理する

サブグループには、親グループの管理者とは別に、独自のグループ管理者を設定できます。

親グループの管理者は、秘密ではないサブグループに参加し、自分をそのサブグループの管理者に設定できます。サブグループのページで**グループに参加する**を選択し、**メンバー**タブで自分のアバターを選択して**ロール → 管理者**を選択します。

>[!Note]
>[**秘密**のサブグループ](#privacy)では、この操作はできません。

<!-- translation-section: delete-a-subgroup -->

## サブグループを削除する

グループ管理者は、[グループを削除する](/en/user_manual/groups/deleting_your_group)ときと同じ方法でサブグループを削除できます。削除する前に、開いているページが親グループではなく、サブグループのページであることを確認してください。
