export const MENTION_QUERY_LENGTH_MAX = 60;
export const MENTION_INITIAL_SECTION_LIMIT = 5;
export const MENTION_INITIAL_GROUP_LIMIT = 3;

export function isLinkableMention(item) {
  return item?.type === 'thread' || item?.type === 'group_link';
}

export function mentionItemKey(item) {
  if (item.type === 'thread') { return `thread:${item.id}`; }
  if (item.type === 'group_link') { return `group_link:${item.id}`; }
  return `handle:${item.handle}`;
}

export function isValidMentionQuery(query) {
  if (typeof query !== 'string') { return false; }
  if (query.length > MENTION_QUERY_LENGTH_MAX) { return false; }
  if (/^\s/.test(query) || /\s{2,}/.test(query)) { return false; }
  return true;
}

export function extractMdMentionQuery(textBeforeCaret) {
  // Avoid lookbehind: supported Safari versions cannot parse it.
  const match = /(?:^|[^\p{L}\p{N}_])@([^\n@]*)$/u.exec(String(textBeforeCaret || ''));
  if (!match) { return null; }
  const query = match[1];
  return isValidMentionQuery(query) ? query : null;
}

export function formatMarkdownThreadLink(name, url) {
  const escapedName = String(name || '')
    .replace(/\r\n?|\n/g, ' ')
    .replace(/[\\[\]]/g, '\\$&');
  const escapedUrl = String(url || '').replace(/[\s<>()\\"]/g, character => {
    return encodeURIComponent(character).replace(/[()]/g, bracket => `%${bracket.charCodeAt(0).toString(16)}`);
  });
  return `[${escapedName}](${escapedUrl})`;
}

export function mentionItemsMatching(items, query) {
  const people = [];
  const groups = [];
  const threads = [];
  for (const item of items) {
    if (item.type === 'thread') {
      threads.push(item);
    } else if (item.type === 'group_link') {
      groups.push(item);
    } else {
      people.push(item);
    }
  }

  const queryNormalized = (query || '').toLowerCase();
  if (!queryNormalized) {
    if (!threads.length && !groups.length) { return people; }
    return [
      ...people.slice(0, MENTION_INITIAL_SECTION_LIMIT),
      ...threads.slice(0, MENTION_INITIAL_SECTION_LIMIT),
      ...groups.slice(0, MENTION_INITIAL_GROUP_LIMIT)
    ];
  }

  const matchedPeople = people
    .filter(item => {
      const name = (item.name || '').toLowerCase();
      const handle = (item.handle || '').toLowerCase();
      return name.startsWith(queryNormalized) ||
             handle.startsWith(queryNormalized) ||
             name.includes(` ${queryNormalized}`);
    })
    .sort((a, b) => {
      const rankOf = item => {
        const name = (item.name || '').toLowerCase();
        const handle = (item.handle || '').toLowerCase();
        return name.startsWith(queryNormalized) || handle.startsWith(queryNormalized) ? 0 : 1;
      };
      return rankOf(a) - rankOf(b);
    });

  const matchedGroups = groups
    .filter(item => {
      const name = (item.name || '').toLowerCase();
      const fullName = (item.full_name || '').toLowerCase();
      return name.includes(queryNormalized) || fullName.includes(queryNormalized);
    })
    .sort((a, b) => {
      const rankOf = item => {
        const name = (item.name || '').toLowerCase();
        if (name.startsWith(queryNormalized)) { return 0; }
        if (name.includes(` ${queryNormalized}`)) { return 1; }
        return 2;
      };
      return rankOf(a) - rankOf(b);
    });

  const matchedThreads = threads
    .filter(item => (item.name || '').toLowerCase().includes(queryNormalized))
    .sort((a, b) => {
      const rankOf = item => {
        const name = (item.name || '').toLowerCase();
        if (name.startsWith(queryNormalized)) { return 0; }
        if (name.includes(` ${queryNormalized}`)) { return 1; }
        return 2;
      };
      return rankOf(a) - rankOf(b);
    });

  return [...matchedPeople, ...matchedThreads, ...matchedGroups];
}

export function threadTargetKey(target) {
  if (target.type === 'top') { return 'top'; }
  if (target.type === 'heading' && target.sequence_id) {
    return `heading:${target.sequence_id}:${target.id}`;
  }
  return `${target.type}:${target.id}`;
}

export function userHasOtherOrgs(currentGroup, userGroups = []) {
  if (!currentGroup || !Array.isArray(userGroups) || !userGroups.length) { return false; }

  const currentOrgId = currentGroup.parentId || currentGroup.id;
  if (!currentOrgId) { return false; }

  return userGroups.some(group => {
    if (!group || group.archivedAt) { return false; }
    const orgId = group.parentId || group.id;
    return Boolean(orgId && orgId !== currentOrgId);
  });
}

export function filterThreadTargets(targets, query) {
  const queryNormalized = (query || '').trim().toLowerCase();
  if (!queryNormalized) { return targets; }

  return targets.filter(target => {
    const name = (target.name || '').toLowerCase();
    const author = (target.author_name || '').toLowerCase();
    return name.includes(queryNormalized) || author.includes(queryNormalized);
  });
}

export function formatThreadTargetLinkLabel(thread, target) {
  if (!target || target.type === 'top') {
    return thread.name;
  }

  const place = target.type === 'comment' && target.author_name
    ? `${target.author_name}: ${target.name}`
    : target.name;

  if (thread.is_current) {
    return place;
  }

  return `${thread.name} › ${place}`;
}
