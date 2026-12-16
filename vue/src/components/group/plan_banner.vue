<script setup lang="js">
import { computed } from 'vue';
import { useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { differenceInDays, parseISO } from 'date-fns';
import Session from '@/shared/services/session';
import PlausibleService from '@/shared/services/plausible_service';
import SubscriptionService from '@/shared/services/subscription_service';
import NativeBridge from '@/shared/services/native_bridge.mjs';

const { group, showTrial = true } = defineProps({
  group: Object,
  showTrial: { type: Boolean, default: true }
});
const router = useRouter();
const { t } = useI18n();
const isIOS = NativeBridge.isIOS();

const REQUIRED_MEMBERS = 3;

const parentGroup = computed(() => (
  typeof group.parentOrSelf === 'function' ? (group.parentOrSelf() || group) : group
));
const subscription = computed(() => parentGroup.value.subscription);
const isLoggedIn = computed(() => Session.isSignedIn());
const isMember = computed(() => (
  typeof group.membersInclude === 'function' ? group.membersInclude(Session.user()) : false
));
const isAdmin = computed(() => (
  typeof parentGroup.value.adminsInclude === 'function' ? parentGroup.value.adminsInclude(Session.user()) : false
));
const isFree = computed(() => subscription.value?.plan === 'free');
const isTrial = computed(() => subscription.value?.plan === 'trial');
const isDemo = computed(() => subscription.value?.plan === 'demo');
const isPublicDemo = computed(() => Boolean(parentGroup.value.demoGroupPublic));
const isPrivateDemo = computed(() => isDemo.value && !isPublicDemo.value && isLoggedIn.value && isMember.value);
const needsAttention = computed(() => ['past_due', 'on_hold'].includes(subscription.value?.state));
const isDisabled = computed(() => (
  typeof group.isEnabled === 'function' ? !group.isEnabled() : false
));
const trialExtended = computed(() => Boolean(subscription.value?.trial_extended_at));
const showExtendedBanner = computed(() => (
  isTrial.value && !isDisabled.value && trialExtended.value
));
const daysRemaining = computed(() => (
  subscription.value?.expires_at ? Math.max(0, differenceInDays(parseISO(subscription.value.expires_at), new Date()) + 1) : null
));
const isNearingExpiry = computed(() => isDisabled.value || (daysRemaining.value !== null && daysRemaining.value <= 3));
const upgradeUrl = computed(() => SubscriptionService.upgradeUrl(parentGroup.value));
const managementUrl = computed(() => SubscriptionService.managementUrl(parentGroup.value));
const actionUrl = computed(() => (
  needsAttention.value && isAdmin.value ? managementUrl.value : upgradeUrl.value
));
const upgradeLabel = computed(() => (
  needsAttention.value && isAdmin.value
    ? t('subscription_status.manage_subscription')
    : (isNearingExpiry.value ? t('onboarding_card.upgrade_now') : t('onboarding_card.view_plans'))
));
const actionIcon = computed(() => (
  needsAttention.value && isAdmin.value ? 'mdi-credit-card-outline' : 'mdi-rocket'
));
const acceptedMembersCount = computed(() => {
  if (trialExtended.value) { return REQUIRED_MEMBERS; }
  const count = parentGroup.value.acceptedMembershipsCount ??
    Math.max(0, (parentGroup.value.membershipsCount || 0) - (parentGroup.value.pendingMembershipsCount || 0));
  return Math.min(REQUIRED_MEMBERS, count);
});
const membersRemaining = computed(() => Math.max(0, REQUIRED_MEMBERS - acceptedMembersCount.value));
const extendTrialText = computed(() => (
  acceptedMembersCount.value <= 1
    ? t('onboarding_card.extend_trial_initial', { count: membersRemaining.value })
    : t('onboarding_card.extend_trial_remaining', { count: membersRemaining.value }, membersRemaining.value)
));
const alertColor = computed(() => {
  if (isPublicDemo.value || isPrivateDemo.value) { return 'info'; }
  if (isDisabled.value) { return 'warning'; }
  if (showExtendedBanner.value) { return 'success'; }
  return 'info';
});
const visible = computed(() => (
  isPublicDemo.value ||
  isPrivateDemo.value ||
  (Boolean(subscription.value) && isLoggedIn.value && isMember.value && (isDisabled.value || (showTrial && !isIOS && isTrial.value && isAdmin.value)))
));

const startOwnGroup = () => {
  const template = parentGroup.value.demoGroupTemplate || 'unknown';
  PlausibleService.trackEvent('start_trial_click', {
    props: { source: 'public_demo_banner', template }
  });
  PlausibleService.trackEvent('plan_banner_click', {
    props: { action: 'start_trial', banner_type: 'public_demo', template }
  });
  router.push('/try');
};

const trackPlanBannerUpgrade = () => {
  const action = needsAttention.value && isAdmin.value
    ? 'manage_subscription'
    : (isNearingExpiry.value ? 'upgrade_now' : 'view_plans');
  const bannerType = isTrial.value
    ? (isDisabled.value ? 'trial_expired' : (showExtendedBanner.value ? 'trial_extended' : 'trial_active'))
    : (isFree.value ? 'free_ended' : 'subscription_ended');
  PlausibleService.trackEvent('plan_banner_click', {
    props: { action, banner_type: bannerType }
  });
};
</script>

<template lang="pug">
v-alert.plan-banner.my-4(
  v-if="visible"
  variant="tonal"
  :color="alertColor"
  density="compact"
)
  template(v-if="isPublicDemo")
    .d-flex.align-center.justify-space-between.flex-wrap.ga-2
      .pr-1
        .text-title-medium {{ t('templates.public_demo_title') }}
        p.text-body-medium.mt-1.mb-0 {{ t('templates.public_demo_description') }}
      .d-flex.align-center.flex-wrap.ga-2
        v-btn(
          color="primary"
          variant="elevated"
          @click="startOwnGroup"
        )
          span {{ t('templates.start_a_free_trial') }}

  template(v-else-if="isPrivateDemo")
    .text-title-medium {{ t('templates.private_demo_title') }}
    p.text-body-medium.mt-1.mb-0 {{ t('templates.private_demo_description') }}

  template(v-else)
    .d-flex.align-center.justify-space-between.flex-wrap.ga-2
      .d-flex.align-center.flex-wrap.ga-2.pr-1
        template(v-if="isTrial && !isDisabled")
          .text-title-medium(v-if="showExtendedBanner") {{ t('onboarding_card.trial_extended_title') }}
          .text-title-medium(v-else-if="daysRemaining !== null") {{ t('current_plan_button.free_trial', { days: daysRemaining }) }}
          .text-title-medium(v-else) {{ t('onboarding_card.extend_trial_title') }}
        span(v-else-if="isTrial && isDisabled") {{ t('current_plan_button.trial_expired') }}
        span(v-else-if="isFree" v-html="t('current_plan_button.was_gift_expired_or_mistake')")
        span(v-else v-html="t('current_plan_button.subscription_ended')")
      .d-flex.align-center.ga-2
        v-btn.plan-banner__upgrade(
          v-if="!isIOS"
          :color="alertColor"
          :variant="isNearingExpiry ? 'elevated' : 'outlined'"
          :href="actionUrl"
          target="_blank"
          :title="t('current_plan_button.tooltip')"
          @click="trackPlanBannerUpgrade"
        )
          common-icon.mr-1(:name="actionIcon" color="currentColor")
          span {{ upgradeLabel }}

    template(v-if="isTrial && !isDisabled")
      p.text-body-medium.mt-2.mb-0(v-if="showExtendedBanner") {{ t('onboarding_card.trial_extended_description') }}
      p.text-body-medium.mt-2.mb-0(v-else-if="!trialExtended") {{ extendTrialText }}
</template>
