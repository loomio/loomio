<script setup lang="js">
import { useI18n } from 'vue-i18n';
import Records from '@/shared/services/records';
import { urlForSearchResult } from '@/shared/helpers/search_result_url.mjs';
import { searchHighlightParts } from '@/shared/helpers/search_highlight.mjs';

const { results, emptyText, showAuthor } = defineProps({
  results: {
    type: Array,
    required: true
  },
  emptyText: {
    type: String,
    default: null
  },
  showAuthor: {
    type: Boolean,
    default: true
  }
});

const { t } = useI18n();
const userById = id => Records.users.find(id);
const pollById = id => Records.polls.find(id);
const groupById = id => Records.groups.find(id);
const iconForType = type => {
  if (type === 'Comment') return 'mdi-comment-text-outline';
  if (type === 'Stance') return 'mdi-vote-outline';
  return 'mdi-forum-outline';
};
</script>

<template lang="pug">
v-list.search-results-list(lines="two")
  v-list-item(v-if="emptyText && results.length === 0")
    v-list-item-title {{ emptyText }}
  v-list-item(v-for="result in results" :key="result.id" :to="urlForSearchResult(result)")
    template(v-slot:prepend)
      .search-results-list__prepend
        poll-common-icon-panel(v-if="['Outcome', 'Poll'].includes(result.searchable_type)" :poll="pollById(result.poll_id)" show-my-stance :size="36")
        user-avatar(v-else-if="showAuthor" :user="userById(result.author_id)" :size="36")
        common-icon.text-medium-emphasis(v-else :name="iconForType(result.searchable_type)" :size="24")
    template(v-if="!showAuthor")
      v-list-item-title.d-flex.align-center.text-truncate
        span.font-weight-medium {{ result.searchable_type }}
        mid-dot
        span.text-truncate {{ result.poll_title || result.discussion_title }}
        tags-display.ml-1(:tags="result.tags" size="x-small" :group="groupById(result.group_id)")
        mid-dot
        time-ago.text-medium-emphasis.search-results-list__time(:date="result.authored_at")
      v-list-item-subtitle.text--primary(v-if="result.highlight")
        template(v-for="(part, idx) in searchHighlightParts(result.highlight)" :key="idx")
          b(v-if="part.bold") {{ part.text }}
          template(v-else) {{ part.text }}
      v-list-item-subtitle {{ result.group_name || t('discussion.direct') }}
    template(v-else)
      v-list-item-title.d-flex
        span.text-truncate {{ result.poll_title || result.discussion_title }}
        tags-display.ml-1(:tags="result.tags" size="x-small" :group="groupById(result.group_id)")
        v-spacer
        time-ago.text-medium-emphasis.search-results-list__time(:date="result.authored_at")
      v-list-item-subtitle.text--primary(v-if="result.highlight")
        template(v-for="(part, idx) in searchHighlightParts(result.highlight)" :key="idx")
          b(v-if="part.bold") {{ part.text }}
          template(v-else) {{ part.text }}
      v-list-item-subtitle
        span {{ result.searchable_type }}
        mid-dot
        span {{ result.author_name }}
        mid-dot
        span {{ result.group_name || t('discussion.direct') }}
</template>

<style>
.search-results-list__prepend {
  width: 40px;
  height: 40px;
  margin-right: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.search-results-list__time {
  font-size: 0.875rem;
  flex-shrink: 0;
}
</style>
