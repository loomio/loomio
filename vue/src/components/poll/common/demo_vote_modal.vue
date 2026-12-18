<script setup lang="js">
import { computed, onMounted, ref } from 'vue';
import { useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { mdiCheckCircleOutline } from '@mdi/js';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import LmoUrlService from '@/shared/services/lmo_url_service';
import PlausibleService from '@/shared/services/plausible_service';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';

const { poll } = defineProps({
  poll: { type: Object, required: true }
});

const router = useRouter();
const { t } = useI18n();
const cloning = ref(false);

const group = computed(() => poll.group());
const groupName = computed(() => group.value?.name || '');
const templateKey = computed(() => {
  const raw = group.value?.demoGroupTemplate || 'boards';
  return raw === 'member-orgs' ? 'member_orgs' : raw;
});
const isSignedIn = computed(() => Session.isSignedIn());

onMounted(() => {
  PlausibleService.trackEvent('demo_vote_modal', {
    props: { template: templateKey.value, signed_in: String(isSignedIn.value) }
  });
});

function saveDemoIntent() {
  try {
    sessionStorage.setItem('demo_onboarding_template', templateKey.value);
    sessionStorage.setItem('demo_onboarding_redirect', 'dashboard');
  } catch (_) {}
}

function openSignUp() {
  saveDemoIntent();
  PlausibleService.trackEvent('demo_modal_cta', {
    props: { template: templateKey.value, signed_in: 'false' }
  });
  PlausibleService.trackEvent('start_trial_click', {
    props: { source: 'demo_vote_modal', template: templateKey.value }
  });
  EventBus.$emit('openModal', { component: 'AuthModal', props: { preventClose: false, initialAuthForm: 'signUp' } });
}

function startPrivateCopy() {
  cloning.value = true;
  PlausibleService.trackEvent('demo_modal_cta', {
    props: { template: templateKey.value, signed_in: 'true' }
  });
  PlausibleService.trackEvent('start_demo', { props: { template: templateKey.value } });
  Flash.wait('templates.generating_demo');
  Records.post({ path: 'demos/clone', params: { template: templateKey.value } })
    .then(data => {
      EventBus.$emit('closeModal');
      Flash.success('templates.demo_created');
      router.push(LmoUrlService.route({ model: Records.groups.find(data.groups[0].id) }));
    })
    .catch(error => Flash.serverError(error))
    .finally(() => { cloning.value = false; });
}
</script>

<template lang="pug">
v-card.demo-vote-modal(:title="t('demo_vote_modal.title')")
  template(v-slot:prepend)
    v-icon(color="success" size="28" :icon="mdiCheckCircleOutline")
  template(v-slot:append)
    dismiss-modal-button
  v-card-text.pt-2
    p.text-body-medium.mb-0(v-if="!isSignedIn")
      | {{ t('demo_vote_modal.signed_out_body', { groupName }) }}
    p.text-body-medium.mb-0(v-else)
      | {{ t('demo_vote_modal.signed_in_body', { groupName }) }}
  v-card-actions.px-6.pb-5.pt-4
    v-spacer
    v-btn(v-if="!isSignedIn" color="primary" variant="elevated" @click="openSignUp")
      | {{ t('demo_vote_modal.start_trial') }}
    v-btn(v-else color="primary" variant="elevated" :loading="cloning" @click="startPrivateCopy")
      | {{ t('demo_vote_modal.open_private_copy') }}
</template>
