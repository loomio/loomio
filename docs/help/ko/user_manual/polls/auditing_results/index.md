---
sections:
  introduction: f7b465eb1aff068d
  before-voting-opens: f9fb3c55d864a096
  what-every-audit-checks: 97ddc69b683aa6e9
  who-can-audit: 91452556c2dd9923
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
generated:
  introduction: 189c4a0fe8fbbac0
  before-voting-opens: 54bfa3b7ee8ca463
  what-every-audit-checks: 37c91997a2076e14
  who-can-audit: f09deda574249544
  named-polls: 431bae0bbaa7478a
  anonymous-unweighted-polls: 53b915684daa6c88
  anonymous-weighted-polls: ded7c9b8ce6f09ba
  stv-elections: 8417cde8e3c746be
  scope-of-audit: 98a4cba7485a1dc0
title: 투표 결과 감사
title_source: e2e498696f185576
title_generated: 1d21586e00b563f3
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
---

<!-- translation-section: introduction -->

# 투표 결과 감사

<!-- seo-description: Loomio의 기명, 익명, 가중 및 단기이양식(STV) 투표에서 투표 자격자, 고정된 투표 가중치, 참여 합계 및 결과를 확인하는 방법입니다. -->

투표가 마감된 후에는 **표** 페이지와 Loomio의 스프레드시트 내보내기 기능을 사용하여 투표 자격자를 확인하고, 배정된 표, 행사된 표, 미투표 합계가 일치하는지 검토하며, 게시된 결과를 검증할 수 있습니다.

감사 방식은 투표가 기명인지 [익명](/en/user_manual/polls/anonymous_voting)인지, [가중 투표](/en/user_manual/polls/weighted_voting)가 활성화되어 있는지, 그리고 [단기이양식 선거](/en/user_manual/polls/stv)인지에 따라 달라집니다.

<!-- translation-section: before-voting-opens -->

## 투표 시작 전

공식 투표, 위원회 또는 정기 총회의 경우 투표가 시작되기 전에 투표자 명부를 준비하세요.

1. 투표를 생성하고 **임시 저장 (나중에 시작)**을 선택하거나 3단계(**시작 및 마감**)에서 향후 시작 시간을 예약하세요.
2. **투표자 관리**를 열어 투표 자격자를 확인하고 개별 투표 가중치를 조정하세요.
3. **투표자 명부 내보내기 (XLSX)** 또는 **투표자 명부 내보내기 (CSV)**를 선택하여 투표 시작 전에 투표 자격자와 설정된 가중치 사본을 저장하세요.
4. 개표 참관인이나 다른 관리자가 내보낸 명부를 검토하고 총 배정 투표 가중치를 확인하도록 하세요.
5. 명부에 합의가 이루어지면 투표를 시작하세요.

익명 투표에서는 투표가 시작되면 익명성, 가중 투표, 투표자 삭제 및 기존 투표 가중치가 영구적으로 고정됩니다. 관리자는 투표가 진행되는 동안에도 투표자를 추가할 수 있으며, 마감 전 언제든지 현재 투표자 명부를 내보낼 수 있습니다. 마감 전 투표자 명부에는 투표 여부나 결과가 절대 포함되지 않습니다.

<!-- translation-section: what-every-audit-checks -->

## 모든 감사에서 확인하는 항목

마감된 투표를 열고 **표 보기**를 선택하거나, **표 보기** 또는 투표 메뉴에서 해당 투표의 **XLSX** 또는 **CSV** 내보내기 파일을 다운로드하세요. 모든 감사에서는 다음 세 가지를 확인합니다.

- **자격 및 출처:** **투표자** 목록을 검토하여 명단에 있는 모든 사람이 투표 자격이 있는지 확인합니다. 그룹 멤버와 투표자는 각 사람이 그룹에 가입한 시기, 초대한 사람, 초대된 시기를 볼 수 있으며, 투표 시작 후 추가된 투표자는 **투표 시작 후 추가됨**(내보내기 파일에서는 `added_after_open`)으로 표시됩니다. 그룹 관리자는 동명이인을 구분할 수 있도록 이메일 주소도 볼 수 있습니다.
- **배정, 행사 및 미투표 합계:** 투표자 인원수의 경우 `cast + not voted = issued`가 성립하는지 확인하고, 가중 투표가 활성화된 경우 `cast weight + uncast weight = eligible weight`가 성립하는지 확인합니다.
- **정족수 및 득표 비율 규칙:** 내보내기 파일의 **투표** 시트에서 투표 시작 및 마감 시간, 정족수 기준, 정족수 충족 여부를 확인합니다.

<!-- translation-section: who-can-audit -->

## 감사 권한

마감된 투표 결과를 볼 수 있는 사람이라면 누구나 **표 보기**를 열고 **XLSX** 또는 **CSV** 내보내기 파일(단기이양식 선거의 경우 **BLT** 내보내기 파일 포함)을 다운로드할 수 있습니다.

- **참여 상태(투표한 사람):** 익명 투표에서는 각 개인의 투표 여부(`vote_cast`)가 충분한 수의 고유 인원이 참여한 후에만 표시됩니다. 최소 투표의 정족수(투표자 수 기준) 이상이어야 하며, 정족수가 없는 경우 투표 자격자의 절반 이상이어야 하고, 어떤 경우에도 3명 미만일 때는 표시되지 않습니다.
- **개별 투표 가중치:** 기명 가중 투표에서는 표를 볼 수 있는 모든 사람이 각 투표자의 가중치를 볼 수 있습니다. 마감된 익명 가중 투표에서는 관리자와 멤버가 결과 및 감사 데이터에 대해 동일한 접근 권한을 가집니다. 참여 기준에 도달하면 모든 그룹 멤버, 투표자, 투표 관리자가 모든 투표자의 고정된 가중치를 볼 수 있으므로 누구나 참관인 역할을 하며 가중 합계를 검증할 수 있습니다. 해당 기준 미만일 때는 각 투표자 본인의 가중치만 볼 수 있습니다. 공개 투표에서 그룹 멤버도 투표자도 아닌 방문자에게는 이름만 표시됩니다.
- **이메일 주소:** 그룹 관리자에게만 표시됩니다.

<!-- translation-section: named-polls -->

## 기명 투표 감사

기명 투표는 각 투표자의 신원과 함께 선택한 항목, 타임스탬프 및 투표 가중치를 기록합니다.

1. 투표가 마감된 후 **XLSX**(또는 **CSV**) 내보내기 파일을 다운로드하세요.
2. **표** 시트에서 모든 행이 투표 자격자에 해당하는지 확인하고(가중 투표의 경우) `vote_weight`를 확인하세요.
3. `cast_at` 타임스탬프가 있는 행의 수를 세어 **투표** 시트의 `vote_count_cast`와 일치하는지 확인하세요. 가중 투표의 경우 투표한 행과 미투표 행의 `vote_weight`를 각각 합산하여 `vote_weight_cast` 및 `vote_weight_uncast`와 일치하는지 확인하세요.
4. **표** 시트의 선택지별 열에서 각 선택지의 합계를 직접 다시 계산하고(가중 투표의 경우 각 선택에 `vote_weight`를 곱함) **선택지** 시트와 비교하세요.

<!-- translation-section: anonymous-unweighted-polls -->

## 익명 비가중 투표 감사

익명 비가중 투표는 투표자 신원, 타임스탬프 또는 제출 순서 없이 분리된 투표용지를 저장합니다. 내보내기 파일에는 개별 투표용지 없이 참여 명부와 선택지별 집계 합계가 포함됩니다.

1. 투표가 마감된 후 **XLSX**(또는 **CSV**) 내보내기 파일을 다운로드하세요.
2. **투표자** 시트에서 투표 자격자 명단을 확인하고 `added_after_open`으로 표시된 투표자가 있는지 확인하세요.
3. 참여 기준이 충족된 경우 `vote_cast = TRUE` 및 `vote_cast = FALSE` 행의 수를 세어 **투표** 시트의 `vote_count_cast`, `vote_count_uncast`, `vote_count_eligible`과 일치하는지 검증하세요.
4. **선택지** 시트에서 선택지 합계가 `vote_count_cast`와 일치하는지 대조하세요.
   - **제안** 및 **단일 선택 객관식 투표:** 선택지별 표 수의 합계에 **해당 없음**(활성화된 경우)을 더한 값이 `vote_count_cast`와 같습니다.
   - **복수 선택 객관식 투표:** 각 선택지의 표 수는 최대 `vote_count_cast` 이하이며, 총 선택 수는 투표의 최소 및 최대 선택 제한에 `vote_count_cast`를 곱한 범위 내에 있습니다.
   - **점 배분 투표:** 모든 선택지의 총 점수는 최대 `points_per_voter × vote_count_cast` 이하입니다.
   - **평점 투표:** 각 선택지의 총점은 `score_min × vote_count_cast`와 `score_max × vote_count_cast` 사이에 있습니다.
   - **선호 순위 투표:** 모든 투표자가 동일한 수의 선택지 `n`개에 순위를 매긴 경우, 모든 선택지의 총 점수는 `vote_count_cast × n × (n + 1) ÷ 2`와 같습니다.

<!-- translation-section: anonymous-weighted-polls -->

## 익명 가중 투표 감사

익명 가중 투표에서 Loomio는 개별 가중 투표용지나 선택지별 투표자 인원수를 절대 저장하지 않습니다. 특징적인 가중치(예: `12.375`)와 함께 투표용지를 저장하거나 선택지별 인원수를 가중 합계와 함께 제공하면 특정 투표자가 어떻게 투표했는지 드러날 수 있기 때문입니다. 대신 각 표는 제출될 때 선택한 선택지의 가중 합계에 직접 합산됩니다.

1. 투표 시작 전 명부(투표 시작 전에 내보낸 경우)를 마감된 **XLSX** 또는 **CSV** 내보내기 파일의 **투표자** 시트와 비교하여 기존 가중치가 변경되지 않았는지 확인하고, 나중에 추가된 투표자(`added_after_open = TRUE`)를 식별하세요.
2. **투표자** 시트에서 인원수와 가중치 합계를 모두 검증하세요.
   - `vote_cast = TRUE` 및 `vote_cast = FALSE` 행의 수를 **투표** 시트의 `vote_count_cast` 및 `vote_count_uncast`와 대조하세요.
   - `vote_cast = TRUE`인 행의 `vote_weight`를 합산하여 `vote_weight_cast`와 같은지 확인하세요.
   - `vote_cast = FALSE`인 행의 `vote_weight`를 합산하여 `vote_weight_uncast`와 같은지 확인하세요.
   - `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`이 성립하는지 확인하세요.
3. **선택지** 시트에서 가중 `score` 열을 `vote_weight_cast`와 대조하세요.
   - **제안** 및 **단일 선택 객관식 투표:** 선택지별 가중 점수의 합계에 `vote_weight_none_of_the_above`(활성화된 경우)를 더한 값이 `vote_weight_cast`와 같습니다.
   - **복수 선택 객관식 투표:** 각 선택지의 가중 점수는 최대 `vote_weight_cast` 이하이며, 선택지별 가중 점수의 합계는 `[choice_count_min, choice_count_max] × vote_weight_cast` 범위 내에 있습니다.
   - **점 배분 투표:** 선택지별 가중 점수의 합계는 최대 `points_per_voter × vote_weight_cast` 이하입니다.
   - **평점 투표:** 각 선택지의 가중 `average`는 `score_min`과 `score_max` 사이에 있으며, 가중 `score`는 `score_min × vote_weight_cast`와 `score_max × vote_weight_cast` 사이에 있습니다.
   - **선호 순위 투표:** 모든 투표자가 동일한 수의 선택지 `n`개에 순위를 매긴 경우, 선택지별 가중 점수의 합계는 `vote_weight_cast × n × (n + 1) ÷ 2`와 같습니다.

예를 들어, 가중치가 각각 `2`, `1`, `1`인 3명의 투표자가 제안에 투표하고(가중치가 `2`인 투표자 1명은 미투표), **투표자** 시트의 합계는 행사 가중치 `4`, 미투표 가중치 `2`(자격 가중치 `6`)가 되며, **선택지** 시트에서 동의, 반대, 기권에 걸친 가중 표의 합계는 `4`가 됩니다.

<!-- translation-section: stv-elections -->

## 단기이양식 선거(STV) 투표 감사

[단기이양식 선거(STV)](/en/user_manual/polls/stv) 투표는 항상 비가중 방식이며, 두 단계로 감사할 수 있습니다. 먼저 투표자 명부를 확인한 다음 투표용지를 독립적으로 재집계합니다.

1. **XLSX**(또는 **CSV**) 내보내기 파일을 다운로드하고 **투표자** 시트(기명 선거의 경우 **표** 시트)를 확인하여 자격을 검토하고 `vote_count_cast + vote_count_uncast = vote_count_eligible`이 성립하는지 검증하세요.
2. **표 보기** 또는 투표 메뉴에서 **BLT** 내보내기 파일을 다운로드하세요. BLT 파일에는 투표자 신원, 투표용지 ID 또는 제출 순서 없이 동일한 순위 패턴별로 묶인 후보자 순위와 표 수가 나열됩니다.
3. BLT 파일에 있는 표 수의 합계가 **투표** 시트의 `vote_count_cast`와 같은지 확인하세요.
4. 동일한 의석 수, 집계 방식(Scottish STV 또는 Meek STV) 및 당선 기준표(Droop 또는 Hare)로 설정된 독립적인 STV 집계 도구에 BLT 파일을 불러와 당선된 후보자와 라운드별 이양 내역을 검증하세요.

<!-- translation-section: scope-of-audit -->

## Loomio 감사가 증명하는 것과 증명하지 않는 것

Loomio 감사를 통해 관리자와 멤버는 다음 사항을 독립적으로 검증할 수 있습니다.

- 투표 자격이 있는 사람, 초대한 사람, 투표 시작 후 추가된 사람이 있는지 여부
- 각 투표자에게 고정된 정확한 투표 가중치
- 배정, 행사, 미투표 투표자 수와 투표 가중치의 일치 여부
- 선택지 합계와 정족수 계산이 실제 참여 수와 일치하는지 여부
- 단기이양식 선거의 경우, 내보낸 BLT 순위를 독립적으로 재집계했을 때 동일한 당선자가 나오는지 여부

익명 투표에서 Loomio는 투표자 신원과 제출된 선택 항목 사이에 애플리케이션 수준의 분리를 제공합니다. 데이터베이스, 백업 또는 실행 중인 코드에 직접 접근할 수 있는 서버 운영자로부터 보호하는 암호학적 증명(예: 종단 간 검증 가능한 영수증)은 제공하지 않습니다. 법적으로 암호학적 검증이 요구되는 조직은 해당 모델에 맞게 특별히 구축된 투표 시스템을 사용해야 합니다.
