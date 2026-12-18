import { mount, flushPromises } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const routerPush = vi.fn();
const remotePost = vi.fn();
const flashSuccess = vi.fn();
const flashError = vi.fn();
const canUpdate = vi.fn();

vi.mock('vue-router', () => ({
  useRouter: () => ({ push: routerPush })
}));

vi.mock('@/shared/services/records', () => ({
  default: { remote: { post: (...args) => remotePost(...args) } }
}));

vi.mock('@/shared/services/session', () => ({
  default: { user: () => ({ id: 7, username: 'alice' }) }
}));

vi.mock('@/shared/services/flash', () => ({
  default: {
    success: (...args) => flashSuccess(...args),
    error: (...args) => flashError(...args)
  }
}));

vi.mock('@/shared/abilities/task_ability', () => ({
  default: { canUpdate: (...args) => canUpdate(...args) }
}));

import FormattedText from '@/components/common/formatted_text.vue';

function buildModel(body) {
  return {
    body,
    bodyFormat: 'html',
    namedId: () => ({ comment_id: 42 })
  };
}

beforeEach(() => {
  routerPush.mockReset();
  remotePost.mockReset().mockResolvedValue({});
  flashSuccess.mockReset();
  flashError.mockReset();
  canUpdate.mockReset().mockReturnValue(true);
});

describe('FormattedText checklist checkboxes', () => {
  it('toggles a checklist item by position with an inline loading state and no success flash', async () => {
    let resolvePost;
    remotePost.mockReturnValue(new Promise(resolve => { resolvePost = resolve; }));

    const wrapper = mount(FormattedText, {
      props: {
        model: buildModel(
          '<ul data-type="taskList"><li data-type="taskItem" data-checked="true"><p>First</p></li><li data-type="taskItem" data-checked="false"><p>Second</p></li></ul>'
        ),
        field: 'body'
      }
    });

    try {
      await wrapper.vm.$nextTick();
      const items = wrapper.findAll('li[data-type="taskItem"]');
      const secondCheckbox = items[1].find('button.lmo-task-checkbox');
      expect(secondCheckbox.exists()).toBe(true);
      expect(secondCheckbox.attributes('aria-checked')).toBe('false');

      await secondCheckbox.trigger('click');

      expect(items[1].classes()).toContain('task-item-busy');
      expect(secondCheckbox.attributes('aria-busy')).toBe('true');
      expect(secondCheckbox.element.disabled).toBe(true);

      resolvePost({});
      await flushPromises();

      expect(remotePost).toHaveBeenCalledWith('tasks/update_done', {
        comment_id: 42,
        position: 1,
        done: 'true'
      });
      expect(items[1].classes()).not.toContain('task-item-busy');
      expect(secondCheckbox.attributes('aria-busy')).toBeUndefined();
      expect(secondCheckbox.element.disabled).toBe(false);
      expect(items[1].attributes('data-checked')).toBe('true');
      expect(secondCheckbox.attributes('aria-checked')).toBe('true');
      expect(flashSuccess).not.toHaveBeenCalled();
    } finally {
      wrapper.unmount();
    }
  });

  it('renders dismissed checklist items as mixed and reopens them on click', async () => {
    const wrapper = mount(FormattedText, {
      props: {
        model: buildModel(
          '<ul data-type="taskList"><li data-type="taskItem" data-checked="false" data-dismissed="true"><p>Cancelled</p></li></ul>'
        ),
        field: 'body'
      }
    });

    try {
      await wrapper.vm.$nextTick();
      const li = wrapper.find('li[data-type="taskItem"]');
      const checkbox = li.find('button.lmo-task-checkbox');
      expect(checkbox.attributes('aria-checked')).toBe('mixed');

      await checkbox.trigger('click');
      await flushPromises();

      expect(remotePost).toHaveBeenCalledWith('tasks/update_done', {
        comment_id: 42,
        position: 0,
        done: 'false'
      });
      expect(li.attributes('data-dismissed')).toBeUndefined();
      expect(li.attributes('data-checked')).toBe('false');
      expect(checkbox.attributes('aria-checked')).toBe('false');
    } finally {
      wrapper.unmount();
    }
  });

  it('shows a flash error when permission is denied', async () => {
    canUpdate.mockReturnValue(false);
    const wrapper = mount(FormattedText, {
      props: {
        model: buildModel(
          '<ul data-type="taskList"><li data-type="taskItem" data-checked="false"><p>Read only</p></li></ul>'
        ),
        field: 'body'
      }
    });

    try {
      await wrapper.vm.$nextTick();
      await wrapper.find('button.lmo-task-checkbox').trigger('click');
      await flushPromises();

      expect(remotePost).not.toHaveBeenCalled();
      expect(flashError).toHaveBeenCalledWith('tasks.permission_denied');
    } finally {
      wrapper.unmount();
    }
  });

  it('underlines ISO 8601 reminder dates with a tooltip on open checklist items only', async () => {
    const wrapper = mount(FormattedText, {
      props: {
        model: buildModel(
          '<ul data-type="taskList">' +
            '<li data-type="taskItem" data-checked="false"><p>Review <span data-mention-id="alice">@Alice</span> 2026-12-24</p></li>' +
            '<li data-type="taskItem" data-checked="true"><p>Finished 2026-12-25</p></li>' +
          '</ul>'
        ),
        field: 'body'
      }
    });

    try {
      await wrapper.vm.$nextTick();
      const dates = wrapper.findAll('.lmo-iso-date');
      expect(dates).toHaveLength(1);
      expect(dates[0].text()).toBe('2026-12-24');
      expect(dates[0].attributes('title')).toBe('A reminder will be sent on this date to everyone assigned');
    } finally {
      wrapper.unmount();
    }
  });
});
