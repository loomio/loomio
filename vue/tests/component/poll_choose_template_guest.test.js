import { flushPromises, mount, shallowMount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import AppConfig from '@/shared/services/app_config';
import PollCommonChooseTemplateWrapper from '@/components/poll/common/choose_template_wrapper.vue';
import PollCommonChooseTemplate from '@/components/poll/common/choose_template.vue';
import PollTemplateService from '@/shared/services/poll_template_service';

const i18n = createI18n({
  legacy: false,
  locale: 'en',
  missingWarn: false,
  fallbackWarn: false,
  messages: { en: {} }
});

const globalConfig = {
  plugins: [i18n],
  mocks: { $t: key => key },
  directives: { t: () => {} },
  stubs: {
    VAlert: { template: '<div><slot /></div>' },
    VChip: { template: '<button><slot /></button>' },
    VBtn: { template: '<button><slot /></button>' },
    VList: { template: '<div><slot /></div>' },
    VListItem: { template: '<div class="v-list-item"><slot /></div>' },
    VListItemTitle: { template: '<div class="v-list-item-title"><slot /></div>' },
    VListItemSubtitle: { template: '<div class="v-list-item-subtitle"><slot /></div>' },
    VListSubheader: { template: '<div><slot /></div>' },
    VSpacer: { template: '<span />' },
    VIcon: true,
    Icon: true,
    CommonIcon: true,
    ActionMenu: true,
    GroupAvatar: true,
    Space: true,
    SortableList: true,
    SortableItem: true
  }
};

describe('guest poll template selection', () => {
  let wrapper;

  beforeEach(() => {
    AppConfig.currentUserId = 9001;
    AppConfig.templateSettings = { poll_template: ['poll_type'] };
    Records.importJSON({
      users: [{ id: 9001, name: 'Thread Guest', experiences: {} }],
      groups: [{ id: 8001, name: 'Host Group', members_can_raise_motions: true }],
      poll_templates: [
        {
          id: null,
          key: 'proposal',
          group_id: null,
          poll_type: 'proposal',
          process_name: 'Proposal',
          process_subtitle: 'Make a proposal',
          position: 0,
          example: false,
          hidden_at: null,
          discarded_at: null
        },
        {
          id: 7001,
          key: null,
          group_id: 8001,
          poll_type: 'proposal',
          process_name: 'Private Group Proposal',
          process_subtitle: 'Members only',
          position: 1,
          example: false,
          hidden_at: null,
          discarded_at: null
        }
      ]
    });
  });

  afterEach(() => {
    wrapper?.unmount();
    vi.restoreAllMocks();
  });

  it('does not fetch discussion template in wrapper when topic already has a group', async () => {
    const fetchDt = vi.spyOn(Records.discussionTemplates, 'findOrFetchById').mockRejectedValue(new Error('HTTP 404'));
    const group = Records.groups.find(8001);
    const topic = {
      id: 5001,
      groupId: 8001,
      group: () => group,
      discussion: () => ({ discussionTemplateId: 5991 })
    };

    wrapper = shallowMount(PollCommonChooseTemplateWrapper, {
      props: { topic },
      global: { ...globalConfig, stubs: { ...globalConfig.stubs, PollCommonChooseTemplate: true } }
    });
    await flushPromises();

    expect(fetchDt).not.toHaveBeenCalled();
  });

  it('swallows 404 when fetching discussion template for a direct thread in wrapper', async () => {
    const fetchDt = vi.spyOn(Records.discussionTemplates, 'findOrFetchById').mockRejectedValue(new Error('HTTP 404'));
    const topic = {
      id: 5002,
      groupId: null,
      group: () => ({ isNullGroup: true }),
      discussion: () => ({ discussionTemplateId: 5991 })
    };

    wrapper = shallowMount(PollCommonChooseTemplateWrapper, {
      props: { topic },
      global: { ...globalConfig, stubs: { ...globalConfig.stubs, PollCommonChooseTemplate: true } }
    });
    await flushPromises();

    expect(fetchDt).toHaveBeenCalledWith(5991);
  });

  it('shows built-in templates to a thread guest without fetching private group templates', async () => {
    const fetchPollTemplates = vi.spyOn(Records.pollTemplates, 'fetchByGroupId').mockResolvedValue({});
    const fetchDt = vi.spyOn(Records.discussionTemplates, 'findOrFetchById').mockRejectedValue(new Error('HTTP 404'));
    const group = Records.groups.find(8001);
    const topic = {
      id: 5001,
      groupId: 8001,
      group: () => group,
      discussion: () => ({ discussionTemplateId: 5991 })
    };

    wrapper = mount(PollCommonChooseTemplate, {
      props: { topic, group },
      global: globalConfig
    });
    await flushPromises();

    expect(fetchPollTemplates).toHaveBeenCalledWith(null);
    expect(fetchDt).not.toHaveBeenCalled();
    expect(wrapper.text()).toContain('Proposal');
    expect(wrapper.text()).not.toContain('Private Group Proposal');

    const defaultTemplate = Records.pollTemplates.find({ key: 'proposal' })[0];
    expect(PollTemplateService.actions(defaultTemplate, group).export_json.canPerform()).toBe(false);

    await wrapper.find('.decision-tools-card__poll-type').trigger('click');
    const emitted = wrapper.emitted('setPoll');
    expect(emitted).toHaveLength(1);
    expect(emitted[0][0].topicId).toBe(5001);
    expect(emitted[0][0].groupId).toBe(8001);
  });

  it('fetches group templates for a group member and ignores a 404 discarded discussion template', async () => {
    Records.importJSON({
      memberships: [{ id: 6001, user_id: 9001, group_id: 8001, admin: false, revoked_at: null }]
    });
    const fetchPollTemplates = vi.spyOn(Records.pollTemplates, 'fetchByGroupId').mockResolvedValue({});
    const fetchDt = vi.spyOn(Records.discussionTemplates, 'findOrFetchById').mockRejectedValue(new Error('HTTP 404'));
    const group = Records.groups.find(8001);
    const topic = {
      id: 5001,
      groupId: 8001,
      group: () => group,
      discussion: () => ({ discussionTemplateId: 5991 })
    };

    wrapper = mount(PollCommonChooseTemplate, {
      props: { topic, group },
      global: globalConfig
    });
    await flushPromises();

    expect(fetchPollTemplates).toHaveBeenCalledWith(8001);
    expect(fetchDt).toHaveBeenCalledWith(5991);
    expect(wrapper.text()).toContain('Private Group Proposal');

    const customTemplate = Records.pollTemplates.find(7001);
    const actions = PollTemplateService.actions(customTemplate, group);
    expect(actions.export_json.canPerform()).toBe(true);
    expect(actions.destroy).toBeUndefined();
  });
});
