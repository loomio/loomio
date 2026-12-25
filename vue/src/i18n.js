import { nextTick } from 'vue';
import { createI18n } from 'vue-i18n';
import enData from '@/../../config/locales/client.en.yml';

const clientLocales = import.meta.glob([
  '/../config/locales/client.*.yml',
  '!/../config/locales/client.en.yml'
])
const dateLocales = import.meta.glob([
  '/node_modules/date-fns/locale/*.js',
  '!/node_modules/date-fns/locale/en-US.js',
  '!/node_modules/date-fns/locale/cdn*.js',
  '!/node_modules/date-fns/locale/index.js',
  '!/node_modules/date-fns/locale/types.js',
])
import defaultLocale from 'date-fns/locale/en-US';

const en = enData.en
const loadedLocales = ['en'];
export var dateLocale = defaultLocale
import * as Sentry from '@sentry/vue';

const fixCase = function(locale) {
  const splits = locale.replace('-', '_').split('_');
  return compact([splits[0].toLowerCase(), splits[1] && splits[1].toUpperCase()]).join('_');
};

const loomioLocale = locale => locale.replace('-', '_');

const dateFnsLocale = function(locale) {
  if (locale.startsWith('nl')) { return 'nl'; }
  return locale.replace('_','-');
};

export function setupI18n(options = {
  legacy: false,
  locale: 'en',
  fallbackLocale: 'en',
  messages: {en},
  silentTranslationWarn: false,
  warnHtmlInMessage: 'off',
  warnHtmlMessage: false,
  // Escape HTML in interpolation parameters. Many translations are rendered
  // with v-html and interpolate user-controlled values (discussion/poll
  // titles, user names) — without this, a title like `<img onerror=…>` is a
  // stored XSS. The message templates keep their own markup; only the injected
  // params are escaped.
  escapeParameterHtml: true
}){
  const i18n = createI18n(options)
  setI18nLanguage(i18n, options.locale)
  return i18n
}

export const I18n = setupI18n();

export async function loadLocaleMessages(i18n, locale) {
  if (i18n.global.locale.value == locale) {
    return nextTick();
  }

  if (locale != 'en') {
    const dateLocaleKey = `/node_modules/date-fns/locale/${dateFnsLocale(locale)}.js`
    const clientLocaleKey = `../config/locales/client.${loomioLocale(locale)}.yml`

    if (!dateLocales[dateLocaleKey]){
      Sentry.captureMessage(`missing dateLocale: ${dateLocaleKey}`)
      return false
    }

    if (!clientLocales[clientLocaleKey]){
      Sentry.captureMessage(`missing clientLocale: ${clientLocaleKey}`)
      return false
    }

    const [dateMessages, appMessages] = await Promise.all([
      dateLocales[dateLocaleKey](),
      clientLocales[clientLocaleKey](),
    ])
    const localeData = appMessages.default

    if (!localeData) {
      Sentry.captureMessage(`missing default export: ${clientLocaleKey}`, {
        level: 'warning',
        extra: {
          locale,
          moduleKeys: Object.keys(appMessages),
          documentVisibility: document.visibilityState,
        },
      })
      return false
    }

    const localeMessages = localeData[locale]

    if (!localeMessages) {
      Sentry.captureMessage(`empty clientLocale: ${clientLocaleKey}`, {
        level: 'warning',
        extra: {
          locale,
          moduleDefaultKeys: Object.keys(localeData),
          documentVisibility: document.visibilityState,
        },
      })
      return false
    }

    dateLocale = dateMessages?.default || defaultLocale;
    i18n.global.setLocaleMessage(locale, localeMessages)
  }

  setI18nLanguage(i18n, locale);

  return nextTick()
}

export function setI18nLanguage(i18n, locale) {
  i18n.global.locale.value = locale
  document.querySelector('html').setAttribute('lang', locale)
}
