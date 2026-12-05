<script setup lang="js">
import { computed, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import { manualUrl } from '@/shared/helpers/manual_url';
import openModal from '@/shared/helpers/open_modal';

import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import NativeBridge from '@/shared/services/native_bridge.mjs';

const { t, locale } = useI18n();

const MOBILE_APP_TIP = 'dismissMobileAppTip';
const PROFILE_PICTURE_TIP = 'dismissProfilePictureTip';

const dismissedLocally = ref({
  [MOBILE_APP_TIP]: false,
  [PROFILE_PICTURE_TIP]: false
});

const user = computed(() => Session.user());
const isSignedIn = computed(() => Session.isSignedIn());
const nativeAvailable = computed(() => NativeBridge.available());

const mobileAppUrl = computed(() => manualUrl('user_manual/users/mobile_app', locale.value));

const showMobileAppTip = computed(() => (
  isSignedIn.value &&
  !nativeAvailable.value &&
  !dismissedLocally.value[MOBILE_APP_TIP] &&
  !user.value.hasExperienced(MOBILE_APP_TIP)
));

const showProfilePictureTip = computed(() => (
  isSignedIn.value &&
  user.value.avatarKind === 'initials' &&
  !dismissedLocally.value[PROFILE_PICTURE_TIP] &&
  !user.value.hasExperienced(PROFILE_PICTURE_TIP) &&
  !user.value.hasExperienced('changePicture')
));

const hasTips = computed(() => showMobileAppTip.value || showProfilePictureTip.value);

function dismiss(key) {
  dismissedLocally.value = { ...dismissedLocally.value, [key]: true };
  Records.users.saveExperience(key);
}

function openMobileApp() {
  dismiss(MOBILE_APP_TIP);
}

function openChangePicture() {
  dismiss(PROFILE_PICTURE_TIP);
  openModal({ component: 'ChangePictureForm' });
}
</script>

<template lang="pug">
v-list-item.sidebar-getting-started__mobile-app(
  v-if="showMobileAppTip"
  :href="mobileAppUrl"
  target="_blank"
  rel="noopener"
  lines="two"
  :title="t('sidebar.get_mobile_app')"
  :subtitle="t('sidebar.get_mobile_app_subtitle')"
  @click="openMobileApp"
)
  template(v-slot:append)
    common-icon(name="mdi-cellphone")

v-list-item.sidebar-getting-started__profile-picture(
  v-if="showProfilePictureTip"
  lines="two"
  :title="t('sidebar.add_profile_picture')"
  :subtitle="t('sidebar.add_profile_picture_subtitle')"
  @click="openChangePicture"
)
  template(v-slot:append)
    common-icon(name="mdi-camera")
</template>
