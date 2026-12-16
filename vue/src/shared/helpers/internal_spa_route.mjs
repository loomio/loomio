const SPA_PATH_PREFIXES = /^\/(?:d|p|g|u)\/[^/]/;
const SERVER_ONLY_SUFFIX = /\/export\/?$|\.[a-z0-9]{1,8}$/i;

export function internalSpaRoute(href, origin = typeof window !== 'undefined' ? window.location.origin : '') {
  if (!href || !origin || origin === 'null') { return null; }
  if (String(href).trim().startsWith('#')) { return null; }

  let url;
  try {
    url = new URL(href, origin);
  } catch {
    return null;
  }

  if (url.origin !== origin) { return null; }
  if (!SPA_PATH_PREFIXES.test(url.pathname)) { return null; }
  if (SERVER_ONLY_SUFFIX.test(url.pathname)) { return null; }

  return `${url.pathname}${url.search}${url.hash}`;
}

export function headingSelectorFromHash(hash, sequenceId = 0) {
  const id = String(hash || '').replace(/^#/, '');
  if (!id) { return null; }

  let decoded;
  try {
    decoded = decodeURIComponent(id);
  } catch {
    decoded = id;
  }
  if (!decoded) { return null; }

  const escaped = typeof CSS !== 'undefined' && CSS.escape
    ? CSS.escape(decoded)
    : decoded.replace(/[^\w-]/g, '\\$&');
  const scope = Number.isInteger(sequenceId) ? sequenceId : 0;
  return `.sequenceId-${scope} #${escaped}, #${escaped}`;
}
