const ENTITIES = {
  '&lt;': '<',
  '&gt;': '>',
  '&quot;': '"',
  '&#39;': "'",
  '&apos;': "'",
  '&amp;': '&'
};

function decodeEntities(text) {
  return text.replace(/&(?:lt|gt|quot|#39|apos|amp);/g, entity => ENTITIES[entity]);
}

// Parses a server-formatted search highlight into plain-text and bold segments
// so callers render text nodes instead of HTML.
export function searchHighlightParts(highlight) {
  const input = String(highlight ?? '');
  if (!input) { return []; }

  const parts = [];
  const pattern = /<b>([\s\S]*?)<\/b>/g;
  let lastIndex = 0;
  let match;

  while ((match = pattern.exec(input)) !== null) {
    if (match.index > lastIndex) {
      parts.push({ text: decodeEntities(input.slice(lastIndex, match.index)), bold: false });
    }
    parts.push({ text: decodeEntities(match[1]), bold: true });
    lastIndex = pattern.lastIndex;
  }

  if (lastIndex < input.length) {
    parts.push({ text: decodeEntities(input.slice(lastIndex)), bold: false });
  }

  return parts;
}
