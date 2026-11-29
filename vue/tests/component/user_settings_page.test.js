import { describe, it, expect, vi, beforeEach } from 'vitest';
import { mount } from '@vue/test-utils';
import { createVuetify } from 'vuetify';
import * as components from 'vuetify/components';
import * as directives from 'vuetify/directives';
import { createI18n } from 'vue-i18n';

const mocks = vi.hoisted(() => ({
  saveExperience: vi.fn(),
  emit: vi.fn(),
  passkeysSupported: vi.fn(() => true),
  nativeAvailable: vi.fn(() => false),
  nativeInvoke: vi.fn().mockResolvedValue({ version: 1, platform: 'ios' }),
  user: {
    id: 1,
    name: 'Test User',
    email: 'test@example.com',
    deactivatedAt: null,
    experiences: { theme: 'light' }
  }
}));

vi.mock('@/shared/services/app_config', () => ({
  default: {
    version: '3.17.0',
    features: { app: { local_login: true } },
    theme: { default_light_theme: 'light', default_dark_theme: 'dark' }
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
    users: { saveExperience: mocks.saveExperience },
    remote: { post: vi.fn() }
  }
}));

vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: mocks.emit, $on: vi.fn(), $off: vi.fn() }
}));

vi.mock('@/shared/services/flash', () => ({
  default: { error: vi.fn(), success: vi.fn() }
}));

vi.mock('@/shared/services/auth_service', () => ({
  default: {
    passkeysSupported: mocks.passkeysSupported,
    passkeyCredentials: vi.fn().mockResolvedValue({ passkey_credentials: [] }),
    suggestedPasskeyName: vi.fn(() => 'Passkey')
  }
}));

vi.mock('@/shared/services/native_bridge.mjs', () => ({
  default: {
    available: mocks.nativeAvailable,
    invoke: mocks.nativeInvoke
  }
}));

import SettingsPage from '@/components/settings/page.vue';

function mountPage() {
  const vuetify = createVuetify({ components, directives });
  const i18n = createI18n({
    legacy: false,
    locale: 'en',
    missingWarn: false,
    fallbackWarn: false,
    messages: {
      en: {
        sidebar: { user_settings: 'User settings' },
        user_dropdown: {
          edit_profile: 'Edit profile',
          email_settings: 'Notification settings',
          mobile_app_settings: 'Mobile settings',
          theme: 'Theme',
          light: 'Light',
          dark: 'Dark',
          os: 'OS',
          sign_out: 'Sign out'
        },
        profile_page: {
          change_password_link: 'Change password',
          merge_accounts: 'Merge accounts',
          deactivate_account: 'Deactivate account',
          deactivate_account_subtitle: 'Pause your account',
          delete_user_link: 'Delete account',
          delete_account_subtitle: 'Permanently delete your account'
        },
        passkey_settings: { title: 'Passkeys' },
        user_settings_page: {
          profile_and_preferences: 'Profile & preferences',
          security_and_accounts: 'Security & accounts',
          deactivate_or_delete: 'Deactivate or delete',
          about: 'About',
          edit_profile_description: 'Update your profile.',
          notification_preferences_description: 'Choose notifications.',
          mobile_settings_description: 'Manage connected servers, notifications, and device settings for the mobile app.',
          theme_description: 'Choose light, dark, or match your device setting.',
          change_password_description: 'Update your password.',
          passkeys_description: 'Sign in with a passkey.',
          api_access: 'API access',
          api_access_description: 'View your User API key and group IDs.',
          merge_accounts_description: 'Combine another account.',
          loomio_version: 'Loomio version'
        }
      }
    }
  });

  return mount(SettingsPage, {
    global: {
      plugins: [vuetify, i18n],
      stubs: {
        'v-main': { template: '<div><slot /></div>' },
        'common-icon': true,
        'passkey-settings': { template: '<div class="passkey-settings-stub" />' }
      }
    }
  });
}

describe('SettingsPage', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.user.experiences = { theme: 'light' };
  });

  it('renders all settings sections', () => {
    const wrapper = mountPage();
    expect(wrapper.text()).toContain('Edit profile');
    expect(wrapper.text()).toContain('Notification settings');
    expect(wrapper.text()).toContain('Theme');
    expect(wrapper.text()).toContain('Change password');
    expect(wrapper.text()).toContain('Passkeys');
    expect(wrapper.findComponent('.user-page__passkeys').props('to')).toBe('/settings/passkeys');
    expect(wrapper.text()).toContain('API access');
    expect(wrapper.find('.user-page__api_access').attributes('href')).toBe('/settings/api');
    expect(wrapper.text()).toContain('Merge accounts');
    expect(wrapper.text()).toContain('Sign out');
    expect(wrapper.text()).toContain('Deactivate account');
    expect(wrapper.text()).toContain('Delete account');
  });

  it('switches theme between light, dark, and OS (system)', async () => {
    const wrapper = mountPage();
    const buttons = wrapper.findAll('.user-settings-page__theme-toggle button');
    expect(buttons.map(b => b.text())).toEqual(['Light', 'Dark', 'OS']);

    await buttons[1].trigger('click');
    expect(mocks.saveExperience).toHaveBeenCalledWith('theme', 'dark');

    await buttons[2].trigger('click');
    expect(mocks.saveExperience).toHaveBeenCalledWith('theme', 'system');
  });

  it('shows mobile settings and invokes native openSettings when running in the iOS app', async () => {
    mocks.nativeAvailable.mockReturnValue(false);
    const webWrapper = mountPage();
    expect(webWrapper.find('.user-dropdown__list-item-button--mobile-settings').exists()).toBe(false);

    mocks.nativeAvailable.mockReturnValue(true);
    const iosWrapper = mountPage();
    const item = iosWrapper.find('.user-dropdown__list-item-button--mobile-settings');
    expect(item.exists()).toBe(true);
    expect(item.text()).toContain('Mobile settings');

    await item.trigger('click');
    expect(mocks.nativeInvoke).toHaveBeenCalledWith('openSettings');
  });
});
