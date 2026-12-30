import { reactive } from 'vue';
import Session from '@/shared/services/session';

function currentOwnerKey() {
  if (!Session.isSignedIn()) return 'anonymous';
  return `user:${Session.userId ?? Session.user()?.id ?? 'signed-in'}`;
}

export const helpAssistantState = reactive({
  ownerKey: null,
  messages: [],
  draft: '',
  errorMessage: '',
  turnstileVerified: false
});

export function syncHelpAssistantOwner() {
  const owner = currentOwnerKey();
  if (helpAssistantState.ownerKey !== owner) {
    helpAssistantState.ownerKey = owner;
    helpAssistantState.messages = [];
    helpAssistantState.draft = '';
    helpAssistantState.errorMessage = '';
    helpAssistantState.turnstileVerified = false;
  }
}

export function clearHelpAssistantConversation() {
  helpAssistantState.messages = [];
  helpAssistantState.draft = '';
  helpAssistantState.errorMessage = '';
}
