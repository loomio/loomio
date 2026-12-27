<script setup lang="js">
import { nextTick, onBeforeUnmount, onMounted, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import AppConfig from '@/shared/services/app_config';
import EventBus from '@/shared/services/event_bus';
import Session from '@/shared/services/session';
import Records from '@/shared/services/records';
import { noticeHash } from '@/shared/helpers/notice_hash.mjs';

const MIN_BAR_HEIGHT = 40;
const POLL_INTERVAL_MS = 1000 * 60 * 5;

const { t } = useI18n();

const notice = ref('');
const showNotice = ref(false);
const reload = ref(false);
const barHeight = ref(MIN_BAR_HEIGHT);
const contentEl = ref(null);

const dismissedNoticeHashes = new Set();
let pollTimer = null;
let resizeObserver = null;

function isNoticeDismissed(text) {
  if (!text) return false;
  const hash = noticeHash(text);
  return dismissedNoticeHashes.has(hash) || Boolean(Session.user().hasExperienced(hash));
}

function syncBarHeight() {
  const el = contentEl.value;
  if (!el) return;
  const measured = Math.ceil(el.getBoundingClientRect().height);
  barHeight.value = Math.max(MIN_BAR_HEIGHT, measured);
}

function eatData(data = {}) {
  reload.value = Boolean(data.reload);
  const candidateNotice = data.notice || '';
  const hasUnreadNotice = Boolean(candidateNotice && !isNoticeDismissed(candidateNotice));

  // Show the app-update prompt whenever a reload is needed, rather than
  // re-showing an already-dismissed system notice or pairing an unread notice
  // with a Reload button.
  notice.value = reload.value ? '' : (hasUnreadNotice ? candidateNotice : '');
  showNotice.value = reload.value || hasUnreadNotice;

  if (showNotice.value) {
    nextTick(syncBarHeight);
  }
}

function handleSignedIn() {
  if (!reload.value && isNoticeDismissed(notice.value)) {
    showNotice.value = false;
  }
}

function accept() {
  showNotice.value = false;
  if (reload.value) {
    setTimeout(() => location.reload(), 100);
    return;
  }
  if (notice.value) {
    const hash = noticeHash(notice.value);
    dismissedNoticeHashes.add(hash);
    if (Session.isSignedIn()) {
      Records.users.saveExperience(hash);
    }
  }
}

watch(contentEl, el => {
  resizeObserver?.disconnect();
  resizeObserver = null;
  if (!el) {
    barHeight.value = MIN_BAR_HEIGHT;
    return;
  }
  syncBarHeight();
  if (typeof ResizeObserver !== 'undefined') {
    resizeObserver = new ResizeObserver(syncBarHeight);
    resizeObserver.observe(el);
  }
});

eatData({ version: AppConfig.version, notice: AppConfig.systemNotice });

onMounted(() => {
  pollTimer = setInterval(() => {
    Records.fetch({
      path: 'boot/version',
      params: {
        version: AppConfig.version,
        release: AppConfig.release,
        now: Date.now()
      }
    }).then(eatData, () => {}); // transient network errors on this background poll aren't actionable
  }, POLL_INTERVAL_MS);
  EventBus.$on('systemNotice', eatData);
  EventBus.$on('signedIn', handleSignedIn);
});

onBeforeUnmount(() => {
  clearInterval(pollTimer);
  EventBus.$off('systemNotice', eatData);
  EventBus.$off('signedIn', handleSignedIn);
  resizeObserver?.disconnect();
});
</script>

<template lang="pug">
v-system-bar.system-notice(v-if="showNotice" app color="primary" :height="barHeight")
  .system-notice__content(ref="contentEl")
    .system-notice__message.text-body-large
      div(v-if="notice" v-marked="notice")
      span(v-else) {{ t('global.messages.app_update') }}
    v-btn.system-notice__hide(
      size="small"
      variant="tonal"
      @click="accept"
    ) {{ t(reload ? 'global.messages.reload' : 'dashboard_page.dismiss') }}
</template>

<style>
.system-notice__content {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  width: 100%;
  padding: 6px 4px;
}
.system-notice__message {
  flex: 1 1 auto;
  min-width: 0;
  text-align: start;
  white-space: normal;
  overflow-wrap: anywhere;
}
.system-notice__hide {
  flex-shrink: 0;
}
.system-notice p {
  margin-top: 0;
  margin-bottom: 0;
}
.system-notice__message a {
  color: inherit;
  text-decoration: underline;
}
@media (max-width: 600px) {
  .system-notice__content {
    gap: 8px;
    padding: 8px 4px;
  }
  .system-notice__message {
    font-size: 0.875rem;
    line-height: 1.4;
  }
}
</style>
