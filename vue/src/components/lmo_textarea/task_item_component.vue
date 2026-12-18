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
  },

  computed: {
    checked() { return !this.dismissed && Boolean(this.node.attrs.checked); },
    dismissed() { return Boolean(this.node.attrs.dismissed); },
    isEmpty() { return this.node.toString() === 'taskItem(paragraph)'; },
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
</template>

<style>
.task-item__checkbox,
.task-item__dismissed-btn {
  touch-action: manipulation;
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
