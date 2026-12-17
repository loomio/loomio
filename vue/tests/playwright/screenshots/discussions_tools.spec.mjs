import { fileURLToPath } from 'node:url';
import path from 'node:path';
import { test, expect, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';
import { commentForm, itemAction, openThreadForm } from '../helpers/threads.mjs';

const repoRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../../../..');
const regattaPdf = path.join(repoRoot, 'config/demo_groups/assets/All-Hands-Regatta-Budget-2026.pdf');
const twilightPhoto = path.join(repoRoot, 'config/demo_groups/assets/bayside-sailing-twilight.jpg');

const spotlight = (selector, padding = 12, radius = 14) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

// --- 3.6 Discussion templates ---

test('discussion_templates_list', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion_templates?view=list');
  await expect(page.locator('.discussion-templates-page')).toContainText(content.templates.discussion_template.name);
  await screenshot.captureElement('discussions/templates/list', '.discussion-templates-page .v-card', {
    width: 1100,
    height: 1800
  });
});

test('discussion_template_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion_templates?view=form');
  const form = page.locator('.discussion-template-form');
  await expect(form.locator('.discussion-template-form-fields__title input')).toHaveValue(content.templates.discussion_template.default_title);
  await screenshot.captureElement('discussions/templates/form', '.discussion-template-form', {
    width: 1100,
    height: 2800
  });
});

test('discussion_from_template', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion_templates?view=use');
  await expect(page.locator('.discussion-form__title-input input')).toHaveValue(content.templates.discussion_template.default_title);
  await screenshot.captureElement('discussions/templates/use', '.discussion-form', {
    width: 1100,
    height: 2200
  });
});

// --- 3.7 Private submissions ---

test('private_submissions_permission', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_private_submissions?view=permissions');
  await expect(page.locator('.group-form__non-members-can-start-discussions')).toBeVisible();
  await screenshot.captureElement('discussions/private_submissions/non_members_can_start_discussions', '.group-form', {
    height: 1400,
    spotlight: spotlight('.group-form__non-members-can-start-discussions', 14, 14)
  });
});

test('private_submissions_non_member_view', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_private_submissions?view=submitter');
  await expect(page.locator('.group-page__name')).toContainText(content.subgroups.youth_scholarships.name);
  await expect(page.locator('.discussions-panel__new-topic-button')).toBeVisible();
  await screenshot.captureRegion(
    'discussions/private_submissions/non_member_submission_view',
    ['.group-page__name', '.group-page__description', '.discussions-panel'],
    { width: 1100, height: 1100, padding: 16, spotlight: spotlight('.discussions-panel__new-topic-button') }
  );
});

// --- 3.8 Moving items between threads ---

async function selectSideComment(page) {
  await page.goto('/dev/setup_manual_all_hands_move_items');
  const sideComment = page.locator('.new-comment', { hasText: content.move_items.side_comment.slice(0, 24) }).last();
  await expect(sideComment).toBeVisible();
  await itemAction(page, sideComment, 'move_event');
  await expect(page.locator('.discussion-fork-actions')).toBeVisible();
  await page.locator('.context-panel__heading').click();
}

test('comment_select', async ({ page, manual: screenshot }) => {
  await selectSideComment(page);
  await screenshot.capture('discussions/using_discussions/comment_select', { width: 1280, height: 857 });
});

test('move_items_modal', async ({ page, manual: screenshot }) => {
  await selectSideComment(page);
  await page.locator('.discussion-fork-actions__move').click();
  await expect(page.locator('.move-comments-modal')).toBeVisible();
  await screenshot.captureElement('discussions/using_discussions/move_items_modal', '.move-comments-modal', {
    width: 1100,
    height: 1000
  });
});

test('move_items_new_thread_result', async ({ page, manual: screenshot }) => {
  await selectSideComment(page);
  await page.locator('.discussion-fork-actions__move').click();
  await page.locator('.move-comments-modal__new-thread').click();
  const form = page.locator('.discussion-form');
  await form.locator('.discussion-form__title-input input').fill(content.move_items.new_thread_title);
  await editor(form).evaluate((el, html) => {
    el.focus();
    el.innerHTML = html;
    el.dispatchEvent(new InputEvent('input', { bubbles: true, inputType: 'insertText' }));
  }, content.move_items.new_thread_body);
  await form.locator('.discussion-form__submit').click();
  await expect(page).toHaveURL(/\/d\//);
  await expect(page.locator('.context-panel__heading')).toContainText(content.move_items.new_thread_title);
  const dismiss = page.locator('.discussion-form .dismiss-modal-button');
  if (await dismiss.isVisible().catch(() => false)) { await dismiss.click(); }
  await screenshot.capture('discussions/using_discussions/new_thread', { width: 1280, height: 857 });
});

// --- 3.9 Formatting ---

test('formatting_showcase_bar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const form = commentForm(page);
  await form.locator('.html-editor__expand').click();
  await expect(form.locator('.text-editor__heading1')).toBeVisible();
  await editor(form).evaluate((el, html) => {
    el.focus();
    el.innerHTML = html;
    el.dispatchEvent(new InputEvent('input', { bubbles: true, inputType: 'insertText' }));
  }, content.formatting_showcase.body_html);
  await page.locator('.v-app-bar').evaluate(bar => { bar.style.visibility = 'hidden'; });
  await screenshot.captureElement('discussions/formatting/thread_format_bar', '.comment-form .lmo-textarea', {
    width: 1100,
    height: 1500
  });
});

test('formatting_inline_image', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const form = commentForm(page);
  await form.locator('.collab-editor__images-input').setInputFiles(twilightPhoto);
  await expect(editor(form).locator('img')).toBeVisible();
  await screenshot.captureRegion('discussions/formatting/format_insert_example', ['.comment-form .lmo-textarea'], {
    width: 1100,
    height: 1300,
    padding: 32,
    scrollSelector: '.comment-form .lmo-textarea'
  });
});

test('formatting_at_link_list', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1400 });
  await page.goto('/dev/setup_manual_all_hands_formatting?view=at_link');
  const input = editor(commentForm(page));
  await expect(input).toBeVisible();
  await input.pressSequentially(content.playwright_inputs.at_link_prefix);
  await expect(page.locator('.suggestion-list [data-mention-thread-key]').first()).toBeVisible();
  await screenshot.captureRegion('discussions/formatting/format_at_link_list', [
    '.actions-panel',
    '.suggestion-list'
  ], { padding: 24, width: 1100, height: 1400, spotlight: spotlight('.suggestion-list', 8, 12) });
});

test('formatting_at_link_targets', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1400 });
  await page.goto('/dev/setup_manual_all_hands_formatting?view=at_link');
  const input = editor(commentForm(page));
  await expect(input).toBeVisible();
  await input.pressSequentially(`${content.playwright_inputs.at_link_prefix}${content.playwright_inputs.at_link_query}`);
  await page.locator('.suggestion-list [data-mention-thread-key]', {
    hasText: content.base.discussions.nationals_regatta_funding.title
  }).click();
  await expect(page.locator('.suggestion-list [data-mention-target-type="poll"]')).toBeVisible();
  await screenshot.captureRegion('discussions/formatting/format_at_link_targets', [
    '.actions-panel',
    '.suggestion-list'
  ], { padding: 24, width: 1100, height: 1400, spotlight: spotlight('.suggestion-list', 8, 12) });
});

test('formatting_embed', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const form = commentForm(page);
  await form.locator('.html-editor__expand').click();
  await form.locator('.text-editor__embed').click();
  await page.locator('.v-overlay--active input[type=url]').fill(content.formatting_showcase.embed_url);
  await screenshot.captureRegion('discussions/formatting/format_embed', [
    '.comment-form .lmo-textarea',
    '.v-overlay--active .v-card'
  ], { padding: 32, width: 1100, height: 1200 });
});

// --- 3.10 Tasks ---

async function fillAssignedTask(page) {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=nationals_regatta_funding');
  const form = commentForm(page);
  await form.locator('.html-editor__expand').click();
  const input = editor(form);
  await input.pressSequentially(`${content.playwright_inputs.task_draft_2} @liam`);
  await page.locator('.suggestion-list [data-mention-handle="liam_allhands"]').click();
  await input.selectText();
  await form.locator('.text-editor__task-list').click();
  await expect(form.locator('.task-item-text + .v-chip')).toBeVisible();
  await page.evaluate(() => { window.getSelection().removeAllRanges(); document.activeElement.blur(); });
}

test('tasks_editor_assigned', async ({ page, manual: screenshot }) => {
  await fillAssignedTask(page);
  await screenshot.captureRegion('discussions/tasks/tasklist2', ['.comment-form .lmo-textarea'], {
    spotlight: spotlight('.comment-form .lmo-textarea .text-editor__task-list', 10, 12),
    padding: 32,
    width: 1100,
    height: 1200,
    scrollSelector: '.comment-form .lmo-textarea'
  });
});

test('tasks_dashboard_list', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_tasks?view=list');
  await page.goto('/dashboard/tasks');
  await expect(page.locator('.dashboard-page')).toContainText(content.tasks.items[1].text);
  await screenshot.captureElement('discussions/tasks/task_list', '.dashboard-page', {
    spotlight: spotlight('.dashboard-cards__tasks', 10, 12),
    width: 1280,
    height: 1200
  });
});

test('tasks_reminder_modal', async ({ page, manual: screenshot }) => {
  await fillAssignedTask(page);
  await commentForm(page).locator('.task-item-text + .v-chip').click();
  await expect(page.locator('.v-dialog .v-card')).toBeVisible();
  await screenshot.captureElement('discussions/tasks/taskreminderform', '.v-dialog .v-card', {
    width: 1100,
    height: 1200
  });
});

test('tasks_done_in_thread', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_tasks?view=thread');
  await expect(page.locator('.context-panel__description')).toContainText(content.tasks.items[0].text);
  await screenshot.captureRegion('discussions/tasks/taskdone', ['.context-panel__description'], {
    padding: 32,
    width: 1100,
    height: 1000
  });
});

// --- 3.11 Direct discussions ---

test('direct_discussion_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_direct_discussions');
  await page.locator('.topics-page__new-topic-button').click();
  await page.locator('.topics-page__new-discussion-button').click();
  await page.locator('.discussion-templates--direct-discussion').click();
  const form = page.locator('.discussion-form');
  await form.locator('.discussion-form__title-input input').fill(content.playwright_inputs.direct_form_title);
  await editor(form).fill(content.playwright_inputs.direct_form_body);
  await form.locator('.recipients-autocomplete input[type="text"]').fill(content.base.people.ryan.name.split(' ')[0]);
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion', { hasText: content.base.people.ryan.name }).click();
  await form.locator('.discussion-form__title-input input').click();
  await screenshot.captureElement('discussions/direct_discussions/direct-discussion-example', '.discussion-form', {
    width: 1100,
    height: 1400
  });
});

test('direct_discussion_sidebar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_direct_discussions?view=dashboard');
  await expect(page.locator('.dashboard-page .discussions-panel__direct-toggle')).toBeVisible();
  await page.locator('.discussions-panel__direct-toggle').click();
  await expect(page.locator('.dashboard-page')).toContainText(content.direct_discussions.existing_title);
  await screenshot.captureElement('discussions/direct_discussions/direct-discussion-sidebar', '.dashboard-page', {
    spotlight: spotlight('.discussions-panel__direct-toggle', 10, 12),
    width: 1280,
    height: 1000
  });
});

// --- 3.12 Category tags ---

test('tags_view', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_tags?view=group');
  await page.locator('.tags-filter-menu__button').click();
  await expect(page.locator('.tags-filter-menu__card')).toBeVisible();
  await screenshot.captureRegion('discussions/tags/tags_view', [
    '.discussions-panel',
    '.tags-filter-menu__card'
  ], { padding: 16, width: 1280, height: 1000 });
});

test('tags_create_new', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_tags?view=group');
  await openThreadForm(page);
  const form = page.locator('.discussion-form');
  await form.locator('.discussion-form__title-input input').fill(content.playwright_inputs.new_thread_title);
  await form.locator('.tags-field__input .v-field').click();
  await page.locator('.v-overlay--active .v-list-item', { hasText: content.base.tags.club_fleet }).click();
  await page.locator('.tags-field__input input[type="text"]').fill(content.playwright_inputs.new_tag_name);
  await screenshot.captureElement('discussions/tags/tags_create_new', '.discussion-form', {
    width: 1100,
    height: 1400,
    spotlight: spotlight('.discussion-form .tags-field__input', 10, 12)
  });
});

test('tags_edit_name', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_tags?view=group');
  await page.locator('.tags-filter-menu__button').click();
  await page.locator('.tags-filter-menu__edit-tags').click();
  await expect(page.locator('.tags-modal')).toBeVisible();
  await page.locator('.tag-form__edit-tag').first().click();
  await page.locator('.tags-modal__tag-name input').fill(content.extra_tags.clubhouse_social);
  await page.locator('.tag-color-button[title="#3f51b5"]').click();
  await screenshot.captureElement('discussions/tags/tags_edit_name', '.tags-modal', { width: 1100, height: 1000 });
});

test('tags_thread_edit', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_tags?view=thread');
  await page.locator('.topic-header .topic-tags-menu__button').click();
  await expect(page.locator('.topic-tags-menu__popover')).toBeVisible();
  await screenshot.captureRegion('discussions/tags/tags_thread_edit', [
    '.context-panel',
    '.topic-tags-menu__popover'
  ], { padding: 16, width: 1280, height: 1000 });
});

test('tags_thread_sidebar', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1440, height: 1100 });
  await page.goto('/dev/setup_manual_all_hands_tags?view=thread');
  await expect(page.locator('.thread-tags')).toContainText(content.base.tags.regatta_funding);
  await screenshot.captureRegion('discussions/tags/tags_thread_sidebar', [
    '.context-panel',
    '.topic-sidebar'
  ], { width: 1440, height: 1100, padding: 16, spotlight: spotlight('.thread-tags') });
});
