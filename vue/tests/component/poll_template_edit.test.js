import { flushPromises, mount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  returnTo: '/d/abc?foo=1&poll_id=99',
  user: { id: 1 },
  isSignedIn: true,
  route: { params: {}, query: {}, fullPath: '/poll_templates/new' },
  emit: vi.fn(),
  findGroup: vi.fn(),
  findTemplateById: vi.fn(),
  findTemplate: vi.fn(),
  buildTemplate: vi.fn(),
  remoteFetch: vi.fn()
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    user: () => mocks.user,
    userId: 1,
    isSignedIn: () => mocks.isSignedIn,
    returnTo: () => mocks.returnTo
  }
}));

vi.mock('@/shared/services/records', () => ({
  default: {
    remote: {
      fetch: (...args) => mocks.remoteFetch(...args),
      post: vi.fn()
    },
    groups: {
      findOrFetchById: (...args) => mocks.findGroup(...args)
    },
    pollTemplates: {
      findOrFetchById: (...args) => mocks.findTemplateById(...args),
      find: (...args) => mocks.findTemplate(...args),
      build: (...args) => mocks.buildTemplate(...args)
    }
  }
}));

vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: (...args) => mocks.emit(...args), $on: vi.fn() }
}));

vi.mock('@/shared/helpers/template_file', () => ({
  exportTemplateFile: vi.fn(),
  takeImportedTemplate: vi.fn()
}));

import PollTemplateService from '@/shared/services/poll_template_service';
import PollTemplateFormPage from '@/components/poll_template/form_page.vue';

describe('PollTemplateService edit routes', () => {
  const adminGroup = {
    id: 7,
    adminsInclude: () => true,
    adminsOrModeratorsInclude: () => true,
    membersInclude: () => true,
    membersCanCreateTemplates: false
  };

  it('returns structured router locations so return_to query params are encoded safely', () => {
    const defaultActions = PollTemplateService.actions({ key: 'proposal' }, adminGroup);
    expect(defaultActions.edit_default_template.to()).toEqual({
      path: '/poll_templates/new',
      query: {
        template_key: 'proposal',
        group_id: 7,
        return_to: '/d/abc?foo=1&poll_id=99'
      }
    });

    const customActions = PollTemplateService.actions({ id: 42, authorId: 1 }, adminGroup);
    expect(customActions.edit_template.to()).toEqual({
      path: '/poll_templates/42/edit',
      query: { return_to: '/d/abc?foo=1&poll_id=99' }
    });
    expect(customActions.fork_template.to()).toEqual({
      path: '/poll_templates/new',
      query: {
        template_id: 42,
        group_id: 7,
        return_to: '/d/abc?foo=1&poll_id=99'
      }
    });
  });
});

describe('PollTemplateFormPage', () => {
  const stubs = {
    VMain: { template: '<main><slot /></main>' },
    VContainer: { template: '<div><slot /></div>' },
    Loading: { props: ['until'], template: '<div><slot v-if="until" /></div>' },
    PollTemplateForm: {
      props: ['pollTemplate', 'sourceProcessName', 'fromPoll'],
      template: '<div class="stub-poll-template-form" :data-name="pollTemplate.processName" />'
    }
  };

  beforeEach(() => {
    vi.clearAllMocks();
    mocks.isSignedIn = true;
  });

  it('clones built-in templates instead of mutating the live store record', async () => {
    const cloned = { key: 'proposal', processName: 'Proposal', groupId: null, example: true };
    const stored = { key: 'proposal', processName: 'Proposal', groupId: null, example: true, clone: vi.fn(() => cloned) };
    mocks.route = { params: {}, query: { group_id: '7', template_key: 'proposal' }, fullPath: '/poll_templates/new?group_id=7&template_key=proposal' };
    mocks.findGroup.mockResolvedValue({ id: 7 });
    mocks.remoteFetch.mockResolvedValue({});
    mocks.findTemplate.mockReturnValue(stored);

    const wrapper = mount(PollTemplateFormPage, {
      global: { stubs, mocks: { $route: mocks.route } }
    });
    await flushPromises();

    expect(stored.clone).toHaveBeenCalledTimes(1);
    expect(stored.groupId).toBe(null);
    expect(cloned.groupId).toBe(7);
    expect(cloned.example).toBe(false);
    expect(wrapper.find('.stub-poll-template-form').exists()).toBe(true);
    wrapper.unmount();
  });

  it('clones saved custom templates when editing by id', async () => {
    const cloned = { id: 42, processName: 'Custom Proposal' };
    const stored = { id: 42, processName: 'Custom Proposal', clone: vi.fn(() => cloned) };
    mocks.route = { params: { id: '42' }, query: {}, fullPath: '/poll_templates/42/edit' };
    mocks.findTemplateById.mockResolvedValue(stored);

    const wrapper = mount(PollTemplateFormPage, {
      global: { stubs, mocks: { $route: mocks.route } }
    });
    await flushPromises();

    expect(stored.clone).toHaveBeenCalledTimes(1);
    expect(wrapper.find('.stub-poll-template-form').attributes('data-name')).toBe('Custom Proposal');
    wrapper.unmount();
  });

  it('emits pageError when loading a template fails instead of showing a blank page', async () => {
    const error = Object.assign(new Error('Not found'), { status: 404 });
    mocks.route = { params: { id: '999' }, query: {}, fullPath: '/poll_templates/999/edit' };
    mocks.findTemplateById.mockRejectedValue(error);

    const wrapper = mount(PollTemplateFormPage, {
      global: { stubs, mocks: { $route: mocks.route } }
    });
    await flushPromises();

    expect(mocks.emit).toHaveBeenCalledWith('pageError', error);
    expect(wrapper.find('.stub-poll-template-form').exists()).toBe(false);
    wrapper.unmount();
  });
});
