import { shallowMount, flushPromises } from '@vue/test-utils';
import { reactive } from 'vue';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  route: null,
  push: vi.fn(),
  replace: vi.fn(),
  emit: vi.fn(),
  groups: [],
  templates: [],
  fetchTemplates: vi.fn(),
  findTemplateById: vi.fn(),
  findTemplateByKey: vi.fn()
}));

vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ push: mocks.push, replace: mocks.replace })
}));
vi.mock('vue-i18n', () => ({ useI18n: () => ({ t: key => key }) }));
vi.mock('@/i18n', () => ({ I18n: { global: { t: key => key } } }));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: mocks.emit, $on: vi.fn(), $off: vi.fn() } }));
vi.mock('@/shared/services/session', () => ({
  default: {
    user: () => ({
      groups: () => mocks.groups,
      groupIds: () => mocks.groups.map(g => g.id),
      hasExperienced: () => true
    }),
    returnTo: () => '/direct'
  }
}));
vi.mock('@/shared/abilities/discussion_ability', () => ({
  default: {
    canCreate: () => true,
    canAnnounce: () => true
  }
}));
vi.mock('@/shared/services/subscription_service', () => ({ default: { upgradeUrl: () => '/upgrade' } }));
vi.mock('@/shared/services/native_bridge.mjs', () => ({ default: { isIOS: () => false } }));
vi.mock('@/shared/services/lmo_url_service', () => ({ default: { route: () => '/g/test' } }));
vi.mock('@/shared/services/discussion_service', () => ({ default: {} }));
vi.mock('@/shared/services/discussion_template_service', () => ({ default: { actions: () => ({}) } }));
vi.mock('@/shared/services/flash', () => ({ default: { success: vi.fn(), serverError: vi.fn() } }));
vi.mock('@/composables/useCurrentUserGroups', () => ({ useCurrentUserGroups: () => ({ loadGroups: () => Promise.resolve() }) }));
vi.mock('@/shared/services/records', () => ({
  default: {
    groups: { findById: id => mocks.groups.find(g => g.id === id) || null, findOrFetchById: () => Promise.resolve() },
    discussionTemplates: {
      fetch: (...args) => mocks.fetchTemplates(...args),
      findOrFetchById: (...args) => mocks.findTemplateById(...args),
      findOrFetchByKey: (...args) => mocks.findTemplateByKey(...args),
      collection: {
        chain: () => {
          let rows = mocks.templates.slice();
          const api = {
            find(query) {
              rows = rows.filter(row => Object.entries(query).every(([k, v]) => {
                if (v && typeof v === 'object' && '$ne' in v) { return row[k] !== v.$ne; }
                return row[k] === v;
              }));
              return api;
            },
            where(fn) {
              rows = rows.filter(fn);
              return api;
            },
            simplesort() { return api; },
            data() { return rows; }
          };
          return api;
        }
      }
    }
  }
}));

vi.mock('@/components/tags/field.vue', () => ({
  default: { name: 'TagsField', props: ['model', 'templateGroup'], template: '<div class="stub-tags" />' }
}));
vi.mock('@/components/common/notify_fields.vue', () => ({
  default: { name: 'CommonNotifyFields', props: ['model', 'initialRecipients', 'hideDivider'], template: '<div class="stub-notify" />' }
}));

import DiscussionForm from '@/components/discussion/form.vue';
import DiscussionTemplateIndexPage from '@/components/discussion_template/index_page.vue';

function buildGroup(id, name, { admin = false, tags = [] } = {}) {
  return {
    id,
    name,
    fullName: name,
    isEnabled: () => true,
    membersInclude: () => true,
    adminsInclude: () => admin,
    tags: () => tags
  };
}

describe('direct thread form separation', () => {
  let wrapper;

  beforeEach(() => {
    vi.resetAllMocks();
    mocks.route = reactive({ path: '/d/new', query: {} });
    mocks.groups = [buildGroup(1, 'Unschooling Every Family', { tags: [{ name: 'Support', color: '#ff0000' }] })];
  });

  afterEach(() => wrapper?.unmount());

  async function mountForm(discussion) {
    wrapper = shallowMount(DiscussionForm, {
      props: { discussion, isPage: true },
      global: {
        mocks: { $t: key => key, $route: mocks.route },
        directives: { intersect: () => {}, 'submit-on-mod-enter': () => {}, t: () => {} },
        stubs: {
          VForm: { template: '<form><slot /></form>' },
          VCard: { template: '<div><slot name="title" /><slot name="append" /><slot /></div>' },
          VCardItem: { template: '<div><slot /></div>' },
          VCardActions: { template: '<div><slot /></div>' },
          VSelect: { props: ['items', 'modelValue', 'label'], template: '<div class="stub-group-select" />' },
          VAlert: { template: '<div class="stub-alert"><slot /></div>' },
          VTextField: { template: '<div class="stub-title" />' },
          VBtn: { template: '<button><slot /></button>' },
          VSpacer: { template: '<span />' },
          CommonIcon: { template: '<i />' },
          TagsField: false,
          CommonNotifyFields: false
        }
      }
    });
    await flushPromises();
    return wrapper;
  }

  it('hides group selection, keeps tags, and places invite above title for direct threads', async () => {
    const discussion = reactive({
      id: null,
      groupId: null,
      title: '',
      description: '',
      tags: [],
      errors: {},
      selectedTopicItemIds: [],
      isNew: () => true,
      group: () => ({ isEnabled: () => true }),
      privateDefaultValue: () => true
    });

    await mountForm(discussion);

    expect(wrapper.find('.discussion-form__group-select').exists()).toBe(false);
    expect(wrapper.find('.discussion-form__direct-hint').exists()).toBe(true);
    expect(wrapper.find('.stub-tags').exists()).toBe(true);
    expect(wrapper.find('.stub-notify').exists()).toBe(true);
    expect(wrapper.text()).toContain('discussion_form.new_direct_thread_title');
    expect(wrapper.text()).toContain('discussion_form.start_direct_thread');

    const html = wrapper.html();
    expect(html.indexOf('stub-notify')).toBeLessThan(html.indexOf('stub-title'));
  });

  it('removes None (direct discussion) from group selector on group threads', async () => {
    const group = mocks.groups[0];
    const discussion = reactive({
      id: null,
      groupId: group.id,
      title: '',
      description: '',
      tags: [],
      errors: {},
      selectedTopicItemIds: [],
      isNew: () => true,
      group: () => group,
      privateDefaultValue: () => true
    });

    await mountForm(discussion);

    const select = wrapper.findComponent('.discussion-form__group-select');
    expect(select.exists()).toBe(true);
    expect(select.props('items')).toEqual([{ title: 'Unschooling Every Family', value: 1 }]);
    expect(wrapper.find('.discussion-form__direct-hint').exists()).toBe(false);
    expect(wrapper.find('.stub-notify').exists()).toBe(true);

    const html = wrapper.html();
    expect(html.indexOf('stub-title')).toBeLessThan(html.indexOf('stub-notify'));
  });
});

describe('discussion template picker direct vs group separation', () => {
  let wrapper;

  beforeEach(() => {
    vi.resetAllMocks();
    mocks.route = reactive({ path: '/discussion_templates/', query: {} });
    mocks.fetchTemplates.mockResolvedValue({});
  });

  afterEach(() => wrapper?.unmount());

  async function mountPicker() {
    wrapper = shallowMount(DiscussionTemplateIndexPage, {
      global: {
        mocks: { $t: key => key, $route: mocks.route },
        directives: { intersect: () => {}, t: () => {} },
        stubs: {
          VMain: { template: '<main><slot /></main>' },
          VContainer: { template: '<div><slot /></div>' },
          VCard: { template: '<div><slot name="title" /><slot /></div>' },
          VAlert: { template: '<div><slot /></div>' },
          VList: { template: '<ul><slot /></ul>' },
          VListItem: { props: ['to'], template: '<li class="stub-template-item" :data-to="typeof to === \'string\' ? to : to?.path"><slot /></li>' },
          VListItemTitle: { template: '<span><slot /></span>' },
          VListItemSubtitle: { template: '<span><slot /></span>' },
          VListSubheader: { template: '<div><slot /></div>' },
          VBreadcrumbs: { template: '<nav />' },
          VBtn: { template: '<button><slot /></button>' },
          CommonIcon: { template: '<i />' },
          ActionMenu: { template: '<span class="stub-action-menu" />' },
          Loading: { template: '<div class="stub-loading" />' }
        }
      }
    });
    await flushPromises();
    return wrapper;
  }

  it('skips straight to /d/new when the user has no custom direct templates', async () => {
    const group = buildGroup(1, 'Unschooling Every Family');
    mocks.groups = [group];
    mocks.templates = [
      { id: null, key: 'blank', groupId: null, defaultToDirectDiscussion: false, hiddenAt: null, discardedAt: null, processName: 'Blank', group: () => null },
      { id: 10, key: null, groupId: 1, defaultToDirectDiscussion: false, hiddenAt: null, discardedAt: null, processName: 'Group Only', group: () => group }
    ];

    await mountPicker();

    expect(mocks.replace).toHaveBeenCalledWith({ path: '/d/new', query: { return_to: '/direct' } });
  });

  it('shows only blank and direct templates in the direct picker, never regular group templates', async () => {
    const group = buildGroup(1, 'Raise', { admin: true });
    mocks.groups = [group];
    mocks.templates = [
      { id: null, key: 'blank', groupId: null, defaultToDirectDiscussion: false, hiddenAt: null, discardedAt: null, processName: 'Blank', group: () => null },
      { id: 10, key: null, groupId: 1, defaultToDirectDiscussion: false, hiddenAt: null, discardedAt: null, processName: 'Company Update', group: () => group },
      { id: 20, key: null, groupId: 1, defaultToDirectDiscussion: true, hiddenAt: null, discardedAt: null, processName: 'Private Check-in', group: () => group }
    ];

    await mountPicker();

    expect(mocks.replace).not.toHaveBeenCalled();
    const items = wrapper.findAll('.stub-template-item');
    expect(items.map(item => item.text())).toEqual(['Blank', 'Private Check-inRaise']);
    expect(items[0].attributes('data-to')).toBe('/d/new');
    expect(items[1].attributes('data-to')).toContain('template_id=20');
  });

  it('includes direct templates in the group template picker so they can launch the direct thread form', async () => {
    const group = buildGroup(1, 'Raise', { admin: true });
    mocks.groups = [group];
    mocks.route.query = { group_id: '1' };
    mocks.templates = [
      { id: 10, key: null, groupId: 1, defaultToDirectDiscussion: false, hiddenAt: null, discardedAt: null, processName: 'Company Update', group: () => group },
      { id: 20, key: null, groupId: 1, defaultToDirectDiscussion: true, hiddenAt: null, discardedAt: null, processName: 'Private Check-in', group: () => group }
    ];

    await mountPicker();

    const items = wrapper.findAll('.stub-template-item');
    expect(items.map(item => item.text())).toEqual(['Company Update', 'Private Check-in']);
  });
});
