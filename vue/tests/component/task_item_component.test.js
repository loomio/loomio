import { mount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import * as components from 'vuetify/components';
import * as directives from 'vuetify/directives';
import { defineComponent, h, nextTick } from 'vue';
import { describe, expect, it, vi } from 'vitest';

import TaskItemComponent from '@/components/lmo_textarea/task_item_component.vue';

const vuetify = createVuetify({ components, directives });
const i18n = createI18n({
  legacy: false,
  locale: 'en',
  messages: {
    en: {
      common: { action: { restore: 'Restore' } },
      tasks: {
        task_placeholder: "Add an item ({'@'}mention to assign, YYYY-MM-DD for a reminder)",
        set_reminder: 'Set reminder'
      }
    }
  }
});

function fakeNode({ checked = false, dismissed = false, empty = false, mention = false, text = '' } = {}) {
  return {
    attrs: { checked, dismissed },
    firstChild: {
      nodeSize: text.length + 2,
      textContent: text,
      descendants: fn => {
        if (mention) fn({ type: { name: 'mention' } });
      }
    },
    toString: () => {
      if (empty) return 'taskItem(paragraph)';
      return mention ? 'taskItem(paragraph(mention, text))' : 'taskItem(paragraph(text))';
    }
  };
}

function mountTaskItem({ checked = false, dismissed = false, empty = false, mention = false, text = '', editable = true, updateAttributes = vi.fn(), openInsertAt = vi.fn(), parentClick = vi.fn() } = {}) {
  const Host = defineComponent({
    props: { node: { type: Object, required: true } },
    setup(props) {
      return () => h('div', { class: 'field-wrapper', onClick: parentClick }, [
        h(TaskItemComponent, {
          editor: { isEditable: editable, storage: { isoDatePicker: { openInsertAt } } },
          node: props.node,
          decorations: [],
          innerDecorations: [],
          selected: false,
          extension: {},
          getPos: () => 10,
          updateAttributes,
          deleteNode: () => {},
          view: {},
          HTMLAttributes: {}
        })
      ]);
    }
  });

  return mount(Host, {
    props: { node: fakeNode({ checked, dismissed, empty, mention, text }) },
    global: {
      plugins: [vuetify, i18n],
      stubs: {
        NodeViewWrapper: { template: '<li><slot /></li>' },
        NodeViewContent: { template: '<span class="task-item-text"><slot /></span>' }
      }
    }
  });
}

describe('TaskItemComponent', () => {
  it('syncs checked state via modelValue and stops click and mousedown bubbling', async () => {
    const updateAttributes = vi.fn();
    const parentClick = vi.fn();
    const wrapper = mountTaskItem({ checked: true, updateAttributes, parentClick });

    try {
      const checkbox = wrapper.find('.task-item__checkbox');
      const input = checkbox.find('input[type="checkbox"]');
      expect(input.element.checked).toBe(true);
      expect(checkbox.classes()).toContain('v-selection-control--dirty');

      const mousedown = new MouseEvent('mousedown', { bubbles: true, cancelable: true });
      input.element.dispatchEvent(mousedown);
      expect(mousedown.defaultPrevented).toBe(true);

      await input.setValue(false);
      await input.trigger('click');

      expect(updateAttributes).toHaveBeenCalledWith({ checked: false, dismissed: false });
      expect(parentClick).not.toHaveBeenCalled();

      await wrapper.setProps({ node: fakeNode({ checked: false }) });
      await nextTick();
      expect(input.element.checked).toBe(false);
      expect(checkbox.classes()).not.toContain('v-selection-control--dirty');
    } finally {
      wrapper.unmount();
    }
  });

  it('renders dismissed items as a restore button and reopens them cleanly without checking', async () => {
    const updateAttributes = vi.fn();
    const parentClick = vi.fn();
    const wrapper = mountTaskItem({ dismissed: true, updateAttributes, parentClick });

    try {
      const btn = wrapper.find('.task-item__dismissed-btn');
      expect(btn.exists()).toBe(true);
      expect(wrapper.find('.task-item__checkbox').exists()).toBe(false);
      expect(wrapper.find('.task-item-text').classes()).toContain('task-item-is-dismissed');

      await btn.trigger('click');
      expect(updateAttributes).toHaveBeenCalledWith({ checked: false, dismissed: false });
      expect(parentClick).not.toHaveBeenCalled();

      await wrapper.setProps({ node: fakeNode({ checked: false, dismissed: false }) });
      await nextTick();
      const input = wrapper.find('.task-item__checkbox input[type="checkbox"]');
      expect(input.exists()).toBe(true);
      expect(input.element.checked).toBe(false);
    } finally {
      wrapper.unmount();
    }
  });

  it('shows the mention and reminder placeholder hint on empty checklist items', () => {
    const wrapper = mountTaskItem({ empty: true });

    try {
      const text = wrapper.find('.task-item-text');
      expect(text.classes()).toContain('task-item-is-empty');
      expect(text.attributes('data-placeholder')).toBe('Add an item (@mention to assign, YYYY-MM-DD for a reminder)');
    } finally {
      wrapper.unmount();
    }
  });

  it('shows a subtle calendar reminder button on open mentioned items and triggers the editor picker', async () => {
    const openInsertAt = vi.fn();
    const wrapper = mountTaskItem({ mention: true, text: '@alice Renew permit', openInsertAt });

    try {
      const btn = wrapper.find('.task-item__add-date');
      expect(btn.exists()).toBe(true);
      expect(btn.attributes('title')).toBe('Set reminder');
      expect(btn.text()).toContain('Set reminder');

      await btn.trigger('click');
      expect(openInsertAt).toHaveBeenCalledTimes(1);
      expect(openInsertAt.mock.calls[0][0]).toBe(10 + '@alice Renew permit'.length + 2);

      // Shrinks to icon-only once a YYYY-MM-DD date is already present
      await wrapper.setProps({ node: fakeNode({ mention: true, text: '@alice Renew permit 2026-12-20' }) });
      await nextTick();
      const iconOnlyBtn = wrapper.find('.task-item__add-date');
      expect(iconOnlyBtn.exists()).toBe(true);
      expect(iconOnlyBtn.text()).not.toContain('Set reminder');

      // Hidden when checked or dismissed
      await wrapper.setProps({ node: fakeNode({ checked: true, mention: true, text: '@alice Renew permit' }) });
      await nextTick();
      expect(wrapper.find('.task-item__add-date').exists()).toBe(false);
    } finally {
      wrapper.unmount();
    }
  });
});
