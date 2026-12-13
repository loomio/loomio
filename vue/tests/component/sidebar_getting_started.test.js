import { describe, it, expect, vi, beforeEach } from 'vitest';
import { mount } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import * as components from 'vuetify/components';
import * as directives from 'vuetify/directives';
import { createI18n } from 'vue-i18n';

const mocks = vi.hoisted(() => ({
  saveExperience: vi.fn(),
  openModal: vi.fn(),
  nativeAvailable: vi.fn(() => false),
  user: {
    id: 1,
    avatarKind: 'initials',
    experiences: {},
    hasExperienced(key) {
      return Boolean(this.experiences[key]);
    }
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => true,
    user: () => mocks.user
  }
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    users: { saveExperience: mocks.saveExperience }
  }
}));

vi.mock('@/shared/services/native_bridge.mjs', () => ({
  default: {
    available: mocks.nativeAvailable
  }
}));

vi.mock('@/shared/helpers/open_modal', () => ({
  default: mocks.openModal
}));

vi.mock('@/shared/helpers/manual_url', () => ({
  manualUrl: (path, locale) => `https://www.loomio.com/docs/${locale}/${path}`
}));

import SidebarGettingStarted from '@/components/sidebar/getting_started.vue';

function mountComponent() {
  const vuetify = createVuetify({ components, directives });
  const i18n = createI18n({
    legacy: false,
    locale: 'en',
    messages: {
      en: {
        common: { action: { close: 'Close' } },
        sidebar: {
          getting_started: 'Getting started',
          get_mobile_app: 'Get the mobile app',
          get_mobile_app_subtitle: 'Use Loomio on your phone or tablet',
          add_profile_picture: 'Add a profile photo',
          add_profile_picture_subtitle: 'Help people recognize you'
        }
      }
    }
  });

  return mount(SidebarGettingStarted, {
    global: {
      plugins: [vuetify, i18n],
      stubs: { 'common-icon': true }
    }
  });
}

describe('SidebarGettingStarted', () => {
  beforeEach(() => {
    mocks.saveExperience.mockClear();
    mocks.openModal.mockClear();
    mocks.nativeAvailable.mockReturnValue(false);
    mocks.user.avatarKind = 'initials';
    mocks.user.experiences = {};
  });

  it('shows both tips on web when neither has been completed or dismissed', () => {
    const wrapper = mountComponent();
    expect(wrapper.find('.sidebar-getting-started__mobile-app').exists()).toBe(true);
    expect(wrapper.find('.sidebar-getting-started__mobile-app').attributes('href')).toBe(
      'https://www.loomio.com/docs/en/user_manual/users/mobile_app'
    );
    expect(wrapper.find('.sidebar-getting-started__profile-picture').exists()).toBe(true);
  });

  it('hides the mobile app tip and records mobileApp experience when running inside the app', () => {
    mocks.nativeAvailable.mockReturnValue(true);
    const wrapper = mountComponent();
    expect(wrapper.find('.sidebar-getting-started__mobile-app').exists()).toBe(false);
    expect(mocks.saveExperience).toHaveBeenCalledWith('mobileApp');
    expect(wrapper.find('.sidebar-getting-started__profile-picture').exists()).toBe(true);
  });

  it('hides the mobile app tip on web once the user has experienced mobileApp', () => {
    mocks.user.experiences = { mobileApp: true };
    const wrapper = mountComponent();
    expect(wrapper.find('.sidebar-getting-started__mobile-app').exists()).toBe(false);
    expect(wrapper.find('.sidebar-getting-started__profile-picture').exists()).toBe(true);
  });

  it('hides the profile picture tip when the user already has a custom avatar', () => {
    mocks.user.avatarKind = 'uploaded';
    const wrapper = mountComponent();
    expect(wrapper.find('.sidebar-getting-started__mobile-app').exists()).toBe(true);
    expect(wrapper.find('.sidebar-getting-started__profile-picture').exists()).toBe(false);
  });

  it('keeps tips visible on click until completed and opens ChangePictureForm for profile photo', async () => {
    const wrapper = mountComponent();
    await wrapper.find('.sidebar-getting-started__mobile-app').trigger('click');
    expect(mocks.saveExperience).not.toHaveBeenCalled();
    expect(wrapper.find('.sidebar-getting-started__mobile-app').exists()).toBe(true);

    await wrapper.find('.sidebar-getting-started__profile-picture').trigger('click');
    expect(mocks.openModal).toHaveBeenCalledWith({ component: 'ChangePictureForm' });
    expect(mocks.saveExperience).not.toHaveBeenCalled();
    expect(wrapper.find('.sidebar-getting-started__profile-picture').exists()).toBe(true);
  });
});
