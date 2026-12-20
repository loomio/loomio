import EventBus from '@/shared/services/event_bus';
import SubscriptionService from '@/shared/services/subscription_service';
import NativeBridge from '@/shared/services/native_bridge.mjs';

const createFlashLevel = (level, duration, actionIcon = null) => (function(translateKey, translateValues, actionKey, actionFn) {
  if (translateKey) { return EventBus.$emit("flashMessage", {
    level,
    duration:   duration || 4000,
    message:    translateKey,
    options:    translateValues,
    action:     actionKey,
    actionFn,
    actionIcon
  }
  ); }
});

export default class Flash {
  static success = createFlashLevel('success');
  static undo =    createFlashLevel('success', 10000, 'mdi-undo');
  static info =    createFlashLevel('info');
  static warning = createFlashLevel('warning');
  static error =   createFlashLevel('error');
  static wait =    createFlashLevel('wait', 30000);

  static custom(text, level, duration, action, actionUrl) {
    if (level == null) { level = 'error'; }
    if (duration == null) { duration = 4000; }
    return EventBus.$emit("flashMessage", {
      text,
      level,
      duration,
      action,
      actionUrl
    });
  }

  static fromServer(flash) {
    if (!flash) { return; }
    if (flash.notice) { return Flash.custom(flash.notice, 'success'); }
    if (flash.alert) { return Flash.custom(flash.alert, 'error'); }
    if (flash.error) { return Flash.custom(flash.error, 'error'); }
  }

  static serverError(error, inlineFields = []) {
    if (!error || error.demoPreview) { return; }
    if (error.flash) { return Flash.fromServer(error.flash); }
    if (error.error) {
      const actionUrl = (error.action === 'upgrade' && !NativeBridge.isIOS()) ? SubscriptionService.upgradeUrl() : null;
      const action = actionUrl ? 'current_plan_button.upgrade' : null;
      Flash.custom(error.error, 'error', null, action, actionUrl);
    } else if (error.errors) {
      const inlineParts = [];
      const fullParts = [];
      Object.entries(error.errors).forEach(([field, messages]) => {
        if (inlineFields.includes(field)) {
          inlineParts.push(field);
        } else {
          fullParts.push(`${field}: ${[].concat(messages).join(', ')}`);
        }
      });
      const parts = [];
      if (inlineParts.length) { parts.push(`Please check: ${inlineParts.join(', ')}`); }
      fullParts.forEach(p => parts.push(p));
      Flash.custom(parts.join('. '));
    } else {
      Flash.error('common.check_for_errors_and_try_again');
    }
  }
};

window.Loomio.flash = Flash;
