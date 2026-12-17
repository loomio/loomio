---
title: 定足数
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: a128d88715a08713
  example-scenario: a57abedb5520187c
title_source: 18ed8b6c5ab90343
title_generated: cc555d51b9c1ff66
---

<!-- translation-section: introduction -->

# 定足数

定足数とは、アンケートが可決されるために参加する必要がある、投票資格を持つ人の最低割合です。意思決定の手続きで一定の参加率が求められる場合に使用します。

[加重投票](/en/user_manual/polls/weighted_voting)では、定足数の計算に票の重みを使用します。例えば、Mateoの票の重みが`2`、Ryanの票の重みが`1`、Joの票の重みが`1`の場合、Mateoだけが投票すると、投票資格を持つ人の票の重みの合計の半分が参加したことになります。Ryanも投票すると、参加率は75％となり、60％の定足数を満たします。

アンケートを作成する際に、**その他の設定**を開き、**定足数**に必要な割合を入力します。定足数が不要な場合は、欄を空白のままにします。

![参加率の定足数を60％に設定した定足数の設定](./quorum-section.png)

[アンケートテンプレート](/en/user_manual/polls/poll_templates/)にも定足数を設定できます。そのテンプレートから作成するアンケートには、設定した定足数が初期設定として適用されます。

定足数に達しないままアンケートが締め切られると、Loomioは定足数を満たさなかったことを表示します。アンケートが自動的に延長または取り消されることはありません。スレッド管理者は、許可されている場合はアンケートを再開するか、今後の対応を説明する結論を共有できます。

<!-- translation-section: example-scenario -->

## 利用例

All Hands Sailing Clubでは、Regional Coastal Championshipsに向けてClub Regatta Reserveから2,800ドルを支出することについて投票しています。

Mateoは**投票を開始する**を選択し、提案テンプレートを選んで、タイトル、詳細、選択肢、期間を入力し、レガッタの資金を担当する5人の委員会メンバーに投票を限定します。クラブでは積立金の支出に60％の参加を求めているため、Mateoは**その他の設定**にある**定足数**に**60**と入力し、提案を開始します。

MateoとRyanが賛成に投票します。グラフは更新されますが、投票資格を持つ5人のうち2人の参加では参加率は40％なので、まだ定足数に達していません。

![5人のうち2人が投票し、まだ定足数に達していない状態](pie-chart-40.png)

続いてJoが賛成に投票します。投票資格を持つ5人のうち3人が参加し、60％の定足数に達しました。定足数の要件に緑色のチェックマークが表示されます。Mateoはアンケートを早めに締め切ることも、残りの投票者の投票を待つこともできます。

![5人のうち3人が投票し、60％の定足数に達した状態](pie-chart-60.png)
