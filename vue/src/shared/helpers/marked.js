import { marked } from 'marked';
import { clone } from 'lodash-es';
import parameterize from '@/shared/helpers/parameterize';
import { sanitizeHtml } from '@/shared/helpers/sanitize_html';
import { safeUrl } from './safe_url.mjs';
import { internalSpaRoute } from './internal_spa_route.mjs';
import { markedMention } from './marked_mention.mjs';

marked.use({ extensions: [markedMention] });

// marked (v4) does no protocol filtering, and the server-side HTML sanitizer
// never sees markdown link/image syntax — so `[x](javascript:...)` reaches the
// DOM verbatim. Drop any href/src whose scheme isn't safe.

export var customRenderer = function(opts) {
  const _super   = new marked.Renderer(opts);
  const renderer = clone(_super);

  renderer.paragraph = text => _super.paragraph(text);
  renderer.list = (body, ordered, start) => {
    const html = _super.list(body, ordered, start);
    return !ordered && body.includes('data-type="taskItem"')
      ? html.replace('<ul>', '<ul data-type="taskList">')
      : html;
  };
  renderer.listitem = (text, task, checked) => {
    if (task) {
      const cleaned = text.replace(/^<input[^>]*type="checkbox"[^>]*>\s*/, '');
      return `<li data-type="taskItem" data-checked="${checked ? 'true' : 'false'}"><p>${cleaned}</p></li>\n`;
    }
    const dismissedMatch = text.match(/^(<p>)?\[[-~]\]\s+/);
    if (dismissedMatch) {
      const cleaned = text.replace(/^(<p>)?\[[-~]\]\s+/, '$1');
      return `<li data-type="taskItem" data-checked="false" data-dismissed="true">${dismissedMatch[1] ? cleaned : `<p>${cleaned}</p>`}</li>\n`;
    }
    return _super.listitem(text);
  };
  renderer.tablecell = (text, flags) => _super.tablecell(text, flags);

  renderer.heading   = (text, level) => _super.heading(text, level, text, {slug: parameterize});

  renderer.link      = (href, title, text) => {
    const safe = safeUrl(href);
    const html = _super.link(safe, title, text);
    return internalSpaRoute(safe) ? html : html.replace('<a ', '<a rel="ugc noreferrer" target="_blank" ');
  };
  renderer.image     = (href, title, text) => _super.image(safeUrl(href), title, text);

  return renderer;
};
export var options = {gfm: true, breaks: true, smartypants: false, tables: true};

const renderOptions = Object.assign({ renderer: customRenderer() }, options);

export function renderMarkdown(source) {
  if (!source) { return ''; }
  return sanitizeHtml(marked(String(source), renderOptions));
}
