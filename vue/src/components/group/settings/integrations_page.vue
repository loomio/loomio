<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import ChatbotService from '@/shared/services/chatbot_service';

const route = useRoute();
const { t } = useI18n();

const group = computed(() => Records.groups.fuzzyFind(route.params.key));
const canManage = computed(() => Boolean(group.value && group.value.isEnabled() && group.value.adminsInclude(Session.user())));

const isLoading = ref(true);
const addActions = computed(() => (group.value ? ChatbotService.addActions(group.value) : {}));
const chatbots = computed(() => (group.value ? Records.chatbots.find({ groupId: group.value.id }) : []));

watch(() => group.value?.id, async id => {
  if (!id || !canManage.value) {
    isLoading.value = false;
    return;
  }
  EventBus.$emit('currentComponent', {
    page: 'groupPage',
    title: group.value.name,
    group: group.value
  });
  isLoading.value = true;
  try {
    await Records.chatbots.fetch({ params: { group_id: id } });
  } finally {
    isLoading.value = false;
  }
}, { immediate: true });

function chatbotIcon(bot) {
  return ChatbotService.iconForChatbot(bot);
}

function editChatbot(bot) {
  const component = bot.kind === 'webhook' ? 'ChatbotWebhookForm' : 'ChatbotMatrixForm';
  EventBus.$emit('openModal', {
    component,
    props: { chatbot: bot }
  });
}
</script>

<template lang="pug">
.group-settings-integrations.pt-4
  loading(v-if="!group")
  v-alert(v-else-if="!canManage" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-card.chatbot-list(v-else variant="flat")
    v-card-title.px-5.pt-4 {{ t('chatbot.chat_integrations') }}
    v-card-text.px-5
      loading(v-if="isLoading")
      template(v-else)
        v-alert.mb-3(v-if="chatbots.length === 0" type="info" variant="tonal" :icon="false")
          p.mb-0 {{ t('chatbot.no_chat_integrations_yet') }}
        v-list(v-if="chatbots.length > 0")
          v-list-item.chatbot-list__chatbot(v-for="bot in chatbots" :key="bot.id" @click="editChatbot(bot)")
            template(#prepend)
              common-icon.mr-3(:name="chatbotIcon(bot)")
            v-list-item-title {{ bot.name }}
            v-list-item-subtitle {{ bot.kind }} {{ bot.server }} {{ bot.channel }}
        action-menu(:actions="addActions" :name="t('chatbot.new_chat_integration')" menu-icon="mdi-plus" list-item)
    v-card-actions.px-5.pb-4
      help-btn(path="en/user_manual/integrations/chatbots")
</template>
