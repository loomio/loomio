// A row in the group's members list, found by the member's name.
export function member(page, name) {
  return page.locator('.members-panel__member', { hasText: name });
}

// Selects a member via their avatar and runs a batch-bar action, such as
// remove, set-title, notification-history, or role--moderator.
export async function memberAction(page, name, action) {
  await member(page, name).locator('.members-panel__prepend').click();
  if (action.startsWith('role--')) {
    const role = action.slice('role--'.length);
    await page.locator('.member-batch-bar__role').click();
    await page.locator(`.v-overlay--active .member-batch-bar__role-${role}`).click();
  } else {
    await page.locator(`.member-batch-bar__${action}`).click();
  }
}

export async function openMembers(page) {
  await page.locator('.group-page-members-tab').click();
}
