<script setup lang="js">
import { computed, onMounted, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import { useTheme } from 'vuetify';
import { pickBy } from 'lodash-es';
import AppConfig from '@/shared/services/app_config';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import UserService from '@/shared/services/user_service';
import AuthService from '@/shared/services/auth_service';
import NativeBridge from '@/shared/services/native_bridge.mjs';
import { normalizeThemePreference, resolveThemeName, syncThemePreference } from '@/shared/helpers/theme.mjs';

const { t } = useI18n();
const theme = useTheme();

const user = computed(() => Session.user());
const isSignedIn = computed(() => Session.isSignedIn());
const localLogin = computed(() => AppConfig.features.app.local_login);
const passkeysSupported = AuthService.passkeysSupported();
const showPasskeys = computed(() => localLogin.value && passkeysSupported);
const nativeAvailable = NativeBridge.available();

const themePreference = ref(normalizeThemePreference(Session.user().experiences?.theme));

const actions = computed(() => {
  if (!isSignedIn.value) return {};
  return pickBy(UserService.actions(user.value, { $t: t }), action => action.canPerform());
});

const themeIcon = computed(() => {
  if (themePreference.value === 'dark') return 'mdi-weather-night';
  if (themePreference.value === 'light') return 'mdi-white-balance-sunny';
  return 'mdi-monitor-cellphone';
});

function setTheme(value) {
  if (!value) return;
  themePreference.value = value;
  syncThemePreference(value);
  const prefersDark = Boolean(window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches);
  theme.change(resolveThemeName(value, AppConfig.theme, prefersDark));
  Records.users.saveExperience('theme', value);
}

const signOut = () => Session.signOut();

async function openMobileSettings() {
  try {
    await NativeBridge.invoke('openSettings');
  } catch (_error) {
    Flash.error('common.something_went_wrong');
  }
}

onMounted(() => {
  EventBus.$emit('currentComponent', {
    titleKey: 'sidebar.user_settings',
    page: 'userSettingsPage'
  });
});
</script>

<template lang="pug">
v-main
  v-container.user-settings-page.max-width-800.px-0.px-sm-3.pt-4
    template(v-if="isSignedIn")
      v-card.mb-4(variant="flat")
        .px-5.pt-4.pb-1.text-overline.text-medium-emphasis {{ t('user_settings_page.profile_and_preferences') }}
        v-list.px-2.pb-2(lines="two")
          v-list-item.user-dropdown__list-item-button--profile(to="/settings/profile")
            template(#prepend)
              common-icon.mr-3(name="mdi-account")
            v-list-item-title {{ t('user_dropdown.edit_profile') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.edit_profile_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-dropdown__list-item-button--email-settings(to="/settings/notifications")
            template(#prepend)
              common-icon.mr-3(name="mdi-bell-outline")
            v-list-item-title {{ t('user_dropdown.email_settings') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.notification_preferences_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-dropdown__list-item-button--mobile-settings(v-if="nativeAvailable" @click="openMobileSettings")
            template(#prepend)
              common-icon.mr-3(name="mdi-cellphone-cog")
            v-list-item-title {{ t('user_dropdown.mobile_app_settings') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.mobile_settings_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-settings-page__theme
            template(#prepend)
              common-icon.mr-3(:name="themeIcon")
            v-list-item-title {{ t('user_dropdown.theme') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.theme_description') }}
            template(#append)
              v-btn-toggle.user-settings-page__theme-toggle(
                :model-value="themePreference"
                @update:model-value="setTheme"
                mandatory
                density="compact"
                variant="outlined"
                color="primary"
              )
                v-btn(value="light" size="small") {{ t('user_dropdown.light') }}
                v-btn(value="dark" size="small") {{ t('user_dropdown.dark') }}
                v-btn(value="system" size="small") {{ t('user_dropdown.os') }}

      v-card.mb-4(variant="flat")
        .px-5.pt-4.pb-1.text-overline.text-medium-emphasis {{ t('user_settings_page.security_and_accounts') }}
        v-list.px-2.pb-2(lines="two")
          v-list-item.user-page__change_password(
            v-if="actions.change_password"
            @click="actions.change_password.perform()"
          )
            template(#prepend)
              common-icon.mr-3(name="mdi-lock-reset")
            v-list-item-title {{ t('profile_page.change_password_link') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.change_password_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-page__passkeys(
            v-if="showPasskeys"
            to="/settings/passkeys"
          )
            template(#prepend)
              common-icon.mr-3(name="mdi-key-variant")
            v-list-item-title {{ t('passkey_settings.title') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.passkeys_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-page__api_access(href="/settings/api")
            template(#prepend)
              common-icon.mr-3(name="mdi-code-braces")
            v-list-item-title {{ t('user_settings_page.api_access') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.api_access_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-page__merge_accounts(
            v-if="actions.merge_accounts"
            @click="actions.merge_accounts.perform()"
          )
            template(#prepend)
              common-icon.mr-3(name="mdi-account-multiple")
            v-list-item-title {{ t('profile_page.merge_accounts') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.merge_accounts_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-dropdown__list-item-button--sign-out(@click="signOut()")
            template(#prepend)
              common-icon.mr-3(name="mdi-exit-to-app")
            v-list-item-title {{ t('user_dropdown.sign_out') }}
            v-list-item-subtitle.text-wrap {{ t('user_settings_page.sign_out_description') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

      v-card.mb-4(
        v-if="actions.deactivate_user || actions.redact_user"
        variant="flat"
      )
        .px-5.pt-4.pb-1.text-overline.text-medium-emphasis {{ t('user_settings_page.deactivate_or_delete') }}
        v-list.px-2.pb-2(lines="two")
          v-list-item.user-page__deactivate_user.text-error(
            v-if="actions.deactivate_user"
            @click="actions.deactivate_user.perform()"
          )
            template(#prepend)
              common-icon.mr-3(name="mdi-pause-circle" color="error")
            v-list-item-title.text-error {{ t('profile_page.deactivate_account') }}
            v-list-item-subtitle.text-wrap {{ t('profile_page.deactivate_account_subtitle') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")

          v-list-item.user-page__redact_user.text-error(
            v-if="actions.redact_user"
            @click="actions.redact_user.perform()"
          )
            template(#prepend)
              common-icon.mr-3(name="mdi-delete-circle" color="error")
            v-list-item-title.text-error {{ t('profile_page.delete_user_link') }}
            v-list-item-subtitle.text-wrap {{ t('profile_page.delete_account_subtitle') }}
            template(#append)
              common-icon(name="mdi-chevron-right" size="small")
</template>
