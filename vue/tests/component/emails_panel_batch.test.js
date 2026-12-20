import { flushPromises, mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import enData from '@/../../config/locales/client.en.yml';

if (typeof globalThis.ResizeObserver === 'undefined') {
  globalThis.ResizeObserver = class ResizeObserver {
    observe() {}
    unobserve() {}
    disconnect() {}
  };
}

const mocks = vi.hoisted(() => ({
  route: { params: { key: 'igalia' }, query: {} },
  group: { id: 10, name: 'Igalia' },
  pendingEmails: [],
  aliases: [],
  users: { 5: { id: 5, name: 'Alice' } },
  emit: vi.fn(),
  flashSuccess: vi.fn(),
  flashServerError: vi.fn(),
  remotePost: vi.fn(),
  remoteDelete: vi.fn()
}));

vi.mock('vue-router', () => ({ useRoute: () => mocks.route }));
vi.mock('@/shared/services/app_config', () => ({
  default: { theme: { brand_colors: { primary: '#123456' } } }
}));
vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 1, timeZone: 'UTC' }), isSignedIn: () => true }
}));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: mocks.emit } }));
vi.mock('@/shared/services/flash', () => ({
  default: { success: mocks.flashSuccess, serverError: mocks.flashServerError }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { findOrFetch: () => Promise.resolve(mocks.group) },
    pendingEmails: { find: () => mocks.pendingEmails },
    users: { find: (id) => mocks.users[id] || null },
    fetch: ({ path }) => {
      if (path === 'pending_emails/aliases') {
        return Promise.resolve({ aliases: mocks.aliases });
      }
      return Promise.resolve({ pending_emails: mocks.pendingEmails });
    },
    remote: {
      post: (...args) => mocks.remotePost(...args),
      delete: (...args) => mocks.remoteDelete(...args)
    }
  }
}));

import GroupEmailsPanel from '@/components/group/emails_panel.vue';

const i18n = createI18n({ legacy: false, locale: 'en', messages: { en: enData.en } });
const vuetify = createVuetify();

const stubs = {
  CommonIcon: true,
  Loading: true,
  MidDot: true,
  TimeAgo: true
};

describe('GroupEmailsPanel batch actions', () => {
  let wrapper;

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.pendingEmails = [
      { id: 1, groupId: 10, released: false, senderName: 'Bob', senderEmail: 'bob@example.com', subject: 'Hello 1' },
      { id: 2, groupId: 10, released: false, senderName: 'Carol', senderEmail: 'carol@example.com', subject: 'Hello 2' }
    ];
    mocks.aliases = [
      { id: 11, email: 'alice@alt.com', user_id: 5, created_at: '2026-10-01T00:00:00Z' },
      { id: 12, email: 'spam@bad.com', user_id: null, created_at: '2026-10-02T00:00:00Z' }
    ];
    mocks.remotePost.mockResolvedValue({ meta: { updated_count: 2 } });
    mocks.remoteDelete.mockResolvedValue({ meta: { updated_count: 2 } });
  });

  afterEach(() => wrapper?.unmount());

  it('selects unreleased emails on click, limits Approve to 1, and blocks multiple via ConfirmModal', async () => {
    wrapper = mount(GroupEmailsPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    const rows = wrapper.findAll('.group-emails-panel__email');
    expect(rows.length).toBe(2);
    expect(wrapper.find('.email-batch-bar').exists()).toBe(false);

    // Clicking first email selects it and shows both Approve and Block
    await rows[0].trigger('click');
    expect(wrapper.find('.email-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.email-batch-bar__approve').exists()).toBe(true);
    expect(wrapper.find('.email-batch-bar__block').exists()).toBe(true);

    // Approve opens MemberEmailAliasModal for that email
    await wrapper.find('.email-batch-bar__approve').trigger('click');
    expect(mocks.emit).toHaveBeenCalledWith('openModal', expect.objectContaining({
      component: 'MemberEmailAliasModal',
      props: expect.objectContaining({ pendingEmail: mocks.pendingEmails[0] })
    }));

    // Selecting a second email hides Approve and keeps Block
    await rows[1].trigger('click');
    expect(wrapper.find('.email-batch-bar__approve').exists()).toBe(false);
    expect(wrapper.find('.email-batch-bar__block').exists()).toBe(true);

    // Block opens ConfirmModal and posts pending_email_ids
    await wrapper.find('.email-batch-bar__block').trigger('click');
    const confirmCall = mocks.emit.mock.calls.at(-1);
    expect(confirmCall[0]).toBe('openModal');
    expect(confirmCall[1].component).toBe('ConfirmModal');
    await confirmCall[1].props.confirm.submit();
    expect(mocks.remotePost).toHaveBeenCalledWith('pending_emails/block', { pending_email_ids: [1, 2] });
  });

  it('selects aliases on click and deletes them in batch', async () => {
    wrapper = mount(GroupEmailsPanel, {
      global: { plugins: [vuetify, i18n], stubs }
    });
    await flushPromises();

    const aliasRows = wrapper.findAll('.group-emails-panel__alias');
    expect(aliasRows.length).toBe(2);

    await aliasRows[0].trigger('click');
    await aliasRows[1].trigger('click');
    expect(wrapper.find('.alias-batch-bar').exists()).toBe(true);
    expect(wrapper.find('.alias-batch-bar__delete').exists()).toBe(true);

    await wrapper.find('.alias-batch-bar__delete').trigger('click');
    await flushPromises();
    expect(mocks.remoteDelete).toHaveBeenCalledWith('pending_emails/destroy_alias', { alias_ids: [11, 12] });
  });
});
