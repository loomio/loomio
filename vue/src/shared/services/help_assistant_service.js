import RestfulClient from '@/shared/record_store/restful_client';

const client = new RestfulClient('help_assistant');

export default new class HelpAssistantService {
  ask({ question, history = [], locale = null, source = 'help' }) {
    return client.post('messages', {
      question,
      history,
      locale,
      source
    });
  }

  report({ reportToken, note = null }) {
    return client.post('report', {
      report_token: reportToken,
      note
    });
  }
};
