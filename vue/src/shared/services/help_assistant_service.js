import RestfulClient from '@/shared/record_store/restful_client';

const client = new RestfulClient('help_assistant');

export default new class HelpAssistantService {
  ask({ question, history = [], locale = null, source = 'help', conversationId = null, turnstileToken = null }) {
    const payload = {
      question,
      history,
      locale,
      source
    };
    if (conversationId) payload.conversation_id = conversationId;
    if (turnstileToken) payload.turnstile_token = turnstileToken;
    return client.post('messages', payload);
  }

  report({ reportToken, note = null, name = null, email = null, turnstileToken = null }) {
    const payload = {
      report_token: reportToken,
      note
    };
    if (name) payload.name = name;
    if (email) payload.email = email;
    if (turnstileToken) payload.turnstile_token = turnstileToken;
    return client.post('report', payload);
  }
};
