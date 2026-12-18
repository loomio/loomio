<script setup lang="js">
import { ref, computed, onUnmounted, watch } from 'vue';
import { useRoute } from 'vue-router';
import { useI18n } from 'vue-i18n';

import Records from '@/shared/services/records';
import EventBus from '@/shared/services/event_bus';
import RecordLoader from '@/shared/services/record_loader';

const { embedded } = defineProps({
  embedded: { type: Boolean, default: false }
});

const route = useRoute();
const { t } = useI18n();
const loader = ref({});
const topics = computed(() =>
  Records.topics.collection.chain()
    .find({groupId: null, discardedAt: null})
    .simplesort('lastActivityAt', true)
    .data()
);

function init() {
  loader.value = new RecordLoader({
    collection: 'topics',
    params: { direct: 1 }
  });
  loader.value.fetchRecords();
}

function titleVisible(visible) {
  EventBus.$emit('content-title-visible', visible);
}

EventBus.$emit('content-title-visible', false);
EventBus.$on('signedIn', init);
onUnmounted(() => EventBus.$off('signedIn', init));

watch(() => route.query, init);

init();
</script>

<template lang="pug">
component(:is="embedded ? 'div' : 'v-main'")
  component(:is="embedded ? 'div' : 'v-container'" :class="embedded ? 'topics-page pt-2' : 'topics-page max-width-1024 px-2 px-sm-4'")
    template(v-if="!embedded")
      h1.text-headline-large.my-4(tabindex="-1" v-intersect="{handler: titleVisible}") {{ t('dashboard_page.dashboard') }}
      dashboard-cards
    .d-flex.justify-end.pb-3
      v-menu
        template(v-slot:activator="{ props }")
          v-btn.topics-page__new-topic-button(v-bind="props" color="primary")
            span {{ t('discussion_form.blank') }}
            common-icon(name="mdi-menu-down")
        v-list
          v-list-item.topics-page__new-discussion-button(to="/discussion_templates/")
            v-list-item-title {{ t('discussions_panel.new_discussion') }}
          v-list-item.topics-page__new-poll-button(to="/p/new")
            v-list-item-title {{ t('polls_panel.new_poll') }}

    v-card.mb-3.dashboard-page__loading(v-if='loader.loading && topics.length == 0' aria-hidden='true')
      v-list(lines="two")
        loading-content(:lineCount='2' v-for='(item, index) in [1,2,3]' :key='index' )
    div(v-else)
      section.topics-page__loaded
        v-alert.mb-3(v-if='topics.length == 0' type="info" variant="tonal")
          div {{ t('threads_page.no_direct_discussions_title') }}
          div.text-body-medium.mt-2 {{ t('threads_page.no_direct_discussions_helptext') }}
        .topics-page__collections(v-else)
          v-card.mb-3.topic-preview-collection__container
            topic-preview-list(
              :topics="topics"
              :total="loader.total || topics.length"
              :filter-params="{ direct: 1 }"
              :scope-label="t('batch_topics.direct_threads')"
              @refresh="init"
            )

      .d-flex.align-center.justify-center(v-if='topics.length > 0')
        div
          p.text-center.text-medium-emphasis {{ t('members_panel.topics_loaded_of_total', { loaded: topics.length, total: loader.total }) }}
          v-btn(variant="tonal" color="primary" v-if="!loader.exhausted" @click="loader.fetchRecords()", :loading="loader.loading") {{ t('common.action.load_more') }}
</template>
