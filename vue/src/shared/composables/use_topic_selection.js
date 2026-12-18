import { useBatchSelection } from './use_batch_selection';

export function useTopicSelection({ topics, total, filterParams, scopeKey }) {
  const selection = useBatchSelection({
    items: topics,
    total,
    filterParams,
    scopeKey,
    idParamKey: 'topic_ids',
    excludedParamKey: 'excluded_topic_ids'
  });

  return {
    ...selection,
    selectedPageTopics: selection.selectedPageItems
  };
}
