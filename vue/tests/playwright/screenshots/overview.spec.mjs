import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';
import { ensureSidebar } from '../helpers/groups.mjs';
import { commentForm, mention } from '../helpers/threads.mjs';
import { voteOption } from '../helpers/polls.mjs';

const spotlight = (selector, padding = 12, radius = 14) => ({ selector, padding, radius, opacity: 0.4, outlineWidth: 0 });

test('orientation_group', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group?manual_desc=1');
  await expect(page.locator('.group-page__name')).toContainText(content.group.name);
  await screenshot.captureRegion('overview/orientation_group', [
    '.group-page .v-img',
    '.group-page__name',
    '.group-page__description',
    '.group-cards'
  ], { width: 1100, height: 950, padding: 16 });
});

test('orientation_discussion', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await expect(page.locator('.topic-card')).toBeVisible();
  await expect(page.locator('.new-comment').first()).toBeVisible();
  await screenshot.captureRegion('overview/orientation_discussion', [
    '.topic-header',
    '.context-panel__description',
    '.new-comment'
  ], { width: 1100, height: 1500, padding: 24, scrollSelector: '.topic-card', scrollBlock: 'start' });
});

test('orientation_proposal', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=nationals_funding_vote&uncast_jo=1');
  await expect(page.locator('.poll-common-card__title')).toBeVisible();
  await screenshot.captureRegion('overview/orientation_proposal', [
    '.poll-common-card__title',
    '.poll-common-details-panel__details',
    '.poll-common-action-panel'
  ], { width: 1100, height: 1900, padding: 12, includeThreadGutters: true });
});

test('group_example', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group?manual_desc=1');
  await expect(page.locator('.group-page__name')).toContainText(content.group.name);
  await expect(page.locator('.topic-preview').first()).toBeVisible();
  await page.waitForLoadState('networkidle');
  await screenshot.captureRegion('overview/group_example', [
    '.group-page .v-img',
    '.group-page__name',
    '.discussions-panel'
  ], { width: 1280, height: 1400, padding: 16 });
});

test('all_groups', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_invitations');
  await expect(page.locator('.group-page')).toBeVisible();
  await ensureSidebar(page);
  await page.locator('.sidenav-left a[href="/groups"]').click();
  await expect(page.locator('.dashboard-page .dashboard-cards')).toBeVisible();
  await expect(page.locator('.topic-preview').first()).toBeVisible();
  await screenshot.captureRegion('overview/all_groups', [
    '.dashboard-page h1',
    '.dashboard-cards',
    '.discussions-panel'
  ], { width: 1280, height: 1400, padding: 16 });
});

test('sidebar', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_invitations');
  await ensureSidebar(page);
  await screenshot.captureElement('overview/sidebar', '.sidenav-left', { width: 1100, height: 650 });
});

test('in_app_notifications', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_notifications');
  await page.locator('.notifications__button').click();
  await expectLabel(page.locator('.notifications__dropdown'), 'mentioned you');
  await expectLabel(page.locator('.notifications__dropdown'), 'invited you to vote');
  await expectLabel(page.locator('.notifications__dropdown'), 'started a discussion');
  await screenshot.captureRegion('users/email_settings/in_app_notifications', [
    '.notifications__button',
    '.notifications__dropdown'
  ], { width: 1100, height: 900, padding: 16 });
});

test('comment_add', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await expect(editor(commentForm(page))).toBeVisible();
  await editor(commentForm(page)).fill(content.playwright_inputs.comment_draft);
  await screenshot.captureRegion('overview/comment_add', [
    '.new-comment',
    '#add-comment .comment-form'
  ], {
    width: 1100,
    height: 1600,
    padding: 24,
    spotlight: spotlight('#add-comment .comment-form')
  });
});

test('comment_reply', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.new-comment').first().locator('.action-dock__button--reply_to_comment').click();
  await expect(editor(page.locator('.reply-form .comment-form'))).toBeVisible();
  await screenshot.captureRegion('overview/comment_reply', [
    '.new-comment',
    '.reply-form .comment-form'
  ], { width: 1100, height: 1400, padding: 16 });
});

test('comment_mention', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  const prefix = `${content.playwright_inputs.comment_mention_prefix}@tessa`;
  await mention(page, editor(commentForm(page)), prefix, 'tessa_allhands');
  await screenshot.captureElement('overview/comment_mention', '#add-comment .comment-form .lmo-textarea', { width: 1100, height: 1100 });
});

test('comment_reaction', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.new-comment').first().locator('.emoji-picker__toggle').click();
  await expect(page.locator('.v-overlay--active .emoji-picker')).toBeVisible();
  await screenshot.captureRegion('overview/comment_reaction', [
    '.new-comment',
    '.v-overlay--active .emoji-picker'
  ], {
    width: 1100,
    height: 1400,
    padding: 24,
    spotlight: spotlight('.new-comment .emoji-picker__toggle', 10, 12)
  });
});

test('proposal_example', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=nationals_funding_vote&uncast_jo=1');
  const poll = page.locator('.poll-created');
  await voteOption(poll, 'agree').click();
  await editor(poll.locator('.poll-common-vote-form__reason')).fill(content.playwright_inputs.vote_reason_draft);
  await screenshot.captureRegion('overview/proposal_example', [
    '.poll-common-card__title',
    '.poll-common-action-panel'
  ], { width: 1100, height: 2200, padding: 16 });
});

test('vote_edit', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion');
  await expect(page.locator('.poll-common-current-vote .action-button')).toBeVisible();
  await page.locator('.poll-common-current-vote .action-button').click();
  await expect(page.locator('.poll-common-edit-vote-modal')).toBeVisible();
  await screenshot.captureElement('overview/vote_edit', '.poll-common-edit-vote-modal', { width: 1100, height: 1800 });
});

test('proposal_results', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=nationals_funding_vote');
  await expect(page.locator('.poll-common-chart-panel')).toBeVisible();
  await screenshot.captureRegion('overview/proposal_results', [
    '.poll-common-card__title',
    '.poll-common-chart-panel'
  ], { width: 1100, height: 2200, padding: 16 });
});

test('proposal_outcome', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=nationals_funding_vote&outcome=1');
  await expect(page.locator('.poll-common-outcome-panel')).toBeVisible();
  await screenshot.captureRegion('overview/proposal_outcome', [
    '.poll-common-card__title',
    '.poll-common-outcome-panel'
  ], { width: 1100, height: 1800, padding: 16 });
});

test('search_strategy', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group');
  await page.locator('.inline-search__trigger').click();
  await page.locator('.inline-search__input input').fill(content.playwright_inputs.search_query);
  await page.locator('.inline-search__input input').press('Enter');
  await page.locator('.search-results-list .v-list-item').first().waitFor({ state: 'visible' });
  await screenshot.captureElement('overview/search_strategy', '.discussions-panel', {
    width: 1100,
    height: 1200,
    padding: 20
  });
});

test('tags_filter', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group');
  await page.locator('.tags-filter-menu__button').click();
  await expect(page.locator('.tags-filter-menu__card')).toBeVisible();
  await screenshot.captureRegion('overview/tags', [
    '.tags-filter-menu__button',
    '.tags-filter-menu__card'
  ], { width: 1100, height: 1200, padding: 16 });
});
