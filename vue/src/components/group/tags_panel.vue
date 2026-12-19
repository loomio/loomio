<script lang="js">
import AppConfig from '@/shared/services/app_config';
import Records from '@/shared/services/records';
import RecordLoader from '@/shared/services/record_loader';
import EventBus from '@/shared/services/event_bus';
import Session from '@/shared/services/session';

export default
{
  data() {
    return {
      group: null,
      topicsLoader: null
    };
  },

  created() {
    this.init();
  },

  watch: {
    '$route.params.tag': 'init'
  },

  methods: {
    init() {
      this.group = Records.groups.find(this.$route.params.key);

      this.topicsLoader = new RecordLoader({
        collection: 'topics',
        params: {
          filter: 'all',
          tags: this.$route.params.tag,
          group_id: this.group.id
        }
      });

      this.topicsLoader.fetchRecords();
    }
  },

  computed: {
    topics() {
      return Records.topics.collection.chain().
        find({groupId: {$in: this.group.selfAndSubgroupIds()}, discardedAt: null}).
        find({tags: {$contains: this.$route.params.tag}}).
        simplesort('lastActivityAt', true).data();
    },

    batchFilterParams() {
      if (!this.group) { return null; }
      return {
        filter: 'all',
        tags: this.$route.params.tag,
        group_id: this.group.id
      };
    }
  }
};

</script>

<template lang="pug">
.tags-panel
  v-card.my-4.pa-2(variant="flat")
    tags-display(:tags="group.tagNames()" :group="group" :selected="$route.params.tag")
  loading(v-if="!group")
  div(v-if="group")
    v-card.mb-4(variant="flat")
      div(v-if="topicsLoader.status == 403")
        p.pa-4.text-center(v-t="'error_page.forbidden'")
      div(v-else)
        .discussions-panel__list.topic-preview-collection__container(
          v-if="topics.length"
        )
          topic-preview-list(
            :topics="topics"
            :total="topicsLoader.total || topics.length"
            :group-page="true"
            :group="group"
            :filter-params="batchFilterParams"
            :scope-label="$t('batch_topics.matching_threads_in_group', { name: group.name })"
            @refresh="init"
          )
          .d-flex.justify-center
            .d-flex.flex-column.align-center
              .text-medium-emphasis {{topics.length}} / {{topicsLoader.total}}
              v-btn.my-2(
                variant="tonal"
                color='primary'
                v-if="topics.length < topicsLoader.total && !topicsLoader.exhausted"
                :loading="topicsLoader.loading"
                @click="topicsLoader.fetchRecords()"
              )
                span(v-t="'common.action.load_more'")
        p.pa-4.text-center(
          v-if='topics.length == 0 && !topicsLoader.loading'
          v-t="'common.no_results_found'"
        )
      loading(v-if="topicsLoader.loading")

</template>
