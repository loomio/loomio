---
title: 有権者の管理
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: b041441aec12495c
  invite-people-to-vote-in-a-poll: 98eabbb776d626db
  invite-guests-or-experts: 711aca539fe1c1cd
  remove-people-from-the-poll: f6aedf6bceb5d680
  remind-people-to-vote: 00caa26779b82acf
  view-notification-history: 1c8a7c956215a115
  choose-an-audience: 302da7d63b05ee28
  check-your-recipients: a53aa2f0ad6aa6cf
  new-members-setting: e1dc6c6eb05f801b
  manage-voters-after-saving: 64fa9e905d59ee94
  adding-voters-before-vs-after-opening: 8e7d45bac02e9aff
  remind: 580db49f57b5b708
title_source: 10858faa0464257e
title_generated: ecbb5e3fb9bc7db0
---

<!-- translation-section: introduction -->

# 有権者の管理

提案やアンケートを作成する際のステップ2（**投票者**）で投票できる人を選びます。作成後はいつでもアンケートから**有権者の管理**を再度開き、投票者の確認、人の追加や削除、票の重みの調整を行えます。

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## 投票者を選ぶ

アンケートを作成すると、ステップ2（**投票者**）にはテンプレートのデフォルトの投票対象（グループまたはスレッド、その[代表者](/en/user_manual/groups/delegated_voters)、または特定の人を選べる空欄）があらかじめ入力された状態で始まります。ステップ3（**開始と締め切り**）まで何も保存されず、送信もされません。

<!-- translation-section: choose-an-audience -->

### 招待先を選択する

空の**有権者を探す、または招待する**欄を選択すると、候補が次の順序で表示されます。

- 所属するグループ
- グループに[委任された投票者](/en/user_manual/groups/delegated_voters)がいる場合は、そのグループの**代表者**
- SlackやMicrosoft Teamsなどの接続されたチャットルーム
- サブグループと親グループ
- 個々のメンバー

[ダイレクトスレッド](/en/user_manual/discussions/direct_discussions)では、グループの代わりに**スレッド内の全員**が候補に表示されます。

![グループ、その代表者、チャットルーム、サブグループの候補が表示された「有権者の管理」ウィンドウ](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

招待先を選択すると、そこに含まれる人をまとめて対象に含められます。例えば、**All Hands Sailing Club**を選択すると、そのグループの全員が含まれます。接続されたチャットルームを選択して、そこに招待を投稿することもできます。チャットルームに投稿しても、そのメンバーは投票者として追加されません。

<!-- translation-section: check-your-recipients -->

### 含まれる人を確認する

招待先を選択すると、その名前と含まれる人数が欄に表示されます。次へ進む前に、この人数を確認します。

招待先の名前を選択すると、個々の人の一覧が展開されます。名前の横にある**×**を選択すると、その人をこのアンケートから除外できます。グループから削除されることはありません。

![グループの招待先を展開した状態。各人の名前と削除ボタンが表示されています](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### 名前やメールアドレスで追加する

名前を入力して候補から選択したり、メールアドレスを入力して新しい人を招待したりすることもできます。一度に複数の人を追加できます。

![グループメンバーとメールアドレスで指定したゲストを宛先にし、送信するメッセージを入力した招待](proposal_invite_guest.png)

ゲストには、このアンケートにアクセスする権限が付与されます。アンケートがスレッド内にある場合は、そのスレッドとコメントも閲覧できます。この招待では、スレッドへのコメントの投稿、スレッド内の他のアンケートへの投票、グループ内の他のスレッドの閲覧は許可されません。

<!-- translation-section: new-members-setting -->

### 新しいメンバーへの自動的な投票権付与

アンケートが属するグループ（ダイレクトスレッドの場合はスレッド）が選択されている場合、**後からこのグループに参加した人にも投票権を付与します**（または**後からこのスレッドに参加した人**）がデフォルトでオンになっており、今後参加するメンバーにも自動的に投票する権限が付与されます。基準日を設けた選挙のように投票者名簿を固定したい場合は、チェックを外します。代表者や個別の人を招待する場合は、新しいグループメンバーに自動的に投票する権限は付与されません。

アンケートを作成する際は、**次へ：開始と締め切り**を選択して今すぐ投票を開始するか、開始日時を予約するか、または**下書きとして保存（後で開始）**を選択します（例えば、投票開始前に個別の[票の重み](/en/user_manual/polls/weighted_voting)を調整したい場合など）。詳しくは[ステップ3：開始と締め切り](../settings/#open-and-close)をご覧ください。

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## 保存済みアンケートの投票者を管理する

下書き、予約済み、または実施中のアンケートで**有権者の管理**を選択すると、現在の投票者一覧の確認、投票者の追加や削除、票の重みの調整を行えます。既存の投票者は新しく追加された順に表示されます。**有権者を探す、または招待する**に名前を入力して一覧を絞り込むか、ページ操作を使って長い一覧を閲覧します。

<!-- translation-section: adding-voters-before-vs-after-opening -->

### 投票開始前と実施中の投票者追加の違い

- **投票開始前（下書きまたは予約済み）：** **有権者の管理**で人を追加すると、通知を送信せずに静かに追加されます（**投票者を追加**）。投票者に通知して投票を開始する準備ができたら、アンケートで**投票を開始**または**開始と締め切り**を使用します。
- **投票実施中：** 人または招待先を選択し、何を決定するのかを説明する任意のメッセージを追加して、**招待する**を選択します。招待する人に通知を送る場合は**通知を送信する**にチェックを入れたままにし、通知せずに追加する場合はチェックを外します。

新しいメンバーへの自動的な投票権付与が有効になっている場合、スレッド管理者は**有権者の管理**からオフにすることもできます。

<!-- translation-section: remove-people-from-the-poll -->

### 投票者の削除と票の重みの編集

名前の横にあるごみ箱ボタンを選択し、**有権者を削除する**を確認すると、その人がこのアンケートで投票する権限を取り消せます。例えば、理事会の投票を準備する人は、自分に投票する権限がない場合、自分自身を削除できます。

![既存の投票者が表示され、投票者のごみ箱ボタンが強調された「有権者の管理」ウィンドウ](proposal_invite_remove.png)

投票開始後は、匿名のアンケートから投票者を削除することはできません。

[加重投票](/en/user_manual/polls/weighted_voting)を使用するアンケートでは、スレッド管理者が各投票者の名前の横にある重みを選択して編集したり、**すべての投票の重みを設定する**を選択して全員の重みをリセットしたりできます。匿名の加重投票アンケートでは、票の重みは投票開始前にのみ編集できます。

<!-- translation-section: remind-people-to-vote -->

## 投票者へのリマインドと履歴の確認

<!-- translation-section: remind -->

### 投票を促す通知を送る

実施中のアンケートで**思い出させる**を選択し、**未投票の人**などの通知先を選んでメッセージを追加した後、**思い出させる**を選択して送信します。

複数の実施中のアンケートについて投票者にまとめて通知を送るには、**アンケート**タブを開き、対象とするアンケートのアイコンを選択して**思い出させる**を選びます。未投票の人、または投票に招待された全員に通知を送れます。選択したアンケートに匿名アンケートが含まれている場合、通知は投票に招待された全員にのみ送信できます。

![未投票の人を宛先にし、決定の期限についてのメッセージを添えた通知](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### 通知履歴を確認する

アンケートの三点メニュー（**⋯**）を開き、**通知履歴**を選択すると、招待された人と各招待の送信日時を確認できます。既読情報を取得できる場合は、招待が読まれたかどうかも確認できます。

![アンケートの招待先が表示された通知履歴](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

アンケートの開始、日時の変更、早めに締め切る操作、再開については、[アンケートの管理](../settings/#open-reschedule-close-or-reopen)をご覧ください。
