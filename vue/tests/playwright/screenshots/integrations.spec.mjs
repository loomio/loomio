import { test, expect, content } from '../screenshotFixtures.mjs';

async function openChatbots(page) {
  await page.goto('/dev/setup_manual_all_hands_chatbot');
  await page.locator('.group-cards__settings').click();
  await page.locator('.group-settings-panel .action-dock__button--chatbots').click();
  await expect(page.locator('.chatbot-list__chatbot', { hasText: content.chatbots.webhook_name })).toBeVisible();
}

test('loomio_chatbot_form', async ({ page, manual: screenshot }) => {
  await openChatbots(page);
  await page.locator('.chatbot-list__chatbot', { hasText: content.chatbots.webhook_name }).click();
  await expect(page.locator('.chatbot-matrix-form .webhook-form__event-kind').first()).toBeVisible();
  await screenshot.captureElement('integrations/chatbots/loomio-chatbot-form', '.chatbot-matrix-form', {
    width: 1100,
    height: 2000
  });
});

test('invite_chatbot_to_vote', async ({ page, manual: screenshot }) => {
  await page.setViewportSize({ width: 1100, height: 1300 });
  await page.goto('/dev/setup_manual_all_hands_chatbot?view=poll');
  await page.locator('.action-dock__button--announce_poll').click();
  await page.locator('.poll-members-form .recipients-autocomplete input[type="text"]').click();
  const suggestion = page.locator('.v-overlay--active .recipients-autocomplete-suggestion', { hasText: content.chatbots.webhook_name });
  await expect(suggestion).toBeVisible();
  await suggestion.click();
  await expect(page.locator('.poll-members-form .chip--select-multi', { hasText: content.chatbots.webhook_name })).toBeVisible();
  await page.locator('.poll-members-form textarea').fill(content.chatbots.invite_message);
  await page.locator('.poll-members-form .v-card-title').click();
  await screenshot.captureElement('integrations/chatbots/invite_to_vote_2', '.poll-members-form', {
    width: 1100,
    height: 1400
  });
});

test('loomio_matrix_bot_form', async ({ page, manual: screenshot }) => {
  await openChatbots(page);
  await page.locator('.chatbot-list .action-menu--list-item').click();
  await page.locator('.v-overlay--active .action-dock__button--matrix').click();
  const form = page.locator('.chatbot-matrix-form');
  await expect(form).toBeVisible();
  await form.locator('.webhook-form__name input').fill(content.chatbots.matrix_name).catch(() => {});
  await screenshot.captureRegion(
    'integrations/matrix/loomio-matrix-bot-form',
    ['.chatbot-matrix-form .v-card-title', '.chatbot-matrix-form .webhook-form__event-kind'],
    { width: 1100, height: 1600, padding: 16 }
  );
});
