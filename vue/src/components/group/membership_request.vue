<script setup lang="js">
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import LmoUrlService from '@/shared/services/lmo_url_service';

const props = defineProps({
  request: { type: Object, required: true },
  selectable: { type: Boolean, default: false },
  selected: { type: Boolean, default: false },
  selectionMode: { type: Boolean, default: false }
});

const emit = defineEmits(['toggle']);
const { t } = useI18n();

const actor = computed(() => props.request.actor());
const profileUrl = computed(() => {
  if (!props.request.byExistingUser() || !actor.value?.username) { return null; }
  return LmoUrlService.route({ model: actor.value });
});

function onToggle(event) {
  if (!props.selectable) { return; }
  emit('toggle', event);
}
</script>

<template lang="pug">
v-list-item.batch-row.membership-request(
  :link="selectable ? true : undefined"
  :class="{ 'membership-request--selectable': selectable, 'batch-row--selected': selected, 'batch-row--selecting': selectionMode && selectable }"
  @click="onToggle($event)"
)
  template(v-slot:prepend)
    batch-row-toggle(
      v-if="selectable"
      prefix="membership-request"
      :selected="selected"
      :selection-mode="selectionMode"
      :label="t('batch_requests.select_request')"
      @toggle="onToggle($event)"
    )
      user-avatar(:user="actor" :size="36" no-link)
    user-avatar(v-else :user="actor" :size="36")

  v-list-item-title.membership-request__name
    router-link.text-high-emphasis.text-decoration-none(
      v-if="profileUrl && !selectionMode"
      :to="profileUrl"
      @click.stop
    ) {{ actor.name }}
    span(v-else) {{ actor.name }}
    span.text-medium-emphasis(v-if="request.requestorEmail || request.email")
      space
      | &lt;{{ request.requestorEmail || request.email }}&gt;
    span.text-body-small.text-medium-emphasis(v-if="request.isPending()")
      space
      mid-dot
      time-ago(:date="request.createdAt")
    span.membership-request__response.text-body-small.text-medium-emphasis(v-else)
      space
      span {{ t('membership_requests_page.previous_request_response', { response: request.formattedResponse(), responder: request.responder().name }) }}
      mid-dot
      time-ago(:date="request.responseAt()")

  p.membership-request__introduction.text-body-medium.text-medium-emphasis.mt-1.mb-0(v-if="request.introduction")
    | {{ request.introduction }}
  p.membership-request__decline-reason.text-body-small.text-medium-emphasis.mt-2.mb-0(v-if="request.declineReason")
    | {{ request.declineReason }}
</template>

<style>
.membership-request {
  padding-top: 12px !important;
  padding-bottom: 12px !important;
}

.membership-request--selectable {
  cursor: pointer;
}

.membership-request__introduction {
  white-space: pre-wrap;
  word-break: break-word;
}
</style>
