// Deterministic synchronous 64-bit FNV-1a hash (two independent 32-bit lanes)
// used to key dismissed system notice text in user.experiences.
export function noticeHash(text) {
  const input = String(text ?? '');
  let h1 = 0x811c9dc5;
  let h2 = 0x050c5d1f;

  for (let i = 0; i < input.length; i += 1) {
    const code = input.charCodeAt(i);
    h1 = Math.imul(h1 ^ code, 0x01000193);
    h2 = Math.imul(h2 ^ code, 0x01000193);
  }

  return `${(h1 >>> 0).toString(16).padStart(8, '0')}${(h2 >>> 0).toString(16).padStart(8, '0')}`;
}
