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
v-list-item.membership-request(
  :link="selectable ? true : undefined"
  :class="{ 'membership-request--selectable': selectable, 'membership-request--selected': selected, 'membership-request--selecting': selectionMode && selectable }"
  @click="onToggle($event)"
)
  template(v-slot:prepend)
    .membership-request__prepend(
      v-if="selectable"
      role="button"
      tabindex="0"
      :aria-label="t('batch_requests.select_request')"
      :aria-pressed="selected"
      @click.prevent.stop="onToggle($event)"
      @keydown.enter.prevent.stop="onToggle($event)"
      @keydown.space.prevent.stop="onToggle($event)"
    )
      v-checkbox-btn.membership-request__checkbox(
        v-if="selectionMode"
        inline
        density="comfortable"
        :model-value="selected"
        readonly
        tabindex="-1"
      )
      template(v-else)
        .membership-request__avatar-wrap
          user-avatar(:user="actor" :size="36" no-link)
        .membership-request__hover-check(aria-hidden="true")
          v-checkbox-btn(inline density="comfortable" :model-value="false" readonly tabindex="-1")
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
  border-bottom: 1px solid rgba(var(--v-border-color), 0.08);
  padding-top: 12px !important;
  padding-bottom: 12px !important;
}

.membership-request:last-child {
  border-bottom: none;
}

.membership-request .v-list-item__prepend {
  align-self: flex-start;
  padding-top: 2px;
}

.membership-request .v-list-item__prepend > .v-list-item__spacer {
  width: 16px;
}

.membership-request--selectable {
  cursor: pointer;
}

.membership-request--selected {
  background-color: rgba(var(--v-theme-primary), 0.08);
}

.membership-request--selecting a {
  pointer-events: none;
}

.membership-request__introduction {
  white-space: pre-wrap;
  word-break: break-word;
}

.membership-request__prepend {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  cursor: pointer;
}

.membership-request__hover-check {
  display: none;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

@media (hover: hover) {
  .membership-request--selectable:hover .membership-request__avatar-wrap,
  .membership-request__prepend:hover .membership-request__avatar-wrap,
  .membership-request__prepend:focus-visible .membership-request__avatar-wrap {
    display: none;
  }

  .membership-request--selectable:hover .membership-request__hover-check,
  .membership-request__prepend:hover .membership-request__hover-check,
  .membership-request__prepend:focus-visible .membership-request__hover-check {
    display: flex;
  }
}

@media (max-width: 599.98px) {
  .membership-request {
    padding-inline: 12px !important;
  }

  .membership-request .v-list-item__prepend > .v-list-item__spacer {
    width: 12px;
  }
}
</style>
