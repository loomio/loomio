import { flushPromises, mount } from '@vue/test-utils';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
  route: { path: '/poll_templates/browse', fullPath: '/poll_templates/browse?group_id=7', query: {} },
  routerPush: vi.fn(),
  remoteGet: vi.fn(),
  remotePost: vi.fn(),
  destroyTemplate: vi.fn(),
  openModal: vi.fn(),
  group: null,
  canCreateTemplate: true,
  canEditTemplate: true
}));

vi.mock('vue-i18n', () => ({ useI18n: () => ({ t: key => key }) }));
vi.mock('vue-router', () => ({
  useRoute: () => mocks.route,
  useRouter: () => ({ push: mocks.routerPush })
}));
vi.mock('@/shared/services/event_bus', () => ({ default: { $emit: vi.fn(), $on: vi.fn() } }));
vi.mock('@/shared/helpers/open_modal', () => ({ default: (...args) => mocks.openModal(...args) }));
vi.mock('@/shared/services/lmo_url_service', () => ({ default: { route: () => '/our-group' } }));
vi.mock('@/shared/services/poll_template_service', () => ({
  default: {
    canCreateTemplate: () => mocks.canCreateTemplate,
    canEditTemplate: () => mocks.canEditTemplate,
    actions: () => ({})
  }
}));
vi.mock('@/shared/services/records', () => ({
  default: {
    remote: {
      get: (...args) => mocks.remoteGet(...args),
      post: (...args) => mocks.remotePost(...args)
    },
    groups: { findOrFetchById: () => Promise.resolve(mocks.group) },
    pollTemplates: {
      remote: { destroy: (...args) => mocks.destroyTemplate(...args) },
      collection: {
        chain: () => ({
          find() { return this; },
          simplesort() { return this; },
          data: () => []
        })
      },
      fetchByGroupId: vi.fn()
    }
  }
}));
vi.mock('@/shared/services/session', () => ({
  default: {
    user: () => ({ id: 1, hasExperienced: () => true }),
    returnTo: () => '/our-group'
  }
}));

import PollTemplateBrowsePage from '@/components/poll_template/browse_page.vue';
import ChooseTemplate from '@/components/poll/common/choose_template.vue';

const stubs = {
  VMain: { template: '<main><slot /></main>' },
  VContainer: { template: '<div><slot /></div>' },
  VBreadcrumbs: { template: '<nav />' },
  VCard: { template: '<section><slot name="title" /><slot name="append" /><slot /></section>' },
  VCardActions: { template: '<footer class="v-card-actions"><slot /></footer>' },
  VList: { template: '<div class="v-list"><slot /></div>' },
  VListSubheader: { template: '<h3><slot /></h3>' },
  VListItem: {
    props: ['to'],
    template: '<div class="v-list-item" :data-to="JSON.stringify(to)"><slot /><slot name="append" /></div>'
  },
  VListItemTitle: { template: '<div class="v-list-item-title"><slot /></div>' },
  VListItemSubtitle: { template: '<div class="v-list-item-subtitle"><slot /></div>' },
  VBtn: {
    props: ['to'],
    template: '<a class="v-btn" :data-to="JSON.stringify(to)"><slot /></a>'
  },
  VChip: { template: '<span class="v-chip"><slot /></span>' },
  VDivider: { template: '<hr />' },
  VSpacer: { template: '<span />' },
  VAlert: { template: '<div class="v-alert"><slot /></div>' },
  HelpBtn: { props: ['path'], template: '<a class="help-btn" :data-path="path">Help</a>' },
  VIcon: { template: '<i />' },
  CommonIcon: { template: '<i />' },
  ActionMenu: { template: '<span />' }
};

const sampleBrowsePayload = [
  {
    id: 42,
    group_id: 7,
    poll_type: 'proposal',
    process_name: 'Board Resolution',
    process_subtitle: 'Approve a formal board motion',
    group_name: 'Our Group',
    in_group: true,
    hidden: false,
    poll_options: [{ name: 'Yes' }, { name: 'Abstain' }, { name: 'No' }]
  },
  {
    id: 43,
    group_id: 7,
    poll_type: 'proposal',
    process_name: 'Retired Motion',
    process_subtitle: 'Removed custom template',
    group_name: 'Our Group',
    in_group: false,
    hidden: true,
    poll_options: [{ name: 'Yes' }, { name: 'No' }]
  },
  {
    key: 'proposal',
    poll_type: 'proposal',
    process_name: 'Proposal',
    process_subtitle: 'Raise a proposal to make a decision',
    poll_options: [{ name: 'Agree' }, { name: 'Abstain' }, { name: 'Disagree' }],
    example: false,
    in_group: true
  },
  {
    key: 'majority',
    poll_type: 'proposal',
    process_name: 'Majority',
    process_subtitle: 'Make a decision by the most votes',
    poll_options: [{ name: 'Yes' }, { name: 'Abstain' }, { name: 'No' }],
    example: true,
    in_group: false
  },
  {
    key: 'stv',
    poll_type: 'stv',
    process_name: 'Election',
    process_subtitle: 'Elect one or more winners using Single Transferable Vote (STV)',
    poll_options: [],
    example: true,
    in_group: false
  }
];

describe('Poll template gallery and chooser', () => {
  beforeEach(() => {
    vi.clearAllMocks();
    mocks.canCreateTemplate = true;
    mocks.group = { id: 7, name: 'Our Group', parentId: null, adminsInclude: () => false, membersInclude: () => true };
    mocks.route = {
      path: '/poll_templates/browse',
      fullPath: '/poll_templates/browse?group_id=7&discussion_id=99',
      query: { group_id: '7', discussion_id: '99', return_to: '/d/abc' }
    };
    mocks.remoteGet.mockResolvedValue(sampleBrowsePayload);
  });

  it('renders a flat grouped gallery with Proposals, Polls (including STV), option labels, New template, and Add to group', async () => {
    const wrapper = mount(PollTemplateBrowsePage, {
      global: { stubs, directives: { intersect: () => {} } }
    });
    await flushPromises();

    expect(wrapper.text()).toContain('poll_common.poll_template_gallery');
    expect(wrapper.find('.poll-templates-browse-page__new-template').exists()).toBe(true);
    expect(wrapper.find('.poll-templates-browse-page__group-templates').text()).toContain('Board Resolution');
    expect(wrapper.find('.poll-templates-browse-page__proposals').text()).toContain('Agree · Abstain · Disagree');
    expect(wrapper.find('.poll-templates-browse-page__proposals').text()).toContain('Yes · Abstain · No');
    expect(wrapper.find('.poll-templates-browse-page__polls').text()).toContain('Election');

    // Group template starts a poll using poll_template_id (not poll clone template_id) and preserves discussion_id
    const groupRow = wrapper.get('.poll-templates-browse-page__group-templates .v-list-item');
    expect(JSON.parse(groupRow.attributes('data-to'))).toMatchObject({
      path: '/p/new',
      query: { poll_template_id: 42, group_id: 7, discussion_id: 99 }
    });

    // Active default shows In your group badge instead of Add to group
    const proposalRow = wrapper.get('.poll-templates-browse-page__template--proposal');
    expect(proposalRow.get('.poll-templates-browse-page__in-group').text()).toBe('poll_common.in_your_group');
    expect(proposalRow.find('.poll-templates-browse-page__copy-btn').exists()).toBe(false);

    // Built-in template not in group shows Add to group and starts poll with template_key + discussion_id
    const majorityRow = wrapper.get('.poll-templates-browse-page__template--majority');
    expect(JSON.parse(majorityRow.attributes('data-to'))).toMatchObject({
      path: '/p/new',
      query: { template_key: 'majority', group_id: 7, discussion_id: 99 }
    });
    expect(majorityRow.get('.poll-templates-browse-page__copy-btn').text()).toBe('poll_common.add_to_group');
    expect(groupRow.get('.poll-templates-browse-page__in-group').text()).toBe('poll_common.in_your_group');

    // Removed custom group template offers Add to group (restore) and Delete
    const groupRows = wrapper.findAll('.poll-templates-browse-page__group-templates .v-list-item');
    expect(groupRows[1].get('.poll-templates-browse-page__restore-btn').text()).toBe('poll_common.add_to_group');
    expect(groupRows[1].find('.poll-templates-browse-page__delete-btn').exists()).toBe(true);

    // Footer has Help button and Import JSON
    expect(wrapper.find('.v-card-actions .poll-templates-browse-page__help-btn').exists()).toBe(true);
    expect(wrapper.find('.v-card-actions .poll-templates-browse-page__import-btn').exists()).toBe(true);

    wrapper.unmount();
  });

  it('hides New template and Add to group for members without template creation permission', async () => {
    mocks.canCreateTemplate = false;
    const wrapper = mount(PollTemplateBrowsePage, {
      global: { stubs, directives: { intersect: () => {} } }
    });
    await flushPromises();

    expect(wrapper.find('.poll-templates-browse-page__new-template').exists()).toBe(false);
    expect(wrapper.find('.poll-templates-browse-page__copy-btn').exists()).toBe(false);
    expect(wrapper.text()).toContain('poll_common.poll_template_gallery_use_hint');
    wrapper.unmount();
  });

  it('shows More templates in ChooseTemplate even for members who cannot create templates', () => {
    mocks.canCreateTemplate = false;
    const wrapper = mount(ChooseTemplate, {
      props: {
        group: mocks.group,
        topic: { discussion: () => ({ id: 99, discussionTemplateId: null }) }
      },
      global: {
        stubs,
        directives: { t: (el, { value }) => { el.textContent = value; } },
        mocks: { $t: key => key }
      }
    });

    const moreBtn = wrapper.get('.poll-common-templates-list__more-templates');
    expect(moreBtn.text()).toBe('poll_common.browse_more_templates');
    expect(wrapper.find('.poll-common-templates-list__show-hidden').exists()).toBe(false);
    expect(wrapper.find('.poll-common-templates-list__info').text()).toContain('poll_common.default_templates_info');
    expect(JSON.parse(moreBtn.attributes('data-to'))).toMatchObject({
      path: '/poll_templates/browse',
      query: { group_id: 7, discussion_id: 99, return_to: '/our-group' }
    });
    wrapper.unmount();
  });
});
