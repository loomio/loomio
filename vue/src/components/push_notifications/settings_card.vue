<script setup>
import { computed, onMounted, ref } from 'vue';
import Flash from '@/shared/services/flash';
import RestfulClient from '@/shared/record_store/restful_client';
import PushSubscriptionService from '@/shared/services/push_subscription_service';
import AppConfig from '@/shared/services/app_config';
import NativeBridge from '@/shared/services/native_bridge.mjs';

const emit = defineEmits(['subscriptionsChanged', 'channelTypeChanged']);

const client = new RestfulClient('push_subscriptions');
const browserEnabled = ref(false);
const loading = ref(true);
const testing = ref(false);
const subscriptions = ref([]);
const nativeAvailable = NativeBridge.available();
const configured = computed(() => AppConfig.webPushEnabled);

const supported = computed(() => PushSubscriptionService.supported());
const homeScreenRequired = computed(() => PushSubscriptionService.requiresHomeScreen());
const denied = computed(() => PushSubscriptionService.permission() === 'denied');

onMounted(refresh);

async function refresh() {
  loading.value = true;
  if (nativeAvailable) {
    try {
      const channelType = await PushSubscriptionService.pushChannelType();
      emit('channelTypeChanged', channelType);
      emit('subscriptionsChanged', channelType !== null);
    } catch (_error) {
      emit('channelTypeChanged', null);
      emit('subscriptionsChanged', false);
    } finally {
      loading.value = false;
    }
    return;
  }
  try {
    if (configured.value) {
      browserEnabled.value = await PushSubscriptionService.enabled();
    }
    const data = await client.get('');
    subscriptions.value = configured.value ? (data.push_subscriptions || []) : [];
    const channelType = data.mobile_push_enabled ? 'mobile' : (subscriptions.value.length > 0 ? 'push' : null);
    emit('channelTypeChanged', channelType);
    emit('subscriptionsChanged', channelType !== null);
  } catch (error) {
    // The page can remain open after the server session expires. Treat that
    // expected 401 as signed-out state instead of an unhandled Vue error.
    if (error.status !== 401) throw error;
    browserEnabled.value = false;
    subscriptions.value = [];
    emit('channelTypeChanged', null);
    emit('subscriptionsChanged', false);
  } finally {
    loading.value = false;
  }
}

function openMobileSettings() {
  NativeBridge.invoke('openSettings').catch(() => {});
}

async function enable() {
  loading.value = true;
  try {
    await PushSubscriptionService.enable();
    Flash.success('push_notifications.enabled');
    await refresh();
  } catch (error) {
    Flash.error(error.message === 'push_permission_denied'
      ? 'push_notifications.permission_denied'
      : 'push_notifications.not_supported');
  } finally {
    loading.value = false;
  }
}

async function disable() {
  loading.value = true;
  try {
    await PushSubscriptionService.disable();
    Flash.success('push_notifications.disabled');
    await refresh();
  } finally {
    loading.value = false;
  }
}

async function remove(subscription) {
  loading.value = true;
  try {
    await client.destroy(subscription.id);
    Flash.success('push_notifications.device_removed');
    await refresh();
  } finally {
    loading.value = false;
  }
}

async function sendTest() {
  testing.value = true;
  try {
    await PushSubscriptionService.sendTest();
  } catch (_error) {
    Flash.error('common.something_went_wrong');
  } finally {
    testing.value = false;
  }
}
</script>

<template lang="pug">
v-card.push-notifications-settings-card.mb-4(
  v-if="nativeAvailable"
  :class="{ 'push-notifications-settings-card--loaded': !loading }"
  :title="$t('push_notifications.title')"
  :subtitle="$t('user_settings_page.mobile_settings_description')")
  v-card-text
    v-btn(
      color="primary"
      variant="tonal"
      @click="openMobileSettings")
      template(v-slot:prepend)
        common-icon(name="mdi-cellphone-cog")
      span {{ $t('user_dropdown.mobile_app_settings') }}

v-card.push-notifications-settings-card.mb-4(
  v-else-if="configured"
  :class="{ 'push-notifications-settings-card--loaded': !loading }"
  :title="$t('push_notifications.title')"
  :subtitle="$t('push_notifications.subtitle')")
  v-card-text
    v-alert.mb-4(v-if="homeScreenRequired" type="info" variant="tonal")
      span {{ $t('push_notifications.ios_add_to_home_screen_before_enabling') }}
    v-alert.mb-4(v-else-if="!supported" type="info" variant="tonal")
      span {{ $t('push_notifications.not_supported') }}
    v-alert.mb-4(v-else-if="denied" type="warning" variant="tonal")
      span {{ $t('push_notifications.permission_denied') }}

    v-btn(
      v-if="supported && !browserEnabled"
      color="primary"
      variant="tonal"
      :loading="loading"
      @click="enable")
      template(v-slot:prepend)
        common-icon(name="mdi-bell-plus-outline")
      span {{ $t('push_notifications.enable_device') }}
    v-btn(
      v-else-if="supported"
      variant="tonal"
      :loading="loading"
      @click="disable")
      template(v-slot:prepend)
        common-icon(name="mdi-bell-off-outline")
      span {{ $t('push_notifications.disable_device') }}
    v-btn.ml-2(
      v-if="subscriptions.length"
      variant="tonal"
      :disabled="loading"
      :loading="testing"
      @click="sendTest")
      template(v-slot:prepend)
        common-icon(name="mdi-send-outline")
      span {{ $t('chatbot.test_connection') }}

    v-list.mt-4(v-if="subscriptions.length" lines="two")
      v-list-subheader {{ $t('push_notifications.devices') }}
      v-list-item(v-for="subscription in subscriptions" :key="subscription.id")
        template(v-slot:prepend)
          common-icon(name="mdi-monitor-cellphone")
        v-list-item-title {{ subscription.name || $t('push_notifications.browser_device') }}
        v-list-item-subtitle {{ subscription.user_agent }}
        template(v-slot:append)
          v-btn(
            variant="text"
            @click="remove(subscription)")
            template(v-slot:prepend)
              common-icon(name="mdi-delete-outline")
            span(v-t="'push_notifications.remove_device'")
</template>
