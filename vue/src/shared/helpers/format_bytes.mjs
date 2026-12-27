const UNITS = ['B', 'kB', 'MB', 'GB', 'TB', 'PB'];

export function formatBytes(bytes) {
  if (!Number.isFinite(bytes)) {
    throw new TypeError(`Expected a finite number, got ${typeof bytes}: ${bytes}`);
  }
  const sign = bytes < 0 ? '-' : '';
  const abs = Math.abs(bytes);
  if (abs < 1000) {
    return `${sign}${abs} B`;
  }
  const exponent = Math.min(Math.floor(Math.log10(abs) / 3), UNITS.length - 1);
  const value = Number((abs / (1000 ** exponent)).toPrecision(3));
  return `${sign}${value} ${UNITS[exponent]}`;
}
