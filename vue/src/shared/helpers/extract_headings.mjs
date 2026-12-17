import { marked } from 'marked';
import parameterize from '@/shared/helpers/parameterize';
import { customRenderer, options } from '@/shared/helpers/marked';

const BOLD_HEADING_MAX_LENGTH = 80;
const BOLD_HEADING_DISALLOWED_SELECTOR = 'a, img, br, input, table';

function normalizeWhitespace(text) {
  return String(text || '').replace(/\s+/g, ' ').trim();
}

// Match Rails String#parameterize (used by HasRichText::add_heading_ids and
// MentionsController) where apostrophes and non-word separators become "-".
export function headingAnchorId(text) {
  const sliced = String(text || '').slice(0, 60).trim();
  const separated = sliced.replace(/[^\p{L}\p{N}_-]+/gu, '-');
  return parameterize(separated, 60).replace(/^-+|-+$/g, '');
}

function isStandaloneBoldParagraph(node, root) {
  if (!node || node.tagName !== 'P' || node.parentNode !== root) { return false; }
  if (node.querySelector(BOLD_HEADING_DISALLOWED_SELECTOR)) { return false; }

  const meaningful = Array.from(node.childNodes).filter(child =>
    !(child.nodeType === Node.TEXT_NODE && !child.textContent.trim())
  );
  if (!meaningful.length) { return false; }
  if (!meaningful.every(child => child.nodeType === Node.ELEMENT_NODE && (child.tagName === 'STRONG' || child.tagName === 'B'))) {
    return false;
  }

  const text = normalizeWhitespace(node.textContent);
  if (!text || text.length > BOLD_HEADING_MAX_LENGTH) { return false; }
  if (!/[\p{L}\p{N}]/u.test(text)) { return false; }
  if (/[.!]$/.test(text)) { return false; }

  return true;
}

function isBoldLineHeading(node, root) {
  if (!isStandaloneBoldParagraph(node, root)) { return false; }
  const prev = node.previousElementSibling;
  if (prev && isStandaloneBoldParagraph(prev, root)) { return false; }
  const next = node.nextElementSibling;
  if (!next) { return false; }
  if (isStandaloneBoldParagraph(next, root)) { return false; }
  return true;
}

function headingEntriesFromRoot(root, { maxLevel = 6 } = {}) {
  const realNodes = Array.from(root.querySelectorAll('h1, h2, h3, h4, h5, h6'))
    .filter(node => Number(node.tagName[1]) <= maxLevel && normalizeWhitespace(node.textContent));

  const candidates = realNodes.length
    ? realNodes
    : (maxLevel >= 3 ? Array.from(root.children || []).filter(node => isBoldLineHeading(node, root)) : []);

  const seen = new Set();
  const entries = [];

  for (const node of candidates) {
    const level = node.tagName === 'P' ? 3 : Number(node.tagName[1]);
    const text = normalizeWhitespace(node.textContent);
    if (!text) { continue; }

    const id = node.getAttribute('id') || headingAnchorId(text);
    if (!id || seen.has(id)) { continue; }

    seen.add(id);
    entries.push({ node, id, text, level });
  }

  return entries;
}

// Stamp missing anchor IDs onto real and bold-line headings in rendered rich
// text so TOC and @ mention links scroll cleanly without mutating stored HTML.
export function stampHeadingAnchorIds(root) {
  if (!root?.querySelectorAll) { return; }

  for (const { node, id } of headingEntriesFromRoot(root, { maxLevel: 6 })) {
    if (!node.getAttribute('id')) {
      node.setAttribute('id', id);
    }
  }
}

// Extract h1..h{maxLevel} (and standalone bold-line) headings from rich-text
// HTML or Markdown, matching HasRichText::add_heading_ids and marked.js.
export function extractHeadings(content, format = 'html', { maxLevel = 3 } = {}) {
  if (!content || format === 'none') { return []; }

  const html = format === 'md'
    ? marked(String(content), { ...options, renderer: customRenderer() })
    : String(content);

  const template = document.createElement('template');
  template.innerHTML = html;

  const raw = headingEntriesFromRoot(template.content, { maxLevel }).map(({ id, text, level }) => ({
    id,
    text,
    level
  }));

  if (!raw.length) { return []; }

  const minLevel = Math.min(...raw.map(heading => heading.level));
  return raw.map(heading => ({
    ...heading,
    depth: heading.level - minLevel
  }));
}

function truncateAtWord(text, maxLength = 60) {
  const normalized = String(text || '').replace(/\s+/g, ' ').trim();
  if (normalized.length <= maxLength) { return normalized; }

  const slice = normalized.slice(0, maxLength);
  const lastSpace = slice.lastIndexOf(' ');
  const cutoff = lastSpace > maxLength * 0.5 ? slice.slice(0, lastSpace) : slice;
  return `${cutoff.trimEnd()}…`;
}

export function suggestPinnedTitle(model, fallbackName = '', { maxLength = 60 } = {}) {
  if (!model) { return ''; }

  if (model.title) {
    return model.title.replace(/<[^>]*>?/gm, '');
  }

  const raw = model.statement || model.body || '';
  const format = model.statement ? model.statementFormat : model.bodyFormat;
  const html = format === 'md'
    ? marked(String(raw), { ...options, renderer: customRenderer() })
    : String(raw);

  const parser = new DOMParser();
  const doc = parser.parseFromString(html, 'text/html');
  const heading = doc.querySelector('h1,h2,h3') ||
    Array.from(doc.body?.children || []).find(node => isBoldLineHeading(node, doc.body));
  if (heading?.textContent?.trim()) {
    return truncateAtWord(heading.textContent, maxLength);
  }

  doc.querySelectorAll('p, div, li, br, blockquote, pre, tr, hr').forEach(node => {
    node.insertAdjacentText('beforebegin', ' ');
    node.insertAdjacentText('afterend', ' ');
  });
  const text = (doc.body?.textContent || '').replace(/\s+/g, ' ').trim();
  if (text) {
    return truncateAtWord(text, maxLength);
  }

  return fallbackName || '';
}

export function resolvePinnedTitle(pinnedTitle, model, fallbackName = '', options = {}) {
  if (model?.title) {
    return model.title.replace(/<[^>]*>?/gm, '');
  }

  const saved = String(pinnedTitle || '').replace(/\s+/g, ' ').trim();
  const author = String(fallbackName || '').replace(/\s+/g, ' ').trim();
  if (saved && (!author || saved.toLowerCase() !== author.toLowerCase())) {
    return saved;
  }

  return suggestPinnedTitle(model, fallbackName, options) || saved;
}
