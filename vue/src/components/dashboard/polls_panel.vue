<script setup lang="js">
import { computed } from 'vue';
import { usePendingPolls } from '@/composables/usePendingPolls';

const { loadPendingPolls, findPendingPolls } = usePendingPolls();
const votePolls = computed(() => findPendingPolls());

loadPendingPolls();
</script>

<template lang="pug">
.polls-panel(v-if="votePolls.length")
  v-card.mb-2(variant="flat")
    poll-preview-list(
      :polls="votePolls"
      :total="votePolls.length"
      :display-group-name="true"
      :full-name="true"
      @refresh="loadPendingPolls"
    )
      template(v-slot:subheader)
        v-list-subheader(v-t="'dashboard_page.polls_to_vote_on'")
</template>
