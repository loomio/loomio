---
title: ランク投票
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/rank/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 87139467d47ffacb
  when-to-use-rank: e38de19bad6b3e55
  example-rank-bottle-designs: d1982feef0f1fa98
  set-up-the-poll: 6c9f324805f7feaa
  vote: e4675cedc5434506
  read-the-results: fd72ac1016b0b316
  share-an-outcome: 0d3ad2f5f5cbeb61
generated:
  introduction: 696b1c254912dcdb
  when-to-use-rank: 2534f996978e0b62
  example-rank-bottle-designs: a71fc5ec29a3ae08
  set-up-the-poll: 9d49feec6277a491
  vote: 9b87b0757fae8a8d
  read-the-results: 446c7c5b6e6faf38
  share-an-outcome: 82951d2ff5786efa
title_source: 256dc1a57370350e
title_generated: 42ea0cde5717b745
---

<!-- translation-section: introduction -->

# ランク投票

ランク投票では、グループ全体の希望順位を求めます。参加者は選択肢を希望する順に並べ、Loomioは上位の選択肢により多くのポイントを付与します。

<!-- translation-section: when-to-use-rank -->

## ランク投票を使う場面

希望順位が重要で、全体としての順位を一つにまとめたい場合にランク投票を使います。次のような用途に適しています。

- 役職に就く候補者を1人選びます。
- 作業計画に含めるプロジェクトの順序を決めます。
- 会議で扱う議題の優先順位を決めます。
- 第一希望に加えて、代替の選択肢を選びます。
- 多数の候補を絞り込み、順位付きの候補一覧にまとめます。

ランク投票はポイントに基づいて順位を決める方式で、比例代表制ではありません。単記移譲式投票（STV）を使って1人以上の人を選出するには、[選挙](/en/user_manual/polls/stv/)を使います。

<!-- translation-section: example-rank-bottle-designs -->

## 例：練習用ディンギーのクラスに順位を付ける

All Hands Sailing Clubは、次の艇数拡大に向けて、4つのディンギーのクラスに順位を付けるようコーチとセーラーに依頼します。参加者は、初心者にとっての安定性、艤装にかかる時間、予備部品の入手しやすさ、艇庫のラックスペースを検討します。

<!-- translation-section: set-up-the-poll -->

## アンケートを設定する

順位付けによって何を決めるのかを示し、選択肢を追加します。**選択肢の数**を設定して、各参加者が順位を付けられる選択肢の数を指定します。例えば、投票者が最大3つの選択肢に順位を付けられる場合、第一希望には3ポイント、第二希望には2ポイント、第三希望には1ポイントが付与され、順位を付けなかった選択肢は0ポイントになります。

![4つの練習用ディンギーのクラスと選択肢の数が表示されたランク投票アンケートのフォーム](form.png)

すべての選択肢の順位が必要な場合は、すべてに順位を付けることを必須にします。参加者がすべてに順位を付けるための情報を十分に持っていない可能性がある場合は、少ない数の選択肢でも投票できるようにします。選択肢をランダムな順序で表示すると、先に表示される選択肢が有利になるのを防ぐのに役立ちます。

<!-- translation-section: vote -->

## 投票する

参加者は選択肢をドラッグして希望する順に並べます。1番が第一希望です。順位付けを説明する投票の理由も追加できます。

![4つのディンギーのクラスを希望順に並べ替え、投票の理由を追加している画面](voting.png)

この例では、投票者は**RS Feva**を1位にし、最小限の船体メンテナンスで子どもから大人までのセーリング入門を橋渡しできる点を説明しています。

<!-- translation-section: read-the-results -->

## 結果を読む

結果では、すべての投票を集計し、ポイントに基づく全体の順位を示します。各選択肢について、次の項目が表示されます。

- **ランク**：集計結果での順位です。
- **ポイントの割合**：順位付けで付与された全ポイントに占める割合です。
- **ポイント**：すべての投票で付与されたポイントの合計です。
- **平均**：投票者1人当たりの平均ポイントです。
- **投票者**：その選択肢に順位を付けた人数です。

![順位、ポイントの割合、合計ポイント、平均、投票者数が表示されたランク投票アンケートの結果](results.png)

この例では、**RS Feva**が1位で、**Optimist**、**ILCA / Laser**が続きます。クラブは1位のクラスを最初に検討し、残りを順位順に代替の選択肢として残しておけます。

投票の傾向が異なっていても、ポイントの合計が同じになることがあります。選択肢のポイントが僅差の場合や、重要な決定を行う場合は、個々の投票内容と投票の理由を確認します。

<!-- translation-section: share-an-outcome -->

## 結論を共有する

アンケートが締め切られたら、結論を共有します。グループがどの選択肢を採用するのか、実現できなかった場合はどうするのかを示します。結論の仕組みについては、[結論を共有する](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome)を参照してください。
