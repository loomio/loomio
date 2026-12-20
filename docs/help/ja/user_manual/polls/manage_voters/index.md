---
title: 有権者の管理
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  invite-guests-or-experts: 8cad53202bef398e
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  send-the-invitations: cba897c1771abe8c
generated:
  introduction: b7795b7385836c84
  invite-people-to-vote-in-a-poll: 5b9970207445f9b1
  invite-guests-or-experts: 4ed19aac084705c5
  engage-people-while-a-poll-is-running: b9e5c8c5c6a8247b
  add-voters-to-the-poll: c3300fb2a3b7d597
  remove-people-from-the-poll: 251b2c3e26d802b7
  remind-people-to-vote: baebba48682b9e9f
  view-notification-history: 363e6183adc396b5
  close-early: 701e0de243a1162e
  reopen: 76ab0000750ed570
  choose-an-audience: ae63fcc508b5ae48
  check-your-recipients: 96cb419e2049bfd8
  send-the-invitations: 58c25cc50ae35bd4
title_source: 10858faa0464257e
title_generated: ecbb5e3fb9bc7db0
---

<!-- translation-section: introduction -->

# 有権者の管理

**有権者の管理**で投票する権限を付与し、提案やアンケートへの参加を招待します。

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## 投票に招待する

アンケートを開始または予約すると、**有権者の管理**が自動的に開き、テンプレートのデフォルトの投票対象（グループまたはスレッド、その[代表者](/en/user_manual/groups/delegated_voters)、または特定の人を選べる空欄）があらかじめ入力された状態になります。投票者を追加せずにウィンドウを閉じると、アンケート上に**有権者の管理**を再び開いて投票権を付与するよう促す表示が出ます。また、アンケートで**有権者の管理**を選択していつでも開くことができます。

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

招待先を選択すると、そこに含まれる人をまとめて招待できます。例えば、**All Hands Sailing Club**を選択すると、そのグループの全員が含まれます。接続されたチャットルームを選択して、そこに招待を投稿することもできます。チャットルームに投稿しても、そのメンバーは投票者として追加されません。

<!-- translation-section: check-your-recipients -->

### 招待に含まれる人を確認する

招待先を選択すると、その名前と含まれる人数が欄に表示されます。招待を送信する前に、この人数を確認します。

招待先の名前を選択すると、個々の人の一覧が展開されます。名前の横にある**×**を選択すると、その人を今回の招待から除外できます。グループから削除されることはありません。

![グループの招待先を展開した状態。各人の名前と削除ボタンが表示されています](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### 名前やメールアドレスで追加する

名前を入力して候補から選択したり、メールアドレスを入力して新しい人を招待したりすることもできます。同じ招待に複数の人を追加できます。

![グループメンバーとメールアドレスで指定したゲストを宛先にし、送信するメッセージを入力した招待](proposal_invite_guest.png)

ゲストには、このアンケートにアクセスする権限が付与されます。アンケートがスレッド内にある場合は、そのスレッドとコメントも閲覧できます。この招待では、スレッドへのコメントの投稿、スレッド内の他のアンケートへの投票、グループ内の他のスレッドの閲覧は許可されません。

<!-- translation-section: send-the-invitations -->

### 招待を送信する

アンケートが属するグループ（ダイレクトスレッドの場合はスレッド）が選択されている場合、**後からこのグループに参加した人にも投票権を付与します**（または**後からこのスレッドに参加した人**）がデフォルトでチェックされており、今後参加するメンバーにも自動的に投票権が付与されます。基準日を設けた選挙など、投票者名簿を固定したい場合はチェックを外します。代表者や個別の人を招待する場合は、新しいグループメンバーに自動的に投票権が付与されることはありません。

何を決めてもらうのかを説明するメッセージを追加し、**招待する**を選択します。招待する人に通知するには、**通知を送信する**にチェックを入れたままにします。投票者に通知する前に[票の重み](/en/user_manual/polls/weighted_voting)を調整したい場合など、通知を送信せずに投票者を追加するには、チェックを外します。

開始日時が設定されたアンケート（開始日時が設定された匿名アンケートを含む）では、開始時刻に投票者へ自動的に通知するには**投票開始時に有権者に通知する**にチェックを入れたままにし、通知せずに投票を開始するにはチェックを外してから、**投票者を追加**を選択します。

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## 招待後の操作

<!-- translation-section: add-voters-to-the-poll -->

### 投票者を追加する

**有権者の管理**を再び開くと、開始日時が設定されたアンケートの開始前を含め、いつでも人を追加できます。新しいメンバーへの自動的な投票権の付与が有効になっている場合はここでオフにすることもでき、開始日時が設定されたアンケートでは投票開始時に投票者へ通知するかどうかを変更できます。このウィンドウには、既存の投票者も最近追加された人から順に表示されます。名前を入力して人を探したり、一覧が長い場合はページ切り替えの操作で確認したりできます。

<!-- translation-section: remove-people-from-the-poll -->

### アンケートから人を削除する

名前の横にあるごみ箱ボタンを選択し、**有権者を削除する**を確認すると、その人がこのアンケートで投票する権限を取り消せます。例えば、理事会の投票を準備する人は、自分に投票する権限がない場合、自分自身を削除できます。

![既存の投票者が表示され、投票者のごみ箱ボタンが強調された「有権者の管理」ウィンドウ](proposal_invite_remove.png)

匿名のアンケートから人を削除することはできません。[票の重み](/en/user_manual/polls/weighted_voting)を使用するアンケートでは、スレッド管理者がここで重みを確認・編集することもできます。

<!-- translation-section: remind-people-to-vote -->

### 投票を促す通知を送る

アンケートで**思い出させる**を選択し、**未投票の人**などの通知先を選んでメッセージを追加した後、**思い出させる**を選択して送信します。

複数の実施中のアンケートについて投票者にまとめて通知を送るには、**アンケート**タブを開き、対象とするアンケートのアイコンを選択して**思い出させる**を選びます。未投票の人、または投票に招待された全員に通知を送れます。選択したアンケートに匿名アンケートが含まれている場合、通知は投票に招待された全員にのみ送信できます。

![未投票の人を宛先にし、決定の期限についてのメッセージを添えた通知](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### 通知履歴を確認する

アンケートの三点メニュー（**⋯**）を開き、**通知履歴**を選択すると、招待された人と各招待の送信日時を確認できます。既読情報を取得できる場合は、招待が読まれたかどうかも確認できます。

![アンケートの招待先が表示された通知履歴](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### 早めに締め切る

全員が投票を終えた場合や、投票の受付を続ける必要がなくなった場合は、**早めに締め切る**を選択します。

<!-- translation-section: reopen -->

### 再開

締め切り済みのアンケートで**再開**を選択し、新しい締め切り日時を設定します。匿名のアンケートを含め、投票が締め切られるまで結果を非表示にするアンケートは再開できません。締め切り前であれば、締め切り日時を延長できます。
