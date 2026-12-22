---
title: データのエクスポート
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: 63287dc9082ca149
  export-data: 872577bec78d121b
  export-group-data-as-csv: 292124533878edc4
  export-group-data-as-html: 679e604868350007
  export-group-data-as-json: 885537baf00e94cc
  import-your-group-data-on-another-loomio-server: dc2a0eba5f0b4831
  export-members-as-csv: 12d6b05eee0a2f60
  export-polls-as-csv: e78ff998c1124534
  export-group-data-as-xlsx: 1019978f25655900
  what-group-exports-exclude: 8c12f2d1df374ec3
  export-individual-poll: 8227478c24dcd68a
title_source: 29049648f87b87f5
title_generated: e8a1a8a6aba2c93d
---

<!-- translation-section: introduction -->

# グループデータのバックアップまたはエクスポート

<!-- seo-description: Loomioグループのメンバー、アンケート、XLSXおよびCSVの完全なアーカイブ、HTMLアーカイブ、JSONバックアップ、個別のアンケート結果をエクスポートします。 -->

グループデータのエクスポートでは、次のことができます。

- グループのメンバー一覧、役割、肩書き、代表者ステータス、票の重みを表計算ソフトで確認できます。
- グループとサブグループ全体のすべてのアンケートと結論をまとめた決定台帳をエクスポートできます。
- グループのスレッド、コメント、アンケート、投票をXLSXワークブック、テーブルごとのCSVファイル、またはHTMLアーカイブとして保管したり分析したりできます。
- 個別のアンケートの結果をXLSX、CSV、またはBLT形式でエクスポートできます。
- 記録用に[スレッドを印刷したり、PDFやMarkdownとして保存したり](/en/user_manual/discussions/using_discussions#print)できます。
- ユーザー、スレッド、アンケート、ファイルを含むグループを、別のLoomioサーバーに移行できます。

Loomioのホスティングサービスから[セルフホストのサーバー](https://github.com/loomio/loomio)へ移行する場合に、この機能を利用できます。独自のサーバーを運用していて、米国、EU、オーストラリアにあるLoomioのマネージドホスティングへ移行したい場合は、[お問い合わせください](/contact)。

loomio.comから地域別サービス（ヨーロッパ向けのloomio.eu、またはオーストラリアとニュージーランド向けのloomio.nz）へグループを移行したい場合は、[お問い合わせください](/contact)。

<!-- translation-section: export-data -->

## グループデータのエクスポート

グループデータをエクスポートできるのは、グループ管理者のみです。グループページで**設定**を開き、**グループデータのエクスポート**を選択します。

![CSV、XLSX、HTML、JSONのダウンロード選択肢が表示されたグループデータのエクスポートページ](group_export_group_data.png)

Loomioはバックグラウンドでグループのエクスポートを準備し、ファイルの準備ができるとダウンロードリンクをメールで送信します。リンクは1週間有効です。

| 形式 | 出力 | 適した用途 |
| --- | --- | --- |
| **メンバー (CSV)** | 単一の `.csv` ファイル | 投票や総会の前に、メンバー、役割、肩書き、代表者、票の重みを確認する |
| **アンケート (CSV)** | 単一の `.csv` ファイル | アンケート、参加者数、設定、結論をまとめた決定台帳を確認する |
| **すべてのグループデータ (XLSX)** | 単一の `.xlsx` ワークブック（7タブ） | 解凍せずにLibreOffice、Google Sheets、Numbers、またはExcelですべてのグループテーブルを開く |
| **すべてのグループデータ (CSV zip)** | テーブルごとに1つの `.csv` をまとめた `.zip` | セルの文字数制限なしで、スクリプトや表計算ソフトでグループの全履歴を分析する |
| **HTML (zip)** | リンクされた `.html` ページをまとめた `.zip` | グループ、サブグループ、スレッド、アンケート、メンバーをWebブラウザでオフライン閲覧する、またはページを印刷する |
| **JSON** | 単一の `.json` ファイル | グループをセルフホストのLoomioサーバーへ移行する、または完全なバックアップを取得する |

<!-- translation-section: export-members-as-csv -->

### メンバーをCSVとしてエクスポート

**メンバーをCSVとしてエクスポート**を選択すると、グループおよび対象となるサブグループのすべての有効なメンバーシップを、グループごとにメンバー1行で一覧化した単一の `.csv` ファイルが生成されます。準備ができると、1週間有効なダウンロードリンクがメールで送信されます。

含まれる列は次のとおりです。

- `Group ID` および `Group name`
- `User ID`、`User name`、および `User email`
- `Admin` および `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` および `Accepted at`

選挙や[加重投票](/en/user_manual/polls/weighted_voting)の準備をする際に、アンケートを開始する前に全員の代表者ステータス、役割、票の重みを表計算ソフトで確認したい場合に便利です。

<!-- translation-section: export-polls-as-csv -->

### アンケートをCSVとしてエクスポート

**アンケートをCSVとしてエクスポート**を選択すると、グループおよび対象となるサブグループのすべてのエクスポート可能なアンケートを網羅した、単一の `.csv` 形式の決定台帳が生成されます。準備ができると、1週間有効なダウンロードリンクがメールで送信されます。

含まれる列は次のとおりです。

- `ID`、`Key`、`Group ID`、`Group name`、および `Topic ID`
- `Title`、`Poll type`、`Author ID`、および `Author name`
- `Opened at`、`Closing at`、および `Closed at`
- `Vote count cast` および `Vote count eligible`
- `Weighted voting`、`Anonymous`、および `Hide results`
- `Outcome statement` および `Poll URL`

投票が締め切られるまで結果を非表示にする設定のアンケートがまだ実施中の場合、`Outcome statement` はアンケートが締め切られるまで空欄になります。実施中の匿名アンケートは、締め切られるまで除外されます。

<!-- translation-section: export-group-data-as-xlsx -->

### すべてのグループデータをXLSXとしてエクスポート

**すべてのグループデータをXLSXとしてエクスポート**を選択すると、バックグラウンドで単一の `.xlsx` 形式の表計算ワークブックが生成されます。準備ができると、1週間有効なダウンロードリンクがメールで送信されます。

ワークブックには7つのタブ（`Groups`、`Memberships`、`Discussions`、`Comments`、`Polls`、`Stances`、`Outcomes`）が含まれており、CSV zipエクスポートと同じ列構成で、太字の見出し行が固定され、ユーザーのテキストが数式として評価されないよう安全に書き込まれます。XLSX形式では1セルあたり32,767文字の制限があるため、非常に長い投稿は `.xlsx` では切り詰められます。切り詰められていない完全なテキストが必要な場合は、CSV zipまたはJSONエクスポートを使用してください。

<!-- translation-section: export-group-data-as-csv -->

### すべてのグループデータをCSV (zip) としてエクスポート

**すべてのグループデータをCSV (zip) としてエクスポート**を選択すると、バックグラウンドでエクスポートの準備が始まります。完了すると、テーブルごとに個別の `.csv` ファイルをまとめた `.zip` アーカイブのダウンロードリンク（1週間有効）がメールで送信されます。

- `groups.csv` — グループおよび対象となるサブグループ（`ID`、`Key`、`Name`、`Description`、`Created at`）
- `memberships.csv` — 対象グループ全体の有効なメンバーシップ（**メンバーをCSVとしてエクスポート**と同じ列構成）
- `discussions.csv` — 保持されているディスカッションのスレッド（`ID`、`Group ID`、`Group name`、`Topic ID`、`Author ID`、`Author name`、`Title`、`Description`、`Created at`）。単独のアンケートはここではなく `polls.csv` に含まれます
- `comments.csv` — 保持されているコメント（`ID`、`Group ID`、`Topic ID`、`Author ID`、`Author name`、`Title`、`Body`、`Created at`）
- `polls.csv` — エクスポート可能なアンケート（`ID`、`Key`、`Group ID`、`Group name`、`Topic ID`、`Author ID`、`Author name`、`Title`、`Details`、`Poll type`、`Weighted voting`、`Anonymous`、`Hide results`、`Vote count cast`、`Vote count eligible`、`Opened at`、`Closing at`、`Closed at`、`Created at`）
- `stances.csv` — 個別の投票（`ID`、`Poll ID`、`Participant ID`、`Author name`、`Weight`、`Reason`、`Latest`、`Cast at`、`Created at`、`Updated at`）
- `outcomes.csv` — 記録されたアンケートの結論（`ID`、`Poll ID`、`Author ID`、`Statement`、`Created at`、`Updated at`）

`Topic ID` によって、`discussions.csv`、`polls.csv`、`comments.csv` の間で同じスレッドに属する行が紐づけられます。各テーブルが1つの見出し行を持つ個別のCSVファイルになっているため、どのファイルもLibreOffice、Google Sheets、Numbers、Excel、またはデータスクリプトで直接開き、手動で整形することなく並び替えやフィルタリングができます。

<!-- translation-section: export-group-data-as-html -->

### グループデータをHTMLとしてエクスポート

**グループデータをHTMLとしてエクスポート**を選択すると、バックグラウンドでオフライン閲覧可能なグループのHTMLアーカイブが生成されます。準備ができると、1週間有効なダウンロードリンクがLoomioからメールで送信されます。

ダウンロードしたファイルを解凍し、任意のWebブラウザで `index.html` を開きます。アーカイブはグループのレイアウトを再現しており、以下のリンクされたページが含まれています。

- メイングループと含まれる各サブグループ（**スレッド**、**アンケート**、**メンバー**、**サブグループ**のタブとリアルタイムフィルター付き）
- 保持されているすべてのディスカッションのスレッド（`threads/`）：ページ分割されていない完全なアクティビティストリーム、コメント、埋め込まれたアンケートの結果、各アンケートへのリンクを含む
- エクスポート可能なすべてのアンケート（`polls/`）：投票ルール、結果、結論、個別の投票と理由（非匿名アンケートの場合）、単独アンケートのコメントを表示

アーカイブ内のページは、Loomioのスレッドやアンケートで**印刷する**を選択したときと同じ印刷用レイアウトを使用しています。メンバー一覧では、メンバーのメールアドレスは省略されます。

<!-- translation-section: export-group-data-as-json -->

### グループデータをJSONとしてエクスポート

完全なバックアップを取得したり、グループデータをセルフホストのLoomioサーバーへ移行したりするには、JSONを使用します。Loomioはバックグラウンドでエクスポートを作成し、1週間有効なダウンロードリンクをメールで送信します。

JSONエクスポートには次のものが含まれます。

- グループ、そのメンバー、参加申請
- 対象のグループのスレッド、コメント、リアクション、タグ、テンプレート、通知、および関連レコード
- アンケート、選択肢、投票、結論（匿名アンケートは締め切り後にのみ含まれます）
- 所属しているサブグループ
- 親グループの管理者として親グループをエクスポートする場合、所属していないものも含め、公開、非公開、および親グループに表示されるサブグループ
- 対象のコンテンツに添付されたファイルや画像への参照

<!-- translation-section: what-group-exports-exclude -->

### グループエクスポートに含まれないもの

メンバーのプライバシーと投票の公正性を保護するため、グループエクスポート（CSV、XLSX、HTML、JSON）には次のものは含まれません。

- 所属していない秘密のサブグループ、およびそのメンバー情報とコンテンツ
- 削除済み、または削除待ちのサブグループやレコード
- まだ締め切られていない匿名アンケート
- 投票が締め切られるまで結果を非表示にする設定になっている実施中のアンケートの投票や結論（CSV、XLSX、HTMLエクスポートの場合）
- 非表示にされた投票の理由
- グループに属していないダイレクトスレッドやアンケート

<!-- translation-section: export-individual-poll -->

## 個別のアンケートをエクスポート

1つのアンケートの詳細な結果とすべての投票をエクスポートするには、アンケートのアクションメニュー（`...`）を開き、**印刷する**、**結果をエクスポート (XLSX)**、または **結果をエクスポート (CSV)** を選択します。アンケートを閲覧できる人なら誰でも印刷でき、結果が閲覧可能になると誰でもXLSXまたはCSVをエクスポートできます。投票が締め切られるまで結果を非表示にする設定のアンケートでは、締め切りまで結果と投票が非表示になります。

**結果をエクスポート (XLSX)** は、3つの整理されたタブを含む単一の `.xlsx` ワークブックを即座にダウンロードします。

- `Poll` — アンケートのメタデータ、参加者数、グループとスレッドの背景説明、結論、URLのキー・バリュー形式の概要
- `Options` — 各選択肢の順位、票数、加重なしスコア、加重スコア、割合、平均
- `Votes` — 各投票者の行（`voter_id`、`voter_name`、`member_title`、`delegate`、`vote_weight`、`created_at`、`updated_at`、`cast_at`、`none_of_the_above`、`reason`、`reason_format`、およびアンケートの選択肢ごとの1列）。投票に招待されたがまだ投票していない人の場合、`cast_at` は空欄になります。匿名アンケートでは、個人を特定できるタイムスタンプや票の重みは省略されます

**結果をエクスポート (CSV)** は、同じ3つのセクション（`poll`、`poll_options`、`votes`）を単一の `.csv` ファイルとしてダウンロードします。

単記移譲式投票（STV）選挙では、アンケートのアクションメニューから **投票用紙の輸出（BLT）** を選択して、独立した検証のためにOpenSTV `.blt` 形式で投票パターンをダウンロードすることもできます。

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## 別のLoomioサーバーにグループデータをインポート

このセクションは、セルフホストのLoomioサーバーを運用する管理者向けです。セットアップ手順は、[Loomioリポジトリ](https://github.com/loomio/loomio)をご覧ください。

1. `.json`ファイルをコンテナの`import`フォルダーにコピーします。

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. 実行中のコンテナでRailsコンソールを開きます。

```sh
docker exec -ti loomio-app rails console
```

3. インポートサービスを実行します。

```ruby
GroupExportService.import('/import/your-group-data.json')
```
