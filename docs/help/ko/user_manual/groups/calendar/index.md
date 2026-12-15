---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: b0cfa9eb7a3de414
  subscribe: 2f6d89f700ed7b03
  privacy-and-updates: 2aaa1569bf6bab76
  views: 6b90071dce2dbaa4
  dashboard-calendar: 3556d8b3e06211cd
  external-calendars: 410177d4456548d6
title: 캘린더
title_source: d5d0a30b517e3bea
title_generated: 74b26fc4e214ba84
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# 그룹 캘린더

**캘린더** 탭에는 그룹의 예정된 일정, 투표 마감일, 결론 검토일, 그리고 그룹 관리자가 연결한 외부 캘린더가 한곳에 모입니다. Loomio 항목을 열면 해당 투표나 결론으로 바로 이동합니다.

![월 보기의 그룹 캘린더](group_calendar.png)

캘린더는 기본적으로 꺼져 있어 필요하지 않은 그룹은 더 간결한 인터페이스를 유지할 수 있습니다. 그룹 관리자는 **설정 → 기능**에서 언제든지 캘린더를 켤 수 있습니다([그룹 설정](/en/user_manual/groups/settings#group-features) 참고).

<!-- translation-section: views -->

## 캘린더 보기 및 일정 만들기

도구 모음에서 **월**, **주**, **일**, **년**, **예정** 보기를 전환할 수 있습니다.

- **월, 주, 일**은 개인 시간대에 맞춰 시간이 지정된 항목과 종일 항목을 보여줍니다.
- **년**은 12개월 전체를 한눈에 보여주며 항목이 있는 날짜에 색깔 점으로 표시합니다. 원하는 월이나 날짜를 선택해 확대할 수 있습니다.
- **예정**은 다가오는 항목을 시간순으로 나열합니다.

![년 보기의 그룹 캘린더](group_calendar_year.png)

투표를 시작할 수 있는 멤버는 캘린더 도구 모음에서 바로 **일정 만들기**를 선택해 새 [일정](/en/user_manual/polls/events)을 예약할 수 있습니다.

<!-- translation-section: dashboard-calendar -->

## 대시보드 캘린더

캘린더가 활성화된 그룹에 하나 이상 속해 있으면 **대시보드**에도 **캘린더** 탭이 나타납니다. 캘린더가 활성화된 모든 그룹의 일정, 투표 마감일, 결론 검토일, 연결된 외부 캘린더를 그룹 이름 라벨과 함께 한 화면에 모아 보여줍니다.

![여러 그룹의 대시보드 캘린더](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## 캘린더 앱에서 구독하기

그룹 캘린더에서 **구독**을 선택한 다음 개인 캘린더 링크를 복사하여 캘린더 앱에 실시간 구독으로 추가하세요:

![그룹 캘린더 구독](group_calendar_subscribe.png)

- **Google 캘린더:** 웹사이트에서 **다른 캘린더 → URL로 추가**를 선택하고 링크를 붙여넣으세요.
- **Outlook:** **일정 추가 → 웹에서 구독**을 선택하고 링크를 붙여넣으세요.
- **Apple 캘린더:** **파일 → 새로운 캘린더 구독**을 선택하고 링크를 붙여넣으세요.

앞으로의 변경 사항이 자동으로 동기화되도록 링크를 사용하여 구독하세요. 다운로드한 `.ics` 파일을 가져오면 업데이트를 받지 못하는 일회성 스냅샷이 생성됩니다.

구독 피드는 읽기 전용입니다. 항목을 통해 Loomio로 돌아가 토론과 결정에 참여할 수 있습니다. 일정 참석 여부를 확정하려면 캘린더 초대에 응답하거나 [일정 투표에서 투표하세요](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## 외부 캘린더

그룹 관리자는 공유 Google 캘린더, 커뮤니티 공간 예약, 공휴일 피드 등 외부 캘린더의 일정을 그룹 및 대시보드 캘린더에서 Loomio 작업과 함께 표시할 수 있습니다.

캘린더 도구 모음에서 **외부 캘린더**를 선택하고 피드의 이름과 색상을 지정한 뒤 `https://` 또는 `webcal://` `.ics` 링크를 붙여넣으세요.

![외부 캘린더 관리](group_calendar_external.png)

- 외부 캘린더는 백그라운드에서 30분마다 자동으로 새로고침되며, 관리자는 언제든지 수동으로 새로고침할 수 있습니다.
- 피드 URL에는 비공개 토큰이 포함되는 경우가 많으므로 그룹 관리자에게만 표시됩니다. 일반 멤버에게는 캘린더 이름과 일정만 표시됩니다.
- 외부 캘린더 일정은 Loomio 캘린더 UI에서 읽기 전용이며 그룹의 외부 `.ics` 구독 피드로 다시 내보내지지 않습니다.

<!-- translation-section: privacy-and-updates -->

## 개인정보 보호 및 업데이트

개인 캘린더 구독 링크를 비공개로 유지하세요. 링크를 가진 사람은 누구나 캘린더 제공업체를 포함해 내보내진 캘린더 세부 정보를 읽을 수 있습니다. 피드에는 해당 그룹에서 현재 접근할 수 있는 작업만 포함되며 참여자의 이메일 주소, 표, 토론 본문은 제외됩니다.

**구독** 대화상자에서 언제든지 링크를 재설정할 수 있습니다. 기존 링크는 즉시 작동이 중지되며 새 링크로 다시 구독해야 합니다. 그룹을 탈퇴하거나 접근 권한을 잃거나 캘린더를 끄면 이후 피드를 불러올 수 없게 되지만, 캘린더 앱에 이미 캐시된 사본은 삭제하기 전까지 남아 있을 수 있습니다.

구독 피드의 새로고침 주기는 캘린더 앱에서 제어하므로 변경 사항이 반영되기까지 시간이 걸릴 수 있습니다. 시간에 민감한 업데이트는 계속해서 일정 초대와 Loomio 알림을 이용하세요.
