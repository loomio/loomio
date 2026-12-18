const MARKDOWN_TASK_PATTERN = /^[ \t]*[-+*][ \t]+\[([ xX\-~])\][ \t]+.+$/;
const MARKDOWN_FENCE_PATTERN = /^[ \t]*(?:```|~~~)/;
const HTML_TASK_ITEM_TAG_PATTERN = /<li\b[^>]*\bdata-type=(?:"taskItem"|'taskItem'|taskItem)[^>]*>/gi;

const RICH_TEXT_FIELDS = [
  ['body', 'bodyFormat'],
  ['description', 'descriptionFormat'],
  ['details', 'detailsFormat'],
  ['statement', 'statementFormat']
];

export function checklistProgress(content, format = 'html') {
  const text = String(content || '');
  if (!text) { return { done: 0, total: 0, dismissed: 0 }; }

  if (format === 'md') {
    if (!text.includes('[')) { return { done: 0, total: 0, dismissed: 0 }; }
    let done = 0;
    let total = 0;
    let dismissed = 0;
    let inFence = false;

    for (const line of text.split(/\r?\n/)) {
      if (MARKDOWN_FENCE_PATTERN.test(line)) {
        inFence = !inFence;
        continue;
      }
      if (inFence) { continue; }

      const match = line.match(MARKDOWN_TASK_PATTERN);
      if (!match) { continue; }

      const marker = match[1];
      if (marker === '-' || marker === '~') {
        dismissed += 1;
      } else {
        total += 1;
        if (marker === 'x' || marker === 'X') { done += 1; }
      }
    }
    return { done, total, dismissed };
  }

  if (!text.includes('taskItem')) { return { done: 0, total: 0, dismissed: 0 }; }

  let done = 0;
  let total = 0;
  let dismissed = 0;
  HTML_TASK_ITEM_TAG_PATTERN.lastIndex = 0;
  let match;
  while ((match = HTML_TASK_ITEM_TAG_PATTERN.exec(text)) !== null) {
    const tag = match[0];
    if (/\sdata-dismissed=(?:"true"|'true'|true)(?=[\s/>])/i.test(tag)) {
      dismissed += 1;
    } else {
      total += 1;
      if (/\sdata-checked=(?:"true"|'true'|true)(?=[\s/>])/i.test(tag)) { done += 1; }
    }
  }

  return { done, total, dismissed };
}

export function recordChecklistProgress(record) {
  if (!record) { return { done: 0, total: 0, dismissed: 0 }; }

  for (const [field, formatField] of RICH_TEXT_FIELDS) {
    if (record[field] != null) {
      return checklistProgress(record[field], record[formatField] || 'html');
    }
  }

  return { done: 0, total: 0, dismissed: 0 };
}
