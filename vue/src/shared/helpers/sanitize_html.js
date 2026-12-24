import DOMPurify from 'dompurify';

const SANITIZE_OPTIONS = {
  USE_PROFILES: { html: true },
  ADD_TAGS: ['iframe'],
  ADD_ATTR: ['target', 'allowfullscreen'],
  FORBID_ATTR: ['srcdoc']
};

// Sanitize rendered rich-text HTML at the browser boundary so parser
// differentials (such as raw HTML attributes split across Markdown blocks,
// regex-based HTML diffs, or unsanitized translations) cannot inject
// executable markup into the DOM.
export function sanitizeHtml(html) {
  if (!html) { return ''; }
  return DOMPurify.sanitize(String(html), SANITIZE_OPTIONS);
}
