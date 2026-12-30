<script setup lang="js">
import { computed, ref } from 'vue';
import { useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import {
  mdiAccountGroup,
  mdiAccountTie,
  mdiBullhornOutline,
  mdiHandshakeOutline,
  mdiHomeCityOutline,
  mdiVoteOutline
} from '@mdi/js';
import { manualUrl } from '@/shared/helpers/manual_url';

import AppConfig from '@/shared/services/app_config';
import Flash from '@/shared/services/flash';
import Records from '@/shared/services/records';
import PlausibleService from '@/shared/services/plausible_service';
import LmoUrlService from '@/shared/services/lmo_url_service';
import Session from '@/shared/services/session';
import SidebarGettingStarted from '@/components/sidebar/getting_started.vue';

const router = useRouter();
const { t, locale } = useI18n();

const demoDialogOpen = ref(false);
const cloningTemplate = ref(null);

const urlFor = (model, action, params) => LmoUrlService.route({model, action, params});

const canStartDemo = computed(() => AppConfig.features.app.demos);
const showExploreGroups = computed(() => AppConfig.features.app.explore_public_groups);
const showHelp = computed(() => AppConfig.features.app.help_link);
const showAiHelp = computed(() => (
  AppConfig.features.app.ai_help &&
  (Session.isSignedIn() || AppConfig.features.app.public_ai_help)
));
const showContact = computed(() => AppConfig.features.app.show_contact);

const demoMarkets = computed(() => [
  {
    key: 'boards',
    icon: mdiAccountTie,
    title: t('templates.demo_markets.boards_title'),
    subtitle: t('templates.demo_markets.boards_subtitle')
  },
  {
    key: 'member_orgs',
    icon: mdiAccountGroup,
    title: t('templates.demo_markets.member_orgs_title'),
    subtitle: t('templates.demo_markets.member_orgs_subtitle')
  },
  {
    key: 'unions',
    icon: mdiBullhornOutline,
    title: t('templates.demo_markets.unions_title'),
    subtitle: t('templates.demo_markets.unions_subtitle')
  },
  {
    key: 'parties',
    icon: mdiVoteOutline,
    title: t('templates.demo_markets.parties_title'),
    subtitle: t('templates.demo_markets.parties_subtitle')
  },
  {
    key: 'cooperatives',
    icon: mdiHandshakeOutline,
    title: t('templates.demo_markets.cooperatives_title'),
    subtitle: t('templates.demo_markets.cooperatives_subtitle')
  },
  {
    key: 'housing',
    icon: mdiHomeCityOutline,
    title: t('templates.demo_markets.housing_title'),
    subtitle: t('templates.demo_markets.housing_subtitle')
  }
]);

const helpURL = computed(() => {
  if (AppConfig.userManual?.url) { return AppConfig.userManual.url; }

  const url = new URL(manualUrl('user_manual/overview', locale.value));
  url.searchParams.set('utm_source', new URL(AppConfig.baseUrl).host);
  return url.href;
});

const openDemoPicker = () => {
  PlausibleService.trackEvent('demo_picker_open', { props: { source: 'sidebar_help' } });
  demoDialogOpen.value = true;
};

const closeDemoPicker = () => {
  demoDialogOpen.value = false;
};

const startDemo = (template) => {
  cloningTemplate.value = template;
  PlausibleService.trackEvent('start_demo', { props: { template } });
  Flash.wait('templates.generating_demo');
  Records.post({ path: 'demos/clone', params: { template } }).then(data => {
    demoDialogOpen.value = false;
    Flash.success('templates.demo_created');
    router.push(urlFor(Records.groups.find(data.groups[0].id)));
  }).catch(error => Flash.serverError(error))
    .finally(() => { cloningTemplate.value = null; });
};
</script>

<template lang="pug">

v-list(nav lines="two")
  sidebar-getting-started
  v-list-item(to="/explore" v-if="showExploreGroups" :title="t('sidebar.find_a_group')")
    template(v-slot:append)
      common-icon(name="mdi-map-search")
  v-list-item.sidebar-start-demo(v-if="canStartDemo" @click="openDemoPicker" lines="two" :title="t('templates.start_a_demo')" :subtitle="t('templates.play_with_an_example_group')")
    template(v-slot:append)
      common-icon(name="mdi-car-convertible")
  v-list-item(v-if="showHelp", :href="helpURL" target="_blank" lines="two" :title="AppConfig.userManual?.title || t('common.user_manual')" :subtitle="AppConfig.userManual?.subtitle || t('sidebar.a_detailed_guide_to_loomio')")
    template(v-slot:append)
      common-icon(name="mdi-book-open-page-variant")
  v-list-item.sidebar-ai-help(
    v-if="showAiHelp"
    :to="{ path: '/help', query: { source: 'sidebar' } }"
    lines="two"
    :title="t('help_assistant.sidebar_title')"
    :subtitle="t('help_assistant.sidebar_subtitle')"
  )
    template(v-slot:append)
      common-icon(name="mdi-robot-outline")
  v-list-item(v-if="showContact" @click="$router.push('/contact')" lines="two" :title="t('user_dropdown.contact_support')" :subtitle="t('sidebar.talk_to_the_loomio_team')")
    template(v-slot:append)
      common-icon(name="mdi-face-agent")

v-dialog(v-model="demoDialogOpen" max-width="560")
  v-card(:title="t('templates.choose_demo_title')")
    template(v-slot:append)
      dismiss-modal-button(:close="closeDemoPicker")
    v-card-text.pt-0
      p.text-medium-emphasis.mb-4 {{ t('templates.choose_demo_subtitle') }}
      v-list.pa-0(lines="two")
        v-list-item.mb-2.rounded.border(
          v-for="market in demoMarkets"
          :key="market.key"
          :disabled="Boolean(cloningTemplate)"
          :title="market.title"
          :subtitle="market.subtitle"
          @click="startDemo(market.key)"
        )
          template(v-slot:prepend)
            v-icon(:icon="market.icon")
          template(v-slot:append)
            v-progress-circular(v-if="cloningTemplate === market.key" indeterminate size="20" width="2")
            common-icon(v-else name="mdi-chevron-right")

</template>
