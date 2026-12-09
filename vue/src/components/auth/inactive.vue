<script lang="js">
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import Flash from '@/shared/services/flash';
import AuthModalMixin from '@/mixins/auth_modal';
import openModal      from '@/shared/helpers/open_modal';
import AuthService from '@/shared/services/auth_service';
import AppConfig from '@/shared/services/app_config';

export default {
  mixins: [AuthModalMixin],
  props: {
    user: Object
  },
  data() {
    return {siteName: AppConfig.theme.site_name};
  }
}

</script>
<template lang="pug">
v-card.auth-inactive(:title="$t('profile_page.messages.deactivated')")
  template(v-slot:append)
    auth-back-button(@click='user.authForm = null')
  v-sheet.mx-4.pb-4.text-center
    p.text-title-large {{user.email}}
    p(v-t="'devise.failure.inactive'")
    v-btn.mt-4(to="/contact" v-t="{path: 'user_dropdown.contact_site_name', args: {site_name: siteName}}")
</template>
