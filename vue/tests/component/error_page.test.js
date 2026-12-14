import { mount } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const sessionState = vi.hoisted(() => ({
  signedIn: true,
  email: 'rob@loomio.org',
  returnTo: '/d/1IK3yvmF/about-loomio?topic_reader_token=abc',
  signOut: vi.fn()
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => sessionState.signedIn,
    user: () => ({ email: sessionState.email }),
    returnTo: () => sessionState.returnTo,
    signOut: (...args) => sessionState.signOut(...args)
  }
}));

import ErrorPage from '@/components/common/error.vue';

function mountError(error) {
  return mount(ErrorPage, {
    props: { error },
    global: {
      plugins: [createVuetify()],
      stubs: {
        VMain: { template: '<main><slot /></main>' }
      },
      mocks: {
        $t: (key, params) => (params ? `${key}:${JSON.stringify(params)}` : key)
      },
      directives: {
        t: (element, binding) => { element.textContent = binding.value; }
      }
    }
  });
}

describe('common/error.vue 403 account messaging', () => {
  let wrapper;

  beforeEach(() => {
    sessionState.signedIn = true;
    sessionState.email = 'rob@loomio.org';
    sessionState.signOut.mockReset();
  });

  afterEach(() => wrapper?.unmount());

  it('explains invitation account mismatch and signs out back to the invite URL', async () => {
    wrapper = mountError({ status: 403, invited_email: 'contact@loomio.org' });

    const text = wrapper.find('.error-page__forbidden').text();
    expect(text).toContain('error_page.forbidden_view');
    expect(text).toContain('error_page.invited_account_mismatch:{"invited_email":"contact@loomio.org","current_email":"rob@loomio.org"}');

    await wrapper.find('.error-page__sign-out').trigger('click');
    expect(sessionState.signOut).toHaveBeenCalledWith(sessionState.returnTo);
  });

  it('shows the signed-in email on generic 403 errors', () => {
    wrapper = mountError({ status: 403 });

    const text = wrapper.find('.error-page__forbidden').text();
    expect(text).toContain('error_page.signed_in_account_tip_with_email:{"email":"rob@loomio.org"}');
    expect(wrapper.find('.error-page__sign-out').exists()).toBe(true);
  });

  it('omits signed-in hints and sign-out button when logged out', () => {
    sessionState.signedIn = false;
    wrapper = mountError({ status: 403, invited_email: 'contact@loomio.org' });

    const text = wrapper.find('.error-page__forbidden').text();
    expect(text).toContain('error_page.forbidden_view');
    expect(text).not.toContain('invited_account_mismatch');
    expect(text).not.toContain('signed_in_account_tip');
    expect(wrapper.find('.error-page__sign-out').exists()).toBe(false);
  });
});
