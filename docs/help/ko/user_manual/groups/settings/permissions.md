---
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 166963ece7cabb6e
  who-can-invite-members-and-approve-requests: 1e9962e1e84aa5e3
  members-can-invite-guests: f2f5a1c449d285f4
  members-can-notify-everyone-in-the-group: 1067e18ce643f502
  members-can-create-subgroups: a6a2a3249a067e1f
  members-can-start-new-discussions: 38aa48810c2d78a5
  non-members-can-start-discussions: 1e5cc422b0cf9e1c
  members-can-manage-discussions-and-comments: 8e961a45680b6a75
  members-can-create-tags: 173e2c27c68c4b5e
  members-can-edit-their-own-comments: 5683799537efe381
  members-can-delete-their-own-comments: 3b951c4eab3969da
  members-can-start-polls: 83957eaf1edbe96e
  members-can-create-templates: d3fff3ef8aa9e927
  admins-can-edit-members-comments: 8baefd069d3ed1e1
  parent-group-members-can-see-private-threads: a58cc2d747112f32
title: 권한
title_source: abccc78cc93c0793
title_generated: a9fa0dfa453c97bb
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# 그룹 권한

그룹 권한은 누가 멤버를 초대할 수 있는지, 멤버가 무엇을 만들거나 관리할 수 있는지, 그리고 (숨김 그룹이 아닌 경우) 비멤버가 토론을 시작할 수 있는지를 제어합니다. 그룹 페이지에서 **설정**을 열고 **권한**을 선택하세요.

![그룹 권한 설정](group_group_settings_permissions.png)

그룹 관리자는 항상 전체 관리 권한을 유지하며, 모더레이터는 항상 진행 및 스레드 관리 권한을 유지합니다. **그룹 관리자**, **모더레이터**, **멤버**, **스레드 관리자**, **게스트** 역할을 비교하려면 [그룹 역할](/en/user_manual/groups/roles)을 참고하세요.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## 멤버 초대 및 가입 요청 승인 권한

새 사람을 그룹에 초대하고, 재사용 가능한 그룹 초대 링크를 공유하거나 재설정하며, 가입 요청을 승인, 거절 또는 무시할 수 있는 대상을 제어합니다.

- **그룹 관리자만:** 그룹 관리자만 멤버를 초대하고 가입 요청을 검토할 수 있습니다.
- **모더레이터 및 그룹 관리자:** 모더레이터도 멤버를 초대하고, 가입 요청을 검토하며, 일반 멤버를 제거하고, 대기 중인 초대를 취소할 수 있습니다. 그룹 관리자나 다른 모더레이터를 제거하거나, 대기 중인 초대를 다시 보내거나, 초대 발송 기록을 보는 것은 그룹 관리자만 할 수 있습니다.
- **모든 멤버:** 모든 멤버가 새 사람을 초대하고, 가입 요청을 검토하며, 자신이 보낸 대기 중인 초대를 취소할 수 있습니다. 모더레이터는 일반 멤버를 제거하고 대기 중인 모든 초대를 취소할 수도 있습니다.

초대 및 가입 요청 절차는 [멤버](/en/user_manual/groups/member_management)를 참고하세요.

<!-- translation-section: members-can-invite-guests -->

## 멤버가 게스트를 초대할 수 있음

그룹의 요금제가 게스트 접근을 지원하는 경우, 멤버가 그룹 외부 사람을 특정 토론이나 투표에 게스트로 초대할 수 있도록 허용합니다. 게스트는 초대받은 스레드나 투표에만 참여할 수 있으며 그룹의 다른 비공개 토론은 볼 수 없습니다.

요금제가 지원하는 경우 그룹 관리자와 모더레이터는 항상 게스트를 초대할 수 있습니다. 자세한 내용은 [게스트](/en/user_manual/groups/roles#guest)와 [토론에 사람 초대하기](/en/user_manual/discussions/inviting_people#what-guests-can-do)를 참고하세요.

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## 멤버가 그룹의 모든 사람에게 알림을 보낼 수 있음

멤버가 토론을 시작하거나 편집할 때, 스레드에서 **초대**를 사용할 때, 또는 댓글에서 그룹을 `@mentioning`할 때 그룹의 모든 사람에게 알림을 보낼 수 있도록 허용합니다. 그룹 관리자와 모더레이터는 항상 그룹에 알림을 보낼 수 있습니다.

이 설정은 투표에는 적용되지 않습니다. 투표를 시작할 수 있는 사람은 누구나 해당 투표의 투표자를 초대하고 알림을 보낼 수 있습니다.

<!-- translation-section: members-can-create-subgroups -->

## 멤버가 하위 그룹을 만들 수 있음

상위 그룹에서만 사용할 수 있습니다. 멤버와 모더레이터가 상위 그룹 아래에 새 하위 그룹을 만들고 자신이 만든 하위 그룹의 그룹 관리자가 될 수 있도록 허용합니다. 이 설정을 끄면 상위 그룹 관리자만 하위 그룹을 만들 수 있습니다. 자세한 내용은 [하위 그룹](/en/user_manual/groups/subgroups)을 참고하세요.

<!-- translation-section: members-can-start-new-discussions -->

## 멤버가 새 토론을 시작할 수 있음

멤버가 그룹에서 새 토론을 시작하고 다른 곳의 스레드를 그룹으로 옮길 수 있도록 허용합니다. 이 설정을 끄면 그룹 관리자와 모더레이터만 새 토론을 시작할 수 있으며, 멤버는 기존 스레드에서 계속 읽고 댓글을 달고 투표할 수 있습니다.

<!-- translation-section: non-members-can-start-discussions -->

## 비멤버가 토론을 시작할 수 있음

공개 그룹과 비공개 그룹에서만 사용할 수 있습니다(숨김 그룹에서는 사용할 수 없습니다). 그룹 외부의 로그인한 Loomio 사용자가 그룹의 토론 템플릿 중 하나를 사용해 토론을 시작할 수 있도록 허용합니다. 제출자는 그룹 멤버가 되거나 다른 비공개 토론에 접근할 권한을 얻지 않고 해당 스레드에 게스트로 참여합니다. 자세한 내용은 [비공개 제출 수집하기](/en/user_manual/discussions/private_submissions)를 참고하세요.

<!-- translation-section: members-can-manage-discussions-and-comments -->

## 멤버가 토론과 댓글을 관리할 수 있음

멤버가 그룹 내 잠기지 않은 토론의 제목과 배경을 편집하고, 모든 스레드, 댓글, 투표 또는 결론에 카테고리 태그를 적용하거나 제거하며, 마감된 투표의 결론을 공유하거나 편집할 수 있도록 허용합니다.

스레드 고정, 이동, 잠금, 잠금 해제, 삭제, 스레드 설정 변경, 스레드 간 항목 이동, 다른 사람의 댓글 삭제 처리 또는 영구 삭제는 계속해서 그룹 관리자, 모더레이터 및 [스레드 관리자](/en/user_manual/groups/roles#thread-admin)로 제한됩니다.

<!-- translation-section: members-can-create-tags -->

## 멤버가 태그를 만들 수 있음

멤버가 스레드, 투표, 결론 또는 댓글에 태그를 달 때 새 카테고리 태그를 만들 수 있도록 허용합니다. 이 설정을 끄면 멤버는 기존 조직 태그와 그룹 템플릿의 기본 태그만 적용할 수 있으며, 그룹 관리자와 모더레이터는 태그를 달면서 계속 새 태그를 만들 수 있습니다.

조직 태그의 이름 변경, 색상 변경, 병합 및 삭제는 항상 상위 그룹 관리자로 제한됩니다. 자세한 내용은 [카테고리 태그](/en/user_manual/discussions/tags)를 참고하세요.

<!-- translation-section: members-can-edit-their-own-comments -->

## 멤버가 자신의 댓글을 편집할 수 있음

멤버가 잠기지 않은 스레드에서 언제든지 자신의 댓글을 편집할 수 있도록 허용하며, 각 변경 사항의 수정 기록을 유지합니다. 게시된 후 댓글이 변경되지 않도록 하려면 이 설정을 끄세요. 자세한 내용은 [댓글](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes)을 참고하세요.

<!-- translation-section: members-can-delete-their-own-comments -->

## 멤버가 자신의 댓글을 삭제할 수 있음

답글이 달리지 않은 경우 멤버가 삭제 처리된 자신의 댓글을 영구 삭제할 수 있도록 허용합니다. 이 설정을 꺼도 멤버는 자신의 댓글을 삭제 처리하고 복원할 수 있으며, 그룹 관리자, 모더레이터, 스레드 관리자는 답글이 없는 삭제 처리된 댓글을 영구 삭제할 수 있습니다. 자세한 내용은 [댓글](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment)을 참고하세요.

<!-- translation-section: members-can-start-polls -->

## 멤버가 투표를 시작할 수 있음

멤버가 그룹 토론 안에서 또는 그룹에서 직접 제안과 투표를 시작할 수 있도록 허용합니다. 그룹 관리자, 모더레이터 및 스레드 관리자(자신의 스레드 내)는 항상 투표를 시작할 수 있습니다.

<!-- translation-section: members-can-create-templates -->

## 멤버가 템플릿을 만들 수 있음

멤버가 토론 및 투표 템플릿을 만들 수 있도록 허용합니다(기존 토론이나 투표를 템플릿으로 저장하는 기능 포함). 또한 자신이 작성한 템플릿을 편집, 숨기기 또는 삭제할 수 있습니다. 그룹 관리자와 모더레이터는 언제나 사용자 지정 템플릿을 만들고 관리할 수 있으며, 템플릿 순서를 변경하거나 기본 제공 투표 템플릿을 숨기는 작업은 그룹 관리자만 할 수 있습니다. 자세한 내용은 [토론 템플릿](/en/user_manual/discussions/templates)과 [투표 템플릿](/en/user_manual/polls/poll_templates)을 참고하세요.

<!-- translation-section: admins-can-edit-members-comments -->

## 관리자가 멤버의 댓글을 편집할 수 있음

잠금 해제된 스레드에서 그룹 관리자, 모더레이터 및 스레드 관리자가 다른 사람이 작성한 댓글을 편집할 수 있도록 허용하며, 모든 변경 사항은 댓글의 편집 기록에 남습니다. 댓글 내용은 원작성자만 편집할 수 있어야 한다는 데 그룹이 동의하는 경우 이 설정을 끄세요.

이 설정을 꺼도 그룹 관리자, 모더레이터 및 스레드 관리자는 여전히 댓글을 폐기, 복원 또는 삭제할 수 있습니다.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## 상위 그룹 멤버가 비공개 스레드를 볼 수 있음

공개 범위가 **폐쇄** 또는 **상위 그룹에 공개**로 설정된 하위 그룹에서 사용할 수 있습니다. 상위 그룹의 멤버가 하위 그룹에 가입하지 않고도 하위 그룹의 비공개 스레드와 투표를 읽을 수 있도록 허용합니다. 열람하는 상위 그룹 멤버는 하위 그룹 멤버가 되지 않으며, 초대를 받지 않는 한 댓글 작성이나 투표 권한을 얻지 않습니다. 자세한 내용은 [하위 그룹](/en/user_manual/groups/subgroups#permissions)을 참고하세요.
