<script setup lang="js">
import { computed, onMounted, onUnmounted, ref, watch } from 'vue';
import { useDisplay } from 'vuetify';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';

import EventBus from '@/shared/services/event_bus';
import NativeBridge from '@/shared/services/native_bridge.mjs';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';

const NON_TEXT_INPUT_TYPES = new Set([
  'button', 'checkbox', 'color', 'file', 'hidden',
  'image', 'radio', 'range', 'reset', 'submit'
]);

function isEditableElement(el) {
  if (!el || el.nodeType !== Node.ELEMENT_NODE) return false;
  if (el.isContentEditable || el.getAttribute?.('contenteditable') === 'true') return true;
  const tag = el.tagName;
  if (tag === 'TEXTAREA') return !el.readOnly && !el.disabled;
  if (tag === 'INPUT') {
    if (el.readOnly || el.disabled) return false;
    return !NON_TEXT_INPUT_TYPES.has((el.type || 'text').toLowerCase());
  }
  return false;
}

function isTouchMobile() {
  return NativeBridge.available() || Boolean(window.matchMedia?.('(pointer: coarse)')?.matches);
}

function viewportShowsKeyboard() {
  const vv = window.visualViewport;
  if (!vv) return false;
  const scale = vv.scale || 1;
  return (window.innerHeight - vv.height * scale) > 120;
}

const display = useDisplay();
const route = useRoute();
const { t } = useI18n();

const signedIn = ref(Session.isSignedIn());
const sidebarOpen = ref(false);
const page = ref(null);
const viewportKeyboard = ref(false);
const editableFocused = ref(false);
let focusoutTimer = null;

const visible = computed(() => display.smAndDown.value && signedIn.value);
const keyboardOpen = computed(() => viewportKeyboard.value || editableFocused.value);
const activeItem = computed(() => {
  if (route.path === '/notifications') return 'notifications';
  if (route.path === '/groups' || route.path.startsWith('/groups/')) return 'dashboard';
  return undefined;
});

const unreadNotifications = computed(() => Records.notifications.find({viewed: {$ne: true}}).length);

function handleSignedIn() {
  signedIn.value = true;
}

function handleSidebarOpen(open) { sidebarOpen.value = open; }
function handlePage(data) { page.value = data.page; }

function refreshNotifications() {
  if (Session.isSignedIn()) Records.notifications.fetchNotifications().catch(() => {});
}

function syncViewportKeyboard() {
  viewportKeyboard.value = viewportShowsKeyboard();
}

function syncEditableFocus() {
  editableFocused.value = isTouchMobile() && isEditableElement(document.activeElement);
}

function handleFocusIn() {
  if (focusoutTimer) {
    clearTimeout(focusoutTimer);
    focusoutTimer = null;
  }
  syncEditableFocus();
}

function handleFocusOut() {
  if (focusoutTimer) clearTimeout(focusoutTimer);
  focusoutTimer = setTimeout(() => {
    focusoutTimer = null;
    syncEditableFocus();
    syncViewportKeyboard();
  }, 0);
}

watch(() => route.fullPath, () => {
  syncEditableFocus();
  syncViewportKeyboard();
});

onMounted(() => {
  EventBus.$on('signedIn', handleSignedIn);
  EventBus.$on('sidebarOpen', handleSidebarOpen);
  EventBus.$on('currentComponent', handlePage);
  window.addEventListener('loomio:native-notification', refreshNotifications);
  document.addEventListener('focusin', handleFocusIn);
  document.addEventListener('focusout', handleFocusOut);
  window.visualViewport?.addEventListener('resize', syncViewportKeyboard);
  syncEditableFocus();
  syncViewportKeyboard();
});

onUnmounted(() => {
  if (focusoutTimer) {
    clearTimeout(focusoutTimer);
    focusoutTimer = null;
  }
  EventBus.$off('signedIn', handleSignedIn);
  EventBus.$off('sidebarOpen', handleSidebarOpen);
  EventBus.$off('currentComponent', handlePage);
  window.removeEventListener('loomio:native-notification', refreshNotifications);
  document.removeEventListener('focusin', handleFocusIn);
  document.removeEventListener('focusout', handleFocusOut);
  window.visualViewport?.removeEventListener('resize', syncViewportKeyboard);
});
</script>

<template lang="pug">
v-bottom-navigation.mobile-navigation.lmo-no-print(
  v-if="visible"
  v-show="!keyboardOpen"
  :model-value="activeItem"
  grow
  color="primary"
  bg-color="surface"
)
  v-btn.mobile-navigation__sidebar(value="sidebar" :active="sidebarOpen" @click.stop.prevent="EventBus.$emit('toggleSidebar')" :aria-expanded="sidebarOpen" :aria-label="t(sidebarOpen ? 'navbar.close_sidebar' : 'navbar.open_sidebar')")
    common-icon(name="mdi-menu")

  v-btn.mobile-navigation__dashboard(value="dashboard" to="/groups" :aria-label="t('dashboard_page.dashboard')")
    common-icon(name="mdi-view-dashboard-outline")

  v-btn.mobile-navigation__notifications(value="notifications" to="/notifications" :aria-label="t('notifications.header')")
    v-badge(color="primary" :content="unreadNotifications" v-if="unreadNotifications")
      common-icon(name="mdi-bell-outline")
    common-icon(v-else name="mdi-bell-outline")

  v-btn.mobile-navigation__contents(v-if="page === 'topicPage'" value="contents" @click="EventBus.$emit('toggleTopicNav')" :aria-label="t('navbar.thread_nav')")
    common-icon(name="mdi-menu-open")
</template>

<style>
.mobile-navigation {
  padding-bottom: min(env(safe-area-inset-bottom), 16px);
  /* Navigation taps do not need the browser's double-tap zoom delay. */
  touch-action: manipulation;
}

.mobile-navigation .v-icon {
  font-size: 1.875rem;
}

.mobile-navigation .v-bottom-navigation__content > .v-btn {
  padding: 8px 16px;
}
</style>
