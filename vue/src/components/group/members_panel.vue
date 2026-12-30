<script lang="js">
export function syncSearchFromQuery(state, q) {
  const next = q || '';
  if (next !== state.searchQueryPushed) {
    state.searchQueryPushed = next;
    state.searchQuery = next;
    if (next) { state.searchOpen = true; }
  }
}
</script>

<script setup lang="js">
import { computed, nextTick, onBeforeUnmount, onMounted, reactive, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { intersection, debounce, identity, map, pickBy, uniq } from 'lodash-es';
import { mdiClose, mdiMagnify } from '@mdi/js';
import Records from '@/shared/services/records';
import GroupAbility from '@/shared/abilities/group_ability';
import MembershipAbility from '@/shared/abilities/membership_ability';
import MembershipService from '@/shared/services/membership_service';
import PageLoader from '@/shared/services/page_loader';
import Session from '@/shared/services/session';
import EventBus from '@/shared/services/event_bus';
import Flash from '@/shared/services/flash';
import openModal from '@/shared/helpers/open_modal';
import { manualUrl } from '@/shared/helpers/manual_url';
import { voteWeightValid } from '@/shared/helpers/vote_weight';
import LmoUrlService from '@/shared/services/lmo_url_service';
import { useBatchSelection } from '@/shared/composables/use_batch_selection';
import SubgroupsFilterMenu from '@/components/group/subgroups_filter_menu.vue';
import ListPagination from '@/components/common/list_pagination.vue';

const route = useRoute();
const router = useRouter();
const { t, locale } = useI18n();

const group = ref(null);
const loader = ref(null);
const memberSearch = ref(null);

const pageSize = computed(() => {
  const n = parseInt(route.query.limit, 10);
  return [25, 50, 100].includes(n) ? n : 25;
});

const searchState = reactive({
  searchOpen: Boolean(route.query.q),
  searchQuery: route.query.q || '',
  searchQueryPushed: route.query.q || ''
});

function urlFor(model, action, params) {
  return LmoUrlService.route({ model, action, params });
}

function mergeQuery(obj) {
  return { query: pickBy(Object.assign({}, route.query, obj), identity) };
}

const subgroupsFilter = computed(() => {
  if (!group.value || !(group.value.subgroupsCount > 0)) { return null; }
  return ['mine', 'all'].includes(route.query.subgroups) ? route.query.subgroups : null;
});

const sortOrder = computed(() => (
  ['oldest', 'name', 'last_seen'].includes(route.query.sort) ? route.query.sort : 'newest'
));

const sortOptions = computed(() => [
  { value: 'newest', label: t('pagination.sort.newest') },
  { value: 'oldest', label: t('pagination.sort.oldest') },
  { value: 'name', label: t('pagination.sort.name') },
  { value: 'last_seen', label: t('pagination.sort.last_seen') }
]);

const page = computed({
  get: () => parseInt(route.query.page) || 1,
  set: (val) => router.replace(mergeQuery({ page: val === 1 ? null : val }))
});

const totalPages = computed(() => Math.max(1, Math.ceil((loader.value?.total || 0) / pageSize.value)));

function createLoader() {
  if (!group.value) { return; }
  loader.value = new PageLoader({
    path: 'memberships',
    order: 'createdAt',
    params: {
      exclude_types: 'group',
      group_id: group.value.id,
      limit: pageSize.value,
      q: route.query.q || undefined,
      filter: route.query.filter || undefined,
      subgroups: subgroupsFilter.value || undefined,
      sort: sortOrder.value === 'newest' ? undefined : sortOrder.value
    }
  });
}

function fetchPage() {
  if (!loader.value) { return; }
  loader.value.fetch(page.value);
}

function refresh() {
  if (!group.value) { return; }
  createLoader();
  fetchPage();
}

function selectSubgroups(val) {
  router.replace(mergeQuery({ subgroups: val, page: null }));
}

function selectSort(val) {
  router.replace(mergeQuery({ sort: val === 'newest' ? null : val, page: null }));
}

function selectPageSize(val) {
  router.replace(mergeQuery({ limit: val === 25 ? null : val, page: null }));
}

function openSearch() {
  searchState.searchOpen = true;
  nextTick(() => memberSearch.value?.focus());
}

function closeSearch() {
  searchState.searchOpen = false;
  searchState.searchQuery = '';
  searchState.searchQueryPushed = '';
  if (route.query.q) {
    router.replace(mergeQuery({ q: null, page: null }));
  }
}

const onQueryInput = debounce(val => {
  searchState.searchQueryPushed = val || '';
  return router.replace(mergeQuery({ q: val || null, page: null }));
}, 400);

function invite() {
  const allowed = Session.user().emailInvitationsAllowed() || group.value.emailInvitationsAllowed();
  const component = allowed ? 'GroupInvitationForm' : 'GroupShareableLinkForm';
  EventBus.$emit('openModal', {
    component,
    props: { group: group.value }
  });
}

function initGroup() {
  const cached = typeof Records.groups.fuzzyFind === 'function' ? Records.groups.fuzzyFind(route.params.key) : null;
  if (cached) { group.value = cached; }

  Records.groups.findOrFetch(route.params.key).then(fetched => {
    group.value = fetched;

    EventBus.$emit('currentComponent', {
      page: 'groupPage',
      title: group.value.name,
      group: group.value,
      search: {
        placeholder: t('navbar.search_members', { name: group.value.parentOrSelf().name })
      }
    });

    refresh();
  }).catch(() => {
    // GroupPage owns route-level group fetch error handling.
  });
}

initGroup();

const memberships = computed(() => {
  if (!group.value) { return []; }

  const pageIds = loader.value?.pageIds?.[page.value];
  if (Array.isArray(pageIds)) {
    return pageIds
      .map(id => Records.memberships.findById(id))
      .filter(m => m && !m.revokedAt);
  }

  if (page.value !== 1 || !loader.value?.loading) {
    return [];
  }

  let groupFilter = group.value.id;
  if (subgroupsFilter.value === 'all') {
    groupFilter = { $in: group.value.organisationIds() };
  } else if (subgroupsFilter.value === 'mine') {
    groupFilter = { $in: uniq([group.value.id].concat(intersection(group.value.organisationIds(), Session.user().groupIds()))) };
  }
  let chain = Records.memberships.collection.chain().find({ revokedAt: null, groupId: groupFilter });

  const userIds = [];
  const membershipIds = [];
  chain.data().forEach(m => {
    if (!userIds.includes(m.userId)) {
      userIds.push(m.userId);
      membershipIds.push(m.id);
    }
  });

  chain = Records.memberships.collection.chain().find({ id: { $in: membershipIds } });

  if (route.query.q) {
    const query = route.query.q;
    const users = Records.users.collection.find({
      $or: [
        { name: { $regex: [`^${query}`, 'i'] } },
        { email: { $regex: [`${query}`, 'i'] } },
        { username: { $regex: [`^${query}`, 'i'] } },
        { name: { $regex: [` ${query}`, 'i'] } }
      ]
    });
    const matchedUserIds = map(users, 'id');

    chain = chain.where(membership => (
      matchedUserIds.includes(membership.userId) ||
      (membership.title || '').toLowerCase().includes(query.toLowerCase())
    ));
  }

  switch (route.query.filter) {
    case 'admin':
      chain = chain.find({ admin: true });
      break;
    case 'delegate':
      chain = chain.find({ delegate: true });
      break;
    case 'accepted':
      chain = chain.find({ acceptedAt: { $ne: null } });
      break;
    case 'pending':
      chain = chain.find({ acceptedAt: null });
      break;
  }

  const results = chain.data();
  const memberTimestamp = m => (m.acceptedAt || m.createdAt || 0);
  switch (sortOrder.value) {
    case 'oldest':
      results.sort((a, b) => memberTimestamp(a) - memberTimestamp(b));
      break;
    case 'name':
      results.sort((a, b) => (a.user()?.name || '').localeCompare(b.user()?.name || ''));
      break;
    case 'last_seen':
      results.sort((a, b) => (b.user()?.lastSeenAt || 0) - (a.user()?.lastSeenAt || 0));
      break;
    default:
      results.sort((a, b) => memberTimestamp(b) - memberTimestamp(a));
      break;
  }
  return results.slice(0, pageSize.value);
});

const canAddMembers = computed(() => GroupAbility.canAddMembers(group.value));
const canManageWeights = computed(() => GroupAbility.canUpdate(group.value));
const editingWeights = computed(() => Boolean(canManageWeights.value && route.query.mode === 'weights'));
const weightsDraft = ref({});
const weightsLoaded = ref({});
const weightsSaving = ref(false);
const resetWeightsDialog = ref(false);
const resetWeightValue = ref('1');

const editedWeightIds = computed(() =>
  Object.keys(weightsDraft.value).filter(id => Number(weightsDraft.value[id]) !== Number(weightsLoaded.value[id]))
);
const weightsValid = computed(() =>
  editedWeightIds.value.every(id => voteWeightValid(weightsDraft.value[id]))
);

function syncWeightsFromMemberships() {
  if (!editingWeights.value || !group.value) { return; }
  memberships.value.forEach(m => {
    if (m.groupId !== group.value.id) { return; }
    const loaded = m.weight != null ? String(m.weight) : '1';
    const prevLoaded = weightsLoaded.value[m.id];
    weightsLoaded.value[m.id] = loaded;
    if (!(m.id in weightsDraft.value) || weightsDraft.value[m.id] === prevLoaded) {
      weightsDraft.value[m.id] = loaded;
    }
  });
}

function enterWeightMode() {
  clear();
  weightsDraft.value = {};
  weightsLoaded.value = {};
  router.replace(mergeQuery({ mode: 'weights', subgroups: null, page: null }));
}

function exitWeightMode() {
  weightsDraft.value = {};
  weightsLoaded.value = {};
  resetWeightsDialog.value = false;
  router.replace(mergeQuery({ mode: null }));
}

function openResetWeightsDialog() {
  resetWeightValue.value = '1';
  resetWeightsDialog.value = true;
}

async function saveWeights() {
  if (editedWeightIds.value.length === 0 || !weightsValid.value || weightsSaving.value) { return; }
  const weights = Object.fromEntries(editedWeightIds.value.map(id => [id, weightsDraft.value[id]]));
  weightsSaving.value = true;
  try {
    await Records.remote.patch('memberships/set_weights', { group_id: group.value.id, weights });
    Flash.success('poll_common_form.vote_weights_updated');
    weightsDraft.value = {};
    weightsLoaded.value = {};
    refresh();
  } catch (error) {
    Flash.fromServer(error);
  } finally {
    weightsSaving.value = false;
  }
}

async function resetWeights() {
  if (!voteWeightValid(resetWeightValue.value) || weightsSaving.value) { return; }
  weightsSaving.value = true;
  try {
    await Records.remote.patch('memberships/reset_weights', { group_id: group.value.id, weight: resetWeightValue.value });
    resetWeightsDialog.value = false;
    Flash.success('poll_common_form.vote_weights_updated');
    weightsDraft.value = {};
    weightsLoaded.value = {};
    refresh();
  } catch (error) {
    Flash.fromServer(error);
  } finally {
    weightsSaving.value = false;
  }
}
const showAdminWarning = computed(() => (
  group.value.adminsInclude(Session.user()) &&
  (group.value.adminMembershipsCount < 2) &&
  ((group.value.membershipsCount - group.value.adminMembershipsCount) > 0)
));

const batchBusy = ref(false);

const addableSubgroups = computed(() => {
  if (!group.value || group.value.parentId || typeof group.value.subgroups !== 'function') { return []; }
  return group.value.subgroups().filter(sg => GroupAbility.canAddMembers(sg));
});

function canActOnMembership(membership) {
  if (!Session.isSignedIn() || !membership) { return false; }
  const mGroup = membership.group();
  return MembershipAbility.canUpdate(membership) ||
    MembershipAbility.canDestroy(membership) ||
    MembershipAbility.canResend(membership) ||
    MembershipAbility.canSetRole(membership) ||
    GroupAbility.canUpdate(mGroup) ||
    (!subgroupsFilter.value && addableSubgroups.value.length > 0 && membership.groupId === group.value?.id && Boolean(membership.acceptedAt));
}

const selectableMemberships = computed(() => memberships.value.filter(canActOnMembership));
const canBatchSelectAll = computed(() => {
  if (!Session.isSignedIn() || !group.value) { return false; }
  const user = Session.user();
  return group.value.adminsInclude(user) || group.value.moderatorsInclude(user) || canAddMembers.value;
});
const canBatchSelect = computed(() => selectableMemberships.value.length > 0);

const batchFilterParams = computed(() => {
  if (!group.value || !canBatchSelectAll.value) { return null; }
  return pickBy({
    group_id: group.value.id,
    subgroups: subgroupsFilter.value || undefined,
    filter: route.query.filter || undefined,
    q: route.query.q || undefined
  }, v => v !== undefined);
});

const loaderTotal = computed(() =>
  canBatchSelectAll.value ? (loader.value?.total || memberships.value.length) : selectableMemberships.value.length
);
const batchScopeKey = computed(() => JSON.stringify(batchFilterParams.value));

const {
  selectAllMatching,
  selectionMode,
  selectedPageItems,
  allPageSelected,
  somePageSelected,
  effectiveCount,
  canSelectAllMatching,
  isSelected,
  toggleSelecting,
  toggle,
  togglePage,
  confirmSelectAllMatching,
  clear,
  buildPayload
} = useBatchSelection({
  items: selectableMemberships,
  total: loaderTotal,
  filterParams: batchFilterParams,
  scopeKey: batchScopeKey,
  idParamKey: 'membership_ids',
  excludedParamKey: 'excluded_membership_ids'
});

const batchScopeLabel = computed(() => {
  if (!group.value) { return ''; }
  const hasFilters = Boolean(route.query.filter || route.query.q || subgroupsFilter.value);
  return hasFilters
    ? t('batch_members.matching_members_in_group', { name: group.value.name })
    : t('batch_members.members_in_group', { name: group.value.name });
});

const hasSelection = computed(() => effectiveCount.value > 0);
const batchActionDisabled = computed(() => batchBusy.value || !hasSelection.value);

const singleSelected = computed(() =>
  !selectAllMatching.value && effectiveCount.value === 1 && selectedPageItems.value.length === 1
    ? selectedPageItems.value[0]
    : null
);

const canResendBatch = computed(() => {
  if (!hasSelection.value) {
    return selectableMemberships.value.some(m => MembershipAbility.canResend(m));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(m => MembershipAbility.canResend(m));
});

const singleAvailableRoles = computed(() =>
  singleSelected.value ? MembershipAbility.availableRoles(singleSelected.value) : []
);

const canSetRoleBatch = computed(() => {
  if (!hasSelection.value) {
    return selectableMemberships.value.some(m => MembershipAbility.canSetRole(m));
  }
  if (selectedPageItems.value.length === 0) { return false; }
  if (singleSelected.value) { return MembershipAbility.canSetRole(singleSelected.value); }
  return selectedPageItems.value.every(m => m.group().isEnabled() && m.group().adminsInclude(Session.user()));
});

const canToggleDelegateBatch = computed(() => {
  if (!hasSelection.value) {
    return selectableMemberships.value.some(m => m.group().isEnabled() && m.group().adminsInclude(Session.user()));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(m => m.group().isEnabled() && m.group().adminsInclude(Session.user()));
});

const delegateBatchMode = computed(() => {
  if (selectAllMatching.value || selectedPageItems.value.length === 0) { return 'mixed'; }
  const allDelegates = selectedPageItems.value.every(m => Boolean(m.delegate));
  if (allDelegates) { return 'remove'; }
  const noneDelegates = selectedPageItems.value.every(m => !m.delegate);
  if (noneDelegates) { return 'make'; }
  return 'mixed';
});

const canAddToSubgroupBatch = computed(() => {
  if (subgroupsFilter.value || addableSubgroups.value.length === 0) { return false; }
  if (!hasSelection.value) {
    return selectableMemberships.value.some(m => m.groupId === group.value?.id && Boolean(m.acceptedAt));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(m => m.groupId === group.value?.id && Boolean(m.acceptedAt));
});

const canRevokeBatch = computed(() => {
  if (!hasSelection.value) {
    return selectableMemberships.value.some(m => MembershipAbility.canDestroy(m));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(m => MembershipAbility.canDestroy(m));
});

const canSetTitleBatch = computed(() => {
  if (!hasSelection.value) {
    return selectableMemberships.value.some(m => MembershipAbility.canUpdate(m));
  }
  return selectedPageItems.value.length > 0 &&
    selectedPageItems.value.every(m => MembershipAbility.canUpdate(m));
});

const canSetNameSingle = computed(() => {
  if (!singleSelected.value) { return false; }
  const u = singleSelected.value.user();
  return GroupAbility.canUpdate(singleSelected.value.group()) && (!u.name || !u.emailVerified);
});

const useMoreMenu = computed(() => (
  !hasSelection.value &&
  canManageWeights.value &&
  [canSetTitleBatch.value, canSetNameSingle.value, canToggleDelegateBatch.value]
    .filter(Boolean).length > 1
));

const roleOptions = computed(() => [
  { value: 'member', title: t('membership_dropdown.roles.member') },
  { value: 'moderator', title: t('membership_dropdown.roles.moderator') },
  { value: 'admin', title: t('membership_dropdown.roles.admin') }
]);

function isRoleOptionDisabled(roleValue) {
  if (!singleSelected.value) { return false; }
  return !singleAvailableRoles.value.includes(roleValue);
}

function openBatchSetTitle() {
  if (!hasSelection.value) { return; }
  const uniqueTitles = uniq(selectedPageItems.value.map(m => m.title || ''));
  const initialTitle = !selectAllMatching.value && uniqueTitles.length === 1 ? uniqueTitles[0] : '';
  openModal({
    component: 'BatchMemberTitleForm',
    props: {
      selection: {
        payload: buildPayload(),
        count: effectiveCount.value,
        selectAllMatching: selectAllMatching.value,
        scopeLabel: batchScopeLabel.value
      },
      initialTitle,
      onSaved: () => {
        clear();
        refresh();
      }
    }
  });
}

function openSingleSetName() {
  if (!singleSelected.value) { return; }
  const user = singleSelected.value.user();
  openModal({
    component: 'UserNameModal',
    props: { user: user.clone() }
  });
}

function openBatchResend() {
  if (!hasSelection.value) { return; }
  const payload = buildPayload();
  const count = effectiveCount.value;
  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => {
          batchBusy.value = true;
          return MembershipService.resendBatch(payload, {
            onComplete: () => { clear(); }
          }).finally(() => { batchBusy.value = false; });
        },
        text: {
          raw_title: t('batch_members.resend_title', { count }, count),
          raw_helptext: t('batch_members.resend_confirm', { count }, count),
          submit: 'batch_members.resend'
        },
        textArgs: { count }
      }
    }
  });
}

function runBatchSetRole(role) {
  if (!hasSelection.value) { return; }
  if (singleSelected.value) {
    if (role === singleSelected.value.role() || isRoleOptionDisabled(role)) { return; }
    const demotingSelfFromAdmin = singleSelected.value.admin &&
      role !== 'admin' &&
      singleSelected.value.userId === Session.userId;
    if (demotingSelfFromAdmin && !window.confirm(t('memberships_page.remove_admin_from_self.question'))) {
      return;
    }
  }
  const payload = { ...buildPayload(), role };
  batchBusy.value = true;
  MembershipService.setRoleBatch(payload, {
    onComplete: () => {
      clear();
      refresh();
    }
  }).catch(() => {}).finally(() => { batchBusy.value = false; });
}

function runBatchSetDelegate(delegate) {
  if (!hasSelection.value) { return; }
  const payload = { ...buildPayload(), delegate };
  batchBusy.value = true;
  MembershipService.setDelegateBatch(payload, {
    onComplete: () => {
      clear();
      refresh();
    }
  }).catch(() => {}).finally(() => { batchBusy.value = false; });
}

function openBatchAddToSubgroup() {
  if (!hasSelection.value) { return; }
  openModal({
    component: 'BatchMemberSubgroupForm',
    props: {
      selection: {
        payload: buildPayload(),
        count: effectiveCount.value,
        selectAllMatching: selectAllMatching.value,
        scopeLabel: batchScopeLabel.value
      },
      subgroups: addableSubgroups.value,
      onAdded: () => { clear(); }
    }
  });
}

function openBatchRevoke() {
  if (!hasSelection.value) { return; }
  const payload = buildPayload();
  const count = effectiveCount.value;
  const key = group.value?.parentId
    ? 'batch_members.remove_confirm_subgroup'
    : 'batch_members.remove_confirm_group';
  openModal({
    component: 'ConfirmModal',
    props: {
      confirm: {
        submit: () => {
          batchBusy.value = true;
          return MembershipService.revokeBatch(payload, {
            onComplete: (data) => {
              clear();
              if (data?.meta?.removed_self) {
                router.push('/groups');
              } else {
                refresh();
              }
            }
          }).finally(() => { batchBusy.value = false; });
        },
        text: {
          raw_title: t('batch_members.remove_title', { count }, count),
          raw_helptext: t(key, { count, group: group.value?.name || '' }, count),
          submit: 'batch_members.remove'
        },
        textArgs: { count }
      }
    }
  });
}

function onMemberAvatarClick(membership, event) {
  if (!canActOnMembership(membership)) { return; }
  toggle(membership, event);
}

function onKeydown(event) {
  if (event.key === 'Escape' && editingWeights.value && !resetWeightsDialog.value && !searchState.searchOpen) {
    exitWeightMode();
  }
}

watch(
  () => [editingWeights.value, group.value?.id, memberships.value.map(m => `${m.id}:${m.weight}`).join(',')],
  syncWeightsFromMemberships,
  { immediate: true }
);

watch(() => group.value?.id, () => {
  weightsDraft.value = {};
  weightsLoaded.value = {};
});

// Only take the search from the URL when navigation changed it. The URL
// update this box pushed can arrive after more typing, and must not undo it.
watch(
  () => [route.query.q, route.query.filter, route.query.subgroups, route.query.sort, route.query.limit],
  () => {
    syncSearchFromQuery(searchState, route.query.q);
    refresh();
  }
);

function onMembersInvited(groupId) {
  if (group.value && groupId === group.value.id) {
    refresh();
  }
}

EventBus.$on('membersInvited', onMembersInvited);
EventBus.$on('refreshMembersList', refresh);
onMounted(() => {
  window.addEventListener('keydown', onKeydown);
});
onBeforeUnmount(() => {
  EventBus.$off('membersInvited', onMembersInvited);
  EventBus.$off('refreshMembersList', refresh);
  window.removeEventListener('keydown', onKeydown);
});

watch(() => route.query.page, fetchPage);
watch(() => route.params.key, initGroup);
</script>

<template lang="pug">
.members-panel
  loading(v-if="!group")
  div(v-if="group")
    v-alert.my-4(v-if="showAdminWarning" color="info" type="info" variant="tonal")
      span {{ t('memberships_page.only_one_admin') }}

    .list-toolbar.d-flex.align-center.flex-wrap.ga-2.pb-3(
      :class="{ 'list-toolbar--selecting': (canBatchSelect && selectionMode) || editingWeights }"
    )
      batch-bar(
        v-if="canBatchSelect && selectionMode && !editingWeights"
        prefix="member-batch-bar"
        :count="effectiveCount"
        :all-selected="allPageSelected || selectAllMatching"
        :indeterminate="somePageSelected && !selectAllMatching"
        @toggle-all="togglePage"
        @clear="clear"
      )
        v-btn.member-batch-bar__resend(
          v-if="canResendBatch"
          variant="text"
          :disabled="batchActionDisabled"
          @click="openBatchResend"
        )
          common-icon.mr-1(name="mdi-email-outline" size="small" color="currentColor")
          span {{ t('batch_members.resend') }}

        v-menu(v-if="canSetRoleBatch" :disabled="batchActionDisabled")
          template(v-slot:activator="{ props }")
            v-btn.member-batch-bar__role(
              v-bind="props"
              variant="text"
              :disabled="batchActionDisabled"
            )
              common-icon.mr-1(name="mdi-shield-account-outline" size="small" color="currentColor")
              span {{ t('batch_members.role') }}
              common-icon(name="mdi-menu-down" size="small" color="currentColor")
          v-list(density="compact")
            .d-flex.align-center.justify-space-between.px-4.pt-1.pb-1.member-batch-bar__role-header(v-if="singleSelected")
              span.text-body-small.text-medium-emphasis.font-weight-medium {{ t('membership_dropdown.role_heading') }}
              a.text-body-small.text-medium-emphasis.text-decoration-underline.member-batch-bar__roles-help(
                :href="manualUrl('user_manual/groups/settings/permissions', locale)"
                target="_blank"
                rel="noopener noreferrer"
                @click.stop
              ) {{ t('common.help') }}
            v-list-item(
              v-for="option in roleOptions"
              :key="option.value"
              :class="`member-batch-bar__role-${option.value}`"
              :active="singleSelected ? singleSelected.role() === option.value : false"
              :disabled="isRoleOptionDisabled(option.value)"
              @click="runBatchSetRole(option.value)"
            )
              template(v-if="singleSelected" v-slot:prepend)
                common-icon.mr-2(
                  size="small"
                  :name="singleSelected.role() === option.value ? 'mdi-radiobox-marked' : 'mdi-radiobox-blank'"
                  :color="singleSelected.role() === option.value ? 'primary' : undefined"
                )
              v-list-item-title {{ option.title }}

        template(v-if="!useMoreMenu")
          v-btn.member-batch-bar__set-title(
            v-if="canSetTitleBatch"
            variant="text"
            :disabled="batchActionDisabled"
            @click="openBatchSetTitle"
          )
            common-icon.mr-1(name="mdi-pencil" size="small" color="currentColor")
            span {{ t('batch_members.set_title') }}

          v-btn.member-batch-bar__set-name(
            v-if="canSetNameSingle"
            variant="text"
            :disabled="batchActionDisabled"
            @click="openSingleSetName"
          )
            common-icon.mr-1(name="mdi-card-account-details-outline" size="small" color="currentColor")
            span {{ t('batch_members.set_name') }}

          v-btn.member-batch-bar__make-delegate(
            v-if="canToggleDelegateBatch && delegateBatchMode === 'make'"
            variant="text"
            :disabled="batchActionDisabled"
            @click="runBatchSetDelegate(true)"
          )
            common-icon.mr-1(name="mdi-vote-outline" size="small" color="currentColor")
            span {{ t('batch_members.make_delegate') }}

          v-btn.member-batch-bar__remove-delegate(
            v-else-if="canToggleDelegateBatch && delegateBatchMode === 'remove'"
            variant="text"
            :disabled="batchActionDisabled"
            @click="runBatchSetDelegate(false)"
          )
            common-icon.mr-1(name="mdi-vote-outline" size="small" color="currentColor")
            span {{ t('batch_members.remove_delegate') }}

          v-menu(v-else-if="canToggleDelegateBatch" :disabled="batchActionDisabled")
            template(v-slot:activator="{ props }")
              v-btn.member-batch-bar__delegate(
                v-bind="props"
                variant="text"
                :disabled="batchActionDisabled"
              )
                common-icon.mr-1(name="mdi-vote-outline" size="small" color="currentColor")
                span {{ t('batch_members.delegate') }}
                common-icon(name="mdi-menu-down" size="small" color="currentColor")
            v-list(density="compact")
              v-list-item.member-batch-bar__make-delegate(@click="runBatchSetDelegate(true)")
                v-list-item-title {{ t('batch_members.make_delegate') }}
              v-list-item.member-batch-bar__remove-delegate(@click="runBatchSetDelegate(false)")
                v-list-item-title {{ t('batch_members.remove_delegate') }}

        v-btn.member-batch-bar__subgroup(
          v-if="canAddToSubgroupBatch"
          variant="text"
          :disabled="batchActionDisabled"
          @click="openBatchAddToSubgroup"
        )
          common-icon.mr-1(name="mdi-account-multiple-plus" size="small" color="currentColor")
          span {{ t('batch_members.add_to_subgroup') }}

        v-btn.member-batch-bar__remove(
          v-if="canRevokeBatch"
          variant="text"
          color="error"
          :disabled="batchActionDisabled"
          @click="openBatchRevoke"
        )
          common-icon.mr-1(name="mdi-delete-outline" size="small" color="currentColor")
          span {{ t('batch_members.remove') }}

        v-btn.member-batch-bar__more(
          v-if="useMoreMenu"
          variant="text"
          :disabled="batchActionDisabled"
        )
          span {{ t('action_dock.more') }}
          common-icon(name="mdi-menu-down" size="small" color="currentColor")

        template(v-if="canManageWeights && !hasSelection" #trailing)
          v-divider.batch-bar__divider(vertical)
          v-btn.members-panel__edit-weights(
            variant="tonal"
            @click="enterWeightMode"
          )
            common-icon.mr-1(name="mdi-scale-balance" size="small" color="currentColor")
            span {{ t('members_panel.edit_vote_weights') }}

      template(v-else)
        .list-toolbar__controls.d-flex.align-center.flex-wrap.ga-2.flex-grow-1
          batch-select-button.members-panel__select-toggle(
            v-if="!editingWeights && canBatchSelect && selectableMemberships.length"
            @click="toggleSelecting"
          )
          subgroups-filter-menu(v-if="!editingWeights" :group="group" :selected="subgroupsFilter" @select="selectSubgroups")
          v-menu
            template(v-slot:activator="{ props }")
              v-btn.members-panel__filters.text-capitalize.text-medium-emphasis(v-bind="props" variant="tonal")
                span(v-if="route.query.filter == 'admin'") {{ t('members_panel.order_by_admin_desc') }}
                span(v-else-if="route.query.filter == 'moderator'") {{ t('members_panel.moderators') }}
                span(v-else-if="route.query.filter == 'delegate'") {{ t('members_panel.delegates') }}
                span(v-else-if="route.query.filter == 'pending'") {{ t('members_panel.invitations') }}
                span(v-else-if="route.query.filter == 'accepted'") {{ t('members_panel.accepted') }}
                span(v-else) {{ t('members_panel.all') }}
                common-icon(name="mdi-menu-down")
            v-list
              v-list-item.members-panel__filters-everyone(:to="mergeQuery({filter: null, page: null})")
                v-list-item-title {{ t('members_panel.all') }}
              v-list-item.members-panel__filters-everyone(:to="mergeQuery({filter: 'accepted', page: null})")
                v-list-item-title {{ t('members_panel.accepted') }}
              v-list-item.members-panel__filters-admins(:to="mergeQuery({filter: 'admin', page: null})")
                v-list-item-title {{ t('members_panel.order_by_admin_desc') }}
              v-list-item.members-panel__filters-moderators(:to="mergeQuery({filter: 'moderator', page: null})")
                v-list-item-title {{ t('members_panel.moderators') }}
              v-list-item.members-panel__filters-delegates(:to="mergeQuery({filter: 'delegate', page: null})")
                v-list-item-title {{ t('members_panel.delegates') }}
              v-list-item.members-panel__filters-invitations(:to="mergeQuery({filter: 'pending', page: null})")
                v-list-item-title {{ t('members_panel.invitations') }}
          v-tooltip(v-if="!searchState.searchOpen" location="bottom" :text="t('navbar.search_members_short')")
            template(#activator="{ props }")
              v-btn.members-panel__search-button.text-medium-emphasis(
                v-bind="props"
                icon
                density="comfortable"
                variant="tonal"
                :aria-label="t('navbar.search_members_short')"
                @click="openSearch"
              )
                common-icon(name="mdi-magnify")
          v-text-field.members-panel__search-input(
            v-if="searchState.searchOpen"
            ref="memberSearch"
            v-model="searchState.searchQuery"
            hide-details
            single-line
            variant="solo-filled"
            flat
            rounded="pill"
            density="compact"
            @update:model-value="onQueryInput"
            :placeholder="t('navbar.search_members_short')"
            :prepend-inner-icon="mdiMagnify"
            :append-inner-icon="mdiClose"
            @click:append-inner="closeSearch"
            @keyup.esc="closeSearch"
          )
          template(v-if="editingWeights")
            v-spacer(v-if="!searchState.searchOpen")
            v-btn.members-panel__weights-set-all(
              variant="tonal"
              :disabled="weightsSaving"
              @click="openResetWeightsDialog"
            ) {{ t('poll_common_form.set_all_vote_weights') }}
            v-btn.members-panel__weights-save(
              color="primary"
              variant="elevated"
              :disabled="editedWeightIds.length === 0 || !weightsValid || weightsSaving"
              :loading="weightsSaving"
              @click="saveWeights"
            ) {{ t('poll_common_form.save_vote_weights') }}
            v-tooltip(location="bottom" :text="t('common.action.cancel')")
              template(#activator="{ props: tooltipProps }")
                v-btn.members-panel__weights-cancel(
                  v-bind="tooltipProps"
                  icon
                  density="comfortable"
                  variant="text"
                  :aria-label="t('common.action.cancel')"
                  :disabled="weightsSaving"
                  @click="exitWeightMode"
                )
                  common-icon(name="mdi-close")
          template(v-else-if="!searchState.searchOpen")
            v-spacer
            v-btn.membership-card__invite(
              color="primary"
              variant="elevated"
              v-if="canAddMembers"
              @click="invite()"
            )
              span {{ t('common.action.invite') }}
            v-btn.group-page__requests-tab.text-medium-emphasis(
              v-if="group.isVisibleToPublic && canAddMembers"
              :to="urlFor(group, 'membership_requests')"
              variant="text"
            )
              span {{ t('members_panel.requests') }}
            help-btn.members-panel__help(path="user_manual/groups/member_management")

    v-card(variant="flat")
      div(v-if="loader && loader.status == 403")
        p.pa-4.text-center {{ t('error_page.forbidden') }}
      .members-panel__list(v-else)
        .members-panel__weights-banner.d-flex.align-center.flex-wrap.ga-2.px-4.py-2(
          v-if="editingWeights"
        )
          span.text-body-small.text-medium-emphasis
            span {{ t('members_panel.vote_weights_are_defaults') }}
            help-link.ml-1(path="user_manual/polls/weighted_voting")

        batch-select-all-banner(
          v-if="canBatchSelect && !editingWeights"
          prefix="member-batch-banner"
          :can-select-all-matching="canSelectAllMatching"
          :select-all-matching="selectAllMatching"
          :page-notice="t('batch_members.page_selected_notice', { page_count: memberships.length })"
          :select-all-label="t('batch_members.select_all_matching', { total: loaderTotal, scope: batchScopeLabel })"
          :all-selected-notice="t('batch_members.all_matching_selected_notice', { count: effectiveCount, scope: batchScopeLabel })"
          @select-all="confirmSelectAllMatching"
          @clear="clear"
        )

        loading(v-if="loader && loader.loading && !memberships.length")
        p.pa-4.text-center(v-else-if="!memberships.length") {{ t('common.no_results_found') }}
        v-list.py-0(v-else lines="two")
          v-list-item.batch-row.members-panel__member(
            v-for="membership in memberships"
            :key="membership.id"
            :to="!selectionMode && !editingWeights && membership.acceptedAt ? urlFor(membership.user()) : undefined"
            :link="editingWeights ? false : ((membership.acceptedAt || canActOnMembership(membership)) ? true : undefined)"
            :ripple="!editingWeights"
            :class="{ 'batch-row--selected': !editingWeights && isSelected(membership), 'batch-row--selecting': !editingWeights && selectionMode && canActOnMembership(membership) }"
            @click="!editingWeights && (selectionMode || !membership.acceptedAt) && canActOnMembership(membership) && onMemberAvatarClick(membership, $event)"
          )
            template(v-slot:prepend)
              batch-row-toggle(
                v-if="!editingWeights && canActOnMembership(membership)"
                prefix="members-panel"
                :selected="isSelected(membership)"
                :selection-mode="selectionMode"
                :label="t('batch_members.select_member')"
                :title="t('batch_members.select_member')"
                @toggle="onMemberAvatarClick(membership, $event)"
              )
                user-avatar(:user="membership.user()" :size="36" no-link)
              user-avatar(v-else :user="membership.user()" :size="36" no-link)
            v-list-item-title
              template(v-if="membership.acceptedAt")
                span.text-high-emphasis {{ membership.user().name }}
                span.text-medium-emphasis(v-if="membership.userEmail")
                  space
                  span &lt;{{ membership.userEmail }}&gt;
              template(v-else-if="membership.user().name")
                span.text-high-emphasis {{ membership.user().name }}
                span.text-medium-emphasis(v-if="membership.userEmail")
                  space
                  span &lt;{{ membership.userEmail }}&gt;
              template(v-else)
                | {{ membership.userEmail || membership.user().nameOrEmail() }}

              template(v-if="membership.title || membership.user().title(group)")
                space
                span.text-body-small {{ membership.title || membership.user().title(group) }}

              template(v-if="membership.user().bot")
                space
                v-chip(v-if="membership.user().bot" size="x-small" label)
                  span {{ t('members_panel.bot') }}

              template(v-if="membership.groupId == group.id && membership.admin")
                space
                v-chip(variant="tonal" size="x-small" label)
                  span {{ t('members_panel.admin') }}

              template(v-if="membership.groupId == group.id && membership.moderator")
                space
                v-chip(variant="tonal" size="x-small" label)
                  span {{ t('members_panel.moderator') }}

              template(v-if="membership.groupId == group.id && membership.delegate")
                space
                v-chip(variant="tonal" size="x-small" label :title="t('members_panel.delegate_popover')")
                  span {{ t('members_panel.delegate') }}

              template(v-if="membership.groupId == group.id && !editingWeights && membership.weight != null && Number(membership.weight) !== 1")
                space
                v-chip.members-panel__weight-chip(variant="tonal" size="x-small" label)
                  span {{ t('poll_common_votes_panel.vote_weight', { weight: membership.weight }) }}

            v-list-item-subtitle
              span(v-if="membership.acceptedAt")
                span {{ t('common.action.joined') }}
                space
                time-ago(:date="membership.acceptedAt")
              span(v-else)
                template(v-if="membership.inviterId")
                  span {{ t('members_panel.invited_by_name', { name: membership.inviter().name }) }}
                  space
                  time-ago(:date="membership.createdAt")
                template(v-if="!membership.inviterId")
                  span {{ t('members_panel.header_invited') }}
                  space
                  time-ago(:date="membership.createdAt")

            template(v-if="editingWeights && membership.groupId === group.id" v-slot:append)
              v-text-field.members-panel__weight-input(
                v-model="weightsDraft[membership.id]"
                type="text"
                inputmode="decimal"
                density="compact"
                variant="outlined"
                hide-details
                :error="!voteWeightValid(weightsDraft[membership.id])"
                :aria-label="t('poll_common_form.vote_weight_for', { name: membership.user().name || membership.userEmail })"
                @click.stop
              )

    list-pagination(
      v-if="loader && loader.status != 403 && memberships.length"
      :page="page"
      :total-pages="totalPages"
      :page-size="pageSize"
      :sort="sortOrder"
      :sort-options="sortOptions"
      :disabled="loader.loading"
      @update:page="page = $event"
      @update:page-size="selectPageSize"
      @update:sort="selectSort"
    )

    v-dialog(v-model="resetWeightsDialog" max-width="400")
      v-card.members-panel__reset-weights-dialog(:title="t('poll_common_form.set_all_vote_weights')")
        v-card-text
          p.members-panel__reset-weights-note.text-body-medium.text-medium-emphasis.mb-4
            | {{ t('members_panel.set_all_vote_weights_for_everyone', { group: group.name }) }}
          v-text-field.members-panel__reset-weight-input(
            v-model="resetWeightValue"
            type="text"
            inputmode="decimal"
            :label="t('poll_common_form.weight_for_all')"
            :error="!voteWeightValid(resetWeightValue)"
          )
        v-card-actions
          v-spacer
          v-btn(variant="text" :disabled="weightsSaving" @click="resetWeightsDialog = false") {{ t('common.action.cancel') }}
          v-btn.members-panel__reset-weight-save(
            color="primary"
            :disabled="!voteWeightValid(resetWeightValue) || weightsSaving"
            :loading="weightsSaving"
            @click="resetWeights"
          ) {{ t('common.action.save') }}
</template>

<style scoped>
.members-panel__search-input {
  flex: 1 1 200px;
  min-width: 180px;
}

.members-panel__search-input :deep(.v-field) {
  min-height: 36px;
  font-size: 0.875rem;
}

.members-panel__search-input :deep(.v-field__input) {
  min-height: 36px;
  padding-top: 4px;
  padding-bottom: 4px;
}

.members-panel__weight-input {
  width: 100px;
}

.members-panel__weight-input :deep(input) {
  text-align: right;
}
</style>

<style>
.members-panel__weights-banner {
  background-color: rgba(var(--v-theme-primary), 0.06);
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.v-card:has(.members-panel__list) {
  overflow: clip;
}
</style>
