import { test, expect, expectLabel, content } from '../screenshotFixtures.mjs';

const spotlight = (selector, padding = 16, radius = 16) => ({
  ...(Array.isArray(selector) ? { selectors: selector } : { selector }),
  padding,
  radius,
  opacity: 0.4,
  outlineWidth: 0
});

// --- 4.1 Proposals and polls ---

test('process_run', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.activity-panel__add-poll').click();
  await expect(page.locator('.decision-tools-card__poll-types')).toBeVisible();
  await screenshot.captureElement('polls/intro_to_decisions/process_run', '.actions-panel', {
    width: 1280,
    height: 1000
  });
});

test('standalone_poll', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_group');
  await page.locator('.group-page-polls-tab').click();
  await expect(page.locator('.polls-panel__new-poll-button')).toBeVisible();
  await screenshot.capture('polls/intro_to_decisions/standalone_poll', {
    width: 1280,
    height: 757,
    spotlight: spotlight(['.group-page-polls-tab', '.polls-panel__new-poll-button'], 16, 20)
  });
});

test('outcome_published', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_poll?poll=winter_safety_motion&outcome=1');
  await expect(page.locator('.poll-common-outcome-panel')).toBeVisible();
  await screenshot.captureRegion(
    'polls/intro_to_decisions/outcome_published',
    ['.poll-created .poll-common-card__title', '.poll-created .poll-common-chart-panel', '.poll-created .action-dock'],
    { padding: 32, width: 1200, height: 2400, clearSelection: true, spotlight: spotlight('.poll-common-outcome-panel') }
  );
});

// --- 4.2 Proposals & 4.7 Polls pickers ---

test('proposal_templates_list', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.activity-panel__add-poll').click();
  await expect(page.locator('.poll-common-templates-list')).toBeVisible();
  await screenshot.captureElement('polls/proposals/proposal_templates_list', '.poll-common-templates-list', {
    width: 1100,
    height: 1400
  });
});

test('poll_templates_list', async ({ page, manual: screenshot }) => {
  await page.goto('/dev/setup_manual_all_hands_discussion?thread=winter_safety_policy');
  await page.locator('.activity-panel__add-poll').click();
  await page.locator('.poll-common-choose-template__poll').click();
  await expect(page.locator('.decision-tools-card__poll-types')).toBeVisible();
  await screenshot.captureElement('polls/proposal_types/poll_templates_list', '.poll-common-templates-list', {
    width: 1100,
    height: 1400
  });
});

// --- 4.3 Sense check, 4.4 Advice, 4.5 Consent, 4.6 Consensus ---

const workflows = [
  ['sense_check', 'proposal_sense_check'],
  ['advice', 'proposal_advice'],
  ['consent', 'proposal_consent'],
  ['consensus', 'proposal_consensus']
];

for (const [workflow, prefix] of workflows) {
  test(`${workflow}_voting`, async ({ page, manual: screenshot }) => {
    await page.goto(`/dev/setup_manual_all_hands_proposal_workflow?workflow=${workflow}&mode=vote`);
    await expect(page.locator('.poll-common-action-panel')).toBeVisible();
    await screenshot.captureRegion(
      `polls/proposals/${prefix}_voting`,
      ['.context-panel__heading', '.poll-common-action-panel'],
      { width: 1100, height: 2000, padding: 16 }
    );
  });

  test(`${workflow}_results`, async ({ page, manual: screenshot }) => {
    await page.goto(`/dev/setup_manual_all_hands_proposal_workflow?workflow=${workflow}&mode=results`);
    await expect(page.locator('.poll-common-chart-panel')).toBeVisible();
    await screenshot.captureRegion(
      `polls/proposals/${prefix}_results`,
      ['.context-panel__heading', '.poll-common-chart-panel'],
      { width: 1100, height: 2200, padding: 16 }
    );
  });
}
