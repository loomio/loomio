---
title: メンバーの招待と管理
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: d684b4e01211a1a1
  removing-members: ea94fe3e71268e1d
  leaving-group: c4c0a65af228ad0b
  set-title: 6b374ac3ef177f32
  member-email-addresses: 0e800419a7bdacc6
  send-invitations-via-email: 904c499356067344
  invite-many-at-once: b16b041c438139ef
  invite-people-to-subgroups: 6c2ac41cc7ac721d
  share-a-link-to-your-group: 3206f1085da2d300
  request-to-join-group: f168a33680677781
  review-membership-requests: 650a1702c2f36a58
  managing-invitations: 144f5ae0beb7f29b
  invitation-notification-history: 653e004e90fc7151
  re-send-invitations: 340ee726e7700efa
  cancelling-invitations: 2df37a364dfeaf72
generated:
  introduction: 32b7829d1b69c0ec
  removing-members: 1003b926ccda1205
  leaving-group: 0f9b092d4e29cf5c
  set-title: 628347fef9c2d4e2
  member-email-addresses: 273daa8c6d54a2e2
  send-invitations-via-email: eb1e794004caf4be
  invite-many-at-once: 65f10dc217f091de
  invite-people-to-subgroups: 89673b820c0c9425
  share-a-link-to-your-group: d36f54ee8f24da8e
  request-to-join-group: 00e1b390ab12654f
  review-membership-requests: 72c288b85f6ad851
  managing-invitations: 9ad0b74e6c4dea99
  invitation-notification-history: 4abb7bb46c342596
  re-send-invitations: 6968e49b966180df
  cancelling-invitations: 4b73f26550a81df3
title_source: cd83b406c47bdccf
title_generated: 05f3bf4cad16eef4
---

<!-- translation-section: introduction -->

# メンバー

グループページの**メンバー**タブでは、メンバー一覧の表示や検索、新しいメンバーの招待、参加申請の確認、メンバーシップの管理ができます。

- **[グループの役割](/en/user_manual/groups/roles):** **メンバー**タブで1人以上のメンバーを選択し、**役割**を使用して**管理者**、**モデレーター**、または**メンバー**を割り当て、各役割でできることを比較できます。
- **[グループの権限](/en/user_manual/groups/settings/permissions):** メンバーの招待、参加申請の確認、グループ内のコンテンツの作成や管理を行える人を設定します。
- **[代理投票者](/en/user_manual/groups/delegated_voters):** メンバーを代理人に指定すると、投票の対象者として招待できるようになります。
- **[加重投票](/en/user_manual/polls/weighted_voting):** **投票の重みを編集する**を使用して、メンバーのデフォルトの票の重みを設定します。

**メンバー**タブでメンバーの行をクリックするとプロフィールを表示でき、アバターを選択するとチェックボックスと操作ツールバーが表示されます。1人に対して操作するほか、複数人を選択したり、ページ全体の選択を現在のフィルターに一致するすべてのメンバーに拡張したりできます。役割、タイトル、代理人の変更時には、確認バナーに**元に戻す**ボタンが表示されます。

![All Hands Sailing Clubのメンバーページにあるメンバー選択ツールバー](member_management.png)

<!-- translation-section: send-invitations-via-email -->

## メールで招待を送信する

**メンバー**タブ（またはグループページの**メンバー**カード）で**招待する**を選択すると、1回限りの招待リンクを含むメールを送信できます。受信者は既存のLoomioアカウントで参加するか、新しいアカウントを作成できます。

![宛先メールアドレス、サブグループのチェックボックス、招待メッセージを含むメール招待フォーム](group_invite_email.png)

<!-- translation-section: invite-many-at-once -->

### 複数の人を一度に招待する

メールアドレスをカンマまたはスペースで区切って入力または貼り付けることで、一度に最大100人まで招待できます。

組織内のグループに招待する場合は、所属している親グループや関連するサブグループを選択することもできます。選択したグループを展開して個別のメンバーを表示し、招待したくない人を除外できます。すでにメンバーになっている人は自動的に除外されます。

>[!Tip]
>GoogleスプレッドシートやMicrosoft Excelからメールアドレスの列をコピーして、招待フィールドに直接貼り付けることができます。

**招待する**を選択すると、Loomioは現在の言語で、各アドレスに固有の1回限りの招待リンクを送信します。

<!-- translation-section: invite-people-to-subgroups -->

### サブグループに招待する

親グループに招待する際、同時に1つ以上のサブグループにも追加できます。招待を承認したときに参加させたいサブグループにチェックを入れます。

<!-- translation-section: share-a-link-to-your-group -->

## グループへのリンクを共有する

**共有**を選択すると、ニュースレター、チャットチャンネル、メール、ウェブサイトなどで再利用できる招待リンクを生成できます。**紹介メッセージを含める**をオンにすると、リンクと一緒に短いメッセージをコピーできます。

![再利用可能なリンクとコピーボタンが表示された共有可能な招待リンクモーダル](group_invite_sharable_link.png)

既存のリンクから参加できないようにするには、**リンクをリセットする**を選択します。これにより古いリンクが無効になり、新しいリンクが作成されます。

<!-- translation-section: request-to-join-group -->

## グループへの参加申請

公開グループまたは非公開グループでは、`https://www.loomio.com/group-name` のようなグループURLから参加申請を送ることができます。訪問者は公開されているグループの詳細を確認し、**グループに参加する**を選択して参加時の質問に回答し、申請を送信します。

参加時の質問を使うと、申請者が自己紹介や参加を希望する理由を伝えることができます。

![All Hands Sailing Clubに自己紹介する申請者の参加申請フォーム](group_request_to_join.png)

[グループのプライバシー](/en/user_manual/groups/settings/privacy#how-people-join)で**参加を申請します**を選択すると、参加申請の確認が必要になります。グループ設定で参加時の質問をカスタマイズすることもできます。

<!-- translation-section: review-membership-requests -->

### 参加申請を確認する

グループ管理者、および[メンバーの招待と申請の承認を行える人](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests)で許可されたモデレーターやメンバーは、**メンバー**タブの**参加申請**から申請を確認できます。保留中の申請を1件以上選択すると、操作ツールバーが開きます（またはリストの上にある選択ボタンを使用します）。

![承認、衰退、拒否のツールバーが強調表示された参加申請パネル](group_review_request_to_join.png)

ツールバーから次の操作を行えます。

- **承認**：申請者をメンバーとして追加し、通知を送信します。
- **衰退**：メールと通知で共通の理由を送信します。申請者は後で新しい申請を送信できます。
- **拒否**：申請者に通知せず、再申請も許可せずに申請を終了します（確認バナーに**元に戻す**の選択肢が表示されます）。

<!-- translation-section: managing-invitations -->

## 招待の管理

**メンバー**タブでフィルターメニューを開き、**招待状**を選択すると、保留中の招待を確認できます。保留中の招待のアバターをクリックして1件以上選択すると、操作ツールバーから管理できます。

![再送信、役割、タイトル、履歴、削除の操作が表示された保留中の招待のツールバー](group_invite_actions.png)

招待された人が承認する前に、役割を割り当てたり、タイトル（例：「Race Officer」）を設定したりすることもできます。

<!-- translation-section: invitation-notification-history -->

### 招待の配信履歴

招待メールが届かない場合、グループ管理者は配信状況を確認できます。**メンバー**タブでその人のアバターを選択して**履歴**を選ぶと、招待が送信された日時や記録された配信上の問題を確認できます。

<!-- translation-section: re-send-invitations -->

### 招待を再送信する

招待メールを紛失したり見落としたりした場合は、**メンバー**タブで1件以上の保留中の招待を選択し、**再送信**を選びます。

<!-- translation-section: cancelling-invitations -->

### 招待をキャンセルする

メールアドレスを間違えて入力した場合や、招待を取り消したい場合は、**メンバー**タブで1件以上の保留中の招待を選択し、**削除**を選びます。

<!-- translation-section: set-title -->

## タイトルの設定

メンバーのタイトルは、グループ内での役割や、代表している組織を示します。**メンバー**タブで自分のアバターを選択して**タイトルを設定する**を選ぶと、自分のタイトルを更新できます。グループ管理者は、1人以上のメンバーを選択して**タイトルを設定する**を選ぶことで、複数人のタイトルをまとめて設定またはクリアできます。

![All Hands Sailing Clubにおけるメンバーの役割タイトルを表示するタイトル設定モーダル](member_set_title_modal.png)

サブグループごとに異なるタイトルを設定できます。

<!-- translation-section: member-email-addresses -->

## メンバーのメールアドレス

メンバーのメールアドレスを確認できるのは、グループの管理者だけです。

グループとそのサブグループのすべてのメンバーのメールアドレスを確認するには、[グループのデータをエクスポート](/en/user_manual/groups/data_export)してCSVファイルを取得し、Microsoft ExcelまたはGoogle スプレッドシートで開きます。

**メンバー**タブでは、メールアドレスでメンバーを検索し、特定の人を見つけて管理することもできます。

<!-- translation-section: removing-members -->

## メンバーの削除

グループ管理者は、誰でもグループから削除できます。[メンバーの招待と申請の承認を行える人](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests)で権限を与えられたモデレーターも、一般メンバーを削除したり保留中の招待をキャンセルしたりできますが、グループ管理者やモデレーターを削除できるのはグループ管理者だけです。

1人以上のメンバーを削除するには、**メンバー**タブで対象のアバターを選択し、**削除**を選びます。サブグループがある親グループでは、参加済みのメンバーを選択して**サブグループに追加**を選ぶことで、まとめてサブグループに追加することもできます。

グループから削除されると、次のようになります。

- その人はグループとそのサブグループにアクセスできなくなり、グループの通知も届かなくなります。
- その人の既存のコメントや投票はそのまま残ります。
- 非公開のアンケートは、その人のダッシュボードと投票リストに表示されなくなります。公開のアンケートは引き続き閲覧できますが、再び招待されない限り投票できません。アンケートが締め切り済みの間に脱退した場合も、再開時に投票する権限は引き継がれません。

削除したメンバーは、後で再びグループに追加できます。再参加すると、アクセスと、投票受付中のアンケートでの既存の投票が復元されます。

<!-- translation-section: leaving-group -->

## グループからの脱退

グループを離れるには、グループページの**設定**を開き、**グループを離れる**を選択します。

脱退すると、グループの管理者によって削除された場合と同じように、グループとサブグループへのアクセスが失われます。
