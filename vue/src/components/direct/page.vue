<script setup lang="js">
import { onMounted } from 'vue';
import { useI18n } from 'vue-i18n';
import EventBus from '@/shared/services/event_bus';
import GroupsFilterMenu from '@/components/dashboard/groups_filter_menu.vue';
import DirectCards from '@/components/direct/cards.vue';

const { t } = useI18n();

function titleVisible(visible) {
  EventBus.$emit('content-title-visible', visible);
}

onMounted(() => {
  EventBus.$emit('content-title-visible', false);
  EventBus.$emit('currentComponent', {
    titleKey: 'dashboard_cards.direct',
    page: 'directPage',
    group: null
  });
});
</script>

<template lang="pug">
v-main
  v-container.direct-page.max-width-1024.px-2.px-sm-4
    .my-4
      groups-filter-menu(:is-direct="true")
        h1.text-headline-large(tabindex="-1" v-intersect="{handler: titleVisible}") {{ t('dashboard_cards.direct') }}
    direct-cards

    .direct-page__panel
      router-view
</template>

<style scoped>
.direct-page__panel {
  min-height: calc(100vh - 160px);
}
</style>
