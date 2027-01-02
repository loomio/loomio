import { reactive } from 'vue';
import Session from '@/shared/services/session';

function currentOwnerKey() {
  if (!Session.isSignedIn()) return 'anonymous';
  return `user:${Session.userId ?? Session.user()?.id ?? 'signed-in'}`;
}

function generateConversationId() {
  if (typeof globalThis.crypto?.randomUUID === 'function') {
    return globalThis.crypto.randomUUID();
  }
  return `conv-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 10)}`;
}

export const helpAssistantState = reactive({
  ownerKey: null,
  conversationId: generateConversationId(),
  messages: [],
  draft: '',
  errorMessage: '',
  turnstileVerified: false
});

export function syncHelpAssistantOwner() {
  const owner = currentOwnerKey();
  if (helpAssistantState.ownerKey !== owner) {
    helpAssistantState.ownerKey = owner;
    helpAssistantState.conversationId = generateConversationId();
    helpAssistantState.messages = [];
    helpAssistantState.draft = '';
    helpAssistantState.errorMessage = '';
    helpAssistantState.turnstileVerified = false;
  }
}

export function clearHelpAssistantConversation() {
  helpAssistantState.conversationId = generateConversationId();
  helpAssistantState.messages = [];
  helpAssistantState.draft = '';
  helpAssistantState.errorMessage = '';
}
