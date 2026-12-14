<script setup lang="js">
import { computed, onScopeDispose, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { useDisplay } from 'vuetify';
import { VCalendar } from 'vuetify/components/VCalendar';
import {
  mdiCalendarCheck,
  mdiCalendarClock,
  mdiCalendarImport,
  mdiChevronLeft,
  mdiChevronRight,
  mdiDelete,
  mdiOpenInNew,
  mdiRefresh
} from '@mdi/js';
import { addDays, addMonths, addWeeks, addYears, endOfMonth, endOfWeek, format, getDay, getDaysInMonth, parseISO, startOfMonth, startOfWeek, startOfYear } from 'date-fns';
import { utcToZonedTime } from 'date-fns-tz';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';
import PollAbility from '@/shared/abilities/poll_ability';
import Flash from '@/shared/services/flash';

const { dashboard } = defineProps({
  dashboard: { type: Boolean, default: false }
});

const route = useRoute();
const router = useRouter();
const { t, locale } = useI18n();
const { smAndDown } = useDisplay();

const fetchedGroup = ref(null);
const group = computed(() => {
  if (dashboard) { return null; }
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

const calendarDisabled = computed(() => !dashboard && Boolean(group.value && !group.value.calendarEnabled));
const canView = computed(() => (
  dashboard ? Session.isSignedIn() : Boolean(group.value && group.value.calendarEnabled && group.value.membersInclude(Session.user()))
));
const canCreateEvent = computed(() => (
  dashboard ? Session.isSignedIn() : Boolean(group.value && PollAbility.canCreateInGroup(group.value))
));
const canManageExternalCalendars = computed(() => (
  !dashboard && Boolean(group.value && GroupAbility.canUpdate(group.value))
));
const createEventRoute = computed(() => (
  dashboard
    ? { path: '/p/new', query: { template_key: 'event' } }
    : { path: '/p/new', query: { group_id: group.value.id, template_key: 'event' } }
));

const views = computed(() => ['year', 'month', 'week', 'day', 'upcoming'].map(value => ({
  title: t('calendar.' + value), value
})));
const timeZone = computed(() => Session.user().timeZone);
const todayKey = format(new Date(), 'yyyy-MM-dd');
const weekdayHeaders = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

const calendarEntries = computed(() => entries.value.map(entry => ({
  ...entry,
  name: entry.cancelled ? `${t('calendar.cancelled')}: ${entry.name}` : entry.name,
  start: entry.timed ? format(utcToZonedTime(parseISO(entry.start), timeZone.value), 'yyyy-MM-dd HH:mm') : entry.start,
  end: entry.timed ? format(utcToZonedTime(parseISO(entry.end), timeZone.value), 'yyyy-MM-dd HH:mm') : format(addDays(parseISO(entry.end), -1), 'yyyy-MM-dd')
})));

const bounds = computed(() => {
  const selected = parseISO(day.value);
  switch (view.value) {
    case 'year': {
      const start = startOfYear(selected);
      return [start, addYears(start, 1)];
    }
    case 'upcoming': return [selected, addDays(selected, 90)];
    case 'day': return [selected, addDays(selected, 1)];
    case 'week': return [startOfWeek(selected), addDays(endOfWeek(selected), 1)];
    default: return [startOfWeek(startOfMonth(selected)), addDays(endOfWeek(endOfMonth(selected)), 1)];
  }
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
  view.value = 'day';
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
    const path = dashboard ? 'groups/calendar' : `groups/${group.value.id}/calendar`;
    const data = await Records.remote.get(path, {
      start: format(bounds.value[0], 'yyyy-MM-dd'),
      end: format(bounds.value[1], 'yyyy-MM-dd')
    });
    if (request === requestNumber) entries.value = data.entries;
  } catch {
    if (request === requestNumber) error.value = true;
  } finally {
    if (request === requestNumber) isLoading.value = false;
  }
}

function navigate(direction) {
  const change = view.value === 'year' ? addYears : view.value === 'month' ? addMonths : view.value === 'week' ? addWeeks : addDays;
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
  if (entry.cancelled) return 'secondary';
  if (entry.kind === 'external') return entry.color || 'teal';
  return entry.kind === 'event' ? 'primary' : entry.kind === 'deadline' ? 'info' : 'secondary';
}

function entryIcon(entry) {
  if (entry.kind === 'external') return mdiCalendarImport;
  return entry.kind === 'event' ? mdiCalendarCheck : mdiCalendarClock;
}

function subtitle(entry) {
  const parts = [entry.start];
  if (entry.calendar_name) parts.push(entry.calendar_name);
  if (dashboard && entry.group_name) parts.push(entry.group_name);
  return parts.join(' · ');
}

async function loadSubscription(reset = false) {
  if (dashboard || !group.value) return;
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
  if (dashboard || !group.value) return;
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
  if (!dashboard && group.value) {
    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value
    });
  }
}

let groupRequest = 0;
watch(() => [dashboard, route.params.key], async ([isDashboard, key]) => {
  const request = ++groupRequest;
  fetchedGroup.value = null;
  subscriptionOpen.value = false;
  subscriptionUrl.value = '';
  externalOpen.value = false;
  externalCalendars.value = [];
  if (isDashboard) { return; }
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
watch([bounds, canView, () => group.value?.id, storeRevision], loadEntries, { immediate: true });
</script>

<template lang="pug">
section.group-calendar-panel.py-2(:aria-label="t('calendar.calendar')")
  loading(v-if="!dashboard && !group && !error")
  v-alert(v-if="error && !canView" type="error" variant="tonal") {{ t('calendar.load_error') }}
  v-alert(v-if="calendarDisabled" type="info" variant="tonal") {{ t('calendar.disabled') }}
  v-alert(v-if="!dashboard && group && !calendarDisabled && !canView" type="info" variant="tonal") {{ t('calendar.members_only') }}
  template(v-if="canView")
    .d-flex.flex-wrap.align-center.ga-2.pt-2.pb-3
      v-btn(
        :icon="mdiChevronLeft"
        variant="tonal"
        size="small"
        :aria-label="t('calendar.previous')"
        @click="navigate(-1)"
      )
      v-btn(
        variant="tonal"
        size="small"
        @click="day = format(new Date(), 'yyyy-MM-dd')"
      ) {{ t('calendar.today') }}
      v-btn(
        :icon="mdiChevronRight"
        variant="tonal"
        size="small"
        :aria-label="t('calendar.next')"
        @click="navigate(1)"
      )
      span.text-title-medium.mx-1 {{ headerLabel }}
      v-select(
        v-model="view"
        :items="views"
        :label="t('calendar.view')"
        density="compact"
        variant="outlined"
        hide-details
        style="max-width: 160px"
      )
      v-spacer
      v-btn.group-calendar-external-btn(
        v-if="canManageExternalCalendars"
        variant="tonal"
        @click="openExternalDialog"
      ) {{ t('calendar.external_calendars') }}
      v-btn.group-calendar-subscribe(
        v-if="!dashboard"
        variant="tonal"
        @click="subscriptionOpen = true; loadSubscription()"
      ) {{ t('calendar.subscribe') }}
      v-btn.group-calendar-create-event(
        v-if="canCreateEvent"
        color="primary"
        variant="elevated"
        :to="createEventRoute"
      ) {{ t('calendar.create_event') }}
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
                        :class="`bg-${color(entry)}`"
                      )
      v-calendar(
        v-else-if="view !== 'upcoming'"
        v-model="day"
        :type="view"
        :events="calendarEntries"
        :event-color="color"
        :locale="locale"
        style="height: 600px"
        @click:event="openEntry"
      )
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

  v-dialog(v-if="!dashboard" v-model="subscriptionOpen" max-width="640")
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
