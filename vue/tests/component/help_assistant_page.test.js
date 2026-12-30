import { flushPromises, mount, shallowMount } from '@vue/test-utils';
import { createI18n } from 'vue-i18n';
import { createVuetify } from 'vuetify';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

if (typeof globalThis.ResizeObserver === 'undefined') {
  globalThis.ResizeObserver = class {
    observe() {}
    unobserve() {}
    disconnect() {}
  };
}

const state = vi.hoisted(() => ({
  aiHelp: true,
  showContact: true,
  signedIn: true,
  user: { name: 'Rob Guthrie', email: 'rob@loomio.org' },
  routeQuery: {},
  askMock: vi.fn(),
  reportMock: vi.fn()
}));

vi.mock('@/shared/services/app_config', () => ({
  default: {
    baseUrl: 'https://www.loomio.com',
    userManual: {},
    features: {
      app: {
        get ai_help() { return state.aiHelp; },
        get show_contact() { return state.showContact; },
        help_link: true,
        demos: false,
        explore_public_groups: false
      }
    }
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    isSignedIn: () => state.signedIn,
    user: () => state.user
  }
}));

vi.mock('@/shared/services/help_assistant_service', () => ({
  default: {
    ask: (...args) => state.askMock(...args),
    report: (...args) => state.reportMock(...args)
  }
}));

vi.mock('@/shared/services/event_bus', () => ({
  default: { $emit: vi.fn() }
}));

vi.mock('@/shared/services/flash', () => ({ default: {} }));
vi.mock('@/shared/services/records', () => ({ default: {} }));
vi.mock('@/shared/services/plausible_service', () => ({ default: {} }));
vi.mock('@/shared/services/lmo_url_service', () => ({ default: {} }));

vi.mock('vue-router', () => ({
  useRoute: () => ({ query: state.routeQuery }),
  useRouter: () => ({ push: vi.fn() })
}));

import HelpPage from '@/components/help/page.vue';
import SidebarHelp from '@/components/sidebar/help.vue';

function createTestI18n(locale = 'en') {
  return createI18n({
    legacy: false,
    locale,
    fallbackLocale: 'en',
    messages: {
      en: {
        common: { user_manual: 'User manual', action: { cancel: 'Cancel' } },
        user_dropdown: { contact_support: 'Contact support' },
        sidebar: { a_detailed_guide_to_loomio: 'A detailed guide to Loomio' },
        help_assistant: {
          title: 'Help Bot',
          sidebar_title: 'Help Bot',
          sidebar_subtitle: 'Ask AI how to use Loomio',
          unavailable_description: 'Help Bot is currently turned off.',
          try_asking: 'Try asking',
          starter_anonymous_voting: 'How do I set up anonymous voting?',
          starter_group_roles: 'What can a group admin do?',
          starter_invite_people: 'How do I invite people to my group?',
          starter_notifications: 'How do I change my email notification settings?',
          sources_heading: 'From the user manual',
          report_unsatisfactory: 'Report unsatisfactory answer',
          report_sent: 'Sent to Loomio support',
          report_dialog_title: 'Report unsatisfactory answer',
          report_dialog_intro: 'This will email Loomio support with your account details and the conversation below.',
          report_preview_from: 'From',
          report_preview_question: 'Question',
          report_preview_answer: 'Help Bot answer',
          report_note_label: 'Additional details (optional)',
          report_note_placeholder: 'Let us know what was missing',
          report_send_button: 'Send to support',
          report_error: 'Could not send report right now.',
          searching_manual: 'Checking the user manual...',
          input_label: 'Your question',
          input_placeholder: 'Ask how something in Loomio works',
          source_note: 'Answers come from the Loomio user manual',
          ask_button: 'Ask',
          error_generic: 'Could not get an answer right now.'
        }
      }
    },
    missingWarn: false,
    fallbackWarn: false
  });
}

function mountHelpPage(locale = 'en') {
  return mount(HelpPage, {
    global: {
      plugins: [createVuetify(), createTestI18n(locale)],
      stubs: {
        VMain: { template: '<main><slot /></main>' },
        VDialog: {
          props: ['modelValue'],
          template: '<div v-if="modelValue" class="v-dialog-stub"><slot /></div>'
        }
      }
    }
  });
}

describe('help/page.vue', () => {
  let wrapper;

  beforeEach(() => {
    state.aiHelp = true;
    state.showContact = true;
    state.signedIn = true;
    state.routeQuery = {};
    state.askMock.mockReset();
    state.reportMock.mockReset();
  });

  afterEach(() => wrapper?.unmount());

  it('shows manual fallback when AI help is disabled', () => {
    state.aiHelp = false;
    wrapper = mountHelpPage();

    expect(wrapper.text()).toContain('Help Bot is currently turned off.');
    expect(wrapper.find('.help-assistant-page__composer').exists()).toBe(false);
  });

  it('renders citations and previews before reporting to support', async () => {
    state.routeQuery = { source: 'docs' };
    state.askMock.mockResolvedValue({
      answer: 'Enable anonymous voting in poll settings.',
      answer_html: '<p>Enable <strong>anonymous voting</strong> in poll settings.</p>',
      citations: [
        {
          path: 'user_manual/polls/anonymous_voting',
          anchor: 'how-it-works',
          title: 'Anonymous voting',
          section_title: 'How it works',
          url: '/docs/en/user_manual/polls/anonymous_voting#how-it-works'
        }
      ],
      answered_from_docs: true,
      report_token: 'tok-123'
    });
    state.reportMock.mockResolvedValue({ reported: true });

    wrapper = mountHelpPage('fr');
    await flushPromises();

    const starters = wrapper.findAll('.help-assistant-page__starter');
    await starters[0].trigger('click');
    await flushPromises();

    expect(state.askMock).toHaveBeenCalledWith({
      question: 'How do I set up anonymous voting?',
      history: [],
      locale: 'fr',
      source: 'docs'
    });

    const citation = wrapper.find('.help-assistant-page__citation');
    expect(citation.text()).toContain('Anonymous voting — How it works');
    expect(citation.attributes('href')).toBe('https://www.loomio.com/docs/fr/user_manual/polls/anonymous_voting#how-it-works');

    await wrapper.find('.help-assistant-page__report-btn').trigger('click');
    await flushPromises();

    const preview = wrapper.find('.help-assistant-page__report-preview').text();
    expect(preview).toContain('Rob Guthrie (rob@loomio.org)');
    expect(preview).toContain('How do I set up anonymous voting?');
    expect(preview).toContain('Enable anonymous voting in poll settings.');

    await wrapper.find('.help-assistant-page__report-note textarea').setValue('Still stuck on mobile');
    await wrapper.find('.help-assistant-page__report-submit').trigger('click');
    await flushPromises();

    expect(state.reportMock).toHaveBeenCalledWith({
      reportToken: 'tok-123',
      note: 'Still stuck on mobile'
    });
    expect(wrapper.find('.help-assistant-page__reported').text()).toContain('Sent to Loomio support');
  });

  it('links non-manual site citations directly using citation.url', async () => {
    state.askMock.mockResolvedValue({
      answer: 'loomio.com is hosted in Germany (EU).',
      answer_html: '<p>loomio.com is hosted in Germany (EU).</p>',
      citations: [
        {
          path: 'policy/privacy',
          anchor: 'location-of-data',
          title: 'Privacy policy',
          section_title: 'Location of data',
          url: '/policy/privacy/#location-of-data'
        }
      ],
      answered_from_docs: true,
      report_token: 'tok-policy'
    });

    wrapper = mountHelpPage('en');
    await flushPromises();

    await wrapper.findAll('.help-assistant-page__starter')[0].trigger('click');
    await flushPromises();

    const citation = wrapper.find('.help-assistant-page__citation');
    expect(citation.text()).toContain('Privacy policy — Location of data');
    expect(citation.attributes('href')).toBe('/policy/privacy/#location-of-data');
  });

  it('hides report button when contact support is disabled', async () => {
    state.showContact = false;
    state.askMock.mockResolvedValue({
      answer: 'Enable anonymous voting.',
      answer_html: '<p>Enable anonymous voting.</p>',
      citations: [],
      answered_from_docs: true,
      report_token: 'tok-456'
    });

    wrapper = mountHelpPage();
    await wrapper.findAll('.help-assistant-page__starter')[0].trigger('click');
    await flushPromises();

    expect(wrapper.find('.help-assistant-page__report-btn').exists()).toBe(false);
  });
});

describe('sidebar/help.vue AI help link', () => {
  beforeEach(() => {
    state.aiHelp = true;
    state.signedIn = true;
  });

  function mountSidebar() {
    return shallowMount(SidebarHelp, {
      global: {
        plugins: [createTestI18n()],
        stubs: {
          VList: { template: '<div><slot /></div>' }
        }
      }
    });
  }

  it('shows Help Bot when enabled and signed in', () => {
    const wrapper = mountSidebar();
    expect(wrapper.find('.sidebar-ai-help').exists()).toBe(true);
  });

  it('hides Help Bot when disabled or signed out', () => {
    state.aiHelp = false;
    expect(mountSidebar().find('.sidebar-ai-help').exists()).toBe(false);

    state.aiHelp = true;
    state.signedIn = false;
    expect(mountSidebar().find('.sidebar-ai-help').exists()).toBe(false);
  });
});
