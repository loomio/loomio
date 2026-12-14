<script setup>
import { computed } from 'vue';
import Session from '@/shared/services/session';

const { error } = defineProps({
  error: Object
});

const isSignedIn = computed(() => Session.isSignedIn());
const currentEmail = computed(() => (isSignedIn.value ? Session.user().email : null));
const invitedEmail = computed(() => error?.invited_email || null);

function signOutHere() {
  Session.signOut(Session.returnTo());
}
</script>
<template lang="pug">
v-main.pb-12
  v-container
    .error-page.text-center
      v-alert.error-page__forbidden(v-if="error.status == 403" type="error")
        div(v-t="'error_page.forbidden_view'")
        div.mt-2(v-if="isSignedIn && invitedEmail && currentEmail") {{ $t('error_page.invited_account_mismatch', { invited_email: invitedEmail, current_email: currentEmail }) }}
        div.mt-2(v-else-if="isSignedIn && currentEmail") {{ $t('error_page.signed_in_account_tip_with_email', { email: currentEmail }) }}
        div.mt-2(v-else-if="isSignedIn" v-t="'error_page.signed_in_account_tip'")
        div.mt-3(v-if="isSignedIn")
          v-btn.error-page__sign-out(variant="outlined" color="white" size="small" @click="signOutHere") {{ $t('user_menu.sign_out') }}
      .error-page__page-not-found(v-t="'error_page.page_not_found'" v-if="error.status == 404")
      .error-page__internal-server-error(v-t="'error_page.internal_server_error'" v-if="error.status == 500")
</template>
