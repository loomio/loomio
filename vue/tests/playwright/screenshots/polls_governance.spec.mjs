import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';
import { editor } from '../helpers/editor.mjs';

const SUGGESTIONS = '.v-overlay--active .v-list:has(.recipients-autocomplete-suggestion)';
const spotlight = (selector, padding = 14, radius = 16) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

async function setTextarea(textarea, value) {
  await textarea.evaluate((el, text) => {
    Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype, 'value').set.call(el, text);
    el.dispatchEvent(new Event('input', { bubbles: true }));
  }, value);
}

// --- 4.15 Quorum (P3) ---

test('quorum_section', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_quorum?view=edit');
  await expect(page.locator('.poll-common-form__quorum-tip')).toBeVisible();
  await screenshot.captureRegion(
    'polls/quorum/quorum-section',
    ['.poll-common-form__settings', '.poll-common-form__quorum-tip'],
    {
      padding: 16,
      width: 1200,
      height: 1400,
      scrollSelector: '.poll-common-form__quorum-title',
      spotlight: spotlight(['.poll-common-form__quorum-title', '.poll-common-form__quorum-hint', '.poll-common-form__quorum-fields', '.poll-common-form__quorum-tip'], 16, 16)
    }
  );
});

for (const [name, votes] of [['pie-chart-40', 2], ['pie-chart-60', 3]]) {
  test(`quorum_${name}`, async ({ page, manual: screenshot }) => {
    await page.goto(`/dev/setup_manual_all_hands_quorum?votes=${votes}`);
    await expect(page.locator('.poll-created .poll-common-chart-panel')).toBeVisible();
    await screenshot.captureRegion(
      `polls/quorum/${name}`,
      ['.context-panel__heading', '.poll-created .action-dock'],
      {
        padding: 16,
        width: 1600,
        height: 1800,
        scrollSelector: '.poll-created .poll-common-chart-panel',
        clearSelection: true,
        spotlight: spotlight('.poll-created .poll-common-chart-panel', 16, 16)
      }
    );
  });
}

// --- 4.16 Weighted voting ---

test('weighted_member_weights', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_weighted_voting?view=group');
  await page.locator('.group-page-members-tab').click();
  await page.locator('.members-panel__edit-weights').click();
  await expect(page.locator('.member-weights-page')).toContainText(content.base.people.mateo.name);
  await screenshot.captureRegion(
    'polls/weighted_voting/member-weights',
    ['.group-page-members-tab', '.member-weights-page'],
    {
      padding: 16,
      width: 1200,
      height: 1400,
      spotlight: spotlight('.member-weights-page', 16, 16)
    }
  );
});

test('weighted_poll_setting', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_weighted_voting?view=edit');
  await expect(page.locator('.poll-settings-weighted-voting')).toBeVisible();
  await screenshot.captureRegion(
    'polls/weighted_voting/poll-setting',
    ['.poll-common-form__settings', '.poll-common-form__quorum-tip'],
    {
      padding: 16,
      width: 1200,
      height: 1400,
      scrollSelector: '.poll-settings-weighted-voting',
      spotlight: spotlight(['.text-body-large:has(+ .text-body-medium + .poll-settings-weighted-voting)', '.poll-settings-weighted-voting'], 16, 14)
    }
  );
});

test('weighted_voter_weights', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1200, height: 800 });
  await page.goto('/dev/setup_manual_all_hands_weighted_voting?votes=partial');
  await page.locator('.action-dock__button--announce_poll').click();
  await expect(page.locator('.poll-members-form__list')).toContainText(content.base.people.mateo.name);
  await screenshot.captureElement('polls/weighted_voting/poll-voter-weights', '.poll-members-form', { width: 1200, height: 800 });
});

test('weighted_proposal_result', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_weighted_voting?votes=partial');
  await expect(page.locator('.poll-common-chart-table tbody tr').first()).toBeVisible();
  await screenshot.captureElement('polls/weighted_voting/weighted-proposal-result', '.poll-created', {
    width: 1600,
    height: 1400,
    clearSelection: true,
    spotlight: spotlight('.poll-created .poll-common-chart-panel', 16, 16)
  });
});

// --- 4.16b Auditing poll results ---

test('auditing_poll_entry', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 800, height: 1800 });
  await page.goto('/dev/setup_manual_all_hands_auditing?mode=closed');
  await expect(page.locator('.poll-created .poll-common-chart-table tbody tr').first()).toBeVisible();
  await page.locator('.poll-created .action-menu--btn').click();
  await expect(page.locator('.v-overlay--active .action-dock__button--export_poll_xlsx')).toBeVisible();
  await screenshot.captureRegion(
    'polls/auditing_results/poll-audit-entry',
    ['.poll-created', '.v-overlay--active .v-list'],
    {
      padding: 16,
      width: 800,
      height: 1800,
      clearSelection: true,
      spotlight: spotlight(['.poll-created .action-dock__button--view_votes', '.poll-created .action-menu--btn', '.v-overlay--active .v-list'], 12, 16)
    }
  );
});

test('auditing_pre_vote_voter_roll', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1200, height: 900 });
  await page.goto('/dev/setup_manual_all_hands_auditing?mode=pre_vote');
  await page.locator('.action-dock__button--announce_poll').click();
  await expect(page.locator('.poll-members-form__export-voters-xlsx')).toBeVisible();
  await expect(page.locator('.poll-members-form__list')).toContainText(content.base.people.mateo.name);
  await screenshot.captureElement('polls/auditing_results/pre-vote-voter-roll', '.poll-members-form', {
    width: 1200,
    height: 900,
    spotlight: spotlight([
      '.poll-members-form__total-weight',
      '.poll-members-form__export-voters-xlsx',
      '.poll-members-form__export-voters-csv'
    ], 12, 14)
  });
});

test('auditing_votes_page', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1440, height: 1000 });
  await page.goto('/dev/setup_manual_all_hands_auditing?mode=closed&view=votes');
  await expect(page.locator('.poll-common-votes-panel__summary')).toBeVisible();
  await expect(page.locator('.poll-common-votes-panel__late-badge')).toBeVisible();
  await page.evaluate(async () => {
    await Promise.all(Array.from(document.querySelectorAll('.poll-common-votes-panel img')).map(img =>
      img.complete ? Promise.resolve() : new Promise(resolve => { img.onload = resolve; img.onerror = resolve; })
    ));
  });
  await screenshot.captureElement('polls/auditing_results/votes-page-audit', '.poll-common-votes-panel', {
    width: 1440,
    height: 1000,
    padding: 16
  });
});

// --- 4.17 Vote share requirements (P2) ---

test('vote_share_agree_option', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1200, height: 1600 });
  await page.goto('/dev/setup_manual_all_hands_vote_share?view=edit');
  await page.locator('.poll-common-form .poll-common-form__option--agree .poll-common-form__edit-option').click();
  await expect(page.locator('.poll-common-option-form')).toBeVisible();
  await page.locator('.poll-common-option-form .poll-option-form__test-against .v-field').click();
  await expect(page.locator('.v-overlay--active .v-list')).toBeVisible();
  await screenshot.captureRegion(
    'polls/vote_share_requirements/agree-vote-option',
    ['.poll-common-option-form', '.poll-option-form__done-btn', '.v-overlay--active .v-list'],
    {
      padding: 32,
      width: 1200,
      height: 1600,
      spotlight: spotlight([
        '.poll-common-option-form .poll-option-form__vote-share-heading',
        '.poll-common-option-form .poll-option-form__vote-share-enabled',
        '.poll-common-option-form .poll-option-form__vote-share-fields',
        '.v-overlay--active .v-list'
      ], 16, 16)
    }
  );
});

for (const [name, votes] of [['first-vote-breakdown', 2], ['final-vote-breakdown', 5]]) {
  test(`vote_share_${name}`, async ({ page, manual: screenshot }) => {
    await page.goto(`/dev/setup_manual_all_hands_vote_share?votes=${votes}`);
    await expect(page.locator('.poll-created .poll-common-chart-panel__requirements')).toBeVisible();
    await screenshot.captureElement(`polls/vote_share_requirements/${name}`, '.poll-created', {
      width: 1600,
      height: 1400,
      clearSelection: true,
      spotlight: spotlight('.poll-created .poll-common-chart-panel__requirements', 16, 16)
    });
  });
}

// --- 4.18 Settings (P4) ---

test('settings_proposal_new', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&view=new');
  await page.locator('.decision-tools-card__template--proposal').click();
  await expect(page.locator('.poll-common-form__settings')).toBeVisible();
  const poll = content.base.polls.winter_safety_motion;
  await page.locator('.poll-common-form-fields__title input').fill(poll.title);
  await editor(page.locator('.poll-common-form-fields__details')).fill(poll.details);
  await page.locator('.poll-common-form > .v-card-title').click();
  await screenshot.captureElement('polls/settings/proposal_new', '.poll-common-form', {
    width: 1100,
    height: 2800,
    clearSelection: true
  });
});

test('settings_edit_option', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&view=edit');
  await page.locator('.poll-common-form .poll-common-form__options-list .poll-common-form__edit-option').last().click();
  await expect(page.locator('.poll-common-option-form')).toBeVisible();
  await screenshot.captureElement('polls/settings/proposal_edit_option', '.poll-common-option-form', {
    width: 1100,
    height: 1000
  });
});

test('settings_voters', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 900 });
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&view=new');
  await page.locator('.decision-tools-card__template--proposal').click();
  await expect(page.locator('.poll-common-form__settings')).toBeVisible();
  const poll = content.base.polls.winter_safety_motion;
  await page.locator('.poll-common-form-fields__title input').fill(poll.title);
  await editor(page.locator('.poll-common-form-fields__details')).fill(poll.details);
  await page.locator('.poll-common-form__submit').click();
  await expect(page.locator('.poll-members-form .chip--select-multi')).toBeVisible();
  await expect(page.locator('.poll-members-form .common-notifications-count')).toBeVisible();
  await screenshot.captureElement('polls/settings/proposal_voters', '.poll-common-form', {
    width: 1100,
    height: 900,
    clearSelection: true
  });
});

test('settings_open_and_close', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1000 });
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&view=new');
  await page.locator('.decision-tools-card__template--proposal').click();
  await expect(page.locator('.poll-common-form__settings')).toBeVisible();
  const poll = content.base.polls.winter_safety_motion;
  await page.locator('.poll-common-form-fields__title input').fill(poll.title);
  await editor(page.locator('.poll-common-form-fields__details')).fill(poll.details);
  await page.locator('.poll-common-form__submit').click();
  await expect(page.locator('.poll-members-form .chip--select-multi')).toBeVisible();
  await page.locator('.poll-members-form__next-btn').click();
  await expect(page.locator('.poll-schedule-modal')).toBeVisible();
  await expect(page.locator('.poll-schedule-modal__notification-count')).toBeVisible();
  await screenshot.captureElement('polls/settings/proposal_open_and_close', '.poll-common-form', {
    width: 1100,
    height: 1000,
    clearSelection: true
  });
});

test('settings_advanced', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&view=edit');
  await expect(page.locator('.poll-common-form__settings')).toBeVisible();
  await screenshot.captureElement('polls/settings/settings_advanced', '.poll-common-form__settings', {
    width: 1100,
    height: 1600
  });
});

test('settings_proposal_menu', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 800, height: 2400 });
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion');
  await page.locator('.poll-created').evaluate(el => el.scrollIntoView({ block: 'center' }));
  await page.locator('.poll-created .action-menu--btn').click();
  await expect(page.locator('.v-overlay--active .action-dock__button--save_as_template')).toBeVisible();
  await screenshot.captureRegion(
    'polls/settings/proposal_edit',
    ['.poll-created', '.v-overlay--active .v-list'],
    {
      padding: 16,
      width: 800,
      height: 2400,
      clearSelection: true,
      spotlight: spotlight(['.poll-created .action-menu--btn', '.v-overlay--active .v-list'], 12, 16)
    }
  );
});

test('settings_notification_history', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion');
  await page.locator('.poll-created .action-menu--btn').click();
  await page.locator('.v-overlay--active .action-dock__button--notification_history').click();
  await expect(page.locator('.modal-launcher .v-card')).toBeVisible();
  await screenshot.captureElement('polls/settings/proposal_notification_history', '.modal-launcher .v-card', {
    width: 1100,
    height: 900
  });
});

test('settings_proposal_print', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=nationals_regatta_funding');
  await page.locator('.topic-sidebar .action-dock__button--export_thread').click();
  await expect(page).toHaveURL(/export=1/);
  await screenshot.capture('polls/settings/proposal_print', { width: 1280, height: 1057 });
});

// --- 4.19 Manage voters ---

async function openManageVoters(page, height = 800) {
  await page.setViewportSize({ width: 1100, height });
  await page.goto('/dev/setup_manual_all_hands_poll_manage_voters');
  await page.locator('.action-dock__button--announce_poll').click();
  await expect(page.locator('.poll-members-form')).toBeVisible();
  return page.locator('.poll-members-form');
}

test('manage_voters_suggestions', async ({ page, manual: screenshot }) => {
  const form = await openManageVoters(page, 1000);
  await expect(form.locator('.poll-members-form__list .v-list-item').first()).toBeVisible();
  await form.locator('.recipients-autocomplete input[type="text"]').click();
  await expect(page.locator(SUGGESTIONS)).toBeVisible();
  await screenshot.captureRegion(
    'polls/manage_voters/proposal_invite',
    ['.poll-members-form', SUGGESTIONS],
    { width: 1100, height: 1000, padding: 24, spotlight: spotlight(['.poll-members-form .recipients-autocomplete', SUGGESTIONS], 12, 16) }
  );
});

test('manage_voters_expand', async ({ page, manual: screenshot }) => {
  const form = await openManageVoters(page, 750);
  await form.locator('.recipients-autocomplete input[type="text"]').click();
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion--group', { hasText: content.group.name }).click();
  await setTextarea(form.locator('textarea'), content.playwright_inputs.parent_group_invite_message);
  await form.locator('.chip--select-multi').click();
  await form.locator('.v-card-title').click();
  await screenshot.captureRegion('polls/manage_voters/proposal_invite_expand', ['.poll-members-form'], {
    width: 1100,
    height: 750,
    padding: 24,
    spotlight: spotlight('.poll-members-form .recipients-autocomplete')
  });
});

test('manage_voters_guest', async ({ page, manual: screenshot }) => {
  const form = await openManageVoters(page, 750);
  await form.locator('.recipients-autocomplete input[type="text"]').fill(content.base.people.devon.name.split(' ')[0]);
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion', { hasText: content.base.people.devon.name }).click();
  await form.locator('.recipients-autocomplete input[type="text"]').pressSequentially(content.manual_people.grant.email);
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion', { hasText: content.manual_people.grant.email }).click();
  await setTextarea(form.locator('textarea'), content.playwright_inputs.guest_invite_message);
  await form.locator('.v-card-title').click();
  await screenshot.captureRegion('polls/manage_voters/proposal_invite_guest', ['.poll-members-form'], {
    width: 1100,
    height: 750,
    padding: 24
  });
});

test('manage_voters_remove', async ({ page, manual: screenshot }) => {
  const form = await openManageVoters(page, 750);
  const row = form.locator('.poll-members-form__list .v-list-item', { hasText: content.base.people.liam.name });
  await expect(row.locator('.poll-members-form__remove')).toBeVisible();
  await row.evaluate(el => el.classList.add('manual-remove-voter-row'));
  await screenshot.captureRegion('polls/manage_voters/proposal_invite_remove', ['.poll-members-form'], {
    width: 1100,
    height: 750,
    padding: 24,
    spotlight: spotlight('.manual-remove-voter-row')
  });
});

test('manage_voters_remind', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 850 });
  await page.goto('/dev/setup_manual_all_hands_poll_manage_voters');
  const remind = page.locator('.poll-remind');
  await page.locator('.action-dock__button--remind_poll').click();
  await remind.locator('.recipients-autocomplete input[type="text"]').click();
  await page.locator('.v-overlay--active .recipients-autocomplete-suggestion--voters_uncast').click();
  await setTextarea(remind.locator('textarea'), content.playwright_inputs.poll_reminder_message);
  await remind.locator('.v-card-title').click();
  await screenshot.captureRegion('polls/manage_voters/proposal_remind', ['.poll-remind'], {
    width: 1100,
    height: 850,
    padding: 32
  });
});

// --- 4.20 Poll templates ---

test('poll_template_new_action', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_templates?view=list');
  await expect(page.locator('.poll-common-templates-list')).toContainText(content.templates.poll_template.name);
  await screenshot.captureElement('polls/poll_templates/proposal_template_setting', '.poll-form-page .poll-common-choose-template', {
    width: 1100,
    height: 1200,
    spotlight: spotlight('a[href*="/poll_templates/browse"]', 10, 12)
  });
});

test('poll_template_form_compact', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll_templates?view=edit');
  await expect(page.locator('#poll-template-form .poll-template-form-fields__process-name')).toBeVisible();
  await screenshot.captureRegion(
    'polls/poll_templates/poll_template_new',
    [
      '.poll-template-form-card .v-card-title',
      '#poll-template-form .poll-template-form__voting-method',
      '#poll-template-form .poll-template-form-fields__process-name',
      '#poll-template-form .poll-template-form-fields__details'
    ],
    { width: 1100, height: 2200, padding: 16 }
  );
});

test('poll_template_manage', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1300 });
  await page.goto('/dev/setup_manual_all_hands_poll_templates?view=list');
  await expect(page.locator('.poll-common-templates-list')).toContainText(content.templates.poll_template.name);
  await page.locator('.decision-tools-card__poll-type .action-menu--btn').first().click();
  await screenshot.captureRegion(
    'polls/poll_templates/template_manage',
    ['.poll-form-page .v-breadcrumbs a', '.poll-form-page .poll-common-choose-template', '.v-overlay--active .v-list'],
    {
      width: 1100,
      height: 1300,
      padding: 24,
      spotlight: spotlight(['.decision-tools-card__poll-type .action-menu--btn', '.v-overlay--active .v-list'], 12, 16)
    }
  );
});
