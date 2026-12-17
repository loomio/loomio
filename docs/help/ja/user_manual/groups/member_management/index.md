---
title: メンバー
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: c3332a7f31fd933f
  removing-members: 94afe17a706cb773
  leaving-group: c4c0a65af228ad0b
  set-title: b860d251a5d7e6e8
  member-email-addresses: 0e800419a7bdacc6
  send-invitations-via-email: 904c499356067344
  invite-many-at-once: b16b041c438139ef
  invite-people-to-subgroups: 6c2ac41cc7ac721d
  share-a-link-to-your-group: 3206f1085da2d300
  request-to-join-group: f168a33680677781
  review-membership-requests: adb2b38a2093dabe
  managing-invitations: b169967a7433ee8c
  invitation-notification-history: edfe660cfce18887
  re-send-invitations: eeaab3068492c3d1
  cancelling-invitations: 90a59e1905eafbf6
generated:
  introduction: '00927128b1326621'
  removing-members: 29bc979d14168f82
  leaving-group: 0f9b092d4e29cf5c
  set-title: 4e7b3b237b4c1ca4
  member-email-addresses: 273daa8c6d54a2e2
  send-invitations-via-email: eb1e794004caf4be
  invite-many-at-once: 65f10dc217f091de
  invite-people-to-subgroups: 89673b820c0c9425
  share-a-link-to-your-group: d36f54ee8f24da8e
  request-to-join-group: 00e1b390ab12654f
  review-membership-requests: 34312b95327c992f
  managing-invitations: 5590be764d34990f
  invitation-notification-history: 9fa95940c055b784
  re-send-invitations: a944a4dcade1475a
  cancelling-invitations: e6d8ba9868542426
title_source: 1044a4c056d0d685
title_generated: 3857b0fa5dfd1478
---

<!-- translation-section: introduction -->

# メンバー

グループページの**メンバー**タブでは、メンバー一覧の表示や検索、新しいメンバーの招待、参加申請の確認、メンバーシップの管理ができます。

- **[役割と権限](/en/user_manual/groups/settings/permissions):** メンバーの操作メニューから**管理者**、**モデレーター**、または**メンバー**を割り当て、各役割でできることを比較できます。
- **[代理投票者](/en/user_manual/groups/delegated_voters):** メンバーを代理人に指定すると、投票の対象者として招待できるようになります。
- **[加重投票](/en/user_manual/polls/weighted_voting):** **投票の重みを編集する**を使用して、メンバーのデフォルトの票の重みを設定します。

![All Hands Sailing Clubのメンバーページにあるメンバー操作メニュー](member_management.png)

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

グループ管理者およびメンバーを追加する権限を持つメンバーは、**メンバー**タブの**参加申請**から申請を確認できます。

![承認と衰退の操作が強調表示された参加申請パネル](group_review_request_to_join.png)

各申請に対して、次の操作を行えます。

- **承認**すると、申請者をメンバーとして追加し、通知を送信します。
- **拒否**すると、申請者に通知せず、再申請も許可せずに申請を終了します。
- **衰退**すると、メールと通知で理由を送信します。申請者は後で新しい申請を送信できます。

<!-- translation-section: managing-invitations -->

## 招待の管理

**メンバー**タブでフィルターメニューを開き、**招待状**を選択すると、保留中の招待を確認できます。招待の横にある操作メニューから管理できます。

![配信履歴、再送信、キャンセルの選択肢が表示された保留中の招待の操作メニュー](group_invite_actions.png)

招待された人が承認する前に、グループ管理者に設定したり、タイトル（例：「Race Officer」）を設定したりすることもできます。

<!-- translation-section: invitation-notification-history -->

### 招待の配信履歴

招待メールが届かない場合、グループ管理者は配信状況を確認できます。**メンバー**タブで名前の横にある操作メニューを開き、**招待の配信履歴**を選択すると、招待が送信された日時や記録された配信上の問題を確認できます。

<!-- translation-section: re-send-invitations -->

### 招待を再送信する

招待メールを紛失したり見落としたりした場合は、**メンバー**タブで名前の横にある操作メニューを開き、**招待状を再送信する**を選択します。

<!-- translation-section: cancelling-invitations -->

### 招待をキャンセルする

メールアドレスを間違えて入力した場合や、招待を取り消したい場合は、**メンバー**タブで招待の横にある操作メニューを開き、**招待をキャンセルする**を選択します。

<!-- translation-section: set-title -->

## タイトルの設定

メンバーのタイトルは、グループ内での役割や、代表している組織を示します。本人またはグループ管理者が、**メンバー**タブで名前の横にある操作メニューから**タイトルを設定する**を選択して、タイトルを設定または変更できます。

![All Hands Sailing Clubにおけるメンバーの役割タイトルを表示するタイトル設定モーダル](member_set_title_modal.png)

サブグループごとに異なるタイトルを設定できます。

<!-- translation-section: member-email-addresses -->

## メンバーのメールアドレス

メンバーのメールアドレスを確認できるのは、グループの管理者だけです。

グループとそのサブグループのすべてのメンバーのメールアドレスを確認するには、[グループのデータをエクスポート](/en/user_manual/groups/data_export)してCSVファイルを取得し、Microsoft ExcelまたはGoogle スプレッドシートで開きます。

**メンバー**タブでは、メールアドレスでメンバーを検索し、特定の人を見つけて管理することもできます。

<!-- translation-section: removing-members -->

## メンバーの削除

グループ管理者は、誰でもグループから削除できます。メンバーの招待と参加リクエストの承認権限を持つモデレーターも、一般メンバーを削除したり保留中の招待をキャンセルしたりできますが、グループ管理者やモデレーターを削除できるのはグループ管理者だけです。

メンバーを削除するには、名前の横にある操作メニューを開き、**グループから削除**を選択します。

グループから削除されると、次のようになります。

- その人はグループとそのサブグループにアクセスできなくなり、グループの通知も届かなくなります。
- その人の既存のコメントや投票はそのまま残ります。
- 非公開のアンケートは、その人のダッシュボードと投票リストに表示されなくなります。公開のアンケートは引き続き閲覧できますが、再び招待されない限り投票できません。アンケートが締め切り済みの間に脱退した場合も、再開時に投票する権限は引き継がれません。

削除したメンバーは、後で再びグループに追加できます。再参加すると、アクセスと、投票受付中のアンケートでの既存の投票が復元されます。

<!-- translation-section: leaving-group -->

## グループからの脱退

グループを離れるには、グループページの**設定**を開き、**グループを離れる**を選択します。

脱退すると、グループの管理者によって削除された場合と同じように、グループとサブグループへのアクセスが失われます。
