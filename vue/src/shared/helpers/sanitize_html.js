import DOMPurify from 'dompurify';

// Mirror HasRichText::ALLOWED_TAGS (plus <ins> for revision history diffs).
const ALLOWED_TAGS = [
  'strong', 'em', 'b', 'i', 'p', 's', 'del', 'ins', 'code', 'pre',
  'big', 'div', 'small', 'hr', 'br', 'span', 'mark',
  'h1', 'h2', 'h3', 'h4', 'h5', 'h6',
  'ul', 'ol', 'li', 'abbr', 'a', 'img', 'video', 'audio', 'blockquote',
  'table', 'thead', 'tbody', 'tfoot', 'th', 'tr', 'td',
  'iframe', 'u', 'sup', 'sub'
];

// Mirror HasRichText::ALLOWED_ATTRIBUTES (plus rel, allowfullscreen, and heading id).
const ALLOWED_ATTR = [
  'href', 'src', 'alt', 'title', 'data-type', 'data-iframe-container', 'data-done',
  'data-mention-id', 'poster', 'controls', 'data-author-id', 'data-uid', 'data-checked',
  'data-dismissed', 'data-due-on', 'data-color', 'data-remind', 'width', 'height',
  'target', 'rel', 'colspan', 'rowspan', 'data-text-align', 'allowfullscreen', 'id'
];

const SANITIZE_OPTIONS = {
  ALLOWED_TAGS,
  ALLOWED_ATTR,
  ALLOW_DATA_ATTR: false,
  FORBID_ATTR: ['srcdoc', 'style']
};

const EXTERNAL_LINK_REL = 'nofollow ugc noreferrer noopener';

function isExternalLink(href) {
  const trimmed = String(href || '').trim();
  if (!trimmed || trimmed.startsWith('#') || /^(mailto|tel):/i.test(trimmed)) {
    return false;
  }

  const origin = typeof window !== 'undefined' ? window.location.origin : '';
  if (!origin || origin === 'null') {
    return /^(https?:)?\/\//i.test(trimmed);
  }

  try {
    return new URL(trimmed, origin).origin !== origin;
  } catch {
    return false;
  }
}

DOMPurify.addHook('afterSanitizeAttributes', node => {
  if (node.hasAttribute('id') && !/^H[1-6]$/.test(node.tagName)) {
    node.removeAttribute('id');
  }

  if (node.tagName === 'A') {
    const href = node.getAttribute('href');
    if (isExternalLink(href)) {
      node.setAttribute('target', '_blank');
      node.setAttribute('rel', EXTERNAL_LINK_REL);
    } else if (node.hasAttribute('target') && node.getAttribute('target') !== '_blank') {
      node.removeAttribute('target');
    }
  }
});

// Sanitize rendered rich-text HTML at the browser boundary using the same
// allow-list and external-link policy as HasRichText so parser differentials
// (such as raw HTML attributes split across Markdown blocks, regex-based HTML
// diffs, or unsanitized translations) cannot inject scripts, inline styles, or
// unexpected attributes into the DOM.
export function sanitizeHtml(html) {
  if (!html) { return ''; }
  return DOMPurify.sanitize(String(html), SANITIZE_OPTIONS);
}
