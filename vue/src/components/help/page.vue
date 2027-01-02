<script setup lang="js">
import { computed, nextTick, onMounted, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { useTheme } from 'vuetify';
import {
  mdiArrowRight,
  mdiBookOpenPageVariant,
  mdiCheck,
  mdiClose,
  mdiDeleteOutline,
  mdiFaceAgent,
  mdiOpenInNew,
  mdiSend
} from '@mdi/js';

import AppConfig from '@/shared/services/app_config';
import EventBus from '@/shared/services/event_bus';
import HelpAssistantService from '@/shared/services/help_assistant_service';
import {
  clearHelpAssistantConversation,
  helpAssistantState,
  syncHelpAssistantOwner
} from '@/shared/services/help_assistant_store';
import Session from '@/shared/services/session';
import TurnstileWidget from '@/components/auth/turnstile_widget.vue';
import { manualUrl } from '@/shared/helpers/manual_url';

const MAX_QUESTION_LENGTH = 1000;
const MAX_REPORT_NOTE_LENGTH = 2000;

const route = useRoute();
const { t, locale } = useI18n();
const theme = useTheme();
const isDarkTheme = computed(() => Boolean(theme.global.current.value?.dark));

syncHelpAssistantOwner();

const messages = computed(() => helpAssistantState.messages);
const draft = computed({
  get: () => helpAssistantState.draft,
  set: (value) => { helpAssistantState.draft = value; }
});
const errorMessage = computed({
  get: () => helpAssistantState.errorMessage,
  set: (value) => { helpAssistantState.errorMessage = value; }
});

const loading = ref(false);
const messagesContainer = ref(null);
const turnstileToken = ref('');
const turnstileWidget = ref(null);

const lightboxOpen = ref(false);
const lightboxScreenshot = ref(null);
const lightboxSrc = ref('');

const reportDialogOpen = ref(false);
const reportingMessage = ref(null);
const reportName = ref('');
const reportEmail = ref('');
const reportNote = ref('');
const reportSending = ref(false);
const reportError = ref('');

const isAvailable = computed(() => Boolean(AppConfig.features?.app?.ai_help));
const isPublicAvailable = computed(() => Boolean(AppConfig.features?.app?.public_ai_help));
const isSignedIn = computed(() => Session.isSignedIn());
const canUseHelpBot = computed(() => isAvailable.value && (isSignedIn.value || isPublicAvailable.value));
const currentUser = computed(() => (isSignedIn.value ? Session.user() : null));
const showContact = computed(() => Boolean(AppConfig.features?.app?.show_contact));
const turnstileSiteKey = computed(() => AppConfig.turnstileSiteKey);
const needsTurnstile = computed(() => (
  !isSignedIn.value &&
  Boolean(turnstileSiteKey.value) &&
  !helpAssistantState.turnstileVerified
));
const blockedByTurnstile = computed(() => needsTurnstile.value && !turnstileToken.value);

const source = computed(() => {
  const raw = typeof route.query.source === 'string' ? route.query.source.trim() : '';
  return ['help', 'sidebar', 'docs'].includes(raw) ? raw : 'help';
});
const manualOverviewUrl = computed(() => {
  if (AppConfig.userManual?.url) return AppConfig.userManual.url;
  return manualUrl('user_manual/overview', locale.value);
});

const starterQuestions = computed(() => (
  isSignedIn.value
    ? [
        t('help_assistant.starter_anonymous_voting'),
        t('help_assistant.starter_selective_voters'),
        t('help_assistant.starter_restrict_proposals'),
        t('help_assistant.starter_chat_integrations')
      ]
    : [
        t('help_assistant.starter_public_demo'),
        t('help_assistant.starter_public_pricing'),
        t('help_assistant.starter_public_security'),
        t('help_assistant.starter_public_voting')
      ]
));

const canSubmit = computed(() => (
  !loading.value &&
  !blockedByTurnstile.value &&
  draft.value.trim().length > 0 &&
  draft.value.trim().length <= MAX_QUESTION_LENGTH
));

const canSendReport = computed(() => {
  if (reportSending.value || blockedByTurnstile.value) return false;
  if (isSignedIn.value) return true;
  return reportName.value.trim().length > 0 && reportEmail.value.trim().length > 0;
});

watch(isSignedIn, () => {
  syncHelpAssistantOwner();
  turnstileToken.value = '';
});

function citationHref(citation) {
  if (citation.url && !citation.url.startsWith('/docs/')) {
    return citation.url;
  }
  const path = citation.anchor ? `${citation.path}#${citation.anchor}` : citation.path;
  return manualUrl(path, locale.value);
}

function citationLabel(citation) {
  return citation.section_title ? `${citation.title} — ${citation.section_title}` : citation.title;
}

function scrollToBottom() {
  nextTick(() => {
    const el = messagesContainer.value;
    if (el && typeof el.scrollTo === 'function') {
      el.scrollTo({ top: el.scrollHeight, behavior: 'smooth' });
    }
  });
}

function clearConversation() {
  if (loading.value) return;
  clearHelpAssistantConversation();
  reportDialogOpen.value = false;
  reportingMessage.value = null;
  reportError.value = '';
}

async function askQuestion(rawText = draft.value) {
  const question = rawText.trim();
  if (!question || loading.value || blockedByTurnstile.value || question.length > MAX_QUESTION_LENGTH) return;

  errorMessage.value = '';
  const history = messages.value.map(entry => ({
    role: entry.role,
    content: entry.content
  }));

  helpAssistantState.messages.push({
    id: `user-${Date.now()}-${helpAssistantState.messages.length}`,
    role: 'user',
    content: question
  });
  draft.value = '';
  loading.value = true;
  scrollToBottom();

  try {
    const response = await HelpAssistantService.ask({
      question,
      history,
      locale: locale.value,
      source: source.value,
      conversationId: helpAssistantState.conversationId,
      turnstileToken: needsTurnstile.value ? turnstileToken.value : null
    });

    if (!isSignedIn.value) {
      helpAssistantState.turnstileVerified = true;
      turnstileToken.value = '';
    }

    helpAssistantState.messages.push({
      id: `assistant-${Date.now()}-${helpAssistantState.messages.length}`,
      role: 'assistant',
      content: response.answer,
      answerHtml: response.answer_html,
      citations: response.citations || [],
      screenshots: response.screenshots || [],
      answeredFromDocs: Boolean(response.answered_from_docs),
      reportToken: response.report_token,
      questionText: question,
      reported: false
    });
    nextTick(syncInlineScreenshots);
  } catch (error) {
    helpAssistantState.messages.pop();
    draft.value = question;
    if (error?.turnstile_required) {
      helpAssistantState.turnstileVerified = false;
      turnstileToken.value = '';
      turnstileWidget.value?.reset?.();
    }
    errorMessage.value = error?.error || t('help_assistant.error_generic');
  } finally {
    loading.value = false;
    scrollToBottom();
  }
}

function handleKeydown(event) {
  if (event.key === 'Enter' && !event.shiftKey) {
    event.preventDefault();
    askQuestion();
  }
}

function openReportDialog(message) {
  reportingMessage.value = message;
  reportNote.value = '';
  reportError.value = '';
  reportDialogOpen.value = true;
}

function closeReportDialog() {
  if (reportSending.value) return;
  reportDialogOpen.value = false;
  reportingMessage.value = null;
  reportError.value = '';
}

async function sendReport() {
  const message = reportingMessage.value;
  if (!message?.reportToken || !canSendReport.value) return;

  reportSending.value = true;
  reportError.value = '';
  try {
    await HelpAssistantService.report({
      reportToken: message.reportToken,
      note: reportNote.value.trim() || null,
      name: isSignedIn.value ? null : reportName.value.trim(),
      email: isSignedIn.value ? null : reportEmail.value.trim(),
      turnstileToken: needsTurnstile.value ? turnstileToken.value : null
    });
    if (!isSignedIn.value) {
      helpAssistantState.turnstileVerified = true;
      turnstileToken.value = '';
    }
    message.reported = true;
    reportDialogOpen.value = false;
    reportingMessage.value = null;
    reportNote.value = '';
  } catch (error) {
    if (error?.turnstile_required) {
      helpAssistantState.turnstileVerified = false;
      turnstileToken.value = '';
      turnstileWidget.value?.reset?.();
    }
    reportError.value = error?.error || t('help_assistant.report_error');
  } finally {
    reportSending.value = false;
  }
}

function screenshotCandidates(screenshot) {
  if (!screenshot) return [];
  const urls = isDarkTheme.value ? screenshot.dark_urls : screenshot.light_urls;
  if (Array.isArray(urls) && urls.length > 0) return urls;
  return screenshot.url ? [screenshot.url] : [];
}

function applyScreenshotCandidates(img, screenshot) {
  const candidates = screenshotCandidates(screenshot);
  if (candidates.length === 0) return;

  let index = 0;
  img.onerror = () => {
    index += 1;
    if (index < candidates.length) {
      img.src = candidates[index];
    } else {
      img.onerror = null;
    }
  };
  if (img.getAttribute('src') !== candidates[0]) {
    img.src = candidates[0];
  }
}

function syncInlineScreenshots() {
  const container = messagesContainer.value;
  if (!container) return;

  const assistantMessages = messages.value.filter(entry => entry.role === 'assistant');
  const bubbles = container.querySelectorAll('.help-assistant-page__bubble--assistant');
  bubbles.forEach((bubble, bubbleIndex) => {
    const message = assistantMessages[bubbleIndex];
    if (!message?.screenshots?.length) return;

    bubble.querySelectorAll('img[data-screenshot-index]').forEach((img) => {
      const idx = Number(img.dataset.screenshotIndex);
      const screenshot = message.screenshots[idx];
      if (screenshot) applyScreenshotCandidates(img, screenshot);
    });
  });
}

function onAnswerClick(event, message) {
  const img = event.target?.closest?.('img[data-screenshot-index]');
  if (!img) return;

  const idx = Number(img.dataset.screenshotIndex);
  const screenshot = message?.screenshots?.[idx];
  lightboxScreenshot.value = screenshot || { alt: img.alt || '', url: img.currentSrc || img.src };
  lightboxSrc.value = img.currentSrc || img.src || screenshotCandidates(screenshot)[0] || '';
  lightboxOpen.value = true;
}

watch(isDarkTheme, () => {
  nextTick(syncInlineScreenshots);
});

onMounted(() => {
  EventBus.$emit('currentComponent', {
    titleKey: 'help_assistant.title'
  });
  if (messages.value.length > 0) {
    scrollToBottom();
    nextTick(syncInlineScreenshots);
  }
});
</script>

<template lang="pug">
v-main
  v-container.help-assistant-page.max-width-900.px-3.px-sm-5(
    :class="{ 'help-assistant-page--chat': canUseHelpBot }"
  )
    v-card.help-assistant-page__card.my-4(v-if="!canUseHelpBot")
      v-card-title {{ t('help_assistant.title') }}
      v-card-text.text-body-large
        p.mb-4 {{ isAvailable && !isSignedIn ? t('help_assistant.sign_in_required_description') : t('help_assistant.unavailable_description') }}
        .d-flex.flex-wrap.ga-2
          v-btn(
            color="primary"
            variant="elevated"
            :href="manualOverviewUrl"
            target="_blank"
            rel="noopener noreferrer"
            :prepend-icon="mdiBookOpenPageVariant"
            :append-icon="mdiOpenInNew"
          ) {{ t('common.user_manual') }}
          v-btn(
            v-if="showContact"
            variant="outlined"
            to="/contact"
            :prepend-icon="mdiFaceAgent"
          ) {{ t('user_dropdown.contact_support') }}

    template(v-else)
      h1.sr-only {{ t('help_assistant.title') }}

      .help-assistant-page__body(ref="messagesContainer")
        .help-assistant-page__starters(v-if="messages.length === 0")
          p.text-body-medium.text-medium-emphasis.mb-2 {{ t('help_assistant.try_asking') }}
          v-list.pa-0(density="compact" bg-color="transparent")
            v-list-item.help-assistant-page__starter.rounded-lg.px-3(
              v-for="starter in starterQuestions"
              :key="starter"
              :disabled="loading || blockedByTurnstile"
              @click="askQuestion(starter)"
            )
              v-list-item-title.text-body-large {{ starter }}
              template(v-slot:append)
                v-icon.text-medium-emphasis(:icon="mdiArrowRight" size="small")

        .help-assistant-page__messages(
          v-if="messages.length > 0 || loading"
          role="log"
          aria-live="polite"
        )
          .help-assistant-page__message(
            v-for="message in messages"
            :key="message.id"
            :class="`help-assistant-page__message--${message.role}`"
          )
            .help-assistant-page__bubble(
              v-if="message.role === 'user'"
              class="help-assistant-page__bubble--user"
            )
              p.mb-0 {{ message.content }}

            .help-assistant-page__bubble.help-assistant-page__bubble--assistant(v-else)
              .help-assistant-page__answer(
                v-html="message.answerHtml"
                @click="onAnswerClick($event, message)"
              )

              .help-assistant-page__citations.mt-3(v-if="message.citations.length > 0")
                .text-body-medium.text-medium-emphasis.mb-1 {{ t('help_assistant.sources_heading') }}
                ul.help-assistant-page__citation-list
                  li(
                    v-for="citation in message.citations"
                    :key="`${citation.path}#${citation.anchor || ''}`"
                  )
                    a.help-assistant-page__citation(
                      :href="citationHref(citation)"
                      target="_blank"
                      rel="noopener noreferrer"
                    )
                      span {{ citationLabel(citation) }}
                      v-icon.ml-1(:icon="mdiOpenInNew" size="x-small")

              .help-assistant-page__report.mt-2(v-if="showContact && message.reportToken")
                span.help-assistant-page__reported.text-body-medium.text-medium-emphasis.d-inline-flex.align-center.ga-1(v-if="message.reported")
                  v-icon(:icon="mdiCheck" size="small" color="success")
                  span {{ t('help_assistant.report_sent') }}
                v-btn.help-assistant-page__report-btn(
                  v-else
                  :variant="message.answeredFromDocs ? 'text' : 'tonal'"
                  density="comfortable"
                  :color="message.answeredFromDocs ? 'medium-emphasis' : 'primary'"
                  :prepend-icon="mdiFaceAgent"
                  @click="openReportDialog(message)"
                ) {{ t('help_assistant.report_unsatisfactory') }}

          .help-assistant-page__loading.d-flex.align-center.ga-2.pa-2(v-if="loading")
            v-progress-circular(indeterminate size="18" width="2" color="primary")
            span.text-body-large.text-medium-emphasis {{ t('help_assistant.searching_manual') }}

      .help-assistant-page__footer
        v-alert.help-assistant-page__error.mb-3(
          v-if="errorMessage"
          type="error"
          variant="tonal"
          density="compact"
          closable
          @click:close="errorMessage = ''"
        ) {{ errorMessage }}

        form.help-assistant-page__composer(@submit.prevent="askQuestion()")
          v-textarea.help-assistant-page__input(
            v-model="draft"
            variant="outlined"
            density="comfortable"
            rows="1"
            max-rows="5"
            auto-grow
            hide-details="auto"
            :maxlength="MAX_QUESTION_LENGTH"
            :disabled="loading"
            :label="t('help_assistant.input_label')"
            :placeholder="t('help_assistant.input_placeholder')"
            @keydown="handleKeydown"
          )
          turnstile-widget(v-if="needsTurnstile" ref="turnstileWidget" v-model="turnstileToken")
          .d-flex.align-center.justify-space-between.mt-2.ga-2
            p.text-body-medium.text-medium-emphasis.mb-0 {{ t('help_assistant.source_note') }}
            .d-flex.align-center.ga-2
              v-btn.help-assistant-page__clear-btn(
                v-if="messages.length > 0"
                type="button"
                variant="text"
                color="medium-emphasis"
                :disabled="loading"
                :prepend-icon="mdiDeleteOutline"
                @click="clearConversation"
              ) {{ t('help_assistant.clear_button') }}
              v-btn.help-assistant-page__submit(
                type="submit"
                color="primary"
                variant="elevated"
                :loading="loading"
                :disabled="!canSubmit"
                :append-icon="mdiSend"
              ) {{ t('help_assistant.ask_button') }}

  v-dialog.help-assistant-page__lightbox(
    v-model="lightboxOpen"
    max-width="960"
  )
    v-card(v-if="lightboxScreenshot")
      v-card-title.d-flex.align-center.justify-space-between.py-3.px-4
        span.text-body-medium.text-medium-emphasis.text-truncate.pr-3 {{ lightboxScreenshot.alt }}
        v-btn(
          icon
          variant="text"
          size="small"
          :aria-label="t('common.action.cancel')"
          @click="lightboxOpen = false"
        )
          v-icon(:icon="mdiClose")
      v-card-text.pa-3.pt-0.text-center
        img.help-assistant-page__lightbox-img(
          :src="lightboxSrc"
          :alt="lightboxScreenshot.alt"
        )

  v-dialog.help-assistant-page__report-dialog(
    v-model="reportDialogOpen"
    max-width="640"
    scrollable
  )
    v-card(v-if="reportingMessage")
      v-card-title.pt-4.px-5 {{ t('help_assistant.report_dialog_title') }}
      v-card-text.px-5.text-body-large
        p.text-body-medium.text-medium-emphasis.mb-4 {{ isSignedIn ? t('help_assistant.report_dialog_intro') : t('help_assistant.report_dialog_intro_public') }}

        .help-assistant-page__report-preview.pa-3.mb-4.rounded
          .mb-3(v-if="currentUser")
            .text-body-medium.text-medium-emphasis {{ t('help_assistant.report_preview_from') }}
            div {{ currentUser.name }} ({{ currentUser.email }})
          .mb-3
            .text-body-medium.text-medium-emphasis {{ t('help_assistant.report_preview_question') }}
            div {{ reportingMessage.questionText }}
          div
            .text-body-medium.text-medium-emphasis {{ t('help_assistant.report_preview_answer') }}
            .help-assistant-page__answer.mt-1(v-html="reportingMessage.answerHtml")

        template(v-if="!isSignedIn")
          v-text-field.help-assistant-page__report-name.mb-3(
            v-model="reportName"
            variant="outlined"
            density="comfortable"
            hide-details="auto"
            :maxlength="100"
            :disabled="reportSending"
            :label="t('help_assistant.report_name_label')"
          )
          v-text-field.help-assistant-page__report-email.mb-3(
            v-model="reportEmail"
            type="email"
            variant="outlined"
            density="comfortable"
            hide-details="auto"
            :maxlength="254"
            :disabled="reportSending"
            :label="t('help_assistant.report_email_label')"
          )

        v-textarea.help-assistant-page__report-note(
          v-model="reportNote"
          variant="outlined"
          rows="3"
          auto-grow
          hide-details="auto"
          :maxlength="MAX_REPORT_NOTE_LENGTH"
          :disabled="reportSending"
          :label="t('help_assistant.report_note_label')"
          :placeholder="t('help_assistant.report_note_placeholder')"
        )

        v-alert.mt-3(
          v-if="reportError"
          type="error"
          variant="tonal"
          density="compact"
        ) {{ reportError }}

      v-card-actions.px-5.pb-4
        v-spacer
        v-btn(
          variant="text"
          :disabled="reportSending"
          @click="closeReportDialog"
        ) {{ t('common.action.cancel') }}
        v-btn.help-assistant-page__report-submit(
          color="primary"
          variant="elevated"
          :loading="reportSending"
          :disabled="!canSendReport"
          @click="sendReport"
        ) {{ t('help_assistant.report_send_button') }}
</template>

<style scoped>
.help-assistant-page--chat {
  height: calc(100dvh - var(--v-layout-top, 64px) - var(--v-layout-bottom, 0px));
  display: flex;
  flex-direction: column;
  padding-top: 0;
  padding-bottom: 0;
}

.help-assistant-page__body {
  flex: 1 1 auto;
  min-height: 0;
  overflow-y: auto;
  padding: 16px 0;
}

.help-assistant-page__starters {
  padding-top: 8px;
}

.help-assistant-page__messages {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.help-assistant-page__footer {
  flex: 0 0 auto;
  padding: 12px 0 16px;
  border-top: 1px solid rgba(var(--v-theme-on-surface), 0.1);
}

.help-assistant-page__message {
  display: flex;
}

.help-assistant-page__message--user {
  justify-content: flex-end;
}

.help-assistant-page__message--assistant {
  justify-content: flex-start;
}

.help-assistant-page__bubble {
  padding: 14px 18px;
  border-radius: 12px;
  font-size: 1rem;
  line-height: 1.55;
}

.help-assistant-page__bubble--user {
  max-width: 80%;
  background: rgba(var(--v-theme-primary), 0.14);
  white-space: pre-wrap;
}

.help-assistant-page__bubble--assistant {
  width: 100%;
  background: rgba(var(--v-theme-on-surface), 0.04);
  border: 1px solid rgba(var(--v-theme-on-surface), 0.08);
}

.help-assistant-page__citation-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.help-assistant-page__citation {
  display: inline-flex;
  align-items: center;
  color: rgb(var(--v-theme-primary));
  text-decoration: none;
  font-size: 0.95rem;
  line-height: 1.4;
}

.help-assistant-page__citation:hover {
  text-decoration: underline;
}

.help-assistant-page__report-preview {
  background: rgba(var(--v-theme-on-surface), 0.04);
  border: 1px solid rgba(var(--v-theme-on-surface), 0.12);
  max-height: 260px;
  overflow-y: auto;
}

.help-assistant-page__answer :deep(p:last-child),
.help-assistant-page__answer :deep(ul:last-child),
.help-assistant-page__answer :deep(ol:last-child) {
  margin-bottom: 0;
}

.help-assistant-page__answer :deep(ul),
.help-assistant-page__answer :deep(ol) {
  padding-inline-start: 20px;
  margin-bottom: 8px;
}

.help-assistant-page__answer :deep(p) {
  margin-bottom: 8px;
}

.help-assistant-page__answer :deep(.help-assistant-screenshot) {
  margin: 10px 0 14px;
}

.help-assistant-page__answer :deep(.help-assistant-screenshot img) {
  display: block;
  max-width: 100%;
  max-height: 360px;
  width: auto;
  height: auto;
  border-radius: 8px;
  border: 1px solid rgba(var(--v-theme-on-surface), 0.14);
  cursor: zoom-in;
  background: rgb(var(--v-theme-surface));
}

.help-assistant-page__report-preview :deep(.help-assistant-screenshot) {
  display: none;
}

.help-assistant-page__lightbox-img {
  max-width: 100%;
  max-height: 78vh;
  width: auto;
  height: auto;
  border-radius: 6px;
}
</style>
