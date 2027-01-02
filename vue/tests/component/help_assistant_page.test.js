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
  publicAiHelp: false,
  showContact: true,
  trials: true,
  publicDemos: true,
  turnstileSiteKey: '',
  signedIn: true,
  user: { id: 1, name: 'Rob Guthrie', email: 'rob@loomio.org' },
  routeQuery: {},
  askMock: vi.fn(),
  reportMock: vi.fn()
}));

vi.mock('@/shared/services/app_config', () => ({
  default: {
    baseUrl: 'https://www.loomio.com',
    userManual: {},
    get turnstileSiteKey() { return state.turnstileSiteKey; },
    features: {
      app: {
        get ai_help() { return state.aiHelp; },
        get public_ai_help() { return state.publicAiHelp; },
        get show_contact() { return state.showContact; },
        get trials() { return state.trials; },
        get public_demos() { return state.publicDemos; },
        help_link: true,
        demos: false,
        explore_public_groups: false
      }
    }
  }
}));

vi.mock('@/shared/services/session', () => ({
  default: {
    get userId() { return state.signedIn ? state.user.id : null; },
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
import { clearHelpAssistantConversation, helpAssistantState } from '@/shared/services/help_assistant_store';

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
        templates: { start_free_trial: 'Start a free trial' },
        help_assistant: {
          title: 'Loomio Help Bot',
          sidebar_title: 'Help Bot',
          sidebar_subtitle: 'Ask AI how to use Loomio',
          unavailable_description: 'Help Bot is currently turned off.',
          sign_in_required_description: 'Sign in to use Help Bot, or browse the user manual instead.',
          try_asking: 'Try asking',
          starter_anonymous_voting: 'How do I set up anonymous voting?',
          starter_selective_voters: 'How can I run a poll where only some people can vote, while others can still view it?',
          starter_restrict_proposals: 'How can I allow only group admins or moderators to start proposals?',
          starter_chat_integrations: 'Does Loomio integrate with Slack, Microsoft Teams, or Discord?',
          starter_public_demo: 'How can I see Loomio in action?',
          starter_public_pricing: 'What do plans cost, and is there a free trial?',
          starter_public_security: 'Where is our data hosted, and how is it kept secure?',
          starter_public_voting: 'Can we run anonymous or weighted voting for our board or AGM?',
          explore_example_groups: 'Explore example groups',
          sources_heading: 'From the user manual',
          report_unsatisfactory: 'Not satisfied? Ask Loomio support',
          report_sent: 'Sent to Loomio support',
          report_dialog_title: 'Ask Loomio support',
          report_dialog_intro: 'This will email Loomio support with your account details and the conversation below.',
          report_dialog_intro_public: 'Enter your name and email address to send this conversation to Loomio support.',
          report_name_label: 'Your name',
          report_email_label: 'Your email',
          report_preview_from: 'From',
          report_preview_question: 'Question',
          report_preview_answer: 'Help Bot answer',
          report_note_label: 'Additional details (optional)',
          report_note_placeholder: 'Let us know what was missing',
          report_send_button: 'Send to support',
          report_error: 'Could not send your enquiry right now.',
          searching_manual: 'Checking the user manual...',
          input_label: 'Your question',
          input_placeholder: 'Ask how something in Loomio works',
          source_note: 'Answers come from the Loomio user manual',
          ask_button: 'Ask',
          clear_button: 'Clear',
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
        },
        TurnstileWidget: {
          props: ['modelValue'],
          emits: ['update:modelValue'],
          template: '<div class="turnstile-stub"><button type="button" class="turnstile-pass" @click="$emit(\'update:modelValue\', \'turnstile-ok\')">Verify</button></div>'
        }
      }
    }
  });
}

describe('help/page.vue', () => {
  let wrapper;

  beforeEach(() => {
    state.aiHelp = true;
    state.publicAiHelp = false;
    state.showContact = true;
    state.turnstileSiteKey = '';
    state.signedIn = true;
    state.routeQuery = {};
    state.askMock.mockReset();
    state.reportMock.mockReset();
    helpAssistantState.ownerKey = null;
    helpAssistantState.turnstileVerified = false;
    clearHelpAssistantConversation();
  });

  afterEach(() => wrapper?.unmount());

  it('shows manual fallback when AI help is disabled', () => {
    state.aiHelp = false;
    wrapper = mountHelpPage();

    expect(wrapper.text()).toContain('Help Bot is currently turned off.');
    expect(wrapper.find('.help-assistant-page__composer').exists()).toBe(false);
  });

  it('shows sign-in notice when signed out and public AI help is disabled', () => {
    state.signedIn = false;
    state.publicAiHelp = false;
    wrapper = mountHelpPage();

    expect(wrapper.text()).toContain('Sign in to use Help Bot');
    expect(wrapper.find('.help-assistant-page__composer').exists()).toBe(false);
  });

  it('renders citations and previews before sending to support', async () => {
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
      source: 'docs',
      conversationId: expect.any(String),
      turnstileToken: null
    });

    const citation = wrapper.find('.help-assistant-page__citation');
    expect(citation.text()).toContain('Anonymous voting — How it works');
    expect(citation.attributes('href')).toBe('https://www.loomio.com/docs/fr/user_manual/polls/anonymous_voting#how-it-works');

    expect(wrapper.find('.help-assistant-page__report-btn').text()).toContain('Not satisfied? Ask Loomio support');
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
      note: 'Still stuck on mobile',
      name: null,
      email: null,
      turnstileToken: null
    });
    expect(wrapper.find('.help-assistant-page__reported').text()).toContain('Sent to Loomio support');
  });

  it('persists conversation across remounts and clears it with the Clear button', async () => {
    state.askMock.mockResolvedValue({
      answer: 'Open poll settings to configure voting.',
      answer_html: '<p>Open poll settings to configure voting.</p>',
      citations: [],
      answered_from_docs: true,
      report_token: 'tok-persist'
    });

    wrapper = mountHelpPage();
    await wrapper.findAll('.help-assistant-page__starter')[0].trigger('click');
    await flushPromises();

    expect(wrapper.text()).toContain('Open poll settings to configure voting.');
    wrapper.unmount();

    wrapper = mountHelpPage();
    await flushPromises();
    expect(wrapper.text()).toContain('Open poll settings to configure voting.');

    await wrapper.find('.help-assistant-page__clear-btn').trigger('click');
    await flushPromises();
    expect(wrapper.text()).not.toContain('Open poll settings to configure voting.');
    expect(wrapper.find('.help-assistant-page__starters').exists()).toBe(true);
  });

  it('supports public Turnstile questions and signed-out support enquiries', async () => {
    state.signedIn = false;
    state.publicAiHelp = true;
    state.turnstileSiteKey = 'site-key';
    state.askMock.mockResolvedValue({
      answer: 'Loomio plans start with a free trial.',
      answer_html: '<p>Loomio plans start with a free trial.</p>',
      citations: [],
      answered_from_docs: true,
      report_token: 'tok-public'
    });
    state.reportMock.mockResolvedValue({ reported: true });

    wrapper = mountHelpPage();
    await flushPromises();

    expect(wrapper.find('.help-assistant-page__public-actions').exists()).toBe(false);
    expect(wrapper.find('.turnstile-stub').exists()).toBe(true);
    await wrapper.find('.turnstile-pass').trigger('click');
    await wrapper.findAll('.help-assistant-page__starter')[0].trigger('click');
    await flushPromises();

    expect(state.askMock).toHaveBeenCalledWith({
      question: 'How can I see Loomio in action?',
      history: [],
      locale: 'en',
      source: 'help',
      conversationId: expect.any(String),
      turnstileToken: 'turnstile-ok'
    });
    expect(wrapper.find('.turnstile-stub').exists()).toBe(false);

    await wrapper.find('.help-assistant-page__report-btn').trigger('click');
    await flushPromises();

    await wrapper.find('.help-assistant-page__report-name input').setValue('Alex Visitor');
    await wrapper.find('.help-assistant-page__report-email input').setValue('alex@example.org');
    await wrapper.find('.help-assistant-page__report-note textarea').setValue('Do you offer nonprofit discounts?');
    await wrapper.find('.help-assistant-page__report-submit').trigger('click');
    await flushPromises();

    expect(state.reportMock).toHaveBeenCalledWith({
      reportToken: 'tok-public',
      note: 'Do you offer nonprofit discounts?',
      name: 'Alex Visitor',
      email: 'alex@example.org',
      turnstileToken: null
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

  it('renders inline screenshots and opens lightbox on click', async () => {
    state.askMock.mockResolvedValue({
      answer: '1. Open Settings -> Manage Subscription.',
      answer_html: '<ol><li>Open Settings.<figure class="help-assistant-screenshot" data-screenshot-index="0"><img src="/policy/subscriptions/switch-annual.png" alt="Switch to annual billing" data-screenshot-index="0" /></figure></li></ol>',
      citations: [],
      screenshots: [
        {
          key: 'policy/subscriptions/switch-annual.png',
          alt: 'Switch to annual billing',
          url: '/policy/subscriptions/switch-annual.png',
          light_urls: ['/policy/subscriptions/switch-annual.png'],
          dark_urls: ['/policy/subscriptions/switch-annual.png'],
          page_path: 'policy/subscriptions',
          page_url: '/policy/subscriptions/'
        }
      ],
      answered_from_docs: true,
      report_token: 'tok-shot'
    });

    wrapper = mountHelpPage('en');
    await flushPromises();
    await wrapper.findAll('.help-assistant-page__starter')[0].trigger('click');
    await flushPromises();

    const img = wrapper.find('.help-assistant-page__answer img[data-screenshot-index="0"]');
    expect(img.exists()).toBe(true);
    expect(img.attributes('src')).toBe('/policy/subscriptions/switch-annual.png');

    await img.trigger('click');
    await flushPromises();

    const lightboxImg = wrapper.find('.help-assistant-page__lightbox-img');
    expect(lightboxImg.exists()).toBe(true);
    expect(lightboxImg.attributes('alt')).toBe('Switch to annual billing');
  });

  it('keeps conversationId across follow-up turns, rotates it on Clear, and highlights support button when unanswered', async () => {
    state.askMock
      .mockResolvedValueOnce({
        answer: 'Use Start threads by email.',
        answer_html: '<p>Use Start threads by email.</p>',
        citations: [],
        answered_from_docs: true,
        report_token: 'tok-turn-1'
      })
      .mockResolvedValueOnce({
        answer: 'This is not covered in the documentation.',
        answer_html: '<p>This is not covered in the documentation.</p>',
        citations: [],
        answered_from_docs: false,
        report_token: 'tok-turn-2'
      });

    wrapper = mountHelpPage();
    await flushPromises();

    await wrapper.findAll('.help-assistant-page__starter')[0].trigger('click');
    await flushPromises();

    const firstConvId = state.askMock.mock.calls[0][0].conversationId;
    expect(firstConvId).toBeTruthy();

    await wrapper.find('.help-assistant-page__input textarea').setValue('Can you check my account invoice?');
    await wrapper.find('.help-assistant-page__composer').trigger('submit');
    await flushPromises();

    const secondConvId = state.askMock.mock.calls[1][0].conversationId;
    expect(secondConvId).toBe(firstConvId);

    const reportButtons = wrapper.findAll('.help-assistant-page__report-btn');
    expect(reportButtons[0].classes()).toContain('v-btn--variant-text');
    expect(reportButtons[1].classes()).toContain('v-btn--variant-tonal');

    await wrapper.find('.help-assistant-page__clear-btn').trigger('click');
    await flushPromises();
    expect(helpAssistantState.conversationId).not.toBe(firstConvId);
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
    state.publicAiHelp = false;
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

  it('shows Help Bot when signed out if public AI help is enabled', () => {
    state.signedIn = false;
    state.publicAiHelp = true;
    expect(mountSidebar().find('.sidebar-ai-help').exists()).toBe(true);
  });

  it('hides Help Bot when disabled or signed out without public AI help', () => {
    state.aiHelp = false;
    expect(mountSidebar().find('.sidebar-ai-help').exists()).toBe(false);

    state.aiHelp = true;
    state.signedIn = false;
    state.publicAiHelp = false;
    expect(mountSidebar().find('.sidebar-ai-help').exists()).toBe(false);
  });
});
