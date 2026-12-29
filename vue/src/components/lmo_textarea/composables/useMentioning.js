import { ref, computed, watch, onMounted, unref, nextTick } from 'vue';
import { uniqBy, debounce } from 'lodash-es';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import TopicAbility from '@/shared/abilities/topic_ability';
import GroupAbility from '@/shared/abilities/group_ability';
import getCaretCoordinates from 'textarea-caret';
import {
  extractMdMentionQuery,
  formatMarkdownThreadLink,
  isLinkableMention,
  mentionItemKey,
  mentionItemsMatching,
  userHasOtherOrgs
} from '@/shared/helpers/mention_suggestions.mjs';

export { mentionItemKey, mentionItemsMatching };

export function canMentionFor(model) {
  if (!model || !Session.isSignedIn()) { return false; }

  if (model.isA('comment')) {
    return TopicAbility.canMembersAutocomplete(model.topic());
  }

  if (model.isA('stance', 'outcome')) {
    return TopicAbility.canMembersAutocomplete(model.poll().topic());
  }

  if (model.topicId) {
    return TopicAbility.canMembersAutocomplete(model.topic());
  }

  if (model.groupId) {
    return GroupAbility.canMembersAutocomplete(model.group());
  }

  if (model.isA('group') && model.id) {
    return GroupAbility.canMembersAutocomplete(model);
  }

  return false;
}

export function mentionNamedIdFor(model) {
  if (model.isA('comment')) {
    return model.topic().namedId();
  }

  if (model.isA('stance', 'outcome')) {
    return model.poll().topic().namedId();
  }

  if (model.topicId) {
    return model.topic().namedId();
  }

  if (model.groupId) {
    return model.group().namedId();
  }

  if (model.isA('group') && model.id) {
    return model.namedId();
  }

  return {};
}

export function mentionContextGroupFor(model) {
  if (!model) { return null; }

  if (model.isA?.('comment')) {
    const topic = model.topic();
    return topic.groupId ? topic.group() : null;
  }

  if (model.isA?.('stance', 'outcome')) {
    const topic = model.poll().topic();
    return topic.groupId ? topic.group() : null;
  }

  if (model.topicId) {
    const topic = model.topic();
    return topic.groupId ? topic.group() : null;
  }

  if (model.groupId) {
    return model.group();
  }

  if (model.isA?.('group') && model.id) {
    return model;
  }

  return null;
}

export function canSearchAllGroupsFor(model) {
  if (!Session.isSignedIn()) { return false; }
  const currentGroup = mentionContextGroupFor(model);
  if (!currentGroup) { return false; }

  const user = Session.user();
  const userGroups = typeof user?.groups === 'function' ? user.groups() : [];
  return userHasOtherOrgs(currentGroup, userGroups);
}

export function fetchMentionItems(model, query, { scope } = {}) {
  const params = {
    ...mentionNamedIdFor(model),
    q: query
  };
  if (scope) { params.scope = scope; }
  return Records.remote.get('mentions', params);
}

export function fetchMentionThreadTargets(topicId, query = '') {
  return Records.remote.get('mentions/thread_targets', {
    target_topic_id: topicId,
    q: query
  });
}

export function fetchMentionGroupTargets(groupId, query = '') {
  return Records.remote.get('mentions/group_targets', {
    target_group_id: groupId,
    q: query
  });
}

export function useCommonMentioning(model, allowMentions = true) {
  const mentionsCache = ref([]);
  const allGroupsCache = ref([]);
  const allGroupsActive = ref(false);
  const mentions = ref([]);
  const query = ref(null);
  const navigatedUserIndex = ref(0);
  const suggestionListStyles = ref({});
  const fetchingMentions = ref(false);

  const canMention = () => Boolean(unref(allowMentions) && canMentionFor(model.value));
  const canSearchAllGroups = computed(() =>
    Boolean(!allGroupsActive.value && !fetchingMentions.value && query.value && canSearchAllGroupsFor(model.value))
  );

  const fetchMentionableNow = () => {
    if (!canMention()) { return; }
    if (!allGroupsActive.value && !query.value && mentionsCache.value.length > 0) { return; }
    fetchingMentions.value = true;
    const scope = allGroupsActive.value ? 'all_groups' : undefined;
    fetchMentionItems(model.value, (query.value || '').toLowerCase(), { scope }).then(rows => {
      if (allGroupsActive.value) {
        allGroupsCache.value = uniqBy(allGroupsCache.value.concat(rows), mentionItemKey);
      } else {
        mentionsCache.value = uniqBy(mentionsCache.value.concat(rows), mentionItemKey);
      }
      updateMentions();
    }).finally(() => {
      fetchingMentions.value = false;
    });
  };

  const fetchMentionable = debounce(fetchMentionableNow, 500);

  const searchAllGroups = () => {
    if (!canMention()) { return; }
    allGroupsActive.value = true;
    allGroupsCache.value = mentionsCache.value.slice();
    fetchMentionable.cancel();
    fetchMentionableNow();
  };

  onMounted(() => {
    if (canMention()) { fetchMentionableNow(); }
  });

  watch(query, value => {
    if (value === null && allGroupsActive.value) {
      allGroupsActive.value = false;
      allGroupsCache.value = [];
    }
  });

  const updateMentions = () => {
    const source = allGroupsActive.value ? allGroupsCache.value : mentionsCache.value;
    mentions.value = mentionItemsMatching(source, query.value);
    if (navigatedUserIndex.value >= mentions.value.length) {
      navigatedUserIndex.value = Math.max(0, mentions.value.length - 1);
    }
  };

  return {
    mentionsCache,
    mentions,
    query,
    navigatedUserIndex,
    suggestionListStyles,
    fetchingMentions,
    canSearchAllGroups,
    searchAllGroups,
    fetchMentionable,
    updateMentions
  };
}

export function useMdMentioning(model, field, textarea, query, mentions, navigatedUserIndex, suggestionListStyles, fetchMentionable, updateMentions, onOpenThread = null, onSearchAllGroups = null, canSearchAllGroups = null) {
  let lastSelectionStart = null;

  const onKeyUp = (event) => {
    if ([38, 40, 13, 9, 27].includes(event.keyCode)) { return; }
    const selectionStart = textarea.value.selectionStart;
    const extracted = extractMdMentionQuery(textarea.value.value.slice(0, selectionStart));
    if (extracted !== null) {
      lastSelectionStart = selectionStart;
      if (query.value !== extracted) {
        navigatedUserIndex.value = 0;
      }
      query.value = extracted;
      fetchMentionable();
      updateMentions();
      respondToKey(event);
      return updatePopup();
    } else {
      lastSelectionStart = null;
      return query.value = null;
    }
  };

  const onKeyDown = (event) => {
    if (query.value !== null) { return respondToKey(event); }
  };

  const respondToKey = (event) => {
    if (event.keyCode === 27) {
      query.value = null;
      event.preventDefault();
      return;
    }

    if (event.keyCode === 38) {
      if (mentions.value.length) {
        navigatedUserIndex.value = ((navigatedUserIndex.value + mentions.value.length) - 1) % mentions.value.length;
      }
      event.preventDefault();
    }

    // down
    if (event.keyCode === 40) {
      if (mentions.value.length) {
        navigatedUserIndex.value = (navigatedUserIndex.value + 1) % mentions.value.length;
      }
      event.preventDefault();
    }

    // enter or tab
    if ([13, 9].includes(event.keyCode)) {
      let item;
      if (item = mentions.value[navigatedUserIndex.value]) {
        event.preventDefault();
        if (isLinkableMention(item) && onOpenThread) {
          onOpenThread(item);
        } else {
          selectRow(item);
          query.value = null;
        }
      } else if (onSearchAllGroups && unref(canSearchAllGroups)) {
        event.preventDefault();
        onSearchAllGroups();
      }
    }
  };

  const selectRow = (item) => {
    if (isLinkableMention(item) && !item.resolved && onOpenThread) {
      onOpenThread(item);
      return;
    }

    const selectionStart = lastSelectionStart ?? textarea.value.selectionStart;
    const currentValue = textarea.value.value;
    const activeQuery = query.value || '';
    const afterText = currentValue.slice(selectionStart);
    let beforeText;
    let inserted;

    if (isLinkableMention(item)) {
      // Replace the leading "@" as well so the thread or group is inserted as a plain Markdown link.
      beforeText = currentValue.slice(0, selectionStart - activeQuery.length - 1);
      inserted = formatMarkdownThreadLink(item.name, item.url);
    } else {
      beforeText = currentValue.slice(0, selectionStart - activeQuery.length);
      inserted = item.handle;
    }

    const caret = (beforeText + inserted).length + 1;
    model.value[field.value] = beforeText + inserted + ' ' + afterText;
    query.value = null;
    lastSelectionStart = null;
    // Vue writes the new value to the textarea on the next render, which moves
    // the caret to the end. Place it after the inserted text once that happens.
    nextTick(() => {
      textarea.value.focus();
      textarea.value.setSelectionRange(caret, caret);
    });
  };

  const focusTextarea = () => {
    if (!textarea.value) { return; }
    const caret = lastSelectionStart ?? textarea.value.selectionStart;
    textarea.value.focus();
    textarea.value.setSelectionRange(caret, caret);
  };

  const updatePopup = () => {
    if (!textarea.value) { return; }
    const coords = getCaretCoordinates(textarea.value, textarea.value.selectionStart - query.value.length);
    suggestionListStyles.value = {
      position: 'absolute',
      top: ((coords.top - textarea.value.scrollTop) + coords.height + 16) + 'px',
      left: coords.left + 'px'
    };
  };

  return {
    onKeyUp,
    onKeyDown,
    respondToKey,
    selectRow,
    focusTextarea,
    updatePopup
  };
}
