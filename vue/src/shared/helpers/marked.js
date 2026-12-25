import { marked } from 'marked';
import parameterize from '@/shared/helpers/parameterize';
import { sanitizeHtml } from '@/shared/helpers/sanitize_html';
import { safeUrl } from './safe_url.mjs';
import { internalSpaRoute } from './internal_spa_route.mjs';
import { markedMention } from './marked_mention.mjs';

marked.use({ extensions: [markedMention] });

// marked does no protocol filtering, and the server-side HTML sanitizer never
// sees markdown link/image syntax — so `[x](javascript:...)` reaches the DOM
// verbatim. Drop any href/src whose scheme isn't safe.

export var customRenderer = function(opts) {
  const renderer = new marked.Renderer(opts);
  const superList = renderer.list;
  const superListitem = renderer.listitem;
  const superLink = renderer.link;
  const superImage = renderer.image;

  renderer.list = function(token) {
    const html = superList.call(this, token);
    return !token.ordered && html.includes('data-type="taskItem"')
      ? html.replace('<ul>', '<ul data-type="taskList">')
      : html;
  };
  renderer.listitem = function(token) {
    if (token.task) {
      const cleaned = this.parser.parse(token.tokens)
        .replace(/^<p>/, '')
        .replace(/<\/p>\n?$/, '')
        .replace(/^<input[^>]*type="checkbox"[^>]*>\s*/, '');
      return `<li data-type="taskItem" data-checked="${token.checked ? 'true' : 'false'}"><p>${cleaned}</p></li>\n`;
    }
    const html = superListitem.call(this, token);
    const inner = html.replace(/^<li>/, '').replace(/<\/li>\n?$/, '');
    const dismissedMatch = inner.match(/^(<p>)?\[[-~]\]\s+/);
    if (dismissedMatch) {
      const cleaned = inner.replace(/^(<p>)?\[[-~]\]\s+/, '$1');
      return `<li data-type="taskItem" data-checked="false" data-dismissed="true">${dismissedMatch[1] ? cleaned : `<p>${cleaned}</p>`}</li>\n`;
    }
    return html;
  };

  renderer.heading = function({ tokens, depth }) {
    const text = this.parser.parseInline(tokens);
    return `<h${depth} id="${parameterize(text)}">${text}</h${depth}>\n`;
  };

  renderer.link = function(token) {
    const safe = safeUrl(token.href);
    const html = superLink.call(this, { ...token, href: safe });
    return internalSpaRoute(safe) ? html : html.replace('<a ', '<a rel="ugc noreferrer" target="_blank" ');
  };
  renderer.image = function(token) {
    return superImage.call(this, { ...token, href: safeUrl(token.href) });
  };

  return renderer;
};
export var options = { gfm: true, breaks: true };

const renderOptions = Object.assign({ renderer: customRenderer() }, options);

export function renderMarkdown(source) {
  if (!source) { return ''; }
  return sanitizeHtml(marked(String(source), renderOptions));
}
