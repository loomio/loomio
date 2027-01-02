---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 1bace7205fd32aad
  preventing-unauthorized-emails: 42f38a763a44cddc
title: 이메일로 스레드 시작
title_source: 237fd6ba6dc97991
title_generated: e51e92e7b61673dd
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
needs_review:
  preventing-unauthorized-emails: check the interface label "**주소 차단**" for "**Block address**"
---

<!-- translation-section: introduction -->

# 이메일로 스레드 시작

각 Loomio 그룹에는 새 스레드를 시작하기 위해 이메일을 보내거나 전달할 수 있는 이메일 주소가 있습니다.

그룹 페이지에서 **설정**을 열고 **이메일로 스레드 시작**을 선택하거나 `/<your-group-handle>/settings/email`로 이동하여 주소를 확인하고 복사하세요.

![그룹 페이지의 설정 아래에 있는 이메일로 스레드 시작 위치](email_email_button.png)

이 주소로 이메일을 보내거나 전달하면 Loomio가 그룹에 새 토론 스레드를 생성합니다. 이메일 제목은 스레드 제목이 되고, 본문은 스레드 설명이 되며, 첨부 파일도 함께 포함됩니다. 이 주소로 이메일을 보내면 투표가 아니라 항상 토론 스레드가 시작됩니다.

Loomio는 이메일의 "보낸 사람" 주소를 그룹 멤버와 일치시켜 해당 멤버를 스레드 작성자로 설정합니다.

주소를 변경하거나 줄이려면 그룹 관리자가 [그룹 프로필](/en/user_manual/groups/settings/profile#handle)에서 그룹 핸들을 수정할 수 있습니다.

<!-- translation-section: preventing-unauthorized-emails -->

## 승인되지 않은 이메일 방지

그룹 멤버가 아닌 사람이 스레드를 시작하지 못하도록, Loomio는 수신 이메일의 "보낸 사람" 주소가 그룹 멤버의 이메일 주소 또는 해당 그룹에서 승인된 별칭과 일치하도록 요구합니다.

인식되지 않은 주소로 누군가 이메일을 보내면 Loomio는 해당 이메일을 보류하고 그룹 관리자에게 알립니다. 그룹의 **설정** → **이메일로 스레드 시작** 페이지에서 그룹 관리자는 **공개 대기 이메일**과 **별칭 및 무시할 주소**를 볼 수 있습니다. 보류된 이메일을 선택하고 **승인**을 선택해 이메일을 공개하고 발신자 주소를 그룹 멤버의 별칭으로 추가하거나, 하나 이상의 이메일을 선택하고 **주소 거부**를 선택해 해당 주소에서 보내는 이후의 이메일을 거부할 수 있습니다.

그룹에서 별칭이 승인되면 이후 해당 주소에서 보내는 이메일은 즉시 스레드를 시작합니다. 그룹 관리자는 같은 페이지의 **별칭 및 무시할 주소**에서 언제든지 별칭을 제거하거나 주소 거부를 해제할 수 있습니다.

![선택한 인식되지 않은 이메일의 작업 표시줄에 있는 승인 및 주소 거부 버튼](email_unreleased_emails.png)
