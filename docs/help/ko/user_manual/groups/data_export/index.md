---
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
  introduction: 6a4068b0a0263f9d
  export-data: 13be67d8450fd31f
  export-group-data-as-csv: 5050f80c891b495f
  export-group-data-as-html: 7e6b0e6ca2d954ab
  export-group-data-as-json: 6dc33c5ab7d2fdea
  print-thread-to-pdf: 828ce33cb8420678
  import-your-group-data-on-another-loomio-server: f4d2586a8dabd07b
  export-members-as-csv: bf8b1f7716c5b6c9
  export-polls-as-csv: 3c5fb62e11434473
  export-group-data-as-xlsx: f411536e29c9ef70
  what-group-exports-exclude: d15afa4a6a5d99c2
  export-individual-poll: 4728468e803ab61c
title: 데이터 내보내기
title_source: 29049648f87b87f5
title_generated: 91ea82c131b0a78b
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# 그룹 데이터 백업 또는 내보내기

<!-- seo-description: Loomio 그룹 멤버, 투표, 전체 XLSX 및 CSV 아카이브, HTML 아카이브, JSON 백업 및 개별 투표 결과를 내보냅니다. -->

그룹 데이터 내보내기 기능으로 다음 작업을 할 수 있습니다.

- 스프레드시트에서 그룹의 멤버 명단, 역할, 직책, 대리인 여부 및 투표 가중치를 점검합니다.
- 그룹과 하위 그룹의 모든 투표와 결론이 담긴 결정 기록부를 내보냅니다.
- 그룹의 스레드, 댓글, 투표 및 표를 XLSX 통합 문서, 개별 CSV 테이블 또는 HTML 아카이브로 보관하거나 분석합니다.
- 개별 투표 결과를 XLSX, CSV 또는 BLT 형식으로 내보냅니다.
- [기록으로 보관할 수 있도록 스레드나 투표를 인쇄하거나 PDF로 저장합니다.](#print-thread-to-pdf)
- 사용자, 스레드, 투표, 파일을 포함한 그룹을 다른 Loomio 서버로 이전합니다.

이 기능을 사용하여 Loomio의 호스팅 서비스에서 [직접 운영하는 서버](https://github.com/loomio/loomio)로 이전할 수 있습니다. 직접 서버를 운영하고 있으며 미국, EU 또는 호주에 있는 Loomio의 관리형 호스팅으로 이전하려면 [문의하세요](/contact).

loomio.com에서 지역별 서비스인 유럽용 loomio.eu 또는 호주 및 뉴질랜드용 loomio.nz로 그룹을 이전하려면 [문의하세요](/contact).

<!-- translation-section: export-data -->

## 그룹 데이터 내보내기

그룹 관리자만 그룹 데이터를 내보낼 수 있습니다. 그룹 페이지에서 **설정**을 열고 **그룹 데이터 내보내기**를 선택하세요.

![Oatmilk Cooperative 설정 페이지의 그룹 데이터 내보내기 항목](group_export_group_data.png)

Loomio는 백그라운드에서 그룹 내보내기를 준비하고, 파일이 준비되면 다운로드 링크를 이메일로 보냅니다. 링크는 일주일 동안 사용할 수 있습니다.

| 형식 | 출력 | 적합한 용도 |
| --- | --- | --- |
| **멤버 (CSV)** | 단일 `.csv` 파일 | 투표나 총회 전에 멤버, 역할, 직책, 대리인 및 투표 가중치 점검 |
| **투표 (CSV)** | 단일 `.csv` 파일 | 투표, 참여 수, 설정 및 결론이 담긴 결정 기록부 검토 |
| **전체 그룹 데이터 (XLSX)** | 단일 `.xlsx` 통합 문서(7개 탭) | 압축을 풀지 않고 LibreOffice, Google Sheets, Numbers 또는 Excel에서 모든 그룹 테이블 열기 |
| **전체 그룹 데이터 (CSV zip)** | 테이블당 하나의 `.csv`가 담긴 `.zip` | 셀 길이 제한 없이 스크립트나 스프레드시트에서 전체 그룹 기록 분석 |
| **HTML** | 단일 `.html` 파일 | 그룹의 토론과 투표를 브라우저에서 읽을 수 있는 아카이브로 저장 |
| **JSON** | 단일 `.json` 파일 | 자체 호스팅 Loomio 서버로 그룹 이전 또는 전체 백업 생성 |

<!-- translation-section: export-members-as-csv -->

### 멤버 CSV로 내보내기

**멤버 CSV로 내보내기**를 선택하면 그룹 및 포함된 모든 하위 그룹의 활성 멤버십을 그룹당 멤버 한 행씩 나열한 단일 `.csv` 파일이 생성됩니다. 파일이 준비되면 Loomio에서 일주일 동안 유효한 다운로드 링크를 이메일로 보냅니다.

포함되는 열:

- `Group ID` 및 `Group name`
- `User ID`, `User name` 및 `User email`
- `Admin` 및 `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` 및 `Accepted at`

선거 또는 [가중 투표](/en/user_manual/polls/weighted_voting)를 준비할 때 투표를 시작하기 전에 스프레드시트에서 모든 멤버의 대리인 여부, 역할 및 투표 가중치를 확인하는 데 유용합니다.

<!-- translation-section: export-polls-as-csv -->

### 투표 CSV로 내보내기

**투표 CSV로 내보내기**를 선택하면 그룹 및 포함된 모든 하위 그룹에서 내보낼 수 있는 모든 투표를 담은 단일 `.csv` 결정 기록부가 생성됩니다. 파일이 준비되면 Loomio에서 일주일 동안 유효한 다운로드 링크를 이메일로 보냅니다.

포함되는 열:

- `ID`, `Key`, `Group ID`, `Group name` 및 `Topic ID`
- `Title`, `Poll type`, `Author ID` 및 `Author name`
- `Opened at`, `Closing at` 및 `Closed at`
- `Vote count cast` 및 `Vote count eligible`
- `Weighted voting`, `Anonymous` 및 `Hide results`
- `Outcome statement` 및 `Poll URL`

투표가 마감될 때까지 결과를 숨기도록 설정되어 있고 아직 진행 중인 경우, 투표가 마감될 때까지 `Outcome statement`는 비어 있습니다. 진행 중인 익명 투표는 마감될 때까지 제외됩니다.

<!-- translation-section: export-group-data-as-xlsx -->

### 전체 그룹 데이터 XLSX로 내보내기

**전체 그룹 데이터 XLSX로 내보내기**를 선택하면 백그라운드에서 단일 `.xlsx` 스프레드시트 통합 문서가 생성됩니다. 파일이 준비되면 Loomio에서 일주일 동안 유효한 다운로드 링크를 이메일로 보냅니다.

통합 문서에는 CSV zip 내보내기와 동일한 열로 구성된 7개의 탭(`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances`, `Outcomes`)이 포함되며, 굵게 표시된 고정 헤더 행이 적용되고 사용자 텍스트가 수식으로 평가되지 않도록 텍스트 셀이 안전하게 기록됩니다. XLSX 형식은 개별 셀을 32,767자로 제한하므로 매우 긴 게시물은 `.xlsx`에서 잘립니다. 잘리지 않은 전체 텍스트가 필요한 경우 CSV zip 또는 JSON 내보내기를 사용하세요.

<!-- translation-section: export-group-data-as-csv -->

### 전체 그룹 데이터 CSV(zip)로 내보내기

**전체 그룹 데이터 CSV(zip)로 내보내기**를 선택하면 백그라운드에서 내보내기가 준비됩니다. 완료되면 Loomio에서 일주일 동안 유효한 링크를 이메일로 보내며, 이 링크를 통해 각 테이블별로 개별 `.csv` 파일이 담긴 `.zip` 아카이브를 다운로드할 수 있습니다.

- `groups.csv` — 그룹 및 포함된 하위 그룹(`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — 포함된 그룹의 활성 멤버십(**멤버 CSV로 내보내기**와 동일한 열)
- `discussions.csv` — 유지된 토론 스레드(`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`). 독립형 투표는 여기가 아니라 `polls.csv`에 표시됩니다.
- `comments.csv` — 유지된 댓글(`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — 내보낼 수 있는 투표(`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — 개별 표(`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — 기록된 투표 결론(`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID`는 `discussions.csv`, `polls.csv`, `comments.csv` 전반에서 같은 스레드에 속한 행을 연결합니다. 각 테이블이 단일 헤더 행이 있는 자체 CSV 파일로 분리되어 있으므로 LibreOffice, Google Sheets, Numbers, Excel 또는 데이터 스크립트에서 파일을 바로 열어 수동 정리 없이 정렬하거나 필터링할 수 있습니다.

<!-- translation-section: export-group-data-as-html -->

### 그룹 데이터 HTML로 내보내기

**그룹 데이터 HTML로 내보내기**를 선택하면 백그라운드에서 읽을 수 있는 단일 HTML 아카이브가 생성됩니다. 파일이 준비되면 Loomio에서 일주일 동안 유효한 다운로드 링크를 이메일로 보냅니다. 이 파일은 모든 웹 브라우저에서 오프라인으로 열 수 있습니다.

<!-- translation-section: export-group-data-as-json -->

### 그룹 데이터를 JSON으로 내보내기

전체 백업을 만들거나 자체 호스팅 Loomio 서버로 그룹 데이터를 이전하려면 JSON을 사용하세요. Loomio는 백그라운드에서 내보내기를 생성하고 일주일 동안 유효한 다운로드 링크를 이메일로 보냅니다.

JSON 내보내기에는 다음 항목이 포함됩니다.

- 그룹, 해당 그룹의 멤버와 가입 요청
- 포함된 그룹의 스레드, 댓글, 반응, 태그, 템플릿, 알림 및 관련 기록
- 투표, 선택지, 표 및 결론. 익명 투표는 마감된 후에만 포함됩니다.
- 소속된 하위 그룹
- 상위 그룹 관리자로서 상위 그룹을 내보내는 경우, 소속되지 않은 하위 그룹이라도 공개, 비공개, 상위 그룹에 표시되는 하위 그룹
- 포함된 콘텐츠에 첨부된 파일과 이미지의 참조 정보

<!-- translation-section: what-group-exports-exclude -->

### 그룹 내보내기에서 제외되는 항목

멤버의 개인정보와 투표 무결성을 보호하기 위해 그룹 내보내기(CSV, XLSX, HTML 및 JSON)에는 다음 항목이 포함되지 않습니다.

- 소속되지 않은 비밀 하위 그룹과 해당 하위 그룹의 멤버 정보 및 콘텐츠
- 삭제되었거나 삭제 대기 중인 하위 그룹 또는 기록
- 마감되지 않은 익명 투표
- 투표가 마감될 때까지 결과를 숨기도록 설정된 진행 중인 투표의 표 또는 결론(CSV, XLSX 및 HTML 내보내기)
- 비공개 처리된 표의 이유
- 그룹에 속하지 않은 다이렉트 스레드와 투표

<!-- translation-section: export-individual-poll -->

## 개별 투표 내보내기

단일 투표의 상세 결과와 모든 표를 내보내려면 투표의 작업 메뉴(`...`)를 열고 **결과 내보내기 (XLSX)** 또는 **결과 내보내기 (CSV)**를 선택하세요. 투표를 볼 수 있는 사람이라면 누구나 결과가 공개된 후 내보낼 수 있습니다. 투표가 마감될 때까지 결과를 숨기도록 설정된 투표는 마감 후에만 내보낼 수 있습니다.

**결과 내보내기 (XLSX)**를 선택하면 깔끔한 3개의 탭이 포함된 단일 `.xlsx` 통합 문서가 즉시 다운로드됩니다.

- `Poll` — 투표 메타데이터, 참여 수, 그룹 및 스레드 배경, 결론 및 URL의 키-값 요약
- `Options` — 각 선택지의 순위, 득표수, 비가중 점수, 가중 점수, 백분율 및 평균
- `Votes` — `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` 및 각 투표 선택지별 열을 포함한 투표자별 행(투표에 초대되었지만 아직 투표하지 않은 사람의 경우 `cast_at`이 비어 있으며, 익명 투표에서는 식별 가능한 타임스탬프와 투표 가중치가 생략됩니다.)

**결과 내보내기 (CSV)**를 선택하면 동일한 3개의 섹션(`poll`, `poll_options`, `votes`)이 단일 `.csv` 파일로 다운로드됩니다.

단기이양식(STV) 선거의 경우 투표의 작업 메뉴에서 **투표용지 내보내기(BLT)**를 선택하여 독립적인 검증을 위해 OpenSTV `.blt` 형식의 투표용지 패턴을 다운로드할 수도 있습니다.

<!-- translation-section: print-thread-to-pdf -->

## 스레드를 PDF로 인쇄하기

스레드 하나를 기록으로 보관하려면 해당 스레드의 작업 메뉴를 열고 **인쇄**를 선택하세요. Loomio는 스레드의 댓글, 투표, 표, 결론 및 서식이 포함된 HTML 페이지를 생성합니다. 브라우저의 인쇄 도구로 인쇄하거나 PDF로 저장하세요. 또는 콘텐츠를 복사하여 다른 문서에 붙여넣으세요.

![반환용 병에 관한 토론의 인쇄 항목](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## 다른 Loomio 서버로 그룹 데이터 가져오기

이 섹션은 직접 호스팅하는 Loomio 서버를 운영하는 관리자를 위한 안내입니다. 설정 방법은 [Loomio 저장소](https://github.com/loomio/loomio)를 참고하세요.

1. `.json` 파일을 컨테이너의 `import` 폴더로 복사하세요.

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. 실행 중인 컨테이너에서 Rails 콘솔을 여세요.

```sh
docker exec -ti loomio-app rails console
```

3. 가져오기 서비스를 실행하세요.

```ruby
GroupExportService.import('/import/your-group-data.json')
```
