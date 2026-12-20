<script setup lang="js">
import { computed, onScopeDispose, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { useDisplay } from 'vuetify';
import {
  mdiCalendarCheck,
  mdiCalendarClock,
  mdiCalendarImport,
  mdiChevronLeft,
  mdiChevronRight,
  mdiDelete,
  mdiDotsVertical,
  mdiLinkVariant,
  mdiOpenInNew,
  mdiRefresh
} from '@mdi/js';
import { addDays, addMonths, addYears, differenceInCalendarDays, endOfMonth, endOfWeek, format, getDay, getDaysInMonth, parseISO, startOfMonth, startOfWeek, startOfYear } from 'date-fns';
import { utcToZonedTime } from 'date-fns-tz';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';
import PollAbility from '@/shared/abilities/poll_ability';
import Flash from '@/shared/services/flash';

const { scope = 'group' } = defineProps({
  scope: {
    type: String,
    default: 'group',
    validator: value => ['group', 'all_groups', 'direct'].includes(value)
  }
});

const isGroupScope = computed(() => scope === 'group');
const isAllGroups = computed(() => scope === 'all_groups');
const isDirect = computed(() => scope === 'direct');

const route = useRoute();
const router = useRouter();
const { t } = useI18n();
const { smAndDown } = useDisplay();

const fetchedGroup = ref(null);
const group = computed(() => {
  if (!isGroupScope.value) { return null; }
  const key = route.params.key;
  return (typeof Records.groups?.fuzzyFind === 'function' ? Records.groups.fuzzyFind(key) : null) || fetchedGroup.value;
});

const day = ref(format(new Date(), 'yyyy-MM-dd'));
const view = ref(smAndDown.value ? 'upcoming' : 'month');
const entries = ref([]);
const isLoading = ref(false);
const error = ref(false);
const subscriptionOpen = ref(false);
const subscriptionUrl = ref('');
const subscriptionLoading = ref(false);
const subscriptionError = ref(false);
const copied = ref(false);

const externalOpen = ref(false);
const externalCalendars = ref([]);
const externalLoading = ref(false);
const externalSaving = ref(false);
const externalSyncingId = ref(null);
const externalError = ref('');
const newCalendarName = ref('');
const newCalendarUrl = ref('');
const newCalendarColor = ref('teal');
const selectedExternalEvent = ref(null);

const externalColors = ['teal', 'purple', 'orange', 'pink', 'indigo', 'cyan'];

const calendarDisabled = computed(() => isGroupScope.value && Boolean(group.value && !group.value.calendarEnabled));
const canView = computed(() => (
  !isGroupScope.value ? Session.isSignedIn() : Boolean(group.value && group.value.calendarEnabled && group.value.membersInclude(Session.user()))
));
const canCreateEvent = computed(() => (
  !isGroupScope.value ? Session.isSignedIn() : Boolean(group.value && PollAbility.canCreateInGroup(group.value))
));
const canManageExternalCalendars = computed(() => (
  isGroupScope.value && Boolean(group.value && GroupAbility.canUpdate(group.value))
));
const createEventRoute = computed(() => (
  !isGroupScope.value
    ? { path: '/p/new', query: { template_key: 'event' } }
    : { path: '/p/new', query: { group_id: group.value.id, template_key: 'event' } }
));

const views = computed(() => ['month', 'year', 'upcoming'].map(value => ({
  title: t('calendar.' + value), value
})));
const timeZone = computed(() => Session.user().timeZone);
const todayKey = format(new Date(), 'yyyy-MM-dd');
const weekdayHeaders = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
const monthWeekdayHeaders = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

const ENTRY_COLORS = {
  event: '#1976D2',
  poll: '#0288D1',
  deadline: '#0288D1',
  closed_poll: '#546E7A',
  review: '#7B1FA2',
  cancelled: '#757575',
  teal: '#00897B',
  purple: '#7E57C2',
  orange: '#E65100',
  pink: '#C2185B',
  indigo: '#3949AB',
  cyan: '#00838F'
};

function formatShortTime(zonedDate) {
  return zonedDate.getMinutes() === 0
    ? format(zonedDate, 'h a')
    : format(zonedDate, 'h:mm a');
}

const calendarEntries = computed(() => entries.value.map(entry => {
  const startDate = entry.timed ? utcToZonedTime(parseISO(entry.start), timeZone.value) : parseISO(entry.start);
  const endDate = entry.timed ? utcToZonedTime(parseISO(entry.end), timeZone.value) : addDays(parseISO(entry.end), -1);
  const startDay = format(startDate, 'yyyy-MM-dd');
  const rawEndDay = format(endDate, 'yyyy-MM-dd');
  const endDay = rawEndDay < startDay ? startDay : rawEndDay;
  return {
    ...entry,
    name: entry.cancelled ? `${t('calendar.cancelled')}: ${entry.name}` : entry.name,
    start: entry.timed ? format(startDate, 'yyyy-MM-dd HH:mm') : startDay,
    end: entry.timed ? format(endDate, 'yyyy-MM-dd HH:mm') : endDay,
    startDay,
    endDay,
    timeLabel: entry.timed && (entry.kind === 'event' || entry.kind === 'external') ? formatShortTime(startDate) : ''
  };
}));

const monthWeeks = computed(() => {
  const selected = parseISO(day.value);
  const currentMonth = format(selected, 'yyyy-MM');
  const gridStart = startOfWeek(startOfMonth(selected));
  const gridEnd = endOfWeek(endOfMonth(selected));
  const weeks = [];
  let cursor = gridStart;

  while (cursor <= gridEnd) {
    const days = Array.from({ length: 7 }, (_, idx) => {
      const date = addDays(cursor, idx);
      const key = format(date, 'yyyy-MM-dd');
      const dayNumber = date.getDate();
      return {
        key,
        dayNumber,
        label: dayNumber === 1 ? format(date, 'MMM d') : String(dayNumber),
        isCurrentMonth: key.slice(0, 7) === currentMonth,
        isToday: key === todayKey
      };
    });

    const weekStartKey = days[0].key;
    const weekEndKey = days[6].key;
    const weekStartDate = cursor;

    const overlapping = calendarEntries.value
      .filter(entry => entry.startDay <= weekEndKey && entry.endDay >= weekStartKey)
      .map(entry => {
        const clampedStart = entry.startDay < weekStartKey ? weekStartDate : parseISO(entry.startDay);
        const clampedEnd = entry.endDay > weekEndKey ? addDays(weekStartDate, 6) : parseISO(entry.endDay);
        const startCol = 1 + differenceInCalendarDays(clampedStart, weekStartDate);
        const span = 1 + differenceInCalendarDays(clampedEnd, clampedStart);
        return {
          id: `${entry.id}:${weekStartKey}`,
          entry,
          startCol,
          endCol: startCol + span - 1,
          span,
          continuesBefore: entry.startDay < weekStartKey,
          continuesAfter: entry.endDay > weekEndKey,
          isMultiDay: entry.startDay !== entry.endDay
        };
      })
      .sort((a, b) => (
        (b.isMultiDay - a.isMultiDay) ||
        (a.startCol - b.startCol) ||
        (b.span - a.span) ||
        a.entry.start.localeCompare(b.entry.start) ||
        a.entry.name.localeCompare(b.entry.name)
      ));

    const laneEnds = [];
    const segments = overlapping.map(seg => {
      let lane = laneEnds.findIndex(endCol => endCol < seg.startCol);
      if (lane === -1) {
        lane = laneEnds.length;
        laneEnds.push(seg.endCol);
      } else {
        laneEnds[lane] = seg.endCol;
      }
      return { ...seg, lane };
    });

    weeks.push({ key: weekStartKey, days, segments });
    cursor = addDays(cursor, 7);
  }

  return weeks;
});

const bounds = computed(() => {
  const selected = parseISO(day.value);
  switch (view.value) {
    case 'year': {
      const start = startOfYear(selected);
      return [start, addYears(start, 1)];
    }
    case 'upcoming': return [selected, addDays(selected, 90)];
    default: return [startOfWeek(startOfMonth(selected)), addDays(endOfWeek(endOfMonth(selected)), 1)];
  }
});

// Watch a primitive range key so clicking days within the same month or year
// does not trigger redundant network requests.
const boundsKey = computed(() => `${format(bounds.value[0], 'yyyy-MM-dd')}:${format(bounds.value[1], 'yyyy-MM-dd')}`);

const isCurrentPeriod = computed(() => {
  const selected = parseISO(day.value);
  if (view.value === 'year') return format(selected, 'yyyy') === todayKey.slice(0, 4);
  if (view.value === 'month') return format(selected, 'yyyy-MM') === todayKey.slice(0, 7);
  return day.value === todayKey;
});

const headerLabel = computed(() => {
  const selected = parseISO(day.value);
  return view.value === 'year' ? format(selected, 'yyyy') : format(selected, 'MMMM yyyy');
});

// Group calendarEntries by YYYY-MM-DD for the 12-month year grid, spanning multi-day events.
const entriesByDay = computed(() => {
  const map = new Map();
  for (const entry of calendarEntries.value) {
    const startKey = entry.start.slice(0, 10);
    const endKey = (entry.end || entry.start).slice(0, 10);
    let cursor = parseISO(startKey);
    const last = parseISO(endKey);
    let safety = 0;
    while (cursor <= last && safety < 366) {
      const key = format(cursor, 'yyyy-MM-dd');
      if (!map.has(key)) map.set(key, []);
      map.get(key).push(entry);
      cursor = addDays(cursor, 1);
      safety += 1;
    }
  }
  return map;
});

const yearMonths = computed(() => {
  const yearStart = startOfYear(parseISO(day.value));
  return Array.from({ length: 12 }, (_, monthIndex) => {
    const monthStart = addMonths(yearStart, monthIndex);
    const leadingBlanks = getDay(monthStart);
    const totalDays = getDaysInMonth(monthStart);
    const cells = [
      ...Array.from({ length: leadingBlanks }, (_, i) => ({ blank: true, key: `b-${monthIndex}-${i}` })),
      ...Array.from({ length: totalDays }, (_, i) => {
        const date = addDays(monthStart, i);
        const key = format(date, 'yyyy-MM-dd');
        const dayEntries = entriesByDay.value.get(key) || [];
        return {
          blank: false,
          key,
          dayNumber: i + 1,
          isToday: key === todayKey,
          entries: dayEntries,
          tooltip: dayEntries.map(e => e.name).join(' · ')
        };
      })
    ];
    return {
      key: format(monthStart, 'yyyy-MM'),
      label: format(monthStart, 'MMMM'),
      firstDay: format(monthStart, 'yyyy-MM-dd'),
      cells
    };
  });
});

function selectMonth(firstDay) {
  day.value = firstDay;
  view.value = 'month';
}

function selectYearDay(cell) {
  if (cell.entries.length === 1) {
    openEntry(null, { event: cell.entries[0] });
    return;
  }
  day.value = cell.key;
  view.value = 'month';
}

// Track reactive record store updates to polls and outcomes so calendar entries
// refresh after live updates or edits without manual watchRecords subscriptions.
const storeRevision = computed(() => {
  const polls = Records.polls?.collection ? Records.polls.collection.chain().data() : [];
  const outcomes = Records.outcomes?.collection ? Records.outcomes.collection.chain().data() : [];
  const pollKey = polls.map(p => `${p.id}:${p.updatedAt}:${p.discardedAt}:${p.eventCancelledAt}`).join(',');
  const outcomeKey = outcomes.map(o => `${o.id}:${o.updatedAt}:${o.reviewOn}`).join(',');
  return `${pollKey}|${outcomeKey}`;
});

let requestNumber = 0;
async function loadEntries() {
  const request = ++requestNumber;
  entries.value = [];
  if (!canView.value) { isLoading.value = false; return; }
  isLoading.value = true;
  error.value = false;
  try {
    const path = isGroupScope.value ? `groups/${group.value.id}/calendar` : 'groups/calendar';
    const params = {
      start: format(bounds.value[0], 'yyyy-MM-dd'),
      end: format(bounds.value[1], 'yyyy-MM-dd')
    };
    if (isDirect.value) { params.direct = 1; }
    const data = await Records.remote.get(path, params);
    if (request === requestNumber) entries.value = data.entries;
  } catch {
    if (request === requestNumber) error.value = true;
  } finally {
    if (request === requestNumber) isLoading.value = false;
  }
}

function navigate(direction) {
  const change = view.value === 'year' ? addYears : addMonths;
  day.value = format(change(parseISO(day.value), direction), 'yyyy-MM-dd');
}

function openEntry(_click, context) {
  const entry = context.event;
  if (entry.kind === 'external') {
    selectedExternalEvent.value = entry;
    return;
  }
  const url = new URL(entry.url);
  router.push(url.pathname + url.search);
}

function color(entry) {
  if (entry.cancelled) return ENTRY_COLORS.cancelled;
  if (entry.kind === 'external') return ENTRY_COLORS[entry.color] || ENTRY_COLORS.teal;
  return ENTRY_COLORS[entry.kind] || ENTRY_COLORS.closed_poll;
}

function entryIcon(entry) {
  if (entry.kind === 'external') return mdiCalendarImport;
  return entry.kind === 'event' ? mdiCalendarCheck : mdiCalendarClock;
}

function subtitle(entry) {
  const parts = [entry.start];
  if (entry.calendar_name) parts.push(entry.calendar_name);
  if (isAllGroups.value && entry.group_name) parts.push(entry.group_name);
  return parts.join(' · ');
}

async function loadSubscription(reset = false) {
  if (!isGroupScope.value || !group.value) return;
  if (reset && !window.confirm(t('calendar.reset_link_confirm'))) return;
  subscriptionLoading.value = true;
  subscriptionError.value = false;
  copied.value = false;
  try {
    const action = reset ? 'reset_calendar_subscription' : 'calendar_subscription';
    const data = await Records.remote.post(`groups/${group.value.id}/${action}`, {});
    subscriptionUrl.value = data.url;
  } catch {
    subscriptionError.value = true;
  } finally {
    subscriptionLoading.value = false;
  }
}

async function copySubscription() {
  try {
    await navigator.clipboard.writeText(subscriptionUrl.value);
    copied.value = true;
  } catch (err) {
    Flash.serverError(err);
  }
}

async function loadExternalCalendars() {
  if (!isGroupScope.value || !group.value) return;
  externalLoading.value = true;
  externalError.value = '';
  try {
    const data = await Records.remote.get(`groups/${group.value.id}/external_calendars`);
    externalCalendars.value = data.external_calendars || [];
  } catch {
    externalError.value = t('calendar.load_error');
  } finally {
    externalLoading.value = false;
  }
}

function openExternalDialog() {
  externalOpen.value = true;
  loadExternalCalendars();
}

let externalRefreshTimer = null;
function scheduleExternalRefresh() {
  if (externalRefreshTimer) clearTimeout(externalRefreshTimer);
  externalRefreshTimer = setTimeout(() => {
    externalRefreshTimer = null;
    loadExternalCalendars();
    loadEntries();
  }, 2500);
}

async function addExternalCalendar() {
  if (!group.value || !newCalendarName.value.trim() || !newCalendarUrl.value.trim()) return;
  externalSaving.value = true;
  externalError.value = '';
  try {
    const data = await Records.remote.post(`groups/${group.value.id}/external_calendars`, {
      name: newCalendarName.value.trim(),
      url: newCalendarUrl.value.trim(),
      color: newCalendarColor.value
    });
    externalCalendars.value.push(data.external_calendar);
    newCalendarName.value = '';
    newCalendarUrl.value = '';
    if (data.syncing) { scheduleExternalRefresh(); }
    else { await loadEntries(); }
  } catch (err) {
    const messages = err?.data?.errors;
    externalError.value = Array.isArray(messages) && messages.length ? messages.join(', ') : t('calendar.load_error');
  } finally {
    externalSaving.value = false;
  }
}

async function syncExternalCalendar(calendar) {
  if (!group.value) return;
  externalSyncingId.value = calendar.id;
  externalError.value = '';
  try {
    const data = await Records.remote.post(`groups/${group.value.id}/external_calendars/${calendar.id}/sync`, {});
    const idx = externalCalendars.value.findIndex(item => item.id === calendar.id);
    if (idx !== -1) externalCalendars.value[idx] = data.external_calendar;
    if (data.syncing) { scheduleExternalRefresh(); }
    else { await loadEntries(); }
  } catch {
    externalError.value = t('calendar.load_error');
  } finally {
    externalSyncingId.value = null;
  }
}

async function removeExternalCalendar(calendar) {
  if (!group.value || !window.confirm(t('calendar.remove_external_calendar_confirm'))) return;
  externalError.value = '';
  try {
    await Records.remote.delete(`groups/${group.value.id}/external_calendars/${calendar.id}`);
    externalCalendars.value = externalCalendars.value.filter(item => item.id !== calendar.id);
    await loadEntries();
  } catch {
    externalError.value = t('calendar.load_error');
  }
}

function emitCurrentComponent() {
  if (isGroupScope.value && group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value
    });
  }
}

let groupRequest = 0;
watch(() => [isGroupScope.value, route.params.key], async ([groupScope, key]) => {
  const request = ++groupRequest;
  fetchedGroup.value = null;
  subscriptionOpen.value = false;
  subscriptionUrl.value = '';
  externalOpen.value = false;
  externalCalendars.value = [];
  if (!groupScope) { return; }
  try {
    const fetched = await Records.groups.findOrFetch(key);
    if (request === groupRequest) {
      fetchedGroup.value = fetched;
      emitCurrentComponent();
    }
  } catch {
    if (request === groupRequest) error.value = true;
  }
}, { immediate: true });

onScopeDispose(() => {
  groupRequest++;
  requestNumber++;
  if (externalRefreshTimer) clearTimeout(externalRefreshTimer);
});
watch([boundsKey, canView, () => group.value?.id, () => scope, storeRevision], loadEntries, { immediate: true });
</script>

<template lang="pug">
section.group-calendar-panel.py-2(:aria-label="t('calendar.calendar')")
  loading(v-if="isGroupScope && !group && !error")
  v-alert(v-if="error && !canView" type="error" variant="tonal") {{ t('calendar.load_error') }}
  v-alert(v-if="calendarDisabled" type="info" variant="tonal") {{ t('calendar.disabled') }}
  v-alert(v-if="isGroupScope && group && !calendarDisabled && !canView" type="info" variant="tonal") {{ t('calendar.members_only') }}
  template(v-if="canView")
    .d-flex.flex-wrap.align-center.ga-2.pt-2.pb-3
      v-btn(
        v-if="view !== 'upcoming'"
        :icon="mdiChevronLeft"
        variant="tonal"
        size="small"
        :aria-label="t('calendar.previous')"
        @click="navigate(-1)"
      )
      v-btn.group-calendar-header-btn(
        v-if="view === 'month'"
        variant="text"
        class="text-title-medium text-none px-2"
        @click="view = 'year'"
      ) {{ headerLabel }}
      span.text-title-medium.mx-1(v-else-if="view === 'year'") {{ headerLabel }}
      v-btn(
        v-if="view !== 'upcoming'"
        :icon="mdiChevronRight"
        variant="tonal"
        size="small"
        :aria-label="t('calendar.next')"
        @click="navigate(1)"
      )
      v-btn(
        v-if="!isCurrentPeriod"
        variant="tonal"
        size="small"
        @click="day = todayKey"
      ) {{ t('calendar.today') }}
      v-btn-toggle.group-calendar-view-toggle(
        v-model="view"
        mandatory
        density="compact"
        variant="outlined"
        divided
      )
        v-btn(
          v-for="item in views"
          :key="item.value"
          :value="item.value"
          size="small"
        ) {{ item.title }}
      v-spacer
      v-btn.group-calendar-create-event(
        v-if="canCreateEvent"
        color="primary"
        variant="elevated"
        :to="createEventRoute"
      ) {{ t('calendar.create_event') }}
      v-menu(v-if="isGroupScope")
        template(#activator="{ props }")
          v-btn.group-calendar-menu-btn(
            v-bind="props"
            :icon="mdiDotsVertical"
            variant="tonal"
            size="small"
            :aria-label="t('calendar.calendar')"
          )
        v-list(density="compact")
          v-list-item.group-calendar-subscribe(
            :prepend-icon="mdiLinkVariant"
            :title="t('calendar.subscribe')"
            @click="subscriptionOpen = true; loadSubscription()"
          )
          v-list-item.group-calendar-external-btn(
            v-if="canManageExternalCalendars"
            :prepend-icon="mdiCalendarImport"
            :title="t('calendar.external_calendars')"
            @click="openExternalDialog"
          )
    v-card(variant="flat")
      .px-4.pt-3.pb-1.text-body-small.text-medium-emphasis {{ timeZone }}
      v-progress-linear(v-if="isLoading" indeterminate :aria-label="t('common.loading')")
      v-alert.ma-4(v-if="error" type="error" variant="tonal") {{ t('calendar.load_error') }}
      .group-calendar-year.pa-4(v-if="view === 'year'")
        .group-calendar-year__month(v-for="month in yearMonths" :key="month.key")
          button.group-calendar-year__month-title.text-title-small.mb-2(type="button" @click="selectMonth(month.firstDay)") {{ month.label }}
          .group-calendar-year__grid
            .group-calendar-year__weekday.text-caption.text-medium-emphasis(v-for="(wd, idx) in weekdayHeaders" :key="idx") {{ wd }}
            template(v-for="cell in month.cells" :key="cell.key")
              .group-calendar-year__blank(v-if="cell.blank")
              v-tooltip(v-else :text="cell.tooltip" :disabled="!cell.entries.length" location="top")
                template(#activator="{ props }")
                  button.group-calendar-year__day(
                    v-bind="props"
                    type="button"
                    :class="{ 'group-calendar-year__day--today': cell.isToday, 'group-calendar-year__day--has-events': cell.entries.length > 0 }"
                    @click="selectYearDay(cell)"
                  )
                    span.group-calendar-year__day-number {{ cell.dayNumber }}
                    .group-calendar-year__dots(v-if="cell.entries.length")
                      span.group-calendar-year__dot(
                        v-for="entry in cell.entries.slice(0, 3)"
                        :key="entry.id"
                        :style="{ backgroundColor: color(entry) }"
                      )
      .group-calendar-month(v-else-if="view === 'month'")
        .group-calendar-month__weekdays
          .group-calendar-month__weekday.text-caption.text-medium-emphasis(v-for="wd in monthWeekdayHeaders" :key="wd") {{ wd }}
        .group-calendar-month__week(v-for="week in monthWeeks" :key="week.key")
          .group-calendar-month__bg(aria-hidden="true")
            .group-calendar-month__bg-cell(
              v-for="d in week.days"
              :key="d.key"
              :class="{ 'group-calendar-month__bg-cell--outside': !d.isCurrentMonth }"
            )
          .group-calendar-month__day-header(
            v-for="(d, idx) in week.days"
            :key="d.key"
            :style="{ gridColumn: idx + 1, gridRow: 1 }"
            :class="{ 'group-calendar-month__day-header--outside': !d.isCurrentMonth }"
          )
            span.group-calendar-month__day-number(:class="{ 'group-calendar-month__day-number--today': d.isToday }") {{ d.label }}
          button.group-calendar-month__event(
            v-for="seg in week.segments"
            :key="seg.id"
            type="button"
            :title="seg.entry.name"
            :class="{\
              'group-calendar-month__event--multi': seg.isMultiDay,\
              'group-calendar-month__event--cont-before': seg.continuesBefore,\
              'group-calendar-month__event--cont-after': seg.continuesAfter,\
              'group-calendar-month__event--cancelled': seg.entry.cancelled\
            }"
            :style="{\
              gridColumn: `${seg.startCol} / span ${seg.span}`,\
              gridRow: seg.lane + 2,\
              backgroundColor: color(seg.entry)\
            }"
            @click="openEntry($event, { event: seg.entry })"
          )
            span.group-calendar-month__event-time(v-if="seg.entry.timeLabel && !seg.continuesBefore") {{ seg.entry.timeLabel }}
            span.group-calendar-month__event-title {{ seg.entry.name }}
      v-list(v-else lines="two")
        v-list-item(
          v-for="entry in calendarEntries"
          :key="entry.id"
          :title="entry.name"
          :subtitle="subtitle(entry)"
          @click="openEntry(null, { event: entry })"
        )
          template(#prepend)
            v-icon(:color="color(entry)" :icon="entryIcon(entry)")
        v-list-item(v-if="!isLoading && !error && !entries.length" :title="t('calendar.no_upcoming')")

  v-dialog(v-if="isGroupScope" v-model="subscriptionOpen" max-width="640")
    v-card.group-calendar-subscription(:title="t('calendar.subscribe')")
      v-card-text
        p.mb-4 {{ t('calendar.subscription_hint') }}
        v-alert.mb-4(v-if="subscriptionError" type="error" variant="tonal") {{ t('calendar.load_error') }}
        v-text-field.group-calendar-link(
          :model-value="subscriptionUrl"
          :label="t('calendar.calendar_link')"
          readonly
          :loading="subscriptionLoading"
        )
        p.mb-4 {{ t('calendar.private_link_hint') }}
        v-btn(:disabled="!subscriptionUrl || subscriptionLoading" @click="copySubscription") {{ t(copied ? 'calendar.link_copied' : 'calendar.copy_link') }}
        ul.my-4.pl-4
          li {{ t('calendar.google_instructions') }}
          li {{ t('calendar.outlook_instructions') }}
          li {{ t('calendar.apple_instructions') }}
        p.text-body-small.text-medium-emphasis {{ t('calendar.refresh_hint') }}
      v-card-actions
        v-btn(:disabled="subscriptionLoading" @click="loadSubscription(true)") {{ t('calendar.reset_link') }}
        v-spacer
        v-btn(@click="subscriptionOpen = false") {{ t('common.action.close') }}

  v-dialog(v-if="canManageExternalCalendars" v-model="externalOpen" max-width="640")
    v-card.group-calendar-external-dialog(:title="t('calendar.external_calendars')")
      v-card-text
        p.mb-4 {{ t('calendar.external_calendars_hint') }}
        v-alert.mb-4(v-if="externalError" type="error" variant="tonal") {{ externalError }}
        v-progress-linear.mb-2(v-if="externalLoading" indeterminate)
        v-list.mb-4(v-if="externalCalendars.length" density="compact")
          v-list-item(v-for="cal in externalCalendars" :key="cal.id")
            template(#prepend)
              v-icon(:color="cal.color" :icon="mdiCalendarImport")
            v-list-item-title {{ cal.name }}
            v-list-item-subtitle
              span {{ t('calendar.external_events_count', { count: cal.events_count }) }}
              span.text-error.ml-2(v-if="cal.last_error") {{ cal.last_error }}
            template(#append)
              v-btn(
                :icon="mdiRefresh"
                variant="text"
                size="small"
                :loading="externalSyncingId === cal.id"
                :aria-label="t('calendar.refresh_calendar')"
                @click="syncExternalCalendar(cal)"
              )
              v-btn(
                :icon="mdiDelete"
                variant="text"
                size="small"
                :aria-label="t('calendar.remove_external_calendar')"
                @click="removeExternalCalendar(cal)"
              )
        p.text-body-small.text-medium-emphasis.mb-4(v-else-if="!externalLoading") {{ t('calendar.no_external_calendars') }}
        v-divider.mb-4
        form(@submit.prevent="addExternalCalendar")
          v-text-field.group-calendar-external-name(
            v-model="newCalendarName"
            :label="t('calendar.external_calendar_name')"
            density="compact"
            required
          )
          v-text-field.group-calendar-external-url(
            v-model="newCalendarUrl"
            :label="t('calendar.external_calendar_url')"
            placeholder="https://..."
            density="compact"
            required
          )
          v-select(
            v-model="newCalendarColor"
            :items="externalColors"
            :label="t('calendar.external_calendar_color')"
            density="compact"
          )
          v-btn.group-calendar-external-submit(
            type="submit"
            color="primary"
            :loading="externalSaving"
            :disabled="!newCalendarName.trim() || !newCalendarUrl.trim()"
          ) {{ t('calendar.add_external_calendar') }}
      v-card-actions
        v-spacer
        v-btn(@click="externalOpen = false") {{ t('common.action.close') }}

  v-dialog(:model-value="Boolean(selectedExternalEvent)" max-width="520" @update:model-value="val => { if (!val) selectedExternalEvent = null; }")
    v-card.group-calendar-external-event-dialog(v-if="selectedExternalEvent" :title="selectedExternalEvent.name")
      v-card-text
        .mb-3.d-flex.align-center.ga-2.flex-wrap
          v-chip(size="small" :color="selectedExternalEvent.color || 'teal'" variant="tonal") {{ selectedExternalEvent.calendar_name || t('calendar.external_source') }}
          v-chip(v-if="selectedExternalEvent.group_name" size="small" variant="tonal") {{ selectedExternalEvent.group_name }}
        p.mb-2
          strong {{ selectedExternalEvent.start }}
          span(v-if="selectedExternalEvent.end && selectedExternalEvent.end !== selectedExternalEvent.start")  – {{ selectedExternalEvent.end }}
        p.mb-2(v-if="selectedExternalEvent.location") {{ selectedExternalEvent.location }}
        p.text-body-medium.text-medium-emphasis(v-if="selectedExternalEvent.description" style="white-space: pre-wrap") {{ selectedExternalEvent.description }}
      v-card-actions
        v-btn(
          v-if="selectedExternalEvent.external_url"
          :href="selectedExternalEvent.external_url"
          target="_blank"
          rel="noopener noreferrer"
          :append-icon="mdiOpenInNew"
          variant="tonal"
          color="primary"
        ) {{ t('calendar.open_external_event') }}
        v-spacer
        v-btn(@click="selectedExternalEvent = null") {{ t('common.action.close') }}
</template>

<style scoped>
.group-calendar-month {
  border-top: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.group-calendar-month__weekdays {
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.group-calendar-month__weekday {
  text-align: center;
  padding: 8px 4px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.04em;
}

.group-calendar-month__week {
  position: relative;
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  grid-auto-rows: auto;
  align-content: start;
  row-gap: 4px;
  min-height: 112px;
  padding-bottom: 8px;
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.group-calendar-month__bg {
  position: absolute;
  inset: 0;
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  pointer-events: none;
}

.group-calendar-month__bg-cell {
  border-right: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.group-calendar-month__bg-cell:last-child {
  border-right: 0;
}

.group-calendar-month__bg-cell--outside {
  background: rgba(var(--v-theme-on-surface), 0.035);
}

.group-calendar-month__day-header {
  position: relative;
  z-index: 1;
  display: flex;
  justify-content: center;
  padding: 6px 4px 2px;
  font-size: 0.8rem;
  font-weight: 500;
}

.group-calendar-month__day-header--outside {
  opacity: 0.55;
}

.group-calendar-month__day-number {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 24px;
  height: 24px;
  padding: 0 6px;
  border-radius: 999px;
}

.group-calendar-month__day-number--today {
  background: rgb(var(--v-theme-primary));
  color: rgb(var(--v-theme-on-primary));
  font-weight: 700;
}

.group-calendar-month__event {
  position: relative;
  z-index: 1;
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  column-gap: 5px;
  margin: 0 4px;
  padding: 3px 7px;
  align-self: start;
  border: 0;
  border-radius: 6px;
  color: #fff;
  font-size: 0.78rem;
  line-height: 1.3;
  text-align: left;
  cursor: pointer;
  white-space: normal;
  word-break: break-word;
  transition: filter 0.12s ease;
}

.group-calendar-month__event:hover {
  filter: brightness(1.08);
}

.group-calendar-month__event--cont-before {
  margin-left: 0;
  border-top-left-radius: 0;
  border-bottom-left-radius: 0;
  padding-left: 8px;
}

.group-calendar-month__event--cont-after {
  margin-right: 0;
  border-top-right-radius: 0;
  border-bottom-right-radius: 0;
  padding-right: 8px;
}

.group-calendar-month__event--cancelled .group-calendar-month__event-title {
  text-decoration: line-through;
}

.group-calendar-month__event-time {
  font-weight: 700;
  opacity: 0.92;
  white-space: nowrap;
}

.group-calendar-month__event-title {
  font-weight: 500;
}

.group-calendar-year {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 20px;
}

.group-calendar-year__month {
  border: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
  border-radius: 8px;
  padding: 12px;
}

.group-calendar-year__month-title {
  background: none;
  border: 0;
  padding: 0;
  cursor: pointer;
  color: inherit;
  font-weight: 600;
}

.group-calendar-year__month-title:hover {
  text-decoration: underline;
}

.group-calendar-year__grid {
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  gap: 2px;
  text-align: center;
}

.group-calendar-year__weekday {
  padding-bottom: 4px;
}

.group-calendar-year__day {
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 28px;
  border: 0;
  border-radius: 6px;
  background: transparent;
  color: inherit;
  cursor: pointer;
  font-size: 0.78rem;
  line-height: 1.1;
  padding: 2px 0;
}

.group-calendar-year__day:hover {
  background: rgba(var(--v-theme-on-surface), 0.08);
}

.group-calendar-year__day--today {
  background: rgba(var(--v-theme-primary), 0.16);
  font-weight: 700;
}

.group-calendar-year__day--has-events {
  font-weight: 600;
}

.group-calendar-year__dots {
  display: flex;
  gap: 2px;
  margin-top: 2px;
}

.group-calendar-year__dot {
  width: 5px;
  height: 5px;
  border-radius: 50%;
}
</style>
