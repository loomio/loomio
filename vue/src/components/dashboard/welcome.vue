<script setup lang="js">
import { computed, ref } from 'vue';
import { useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import {
  mdiAccountGroup,
  mdiAccountTie,
  mdiBullhornOutline,
  mdiChevronRight,
  mdiCompassOutline,
  mdiHandshakeOutline,
  mdiHomeCityOutline,
  mdiRocketLaunchOutline,
  mdiVoteOutline
} from '@mdi/js';
import AppConfig from '@/shared/services/app_config';
import Flash from '@/shared/services/flash';
import LmoUrlService from '@/shared/services/lmo_url_service';
import PlausibleService from '@/shared/services/plausible_service';
import Records from '@/shared/services/records';

const router = useRouter();
const { t } = useI18n();
const cloningTemplate = ref(null);

const canStartDemo = computed(() => AppConfig.features.app.demos);
const isTrialFlow = computed(() => Boolean(AppConfig.features.app.trials));
const canCreateGroup = computed(() => Boolean(AppConfig.features.app.create_group));
const showCreateCard = computed(() => isTrialFlow.value || canCreateGroup.value);
const createCardTitle = computed(() => t(isTrialFlow.value ? 'dashboard_welcome.trial_title' : 'group_form.start_group_heading'));
const createCardCta = computed(() => t(isTrialFlow.value ? 'dashboard_welcome.trial_cta' : 'group_form.start_group_heading'));
const welcomeSubtitle = computed(() => (
  isTrialFlow.value ? t('dashboard_welcome.subtitle') : t('group_form.new_group_explainer')
));
const preferredTemplate = (() => {
  try {
    return sessionStorage.getItem('demo_onboarding_template');
  } catch (_) {
    return null;
  }
})();

const demoMarkets = computed(() => {
  const all = [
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
  ];
  if (!preferredTemplate) { return all; }
  return [...all].sort((a, b) => (a.key === preferredTemplate ? -1 : (b.key === preferredTemplate ? 1 : 0)));
});

function startGroupOrTrial() {
  try { sessionStorage.removeItem('demo_onboarding_template'); } catch (_) {}
  PlausibleService.trackEvent('start_trial_click', {
    props: { source: 'dashboard_welcome', flow: isTrialFlow.value ? 'trial' : 'create_group' }
  });
  router.push(isTrialFlow.value ? '/try' : '/g/new');
}

function startDemo(template) {
  cloningTemplate.value = template;
  PlausibleService.trackEvent('start_demo', { props: { template } });
  Flash.wait('templates.generating_demo');
  Records.post({ path: 'demos/clone', params: { template } })
    .then(data => {
      try { sessionStorage.removeItem('demo_onboarding_template'); } catch (_) {}
      Flash.success('templates.demo_created');
      router.push(LmoUrlService.route({ model: Records.groups.find(data.groups[0].id) }));
    })
    .catch(error => Flash.serverError(error))
    .finally(() => { cloningTemplate.value = null; });
}
</script>

<template lang="pug">
.dashboard-welcome.py-6
  h1.text-headline-large.mb-2 {{ t('dashboard_welcome.title') }}
  p.text-body-large.text-medium-emphasis.mb-6 {{ welcomeSubtitle }}

  v-row(dense)
    v-col(v-if="showCreateCard" cols="12" :md="canStartDemo ? 5 : 12")
      v-card.h-100.d-flex.flex-column.pa-6(variant="outlined" rounded="lg")
        .mb-3
          v-icon(color="primary" size="32" :icon="mdiRocketLaunchOutline")
        h2.text-title-large.mb-2 {{ createCardTitle }}
        p.text-body-medium.text-medium-emphasis.mb-6 {{ t('dashboard_welcome.trial_body') }}
        v-spacer
        v-btn(color="primary" variant="elevated" size="large" block @click="startGroupOrTrial")
          | {{ createCardCta }}

    v-col(v-if="canStartDemo" cols="12" :md="showCreateCard ? 7 : 12")
      v-card.h-100.pa-6(variant="outlined" rounded="lg")
        .mb-3
          v-icon(color="primary" size="32" :icon="mdiCompassOutline")
        h2.text-title-large.mb-2 {{ t('dashboard_welcome.demo_title') }}
        p.text-body-medium.text-medium-emphasis.mb-4 {{ t('dashboard_welcome.demo_body') }}
        v-list.pa-0(lines="two" bg-color="transparent")
          v-list-item.mb-2.rounded-lg.border(
            v-for="market in demoMarkets"
            :key="market.key"
            :class="{ 'border-primary': market.key === preferredTemplate }"
            :prepend-icon="market.icon"
            :title="market.title"
            :subtitle="market.subtitle"
            :disabled="Boolean(cloningTemplate)"
            @click="startDemo(market.key)"
          )
            template(v-slot:append)
              v-progress-circular(v-if="cloningTemplate === market.key" indeterminate size="20" width="2" color="primary")
              v-icon(v-else :icon="mdiChevronRight")
</template>
