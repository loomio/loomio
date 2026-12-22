<script lang="js">
import { differenceInHours } from 'date-fns';
import { exact, approximate } from '@/shared/helpers/format_time';

export default {
  props: {
    poll: Object,
    approximate: Boolean
  },

  methods: {
    exact,
    timeMethod() {
      if (this.approximate) {
        return approximate(this.time);
      } else {
        return exact(this.time);
      }
    }
  },

  computed: {
    isScheduled() {
      return this.poll.isScheduled();
    },

    isDraft() {
      return this.poll.isDraft();
    },

    time() {
      if (this.isScheduled) { return this.poll.openingAt; }
      if (this.poll.isVotable()) { return this.poll.closingAt; }
      // A lapsed poll has no closedAt until the expiry job runs.
      return this.poll.closedAt || this.poll.closingAt;
    },

    translationKey() {
      if (this.isScheduled) {
        return 'common.opening_in';
      } else if (this.poll.isVotable()) {
        return 'common.closing_in';
      } else {
        return 'common.closed_ago';
      }
    },

    color() {
      if (this.isScheduled || this.isDraft) {
        return '';
      } else if (this.poll.isVotable()) {
        if (differenceInHours(this.poll.closingAt, new Date) < 48) {
          return 'warning';
        } else {
          return '';
        }
      } else {
        return 'error';
      }
    },

    styles() {
      if (this.color) {
        return {color: 'var(--v-'+this.color+'-base)'};
      } else {
        return {};
      }
    }
  }
};

</script>

<template lang="pug">
span(:style="styles")
  span(v-if="isDraft") {{ $t('poll_common_wip_field.draft_mode') }}
  abbr.closing-in.timeago--inline(v-else-if="poll.closingAt")
    span(v-t="{ path: translationKey, args: { time: timeMethod(time) } }" :title="exact(time)")
  span(v-else v-t="'poll_common_wip_field.draft_mode'")
</template>
