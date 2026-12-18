import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';
import { commentForm } from '../helpers/threads.mjs';

const spotlight = (selector, padding = 12, radius = 14) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

const SUGGESTIONS = '.v-overlay--active .v-list:has(.recipients-autocomplete-suggestion)';
const mark = (locator, className) => locator.evaluate((el, name) => el.classList.add(name), className);

test('discussion_example', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await expect(page.locator('.topic-item__new-comment').first()).toBeVisible();
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureRegion(
    'discussions/discussion-example',
    ['.topic-new-discussion', '.topic-item__new-comment', '.actions-panel'],
    { width: 1100, height: 1500, padding: 32, includeThreadGutters: true }
  );
});

test('new_discussion_button', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group?manual_desc=1');
  await expect(page.locator('.discussions-panel__new-topic-button')).toBeVisible();
  await screenshot.capture('discussions/starting_a_discussion/new-discussion-button', {
    spotlight: spotlight('.discussions-panel__new-topic-button', 12, 14)
  });
});

test('new_discussion_example', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group');
  await page.locator('.discussions-panel__new-topic-button').click();
  await page.locator('.discussion-templates--template-blank').click();
  const form = page.locator('.discussion-form');
  await form.locator('.discussion-form__title-input input').fill(content.playwright_inputs.new_thread_title);
  await editor(form).evaluate((el, html) => {
    el.focus();
    el.innerHTML = html;
    el.dispatchEvent(new InputEvent('input', { bubbles: true, inputType: 'insertText' }));
  }, content.playwright_inputs.new_thread_body);
  await form.locator('.tags-field__input .v-field').click();
  await page.locator('.v-overlay--active .v-list-item', { hasText: content.base.tags.regatta_funding }).click();
  await form.locator('.discussion-form__title-input input').click();
  await screenshot.captureElement('discussions/starting_a_discussion/new-discussion-example', '.discussion-form', {
    width: 1100,
    height: 1400
  });
});

test('thread_notification_recipients', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group');
  await page.locator('.discussions-panel__new-topic-button').click();
  await page.locator('.discussion-templates--template-blank').click();
  await expect(page.locator('.discussion-form .recipients-autocomplete')).toBeVisible();
  await page.locator('.recipients-autocomplete .chip--select-multi').dispatchEvent('click');
  await expect(page.locator('.recipients-autocomplete')).toContainText(content.base.people.tessa.name);
  await page.locator('.recipients-autocomplete .announcement-form__input input[type="text"]').pressSequentially(content.manual_people.grant.email);
  await expect(page.locator('.v-overlay--active .recipients-autocomplete-suggestion')).toContainText(content.manual_people.grant.email);
  await screenshot.captureRegion('discussions/notifying_people/thread_notification', [
    '.discussion-form .recipients-autocomplete',
    '.v-overlay--active .v-list'
  ], {
    width: 1000,
    height: 1400,
    padding: 20,
    spotlight: spotlight(['.discussion-form .recipients-autocomplete', '.v-overlay--active .v-list'], 10, 14)
  });
});

test('thread_navigation', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=nationals_regatta_funding');
  await expect(page.locator('.context-panel__heading')).toBeVisible();
  await screenshot.capture('discussions/using_discussions/thread_navigation', { width: 1280, height: 857 });
});

test('thread_editcontext', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.context-panel .action-dock__button--edit_thread').click();
  const message = page.locator('.discussion-form .common-notify-fields__change-log input');
  await message.fill(content.playwright_inputs.context_edit_summary);
  await page.locator('.discussion-form .recipients-autocomplete input[type="text"]').click();
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion--group').first().click();
  await message.click();
  await screenshot.captureElement('discussions/notifying_people/thread_editcontext', '.discussion-form', {
    width: 1100,
    height: 1600,
    spotlight: spotlight('.discussion-form .common-notify-fields')
  });
});

test('thread_timeline', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_thread_navigation');
  await expectLabel(page.locator('.topic-sidebar'), 'New to you');
  await screenshot.capture('discussions/using_discussions/thread_timeline_1', {
    spotlight: { selector: '.topic-sidebar', padding: 0, radius: 0 },
    width: 1280,
    height: 857
  });
});

test('thread_seenby', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_thread_navigation');
  await page.locator('.topic-sidebar .action-dock__button--seen_by').click();
  await expect(page.locator('.modal-launcher .v-card')).toBeVisible();
  await screenshot.captureElement('discussions/notifying_people/thread_seenby', '.modal-launcher .v-card', {
    width: 1100,
    height: 1000
  });
});

test('thread_notified', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_thread_navigation');
  await page.locator('.topic-sidebar .action-dock__button--users_notified').click();
  await expect(page.locator('.v-overlay--active .v-card')).toBeVisible();
  await screenshot.captureElement('discussions/notifying_people/thread_notified', '.v-overlay--active .v-card', {
    width: 1100,
    height: 1200
  });
});

test('thread_layout_options', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1200 });
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.topic-sidebar .action-dock__button--thread_settings').click();
  await expect(page.locator('.topic-arrangement-form .topic-settings__attachments-admin-only')).toBeVisible();
  await screenshot.captureElement('discussions/using_discussions/thread_layout_options', '.topic-arrangement-form', {
    width: 1100,
    height: 1200
  });
});

test('move_thread_select', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1200, height: 1200 });
  await page.goto('/dev/setup_manual_all_hands_subgroups');
  const preview = page.locator('.topic-preview', { hasText: content.base.discussions.winter_safety_policy.title });
  await preview.locator('.action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--move_thread').click();
  await page.locator('.move-topic-form__group-dropdown .v-field').click();
  await expect(page.locator('.v-overlay--active .v-list[role="listbox"]')).toBeVisible();
  await screenshot.captureRegion('discussions/discussion_management/move_thread_select', [
    '.move-topic-form',
    '.v-overlay--active .v-list'
  ], { padding: 12, width: 1100, height: 1200 });
});

async function prepareParentGroupInvitation(page) {
  await page.setViewportSize({ width: 1100, height: 850 });
  await page.goto('/dev/setup_manual_all_hands_invite_thread?view=subgroup');
  await page.locator('.topic-sidebar .action-dock__button--announce_thread').click();
  const members = page.locator('.topic-members-list');
  await members.locator('.recipients-autocomplete input[type="text"]').click();
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion--group', { hasText: content.group.name }).click();
  await expect(members.locator('.chip--select-multi')).toContainText(content.group.name);
  await members.locator('textarea').fill(content.playwright_inputs.parent_group_invite_message);
  await members.locator('.v-card-title').click();
  await expect(page.locator(SUGGESTIONS)).toHaveCount(0);
  return members;
}

test('thread_invite', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1000 });
  await page.goto('/dev/setup_manual_all_hands_invite_thread');
  await page.locator('.topic-sidebar .action-dock__button--announce_thread').click();
  await page.locator('.topic-members-list .recipients-autocomplete input[type="text"]').click();
  await expect(page.locator(SUGGESTIONS)).toBeVisible();
  await screenshot.captureRegion(
    'discussions/inviting_people/thread_invite',
    ['.topic-members-list', SUGGESTIONS],
    { width: 1100, height: 1000, padding: 24, spotlight: spotlight(['.topic-members-list .recipients-autocomplete', SUGGESTIONS], 12, 16) }
  );
});

test('thread_invite_parent_group', async ({ page, manual: screenshot }) => {
  await prepareParentGroupInvitation(page);
  await screenshot.captureRegion(
    'discussions/inviting_people/thread_invite_parent_group',
    ['.topic-members-list'],
    { width: 1100, height: 850, padding: 24, spotlight: spotlight('.topic-members-list .recipients-autocomplete', 14, 16) }
  );
});

test('thread_invite_expand', async ({ page, manual: screenshot }) => {
  const members = await prepareParentGroupInvitation(page);
  await members.locator('.chip--select-multi').click();
  await members.locator('.v-card-title').click();
  await expect(page.locator(SUGGESTIONS)).toHaveCount(0);
  await screenshot.captureRegion(
    'discussions/inviting_people/thread_invite_expand',
    ['.topic-members-list'],
    { width: 1100, height: 850, padding: 24, spotlight: spotlight('.topic-members-list .recipients-autocomplete', 14, 16) }
  );
});

test('invite_guest', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 850 });
  await page.goto('/dev/setup_manual_all_hands_invite_thread');
  await page.locator('.topic-sidebar .action-dock__button--announce_thread').click();
  const members = page.locator('.topic-members-list');
  await members.locator('.recipients-autocomplete input[type="text"]').pressSequentially(content.manual_people.grant.email);
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion', { hasText: content.manual_people.grant.email }).click();
  await members.locator('textarea').fill(content.playwright_inputs.guest_invite_message);
  await members.locator('.v-card-title').click();
  await screenshot.captureRegion('discussions/inviting_people/invite_guest', ['.topic-members-list'], {
    width: 1100,
    height: 850,
    padding: 24
  });
});

test('thread_unread_comments', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_thread_navigation');
  const comments = page.locator('.new-comment');
  await expect(comments.first()).toBeVisible();
  await mark(comments.nth(2), 'manual-unread-first');
  await mark(comments.nth(5), 'manual-unread-last');
  await screenshot.captureRegion('discussions/using_discussions/thread_unread_comments', [
    '.manual-unread-first',
    '.manual-unread-last'
  ], {
    padding: 32,
    width: 1100,
    height: 2200,
    scrollSelector: '.manual-unread-first',
    spotlight: spotlight(['.manual-unread-first', '.manual-unread-last'])
  });
});

test('comment_mention_combined', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1000, height: 1200 });
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const input = editor(commentForm(page));
  await input.pressSequentially(`${content.playwright_inputs.comment_mention_prefix}@tessa`);
  await page.locator('.suggestion-list [data-mention-handle="tessa_allhands"]').click();
  const groupPrefix = content.group.name.slice(0, 3);
  await input.pressSequentially(` — ${content.playwright_inputs.group_mention_prefix}@${groupPrefix}`);
  await expect(page.locator('.suggestion-list [data-mention-handle]', { hasText: content.group.name })).toBeVisible();
  await screenshot.captureRegion('discussions/notifying_people/comment_mention', [
    '.comment-form',
    '.suggestion-list'
  ], { padding: 16, width: 1000, height: 1200 });
});

test('comment_reply', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const first = page.locator('.new-comment').first();
  await mark(first, 'manual-reply-target');
  await first.locator('.action-dock__button--reply_to_comment').click();
  await expect(editor(page.locator('.reply-form .comment-form'))).toBeVisible();
  await screenshot.captureRegion('discussions/using_discussions/comment_reply', [
    '.manual-reply-target',
    '.reply-form .comment-form'
  ], { padding: 32, width: 1100, height: 1200, spotlight: spotlight('.reply-form .comment-form') });
});

test('comment_reaction', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.new-comment').first().locator('.emoji-picker__toggle').click();
  await expect(page.locator('.v-overlay--active .emoji-picker')).toBeVisible();
  await screenshot.captureRegion('discussions/using_discussions/reaction', [
    '.new-comment',
    '.v-overlay--active .emoji-picker'
  ], { padding: 24, width: 1100, height: 1400, spotlight: spotlight('.new-comment .emoji-picker__toggle', 10, 12) });
});

test('comment_translated', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_translated_comment');
  const last = page.locator('.new-comment').last();
  await last.locator('.action-dock__button--translate_comment').click();
  await expect(last.locator('.action-dock__button--untranslate_comment')).toBeVisible();
  await expect(last).toContainText(content.translation_example.translated_body);
  await mark(last, 'manual-translated-comment');
  await screenshot.captureRegion('discussions/using_discussions/comment_translated', ['.manual-translated-comment'], {
    padding: 32,
    width: 1100,
    height: 1000,
    scrollSelector: '.manual-translated-comment'
  });
});

test('comment_edits', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_comment_edit');
  const edited = page.locator('.new-comment:has(.action-dock__button--show_history)').last();
  await edited.locator('.action-dock__button--show_history').click();
  await expect(page.locator('.revision-history-modal')).toBeVisible();
  await screenshot.captureElement('discussions/using_discussions/comment_edits', '.revision-history-modal', {
    width: 1100,
    height: 1200
  });
});

test('comment_notification_history', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const input = editor(commentForm(page));
  await input.pressSequentially(`${content.playwright_inputs.comment_mention_prefix}@tessa`);
  await page.locator('.suggestion-list [data-mention-handle="tessa_allhands"]').click();
  await commentForm(page).locator('.comment-form__submit-button').click();
  const posted = page.locator('.new-comment').last();
  await expect(posted).toContainText(content.base.people.tessa.name);
  await posted.locator('.action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--notification_history').click();
  await expect(page.locator('.modal-launcher .v-card')).toBeVisible();
  await screenshot.captureElement('discussions/notifying_people/comment_notification_example', '.modal-launcher .v-card', {
    width: 1100,
    height: 1000
  });
});
