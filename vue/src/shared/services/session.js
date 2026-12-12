import AppConfig     from '@/shared/services/app_config';
import Records       from '@/shared/services/records';
import LmoUrlService from '@/shared/services/lmo_url_service';
import RestfulClient from '@/shared/record_store/restful_client';
import EventBus      from '@/shared/services/event_bus';
import { hardReload } from '@/shared/helpers/window';
import { compact } from 'lodash-es';
import { I18n, loadLocaleMessages } from '@/i18n';
import PushSubscriptionService from '@/shared/services/push_subscription_service';
import { signOutSession } from '@/shared/services/session_logout.mjs';
import { bootData, clearInitialData } from '@/shared/services/initial_data';

export default new class Session {
  returnTo() {
    const h = new URL(window.location.href);
    return h.pathname + h.search;
  }
    
  defaultFormat() {
    if (this.user().experiences['html-editor.uses-markdown']) {
      return 'md';
    } else {
      return 'html';
    }
  }

  apply(data) {
    if (data !== bootData) clearInitialData();
    AppConfig['currentUserId'] = data.current_user_id
    AppConfig['pendingIdentity'] = data.pending_identity;
    Records.importJSON(data);
    AppConfig.groupsLoaded = !!data.groups_loaded;
    const user = this.user();
    loadLocaleMessages(I18n, user.locale);

    if (this.isSignedIn()) {
      if (user.autodetectTimeZone && user.timeZone !== AppConfig.timeZone) {
        Records.users.setTimeZone(AppConfig.timeZone).then(() => {
          user.timeZone = AppConfig.timeZone;
        }).catch(error => {
          console.warn('Could not save the detected time zone', error);
        });
      }
      EventBus.$emit('signedIn', user);
    }

    return user;
  }

  signOut(redirectTo = '/') {
    const target = typeof redirectTo === 'string' && redirectTo.startsWith('/') && !redirectTo.startsWith('//') ? redirectTo : '/';
    return signOutSession({
      disableBrowser: () => PushSubscriptionService.disableBrowser(),
      clearCurrentUser: () => { AppConfig.currentUserId = null; },
      destroySession: () => Records.sessions.remote.destroy(''),
      reload: () => hardReload(target)
    });
  }

  // Read from AppConfig so computed queries re-run when the signed-in user changes.
  get userId() {
    return AppConfig.currentUserId;
  }

  isSignedIn() {
    return Boolean(AppConfig.currentUserId);
  }

  user() {
    return Records.users.find(AppConfig.currentUserId) || Records.users.build();
  }

  currentGroupId() {
    return (this.currentGroup != null) && this.currentGroup.id;
  }

  providerIdentity() {
    if (!AppConfig.pendingIdentity) { return; }
    const validProviders = AppConfig.identityProviders.map(p => p.name);
    if (validProviders.includes(AppConfig.pendingIdentity.identity_type)) { return AppConfig.pendingIdentity; }
  }
};
