import { mount, flushPromises } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  appConfig: {
    theme: { terms_url: 'https://example.com/terms', privacy_url: 'https://example.com/privacy' },
    newsletterEnabled: false,
    pendingIdentity: { incomplete: true, email: 'janae@janaenavigates.com' }
  },
  completeAccount: vi.fn(),
  cancelAccountCompletion: vi.fn(),
  updateProfile: vi.fn(),
  emit: vi.fn(),
  flashError: vi.fn()
}));

vi.mock('@/shared/services/app_config', () => ({ default: mocks.appConfig }));
vi.mock('@/shared/services/auth_service', () => ({
  default: {
    completeAccount: mocks.completeAccount,
    cancelAccountCompletion: mocks.cancelAccountCompletion
  }
}));
vi.mock('@/shared/services/records', () => ({
  default: { users: { updateProfile: mocks.updateProfile } }
}));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: mocks.emit } }));
vi.mock('@/shared/services/flash', () => ({ default: { error: mocks.flashError } }));
vi.mock('vue-i18n', () => ({ useI18n: () => ({ t: key => key }) }));

import AccountCompletion from '@/components/profile/account_completion.vue';

describe('AccountCompletion', () => {
  let wrapper;

  beforeEach(() => {
    vi.resetAllMocks();
    mocks.appConfig.pendingIdentity = { incomplete: true, email: 'janae@janaenavigates.com' };
    mocks.cancelAccountCompletion.mockResolvedValue({ success: 'ok' });
  });

  afterEach(() => {
    wrapper?.unmount();
  });

  function mountComponent(props = {}) {
    const user = {
      name: 'Janae Wilson',
      email: 'janae@janaenavigates.com',
      legalAcceptedAt: null,
      legalAcceptanceRequired: true,
      emailNewsletter: false,
      errors: {},
      ...(props.user || {})
    };
    wrapper = mount(AccountCompletion, {
      props: {
        user,
        authenticationPending: true,
        ...props,
        user
      },
      global: {
        plugins: [createVuetify()],
        stubs: {
          'validation-errors': { template: '<div />' },
          'common-icon': { template: '<span />' },
          'i18n-t': { template: '<span><slot name="termsLink" /><slot name="privacyLink" /></span>' }
        }
      }
    });
    return user;
  }

  it('shows the pending email and cancel button only during pending authentication', () => {
    mountComponent({ authenticationPending: true });
    expect(wrapper.find('.account-completion__email').text()).toBe('janae@janaenavigates.com');
    expect(wrapper.find('.account-completion__cancel').exists()).toBe(true);

    wrapper.unmount();
    mountComponent({ authenticationPending: false });
    expect(wrapper.find('.account-completion__email').exists()).toBe(false);
    expect(wrapper.find('.account-completion__cancel').exists()).toBe(false);
  });

  it('restarts sign-in via cancel callback when completion returns 401', async () => {
    const cancel = vi.fn();
    mocks.completeAccount.mockRejectedValueOnce(Object.assign(new Error('HTTP 401: Unauthorized'), { status: 401 }));
    mountComponent({ cancel });

    await wrapper.find('.account-completion__legal-accepted input').setValue(true);
    await wrapper.find('form').trigger('submit');
    await flushPromises();

    expect(mocks.flashError).toHaveBeenCalledWith('common.please_try_again');
    expect(mocks.appConfig.pendingIdentity).toEqual({});
    expect(cancel).toHaveBeenCalledTimes(1);
    expect(mocks.emit).not.toHaveBeenCalled();
  });

  it('opens the auth modal when standalone pending completion returns 401', async () => {
    mocks.completeAccount.mockRejectedValueOnce(Object.assign(new Error('HTTP 401: Unauthorized'), { status: 401 }));
    mountComponent();

    await wrapper.find('.account-completion__legal-accepted input').setValue(true);
    await wrapper.find('form').trigger('submit');
    await flushPromises();

    expect(mocks.flashError).toHaveBeenCalledWith('common.please_try_again');
    expect(mocks.appConfig.pendingIdentity).toEqual({});
    expect(mocks.emit).toHaveBeenCalledWith('openAuthModal');
  });

  it('cancels pending completion on the server and returns to sign-in when clicking back', async () => {
    const cancel = vi.fn();
    mountComponent({ cancel });

    await wrapper.find('.account-completion__cancel').trigger('click');
    await flushPromises();

    expect(mocks.cancelAccountCompletion).toHaveBeenCalledTimes(1);
    expect(mocks.appConfig.pendingIdentity).toEqual({});
    expect(cancel).toHaveBeenCalledTimes(1);
  });

  it('still returns to sign-in if the cancel request fails', async () => {
    const cancel = vi.fn();
    mocks.cancelAccountCompletion.mockRejectedValueOnce(new TypeError('Failed to fetch'));
    mountComponent({ cancel });

    await wrapper.find('.account-completion__cancel').trigger('click');
    await flushPromises();

    expect(mocks.appConfig.pendingIdentity).toEqual({});
    expect(cancel).toHaveBeenCalledTimes(1);
  });
});
