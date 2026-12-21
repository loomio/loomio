import { ref } from 'vue';

export const THEME_STORAGE_KEY = 'loomio-theme';
export const currentThemePreference = ref('system');

export function normalizeThemePreference(value) {
  if (['dark', 'darkBlue'].includes(value)) return 'dark';
  if (['light', 'lightBlue'].includes(value)) return 'light';
  return 'system';
}

export function resolveThemeName(preference, themeConfig = {}, prefersDark = false) {
  const normalized = normalizeThemePreference(preference);
  if (normalized === 'dark') return 'dark';
  if (normalized === 'light') return 'light';
  const defaultTheme = prefersDark
    ? (themeConfig.default_dark_theme || 'dark')
    : (themeConfig.default_light_theme || 'light');
  return ['dark', 'darkBlue'].includes(defaultTheme) ? 'dark' : 'light';
}

export function syncThemePreference(preference, { persist = true } = {}) {
  const normalized = normalizeThemePreference(preference);
  currentThemePreference.value = normalized;
  if (persist) {
    try {
      window.localStorage?.setItem(THEME_STORAGE_KEY, normalized);
    } catch (_) {}
  }
  return normalized;
}
