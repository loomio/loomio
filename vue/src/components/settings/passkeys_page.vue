<script setup lang="js">
import { computed, onMounted } from 'vue';
import AppConfig from '@/shared/services/app_config';
import EventBus from '@/shared/services/event_bus';
import PasskeySettings from '@/components/profile/passkey_settings.vue';

const localLogin = computed(() => AppConfig.features.app.local_login);

onMounted(() => {
  EventBus.$emit('currentComponent', {
    titleKey: 'passkey_settings.title',
    page: 'passkeysPage'
  });
});
</script>

<template lang="pug">
v-main
  v-container.max-width-800.px-0.px-sm-3.pt-4
    passkey-settings.mt-0(v-if="localLogin")
</template>
