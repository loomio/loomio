import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';
import { ensureSidebar } from '../helpers/groups.mjs';
import { member, openMembers as openMembersTab } from '../helpers/members.mjs';
import { openPollForm } from '../helpers/polls.mjs';

const spotlight = (selector, padding = 14, radius = 14) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

const invitationForm = page => page.locator('.group-invitation-form');

async function openMembers(page, scenario = 'setup_manual_all_hands_invitations') {
  await page.goto(`/dev/${scenario}`);
  await expect(page.locator('.group-page__name')).toContainText(content.group.name);
  await openMembersTab(page);
  await expect(page.locator('.members-panel')).toBeVisible();
}

test('invite_by_email', async ({ page, manual: screenshot }) => {
  await openMembers(page);
  await page.locator('.membership-card__invite').click();
  await expect(invitationForm(page)).toBeVisible();
  await screenshot.captureElement('groups/member_management/group_invite_email', '.group-invitation-form', { height: 1000 });
});

test('shareable_link', async ({ page, manual: screenshot }) => {
  await openMembers(page);
  await page.locator('.membership-card__invite').click();
  await page.locator('.invitation-form__shareable-link').click();
  const link = page.locator('.shareable-link-modal__shareable-link input');
  await expect(link).toHaveValue(/\/join\//);
  await link.evaluate((input, url) => {
    input.value = url;
    input.setAttribute('value', url);
  }, content.meta.shareable_invite_url);
  await screenshot.captureElement('groups/member_management/group_invite_sharable_link', '.shareable-link-modal', { height: 800 });
});

test('request_to_join_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_membership_request?view=request');
  await expect(page.locator('.join-group-button')).toBeVisible();
  await page.locator('.join-group-button').click();
  await page.locator('.membership-request-form__introduction textarea').fill(content.playwright_inputs.join_request_intro);
  await screenshot.captureElement('groups/member_management/group_request_to_join', '.membership-request-form', { height: 900 });
});

test('review_request_to_join', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_membership_request');
  await openMembersTab(page);
  await page.locator('a[href$="/membership_requests"]').click();
  const row = page.locator('.requests-panel .membership-request', { hasText: content.manual_people.nadia.name });
  await expect(row).toBeVisible();
  await row.click();
  await expect(page.locator('.request-batch-bar')).toBeVisible();
  await screenshot.captureElement('groups/member_management/group_review_request_to_join', '.requests-panel', {
    height: 900,
    spotlight: spotlight('.request-batch-bar', 12, 14)
  });
});

test('pending_invitation_actions', async ({ page, manual: screenshot }) => {
  await openMembers(page);
  await page.locator('.members-panel__filters').click();
  await page.locator('.v-overlay--active .members-panel__filters-invitations').click();
  await page.locator('.members-panel__prepend').first().click();
  await expect(page.locator('.member-batch-bar')).toBeVisible();
  await screenshot.captureElement(
    'groups/member_management/group_invite_actions',
    '.members-panel',
    { width: 1100, height: 900, spotlight: spotlight('.member-batch-bar') }
  );
});

test('member_management_menu', async ({ page, manual: screenshot }) => {
  await openMembers(page, 'setup_manual_all_hands_group');
  await member(page, content.base.people.tessa.name).locator('.members-panel__prepend').click();
  await expect(page.locator('.member-batch-bar')).toBeVisible();
  await screenshot.captureRegion(
    'groups/member_management/member_management',
    ['.group-cards', '.members-panel'],
    { width: 1100, height: 1800, padding: 16, spotlight: spotlight('.member-batch-bar') }
  );
});

test('member_set_title_modal', async ({ page, manual: screenshot }) => {
  await openMembers(page, 'setup_manual_all_hands_group');
  await member(page, content.base.people.tessa.name).locator('.members-panel__prepend').click();
  await page.locator('.member-batch-bar__set-title').click();
  await expect(page.locator('.modal-launcher .v-card')).toBeVisible();
  await page.locator('.modal-launcher input[type="text"]').first().fill(content.playwright_inputs.set_title_value);
  await screenshot.captureElement('groups/member_management/member_set_title_modal', '.modal-launcher .v-card', {
    width: 1000,
    height: 800
  });
});

test('make_delegate', async ({ page, manual: screenshot }) => {
  await openMembers(page, 'setup_manual_all_hands_group');
  await member(page, content.base.people.ryan.name).locator('.members-panel__prepend').click();
  await expect(page.locator('.member-batch-bar__make-delegate')).toBeVisible();
  await screenshot.captureElement(
    'groups/delegated_voters/member_make_delegate',
    '.members-panel',
    { width: 1100, height: 1800, spotlight: spotlight('.member-batch-bar__make-delegate') }
  );
});

async function openDelegatePollForm(page) {
  await page.goto('/dev/setup_manual_all_hands_delegate_poll');
  await expect(page.locator('.context-panel__heading')).toBeVisible();
  await openPollForm(page, 'check');
  await page.locator('.poll-common-form-fields__title input').fill(content.base.polls.nationals_funding_vote.title);
  await editor(page.locator('.poll-common-form-fields__details')).fill(content.base.polls.nationals_funding_vote.details);
}

test('invited_people_only', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1400 });
  await page.goto('/dev/setup_manual_all_hands_poll_templates?view=edit');
  const audience = page.locator('.poll-template-form__voter-audience');
  await expect(audience).toBeVisible();
  await audience.locator('.v-field').click();
  await page.locator('.v-overlay--active .v-list-item', { hasText: /^Delegates$/ }).click();
  await expect(audience).toContainText('Delegates');
  await screenshot.captureRegion(
    'groups/delegated_voters/poll_invited_people_only',
    ['.poll-template-form-fields__duration', '.poll-template-form__voter-audience', '.poll-settings-anonymous'],
    {
      width: 1100,
      height: 1400,
      padding: 24,
      scrollSelector: '.poll-template-form__voter-audience',
      spotlight: spotlight('.poll-template-form__voter-audience', 14, 16)
    }
  );
});

test('invite_delegates', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 700 });
  await openDelegatePollForm(page);
  await page.locator('.poll-common-form__submit').click();
  const form = page.locator('.poll-members-form');
  await expect(form.locator('.recipients-autocomplete .chip--select-multi')).toBeVisible();
  await form.locator('.recipients-autocomplete .v-chip__close').click();
  await form.locator('.recipients-autocomplete input[type="text"]').click();
  await page.locator('.recipients-autocomplete-suggestion--delegates').hover();
  await screenshot.captureRegion(
    'groups/delegated_voters/poll_invite_delegates_group',
    ['.poll-members-form', '.v-overlay--active .v-list:has(.recipients-autocomplete-suggestion)'],
    {
      width: 1100,
      height: 700,
      padding: 24,
      spotlight: spotlight('.recipients-autocomplete-suggestion--delegates', 8, 12)
    }
  );
});

test('find_subgroups', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_subgroups');
  await ensureSidebar(page);
  await page.locator('.sidebar__groups').filter({ visible: true }).evaluate(list => list.classList.add('manual-visible-groups'));
  await screenshot.capture('groups/subgroups/subgroups_find_subgroups', {
    spotlight: spotlight('.manual-visible-groups')
  });
});

test('new_subgroup_form', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group');
  await ensureSidebar(page);
  await page.locator('.sidebar-start-subgroup').click();
  const form = page.locator('.group-form');
  await form.locator('.group-form__name input').fill(content.playwright_inputs.new_subgroup_name);
  await form.locator('.group-form__handle input').fill(content.playwright_inputs.new_subgroup_handle);
  await editor(form.locator('.group-form__group-description')).fill(content.playwright_inputs.new_subgroup_description);
  await form.locator('.group-form__privacy-parent_members input').check();
  await form.locator('.group-form__membership-granted-upon-request input').check();
  await screenshot.captureElement('groups/subgroups/subgroups_new', '.group-form', { height: 1200 });
});

test('parent_members_private_threads', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_subgroups?view=race_safety_permissions');
  await expect(page.locator('.group-form__parent-members-can-see-discussions')).toBeVisible();
  await screenshot.captureElement('groups/subgroups/subgroups_private_threads_settings', '.group-form', {
    height: 1200,
    spotlight: spotlight('.group-form__parent-members-can-see-discussions')
  });
});

test('invite_to_subgroups', async ({ page, manual: screenshot }) => {
  await openMembers(page, 'setup_manual_all_hands_subgroups');
  await page.locator('.membership-card__invite').click();
  const form = invitationForm(page);
  await expect(form).toContainText(content.subgroups.race_safety.name);
  await form.locator('.invitation-form__select-groups', { hasText: content.subgroups.race_safety.name }).locator('input').check();
  await screenshot.captureElement('groups/subgroups/group_invite_email_subgroups', '.group-invitation-form', { height: 1000 });
});
