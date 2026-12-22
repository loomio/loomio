<script lang="js">
import AppConfig from '@/shared/services/app_config';
import { format, formatDistance, parse, startOfHour, startOfDay, isValid } from 'date-fns';
import { hoursOfDay, exact, timeFormat} from '@/shared/helpers/format_time';
import { mdiClockOutline } from '@mdi/js'

export default {
  props: {
    poll: Object,
    minDate: {
      type: Date,
      default: null
    }
  },

  data() {
    return {
      mdiClockOutline,
      closingHour: format(this.poll.closingAt || startOfHour(new Date()), 'HH:mm'),
      closingDate: this.poll.closingAt || new Date(),
      times: hoursOfDay(),
      timeZone: AppConfig.timeZone,
      dateToday: this.minDate ? startOfDay(this.minDate) : startOfDay(new Date()),
    };
  },

  methods: {
    exact,
    updateClosingAt() {
      // Clearing or partially typing a date must preserve the last valid deadline.
      if (!isValid(this.closingDate)) { return; }
      const date = parse(`${format(this.closingDate, "yyyy-MM-dd")} ${this.closingHour}`, "yyyy-MM-dd HH:mm", new Date());
      if (isValid(date)) {
        this.poll.closingAt = date;
      }
    }
  },

  computed: {
    twelvehour() { return timeFormat() !== 'HH:mm'; },

    closingAtHint() {
      const parts = [];
      const validDate = isValid(this.poll.closingAt) ? this.poll.closingAt : null;
      if (this.twelvehour && validDate) {
        parts.push(format(validDate, timeFormat()));
      }
      try {
        const tz = new Intl.DateTimeFormat(this.$i18n?.locale || undefined, { timeZoneName: 'short' })
          .formatToParts(validDate || new Date())
          .find(p => p.type === 'timeZoneName')?.value;
        if (tz) { parts.push(tz); }
      } catch (_error) {
        // Ignore unsupported Intl locale/timezone environments.
      }
      return parts.join(' · ') || null;
    },

    label() {
      if (!this.poll.closingAt) { return false; }
      return formatDistance(this.poll.closingAt, new Date, {addSuffix: true});
    }
  },

  watch: {
    closingDate(val) {
      this.updateClosingAt();
    },

    closingHour(val) { this.updateClosingAt(); }
  }
};
</script>

<template lang="pug">
.poll-common-closing-at-field
  .poll-common-closing-at-field__inputs(style="display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 8px")
    v-date-input(
      v-model='closingDate'
      :prepend-icon="null"
      prepend-inner-icon="$calendar"
      input-format="yyyy-mm-dd"
      :label="$t('poll_common_closing_at_field.closing_date')"
      :hint="$t('common.closing_in', { time: label })"
      :error-messages="poll.errors.closingAt"
      :min="dateToday"
      persistent-hint
      hide-header
    )
    v-select.poll-common-closing-at-field__timepicker(
      :prepend-inner-icon="mdiClockOutline"
      v-model='closingHour'
      :label="$t('poll_common_closing_at_field.closing_hour')"
      :items="times"
      :hint="closingAtHint"
      :persistent-hint="Boolean(closingAtHint)"
    )

</template>
