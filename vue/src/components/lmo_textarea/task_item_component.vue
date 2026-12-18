<script lang="js">
import { NodeViewWrapper, nodeViewProps, NodeViewContent } from '@tiptap/vue-3';
import CommonIcon from '@/components/common/icon.vue';

export default {
  components: {
    NodeViewWrapper,
    NodeViewContent,
    CommonIcon,
  },

  props: nodeViewProps,

  methods: {
    onCheckboxChange(val) {
      if (!this.editor?.isEditable) { return; }
      this.updateAttributes({ checked: Boolean(val), dismissed: false });
    },
    reopen() {
      if (!this.editor?.isEditable) { return; }
      this.updateAttributes({ checked: false, dismissed: false });
    },
    openInsertDate(event) {
      if (!this.editor?.isEditable) { return; }
      const itemPos = typeof this.getPos === 'function' ? this.getPos() : null;
      const firstChild = this.node?.firstChild;
      const insertPos = (Number.isInteger(itemPos) && firstChild) ? itemPos + firstChild.nodeSize : null;
      this.editor.storage?.isoDatePicker?.openInsertAt?.(insertPos, event.currentTarget);
    },
  },

  computed: {
    checked() { return !this.dismissed && Boolean(this.node.attrs.checked); },
    dismissed() { return Boolean(this.node.attrs.dismissed); },
    isEmpty() { return this.node.toString() === 'taskItem(paragraph)'; },
    hasMention() {
      let found = false;
      this.node.firstChild?.descendants?.(child => {
        if (child.type?.name === 'mention') { found = true; }
        return !found;
      });
      return found || this.node.toString().includes('mention');
    },
    hasReminderDate() {
      const text = this.node.firstChild?.textContent || '';
      return /\b\d{4}-\d{2}-\d{2}\b/.test(text);
    },
    showReminderButton() {
      return Boolean(this.editor?.isEditable && !this.checked && !this.dismissed && this.hasMention);
    },
  },
};
</script>

<template lang="pug">
node-view-wrapper(as="li")
  v-btn.task-item__dismissed-btn(
    v-if="dismissed"
    contenteditable="false"
    icon
    variant="text"
    size="small"
    :ripple="false"
    :title="$t('common.action.restore')"
    :aria-label="$t('common.action.restore')"
    @mousedown.prevent.stop
    @touchstart.stop
    @click.stop="reopen"
  )
    common-icon(name="mdi-minus-box-outline")
  v-checkbox-btn.task-item__checkbox(
    v-else
    contenteditable="false"
    color="accent"
    :ripple="false"
    :model-value="checked"
    @update:model-value="onCheckboxChange"
    @mousedown.prevent.stop
    @touchstart.stop
    @click.stop
  )
  node-view-content(as="span" :class="{'task-item-text': true, 'task-item-is-empty': isEmpty, 'task-item-is-dismissed': dismissed}" :data-placeholder="$t('tasks.task_placeholder')")
  v-btn.task-item__add-date.text-none.ml-2(
    v-if="showReminderButton"
    contenteditable="false"
    :icon="hasReminderDate"
    variant="tonal"
    color="anchor"
    size="small"
    :rounded="hasReminderDate ? undefined : 'pill'"
    density="comfortable"
    :ripple="false"
    :title="$t('tasks.set_reminder')"
    :aria-label="$t('tasks.set_reminder')"
    @mousedown.prevent.stop
    @touchstart.stop
    @click.stop="openInsertDate"
  )
    common-icon(name="mdi-calendar" size="small" :class="{ 'mr-1': !hasReminderDate }")
    span(v-if="!hasReminderDate") {{ $t('tasks.set_reminder') }}
</template>

<style>
.task-item__checkbox,
.task-item__dismissed-btn,
.task-item__add-date {
  touch-action: manipulation;
}

.task-item__add-date {
  font-size: 0.875rem;
  letter-spacing: normal;
  opacity: 0.92;
  transition: opacity 0.15s ease;
}

.task-item__add-date:hover,
.task-item__add-date:focus-visible {
  opacity: 1;
}

.task-item-text.task-item-is-dismissed {
  text-decoration: line-through;
  opacity: 0.6;
}

.task-item-text.task-item-is-empty::before {
  content: attr(data-placeholder);
  float: left;
  color: rgba(0, 0, 0, 0.38);
  pointer-events: none;
  height: 0;
}

.v-theme--dark .task-item-text.task-item-is-empty::before {
  color: rgba(255, 255, 255, 0.38);
}
</style>
