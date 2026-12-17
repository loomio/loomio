---
title: データのエクスポート
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 91a327e2f704e00c
  export-data: 2f2c22c4e4761706
  export-group-data-as-csv: 16bedbf0212cbbc9
  export-group-data-as-html: c2ab4e19ac7a8630
  export-group-data-as-json: 8152024d6fc611c3
  print-thread-to-pdf: 607702321e8254f7
  import-your-group-data-on-another-loomio-server: dc2a0eba5f0b4831
  export-members-as-csv: 2161bd6eb1f680b2
  export-polls-as-csv: 4ac6454adc1e218a
  export-group-data-as-xlsx: 5b76ded1b3f52b38
  what-group-exports-exclude: 5d386ab11f4e5ad7
  export-individual-poll: f24e2c37c875075e
title_source: 29049648f87b87f5
title_generated: e8a1a8a6aba2c93d
---

<!-- translation-section: introduction -->

# グループデータのバックアップまたはエクスポート

<!-- seo-description: Loomioグループのメンバー、アンケート、XLSXおよびCSVの完全アーカイブ、HTMLアーカイブ、JSONバックアップ、個別のアンケート結果をエクスポートします。 -->

グループデータのエクスポートでは、次のことができます。

- 表計算ソフトでグループのメンバー一覧、権限、肩書き、代表者ステータス、票の重みを確認できます。
- グループおよびサブグループ全体のアンケートと結論をまとめた決定台帳をエクスポートできます。
- グループのスレッド、コメント、アンケート、投票をXLSXワークブック、個別のCSVテーブル、またはHTMLアーカイブとして保管・分析できます。
- 個別のアンケートの結果をXLSX、CSV、またはBLT形式でエクスポートできます。
- [記録用にスレッドやアンケートを印刷したり、PDFとして保存したりできます。](#print-thread-to-pdf)
- ユーザー、スレッド、アンケート、ファイルを含むグループを、別のLoomioサーバーに移行できます。

Loomioのホスティングサービスから[セルフホストのサーバー](https://github.com/loomio/loomio)へ移行する場合に、この機能を利用できます。独自のサーバーを運用していて、米国、EU、オーストラリアにあるLoomioのマネージドホスティングへ移行したい場合は、[お問い合わせください](/contact)。

loomio.comから地域別サービス（ヨーロッパ向けのloomio.eu、またはオーストラリアとニュージーランド向けのloomio.nz）へグループを移行したい場合は、[お問い合わせください](/contact)。

<!-- translation-section: export-data -->

## グループデータのエクスポート

グループデータをエクスポートできるのは、グループ管理者のみです。グループページで**設定**を開き、**グループデータのエクスポート**を選択します。

![Oatmilk Cooperativeの設定ページにあるグループデータのエクスポート操作](group_export_group_data.png)

Loomioはバックグラウンドでグループのエクスポートを準備し、ファイルの準備ができるとダウンロードリンクをメールで送信します。リンクは1週間利用できます。

| 形式 | 出力 | 主な用途 |
| --- | --- | --- |
| **メンバー (CSV)** | 単一の `.csv` ファイル | 投票や年次総会（AGM）の前に、メンバー、権限、肩書き、代表者、票の重みを確認する |
| **アンケート (CSV)** | 単一の `.csv` ファイル | アンケート、参加数、設定、結論をまとめた決定台帳を確認する |
| **すべてのグループデータ (XLSX)** | 単一の `.xlsx` ワークブック（7タブ） | 解凍せずにLibreOffice、Google Sheets、Numbers、またはExcelですべてのグループテーブルを開く |
| **すべてのグループデータ (CSV zip)** | テーブルごとに1つの `.csv` を含む `.zip` | セルの文字数制限なしに、スクリプトや表計算ソフトでグループの全履歴を分析する |
| **HTML** | 単一の `.html` ファイル | グループのディスカッションとアンケートをブラウザーで閲覧可能なアーカイブとして保存する |
| **JSON** | 単一の `.json` ファイル | グループをセルフホストのLoomioサーバーへ移行する、または完全なバックアップを取得する |

<!-- translation-section: export-members-as-csv -->

### メンバーをCSVとしてエクスポート

**メンバーをCSVとしてエクスポート**を選択すると、グループおよび対象となるサブグループ内のすべての有効なメンバーシップを、グループごとに1メンバー1行で一覧にした単一の `.csv` ファイルが生成されます。準備ができると、Loomioから1週間有効なダウンロードリンクがメールで送信されます。

含まれる列:

- `Group ID` および `Group name`
- `User ID`、`User name`、および `User email`
- `Admin` および `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` および `Accepted at`

選挙や[加重投票](/en/user_manual/polls/weighted_voting)の準備をする際に、アンケートを開始する前に全員の代表者ステータス、権限、票の重みを表計算ソフトで確認したい場合に便利です。

<!-- translation-section: export-polls-as-csv -->

### アンケートをCSVとしてエクスポート

**アンケートをCSVとしてエクスポート**を選択すると、グループおよび対象となるサブグループ全体でエクスポート可能なすべてのアンケートを網羅した、単一の `.csv` 形式の決定台帳が生成されます。準備ができると、Loomioから1週間有効なダウンロードリンクがメールで送信されます。

含まれる列:

- `ID`、`Key`、`Group ID`、`Group name`、および `Topic ID`
- `Title`、`Poll type`、`Author ID`、および `Author name`
- `Opened at`、`Closing at`、および `Closed at`
- `Vote count cast` および `Vote count eligible`
- `Weighted voting`、`Anonymous`、および `Hide results`
- `Outcome statement` および `Poll URL`

投票が締め切られるまで結果を非表示にする設定のアンケートがまだ実施中の場合、アンケートが締め切られるまで `Outcome statement` は空欄になります。実施中の匿名アンケートは締め切られるまで除外されます。

<!-- translation-section: export-group-data-as-xlsx -->

### すべてのグループデータをXLSXとしてエクスポート

**すべてのグループデータをXLSXとしてエクスポート**を選択すると、バックグラウンドで単一の `.xlsx` 表計算ワークブックが生成されます。準備ができると、Loomioから1週間有効なダウンロードリンクがメールで送信されます。

ワークブックには7つのタブ（`Groups`、`Memberships`、`Discussions`、`Comments`、`Polls`、`Stances`、および `Outcomes`）が含まれ、CSV zipエクスポートと同じ列構成になっています。ヘッダー行は太字で固定されており、ユーザーのテキストが数式として評価されないようテキストセルは安全に書き込まれます。XLSX形式では1セルあたり32,767文字の制限があるため、非常に長い投稿は `.xlsx` では切り詰められます。切り詰められていない完全なテキストが必要な場合は、CSV zipまたはJSONエクスポートを使用してください。

<!-- translation-section: export-group-data-as-csv -->

### すべてのグループデータをCSV (zip) としてエクスポート

**すべてのグループデータをCSV (zip) としてエクスポート**を選択すると、バックグラウンドでエクスポートの準備が開始されます。完了すると、各テーブルごとに個別の `.csv` ファイルを含む `.zip` アーカイブをダウンロードするためのリンク（1週間有効）がLoomioからメールで送信されます。

- `groups.csv` — グループおよび対象のサブグループ（`ID`、`Key`、`Name`、`Description`、`Created at`）
- `memberships.csv` — 対象グループ全体の有効なメンバーシップ（**メンバーをCSVとしてエクスポート**と同じ列構成）
- `discussions.csv` — 保存されているディスカッションスレッド（`ID`、`Group ID`、`Group name`、`Topic ID`、`Author ID`、`Author name`、`Title`、`Description`、`Created at`）。単独のアンケートはここではなく `polls.csv` に含まれます
- `comments.csv` — 保存されているコメント（`ID`、`Group ID`、`Topic ID`、`Author ID`、`Author name`、`Title`、`Body`、`Created at`）
- `polls.csv` — エクスポート可能なアンケート（`ID`、`Key`、`Group ID`、`Group name`、`Topic ID`、`Author ID`、`Author name`、`Title`、`Details`、`Poll type`、`Weighted voting`、`Anonymous`、`Hide results`、`Vote count cast`、`Vote count eligible`、`Opened at`、`Closing at`、`Closed at`、`Created at`）
- `stances.csv` — 個別の投票（`ID`、`Poll ID`、`Participant ID`、`Author name`、`Weight`、`Reason`、`Latest`、`Cast at`、`Created at`、`Updated at`）
- `outcomes.csv` — 記録されたアンケートの結論（`ID`、`Poll ID`、`Author ID`、`Statement`、`Created at`、`Updated at`）

`Topic ID` は、`discussions.csv`、`polls.csv`、`comments.csv` の間で同じスレッドに属する行を関連付けます。各テーブルは単一のヘッダー行を持つ独立したCSVファイルになっているため、LibreOffice、Google Sheets、Numbers、Excel、またはデータ処理スクリプトでそのまま開き、手作業での整形なしに並べ替えや絞り込みができます。

<!-- translation-section: export-group-data-as-html -->

### グループデータをHTMLとしてエクスポート

**グループデータをHTMLとしてエクスポート**を選択すると、バックグラウンドで読みやすい単一のHTMLアーカイブが生成されます。準備ができると、Loomioから1週間有効なダウンロードリンクがメールで送信されます。このファイルは、どのWebブラウザーでもオフラインで開けます。

<!-- translation-section: export-group-data-as-json -->

### グループデータをJSONとしてエクスポート

完全なバックアップを取得する場合や、グループデータをセルフホストのLoomioサーバーへ移行する場合は、JSONを使用します。Loomioはバックグラウンドでエクスポートを作成し、1週間有効なダウンロードリンクをメールで送信します。

JSONエクスポートには次のものが含まれます。

- グループ、そのメンバー、参加申請
- 対象のグループのスレッド、コメント、リアクション、タグ、テンプレート、通知、および関連レコード
- アンケート、選択肢、投票、結論（匿名アンケートは締め切り後にのみ含まれます）
- 所属しているサブグループ
- 親グループの管理者として親グループをエクスポートする場合、所属していないものも含め、公開、非公開、および親グループに表示されるサブグループ
- 対象のコンテンツに添付されたファイルや画像への参照

<!-- translation-section: what-group-exports-exclude -->

### グループのエクスポートに含まれないもの

メンバーのプライバシーと投票の公正性を保護するため、グループのエクスポート（CSV、XLSX、HTML、JSON）には次のものは含まれません。

- 所属していない秘密のサブグループ、およびそのメンバー情報とコンテンツ
- 削除済み、または削除待ちのサブグループやレコード
- まだ締め切られていない匿名アンケート
- 投票が締め切られるまで結果を非表示にする設定の実施中アンケートの投票や結論（CSV、XLSX、HTMLエクスポートの場合）
- 非公開化（伏せ字処理）された投票理由
- グループに属していないダイレクトスレッドやアンケート

<!-- translation-section: export-individual-poll -->

## 個別のアンケートをエクスポート

単一のアンケートの詳細な結果とすべての投票をエクスポートするには、アンケートのアクションメニュー（`...`）を開き、**結果をエクスポート (XLSX)** または **結果をエクスポート (CSV)** を選択します。アンケートを閲覧できるユーザーであれば、結果が利用可能になった時点でエクスポートできます。投票が締め切られるまで結果を非表示にする設定のアンケートは、締め切り後にのみエクスポートできます。

**結果をエクスポート (XLSX)** を選択すると、整理された3つのタブを含む単一の `.xlsx` ワークブックが即座にダウンロードされます。

- `Poll` — アンケートのメタデータ、参加数、グループとスレッドの背景説明、結論、URLのキー・バリュー形式のサマリー
- `Options` — 各選択肢の順位、票数、非加重スコア、加重スコア、割合、平均値
- `Votes` — 各投票者の行（`voter_id`、`voter_name`、`member_title`、`delegate`、`vote_weight`、`created_at`、`updated_at`、`cast_at`、`none_of_the_above`、`reason`、`reason_format`、およびアンケートの選択肢ごとの列）。投票に招待されたもののまだ投票していない人の `cast_at` は空欄になり、匿名アンケートでは個人を特定できるタイムスタンプと票の重みは省略されます

**結果をエクスポート (CSV)** を選択すると、同じ3つのセクション（`poll`、`poll_options`、`votes`）が単一の `.csv` ファイルとしてダウンロードされます。

単記移譲式投票（STV）の選挙では、アンケートのアクションメニューから **投票用紙の輸出（BLT）** を選択して、独立した検証用にOpenSTV `.blt` 形式の投票パターンをダウンロードすることもできます。

<!-- translation-section: print-thread-to-pdf -->

## スレッドをPDFとして印刷

1つのスレッドを記録として保存するには、スレッドの操作メニューを開き、**印刷する**を選択します。Loomioが、スレッドのコメント、アンケート、投票、結論、書式を含むHTMLページを生成します。ブラウザーの印刷機能を使って印刷するかPDFとして保存するか、コンテンツを別の文書にコピーします。

![リターナブル瓶についてのディスカッションの印刷操作](discussion_print_discussion.png#width-90)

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
