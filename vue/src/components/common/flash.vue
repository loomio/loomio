<script lang="js">
import EventBus from '@/shared/services/event_bus';

export default {
  data() {
    return {
      flash: {},
      isOpen: false,
      seconds: 0,
      timer: null
    };
  },
  computed: {
    formattedMessage() {
      if (!this.flash.message) { return ''; }
      const opts = this.flash.options || {};
      return typeof opts.count === 'number'
        ? this.$t(this.flash.message, opts, opts.count)
        : this.$t(this.flash.message, opts);
    },
    actionIcon() {
      if (this.flash.actionIcon) { return this.flash.actionIcon; }
      if (this.flash.action === 'undo' || this.flash.action === 'common.action.undo') { return 'mdi-undo'; }
      return null;
    },
    actionLabel() {
      if (!this.flash.action) { return ''; }
      return this.flash.action === 'undo' ? this.$t('common.action.undo') : this.$t(this.flash.action);
    }
  },
  created() {
    EventBus.$on('flashMessage', this.onFlashMessage);
  },
  beforeUnmount() {
    EventBus.$off('flashMessage', this.onFlashMessage);
    clearInterval(this.timer);
  },
  methods: {
    onFlashMessage(flash) {
      if (this.isOpen) {
        this.isOpen = false;
        this.$nextTick(() => {
          this.flash = flash;
          this.isOpen = true;
        });
      } else {
        this.flash = flash;
        this.isOpen = true;
      }
      clearInterval(this.timer);
      this.seconds = 0;
      this.timer = window.setInterval(() => { this.seconds += 3; }, 1000);
    },
    onActionClick() {
      const fn = this.flash.actionFn;
      if (!fn) { return; }
      this.isOpen = false;
      fn();
    }
  }
};
</script>

<template lang="pug">
v-snackbar.flash-root(
  location="top"
  v-model="isOpen"
  :color="flash.level == 'success' ? 'info' : 'error'"
  :timeout="flash.duration")
  span.flash-root__message(
    v-if="flash.message"
    role="status"
    aria-live="assertive") {{ formattedMessage }}
  span.flash-root__message(
    v-if="flash.text"
    role="status"
    aria-live="assertive") {{ flash.text }}
  v-progress-linear.mt-2(v-if="flash.level == 'wait'" :model-value="seconds")
  template(v-if="flash.actionFn || flash.actionUrl" v-slot:actions)
    v-btn.flash-root__action(
      v-if="flash.actionUrl"
      :href="flash.actionUrl"
      variant="tonal"
      size="small"
      color="white")
      common-icon.mr-1(v-if="actionIcon" :name="actionIcon" size="small" color="currentColor")
      span {{ actionLabel }}
    v-btn.flash-root__action(
      v-else
      variant="tonal"
      size="small"
      color="white"
      @click="onActionClick")
      common-icon.mr-1(v-if="actionIcon" :name="actionIcon" size="small" color="currentColor")
      span {{ actionLabel }}
</template>
