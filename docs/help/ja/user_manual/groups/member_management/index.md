---
title: メンバー管理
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
  introduction: 374d50e78b463eea
  administering-your-group: d142893efee0454c
  managing-subgroups: d02d5e15da09f4db
  removing-members: f2989f5ef24fdc96
  leaving-group: 2aa02cba000b9656
  set-title: 4b11777c024c4aa2
  member-email-addresses: 273daa8c6d54a2e2
title_source: 23ac3a7fe9ee72a2
title_generated: 99e203b79a12e3b3
---

<!-- translation-section: introduction -->

# メンバー管理

グループページの**メンバー**タブでは、メンバー一覧の表示、メンバーの絞り込みや検索、メンバーシップ設定の管理ができます。

- **[役割と権限](/en/user_manual/groups/settings/permissions):** メンバーの操作メニューから**管理者**、**モデレーター**、または**メンバー**を割り当て、各役割でできることを比較できます。
- **[メンバーの招待](/en/user_manual/groups/inviting_people):** メールまたは共有リンクで新しいメンバーを招待し、保留中の招待を再送信したり、参加リクエストを確認したりできます。
- **[代理投票者](/en/user_manual/groups/delegated_voters):** メンバーを代理人に指定すると、投票の対象者として招待できるようになります。
- **[加重投票](/en/user_manual/polls/weighted_voting):** **投票の重みを編集する**を使用して、メンバーのデフォルトの票の重みを設定します。
- **タイトル、メールアドレス、削除:** 以下の操作を使用して、メンバーのタイトルを設定したり、メールアドレスで検索したり、グループからメンバーを削除したりできます。

![Oatmilk Cooperativeのメンバーページにあるメンバー操作メニュー](member_management.png)

<!-- translation-section: administering-your-group -->

## グループの管理

Loomioのグループには、**グループ管理者**、**モデレーター**、**メンバー**の3つの役割があります。各役割でできることの詳しい比較については、[役割と権限](/en/user_manual/groups/settings/permissions)をご覧ください。

グループ管理者は、メンバーの追加と削除、メンバーの権限管理、グループのプライバシー設定の変更、サブスクリプションの管理、メンバーのメールアドレスの確認、グループのデータのエクスポートができます。モデレーターは、グループの管理権限を持たずに、スレッドやアンケートを開始したり、グループ内のすべてのスレッドやコメントをモデレーションしたりできます。

グループを作成した人は、初期設定でグループ管理者になります。常に誰かがグループを管理できるように、グループ管理者を少なくとも2人にすることをお勧めします。グループ管理者とモデレーターの人数に制限はありません。

メンバーの役割を変更するには、**メンバー**タブで名前の横にある操作メニューを開き、**メンバー**、**モデレーター**、または**管理者**を選択します。

![メンバーのメニューにある管理者への変更操作](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## サブグループの管理

親グループの管理者は、秘密ではないどのサブグループにも参加し、自分自身をサブグループの管理者にすることができます。

サブグループのページで**グループに参加**を選択します。

![非公開のOatmilk Cooperativeサブグループにあるグループ参加ボタン](member_join_subgroup.png)

サブグループのメンバーになったら、そのサブグループの**メンバー**タブで自分の名前の横にある操作メニューを開き、**管理者**を選択します。

>[!Note]
>これは、[**秘密**のサブグループ](/en/user_manual/groups/subgroups#permissions)には適用されません。

<!-- translation-section: removing-members -->

## メンバーの削除

グループ管理者は、誰でもグループから削除できます。メンバーの招待と参加リクエストの承認権限を持つモデレーターも、一般メンバーを削除したり保留中の招待をキャンセルしたりできますが、グループ管理者やモデレーターを削除できるのはグループ管理者だけです。

メンバーを削除するには、名前の横にある操作メニューを開き、**グループから削除**を選択します。

![メンバーのメニューにあるグループからの削除操作](member_remove.png)

グループから削除されると、次のようになります。

- その人はグループとそのサブグループにアクセスできなくなり、グループの通知も届かなくなります。
- その人の既存のコメントや投票はそのまま残ります。
- 非公開のアンケートは、その人のダッシュボードと投票リストに表示されなくなります。公開のアンケートは引き続き閲覧できますが、再び招待されない限り投票できません。アンケートが締め切り済みの間に脱退した場合も、再開時に投票する権限は引き継がれません。

削除したメンバーは、後で再びグループに追加できます。再参加すると、アクセスと、投票受付中のアンケートでの既存の投票が復元されます。

<!-- translation-section: leaving-group -->

## グループからの脱退

グループを離れるには、グループページの**設定**を開き、**グループを離れる**を選択します。

脱退すると、グループの管理者によって削除された場合と同じように、グループとサブグループへのアクセスが失われます。

![Oatmilk Cooperativeの設定ページにあるグループからの脱退操作](member_leave_group.png)

<!-- translation-section: set-title -->

## タイトルの設定

メンバーのタイトルは、グループ内での役割や、代表している組織を示します。本人またはグループの管理者が、**メンバー**タブで名前の横にある操作メニューから**タイトルを設定する**を選択して、タイトルを設定または変更できます。

![メンバーのメニューにあるタイトルの設定操作](member_set_title.png)

サブグループごとに異なるタイトルを設定できます。

<!-- translation-section: member-email-addresses -->

## メンバーのメールアドレス

メンバーのメールアドレスを確認できるのは、グループの管理者だけです。

グループとそのサブグループのすべてのメンバーのメールアドレスを確認するには、[グループのデータをエクスポート](/en/user_manual/groups/data_export)してCSVファイルを取得し、Microsoft ExcelまたはGoogle スプレッドシートで開きます。

**メンバー**タブでは、メールアドレスでメンバーを検索し、特定の人を見つけて管理することもできます。
