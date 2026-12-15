<script setup>
import { computed } from 'vue';
import { useI18n } from 'vue-i18n';
import { addDays, format } from 'date-fns';
import { utcToZonedTime } from 'date-fns-tz';
import { exact } from '@/shared/helpers/format_time';

const { poll } = defineProps({ poll: { type: Object, required: true } });
const { t } = useI18n();
const dates = computed(() => {
  const start = format(utcToZonedTime(poll.eventStartsAt, poll.timeZone), 'yyyy-MM-dd');
  const end = format(addDays(utcToZonedTime(poll.eventEndsAt, poll.timeZone), -1), 'yyyy-MM-dd');
  return start === end ? start : `${start} – ${end}`;
});
</script>

<template lang="pug">
.poll-event-details.mb-4
  v-alert.mb-2(v-if="poll.eventCancelledAt" type="info" variant="tonal") {{ t('calendar.cancelled') }}
  p(v-if="poll.eventAllDay")
    strong {{ dates }}
    |  · {{ t('calendar.all_day') }}
  p(v-else)
    strong {{ exact(poll.eventStartsAt) }}
    |  – {{ exact(poll.eventEndsAt) }}
  p(v-if="poll.eventLocation") {{ poll.eventLocation }}
  p.text-body-small.text-medium-emphasis {{ t('calendar.attendance_hint') }}
</template>
