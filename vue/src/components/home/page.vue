<script setup lang="js">
import { onBeforeUnmount, onMounted, ref } from 'vue';
import { useRouter } from 'vue-router';
import EventBus from '@/shared/services/event_bus';
import Session from '@/shared/services/session';
import { useCurrentUserGroups } from '@/composables/useCurrentUserGroups';
import DashboardWelcome from '@/components/dashboard/welcome.vue';

const router = useRouter();
const { loadGroups } = useCurrentUserGroups();
const checking = ref(Session.isSignedIn());

function checkGroups() {
  if (!Session.isSignedIn()) {
    checking.value = false;
    return;
  }
  checking.value = true;
  loadGroups()
    .then(() => {
      if (Session.user().groups().length > 0) {
        router.replace('/groups');
      } else {
        checking.value = false;
      }
    })
    .catch(() => {
      checking.value = false;
    });
}

onMounted(() => {
  EventBus.$emit('content-title-visible', false);
  EventBus.$emit('currentComponent', {
    titleKey: 'dashboard_welcome.title',
    page: 'homePage',
    group: null
  });
  checkGroups();
  EventBus.$on('signedIn', checkGroups);
});

onBeforeUnmount(() => {
  EventBus.$off('signedIn', checkGroups);
});
</script>

<template lang="pug">
v-main
  v-container.home-page.max-width-1024.px-2.px-sm-4
    loading(v-if="checking")
    dashboard-welcome(v-else)
</template>
