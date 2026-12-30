---
title: 権限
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
  introduction: c63ef1c1127ee5f3
  who-can-invite-members-and-approve-requests: 58b6753d3418b9bb
  members-can-invite-guests: 8779121af2cf451e
  members-can-notify-everyone-in-the-group: a6b5259a919c588f
  members-can-create-subgroups: c79b7640ddb06404
  members-can-start-new-discussions: 39ea1a37002d1ee4
  non-members-can-start-discussions: e8daf5cb4fae8998
  members-can-manage-discussions-and-comments: 8ad35013a0c2732b
  members-can-create-tags: 4e14f23542b2ff2a
  members-can-edit-their-own-comments: 03e7e27670992f17
  members-can-delete-their-own-comments: 6828156d6480c225
  members-can-start-polls: 14c9aacb94c543bb
  members-can-create-templates: dadc3ae37e2b6d11
  admins-can-edit-members-comments: f71fb977cd051358
  parent-group-members-can-see-private-threads: c936ad60d04ef7ab
title_source: abccc78cc93c0793
title_generated: 1b8d4654ba9e54f7
---

<!-- translation-section: introduction -->

# グループの権限

グループの権限では、誰がメンバーを招待できるか、メンバーが何を作成・管理できるか、さらに（秘密のグループ以外では）メンバー以外の人がディスカッションを開始できるかを制御します。グループページで**設定**を開き、**権限**を選択します。

![グループ権限の設定](group_group_settings_permissions.png)

グループ管理者は常にすべての管理権限を保持し、モデレーターは常に進行補助およびスレッドのモデレーション権限を保持します。**グループ管理者**、**モデレーター**、**メンバー**、**スレッド管理者**、**ゲスト**の各役割を比較するには、[グループの役割](/en/user_manual/groups/roles)を参照してください。

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## メンバーの招待と参加リクエストの承認ができる人

新しい人をグループに招待する権限、再利用可能なグループ招待リンクを共有またはリセットする権限、および参加リクエストを承認、拒否、または無視する権限を制御します。

- **グループ管理者のみ：** グループ管理者のみがメンバーを招待し、参加リクエストを確認できます。
- **モデレーターとグループ管理者：** モデレーターもメンバーの招待、参加リクエストの確認、一般メンバーの削除、および保留中の招待のキャンセルができます。グループ管理者や他のモデレーターの削除、保留中の招待の再送信、招待の配信履歴の確認ができるのはグループ管理者のみです。
- **すべてのメンバー：** すべてのメンバーが新しい人を招待し、参加リクエストを確認し、自分が送信した保留中の招待をキャンセルできます。モデレーターは一般メンバーの削除や保留中の招待のキャンセルもできます。

招待や参加リクエストの手順については、[メンバー](/en/user_manual/groups/member_management)を参照してください。

<!-- translation-section: members-can-invite-guests -->

## メンバーがゲストを招待できる

グループのプランでゲストアクセスが利用可能な場合、メンバーがグループ外のユーザーを特定のディスカッションやアンケートにゲストとして招待できるようにします。ゲストは招待されたスレッドまたはアンケートにのみ参加でき、グループ内の他の非公開ディスカッションは閲覧できません。

プランでゲストアクセスが利用可能な場合、グループ管理者とモデレーターは常にゲストを招待できます。詳しくは、[ゲスト](/en/user_manual/groups/roles#guest)および[ディスカッションに招待する](/en/user_manual/discussions/inviting_people#what-guests-can-do)を参照してください。

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## メンバーがグループ全員に通知できる

ディスカッションを開始または編集するとき、スレッドで**メンバーを招待する**を使用するとき、またはコメント内でグループを `@mentioning` するときに、メンバーがグループ全員に通知できるようにします。グループ管理者とモデレーターは常にグループ全員に通知できます。

この設定はアンケートには適用されません。アンケートを開始できる人は誰でも、そのアンケートの投票者を招待して通知できます。

<!-- translation-section: members-can-create-subgroups -->

## メンバーがサブグループを作成できる

親グループでのみ利用できます。メンバーとモデレーターが親グループ配下に新しいサブグループを作成し、作成したサブグループのグループ管理者になれるようにします。オフにすると、親グループの管理者のみがサブグループを作成できます。詳しくは、[サブグループ](/en/user_manual/groups/subgroups)を参照してください。

<!-- translation-section: members-can-start-new-discussions -->

## メンバーが新しいディスカッションを開始できる

メンバーがグループ内で新しいディスカッションを開始したり、他の場所からグループへスレッドを移動したりできるようにします。オフにすると、グループ管理者とモデレーターのみが新しいディスカッションを開始できますが、メンバーも既存のスレッドの閲覧、コメント、投票は引き続き行えます。

<!-- translation-section: non-members-can-start-discussions -->

## メンバー以外もディスカッションを開始できる

公開グループおよび非公開グループでのみ利用できます（秘密のグループでは利用できません）。サインインしているグループ外のLoomioユーザーが、グループのディスカッションテンプレートを使ってディスカッションを開始できるようにします。投稿者はそのスレッドにゲストとして参加し、グループメンバーにはならず、他の非公開ディスカッションへのアクセス権も得ません。詳しくは、[非公開の投稿を集める](/en/user_manual/discussions/private_submissions)を参照してください。

<!-- translation-section: members-can-manage-discussions-and-comments -->

## メンバーがディスカッションとコメントを管理できる

グループ内のロックされていないディスカッションのタイトルと背景説明の編集、スレッド・コメント・アンケート・結論へのカテゴリータグの付与や削除、締め切り済みアンケートの結論の共有や編集をメンバーが行えるようにします。

スレッドの固定、移動、ロック、ロック解除、削除、スレッド設定の変更、スレッド間での項目の移動、他の人のコメントの破棄や削除は、引き続きグループ管理者、モデレーター、および[スレッド管理者](/en/user_manual/groups/roles#thread-admin)に限定されます。

<!-- translation-section: members-can-create-tags -->

## メンバーがタグを作成できる

スレッド、アンケート、結論、またはコメントにタグを付ける際に、メンバーが新しいカテゴリータグを作成できるようにします。オフにすると、メンバーは既存の組織タグおよびグループのテンプレートに含まれるデフォルトタグのみを適用できます。グループ管理者とモデレーターは、オフの場合でもタグ付けの際にタグを作成できます。

組織タグの名前変更、色の変更、統合、削除は常に親グループの管理者に限定されます。詳しくは、[カテゴリータグ](/en/user_manual/discussions/tags)を参照してください。

<!-- translation-section: members-can-edit-their-own-comments -->

## メンバーが自分のコメントを編集できる

ロックされていないスレッド内で、メンバーが自分のコメントをいつでも編集できるようにし、各変更の編集履歴を保持します。投稿後にコメントが変更されないようにしたい場合は、この設定をオフにしてください。詳しくは、[コメント](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes)を参照してください。

<!-- translation-section: members-can-delete-their-own-comments -->

## メンバーが自分のコメントを削除できる

誰からも返信がない場合、メンバーが破棄済みの自分のコメントを完全に削除できるようにします。オフにしても、メンバーは引き続き自分のコメントを破棄および復元でき、グループ管理者、モデレーター、スレッド管理者は返信のない破棄済みコメントを完全に削除できます。詳しくは、[コメント](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment)を参照してください。

<!-- translation-section: members-can-start-polls -->

## メンバーがアンケートを開始できる

メンバーがグループのディスカッション内またはグループ内で直接、提案やアンケートを開始できるようにします。グループ管理者、モデレーター、およびスレッド管理者（自身のスレッド内）は常にアンケートを開始できます。

<!-- translation-section: members-can-create-templates -->

## メンバーはテンプレートを作成できます

メンバーがディスカッションやアンケートのテンプレートを作成（既存のディスカッションやアンケートをテンプレートとして保存することを含む）したり、自分で作成したテンプレートを編集、非表示、または削除したりできるようにします。グループ管理者とモデレーターは常にカスタムテンプレートを作成・管理できますが、テンプレートの並べ替えや組み込みのデフォルトアンケートテンプレートの非表示はグループ管理者のみが行えます。詳しくは[ディスカッションテンプレート](/en/user_manual/discussions/templates)と[アンケートテンプレート](/en/user_manual/polls/poll_templates)を参照してください。

<!-- translation-section: admins-can-edit-members-comments -->

## 管理者はメンバーのコメントを編集できます

ロックされていないスレッド内で、グループ管理者、モデレーター、およびスレッド管理者が他の人のコメントを編集できるようにします。すべての変更はコメントの編集履歴に記録されます。コメントの本文は元の作成者のみが編集できるようにするという方針の場合は、この設定をオフにしてください。

オフにしても、グループ管理者、モデレーター、およびスレッド管理者は引き続きコメントの破棄、復元、削除を行えます。

<!-- translation-section: parent-group-members-can-see-private-threads -->

## 親グループのメンバーは非公開スレッドを閲覧できます

プライバシー設定が **閉鎖** または **親グループに表示** のサブグループで利用できます。親グループのメンバーが、サブグループに参加せずにサブグループの非公開スレッドやアンケートを閲覧できるようにします。親グループの閲覧者はサブグループのメンバーにはならず、招待されない限りコメントや投票の権限は付与されません。詳しくは[サブグループ](/en/user_manual/groups/subgroups#permissions)を参照してください。
