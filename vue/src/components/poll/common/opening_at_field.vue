<script setup lang="js">
import { computed, onMounted, ref, watch } from 'vue';
import { useI18n } from 'vue-i18n';
import { addDays, format, formatDistance, isValid, parse, startOfDay, startOfHour } from 'date-fns';
import { hoursOfDay, timeFormat } from '@/shared/helpers/format_time';
import { mdiClockOutline } from '@mdi/js';

const { t, locale } = useI18n();

const { poll, disabled = false } = defineProps({
  poll: Object,
  disabled: {
    type: Boolean,
    default: false
  }
});

const defaultOpeningAt = poll.openingAt || startOfHour(addDays(new Date(), 1));
const openingHour = ref(format(defaultOpeningAt, 'HH:mm'));
const openingDate = ref(defaultOpeningAt);
const times = hoursOfDay();
const dateToday = startOfDay(new Date());

function updateOpeningAt() {
  if (disabled || !isValid(openingDate.value)) return;
  const date = parse(`${format(openingDate.value, 'yyyy-MM-dd')} ${openingHour.value}`, 'yyyy-MM-dd HH:mm', new Date());
  if (isValid(date)) {
    poll.openingAt = date;
  }
}

const twelvehour = computed(() => timeFormat() !== 'HH:mm');

function shortTimeZone(date) {
  try {
    const parts = new Intl.DateTimeFormat(locale.value || undefined, { timeZoneName: 'short' }).formatToParts(date || new Date());
    return parts.find(p => p.type === 'timeZoneName')?.value || null;
  } catch (_error) {
    return null;
  }
}

const openingAtHint = computed(() => {
  const parts = [];
  const validDate = isValid(poll.openingAt) ? poll.openingAt : null;
  if (twelvehour.value && validDate) {
    parts.push(format(validDate, timeFormat()));
  }
  const tz = shortTimeZone(validDate);
  if (tz) { parts.push(tz); }
  return parts.join(' · ') || null;
});

const label = computed(() => {
  if (!isValid(poll.openingAt)) return '';
  return formatDistance(poll.openingAt, new Date(), { addSuffix: true });
});

onMounted(updateOpeningAt);
watch([openingDate, openingHour], updateOpeningAt);
</script>

<template lang="pug">
.poll-common-opening-at-field
  .poll-common-opening-at-field__inputs(style="display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 8px")
    v-date-input(
      v-model="openingDate"
      :prepend-icon="null"
      prepend-inner-icon="$calendar"
      input-format="yyyy-mm-dd"
      :label="t('poll_common_opening_at_field.opening_date')"
      :hint="label ? t('common.opening_in', { time: label }) : ''"
      :error-messages="poll.errors.openingAt"
      :min="dateToday"
      :disabled="disabled"
      persistent-hint
      hide-header
    )
    v-select.poll-common-opening-at-field__timepicker(
      :prepend-inner-icon="mdiClockOutline"
      v-model="openingHour"
      :label="t('poll_common_opening_at_field.opening_hour')"
      :items="times"
      :hint="openingAtHint"
      :persistent-hint="Boolean(openingAtHint)"
      :disabled="disabled"
    )
</template>
