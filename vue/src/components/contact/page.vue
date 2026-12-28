<script lang="js">
import Session   from '@/shared/services/session';
import Records   from '@/shared/services/records';
import AppConfig from '@/shared/services/app_config';
import EventBus  from '@/shared/services/event_bus';
import Flash     from '@/shared/services/flash';

const MAX_ATTACHMENTS = 3;
const MAX_ATTACHMENT_BYTES = 5 * 1024 * 1024;
const ALLOWED_IMAGE_TYPES = ['image/png', 'image/jpeg', 'image/webp', 'image/gif'];

function readFileAsBase64(file) {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => {
      const result = String(reader.result || '');
      const base64 = result.includes(',') ? result.split(',')[1] : result;
      resolve(base64);
    };
    reader.onerror = () => reject(reader.error || new Error('Failed to read file'));
    reader.readAsDataURL(file);
  });
}

export default {
  data() {
    return {
      message: Records.contactMessages.build(),
      selectedFiles: [],
      attachmentError: '',
      readingAttachments: false,
      submitting: false,
      contactEmail: AppConfig.contactEmail,
      needMessage: false
    };
  },

  mounted() {
    EventBus.$emit('currentComponent', {
      titleKey: 'contact_message_form.alt_title',
      page: 'inboxPage'
    });
  },

  created() {
    if (this.isLoggedIn) {
      this.message.name = Session.user().name;
      this.message.email = Session.user().email;
      this.message.userId = Session.userId;
      this.message.subject = this.$route.query.subject;
    }
  },

  methods: {
    async onFilesChanged(files) {
      this.attachmentError = '';
      this.message.attachments = [];
      const list = Array.isArray(files) ? files : (files ? [files] : []);
      if (list.length > MAX_ATTACHMENTS) {
        this.attachmentError = `Maximum ${MAX_ATTACHMENTS} images.`;
        this.selectedFiles = list.slice(0, MAX_ATTACHMENTS);
      } else {
        this.selectedFiles = list;
      }

      if (this.selectedFiles.length === 0) return;

      this.readingAttachments = true;
      try {
        const encoded = [];
        for (const file of this.selectedFiles) {
          if (!ALLOWED_IMAGE_TYPES.includes(file.type)) {
            this.attachmentError = 'Please attach PNG, JPEG, WebP, or GIF images.';
            this.message.attachments = [];
            return;
          }
          if (file.size > MAX_ATTACHMENT_BYTES) {
            this.attachmentError = 'Each image must be smaller than 5 MB.';
            this.message.attachments = [];
            return;
          }
          const data = await readFileAsBase64(file);
          encoded.push({
            filename: file.name || 'screenshot.png',
            content_type: file.type,
            data
          });
        }
        this.message.attachments = encoded;
      } catch (_err) {
        this.attachmentError = 'Could not read the selected image. Please try again.';
        this.message.attachments = [];
      } finally {
        this.readingAttachments = false;
      }
    },

    submit() {
      if (this.attachmentError || this.readingAttachments) return;
      if (this.message.message) {
        this.submitting = true;
        return this.message.save()
        .then(() => {
          const name = this.message.name;
          this.message = Records.contactMessages.build();
          this.selectedFiles = [];
          this.attachmentError = '';
          Flash.success('contact_message_form.success_via_email', { name });
          if (this.isLoggedIn) {
            this.message.name = Session.user().name;
            this.message.email = Session.user().email;
            this.message.userId = Session.userId;
          }
          this.needMessage = false;
        })
        .finally(() => {
          this.submitting = false;
        });
      } else {
        this.needMessage = true;
      }
    }
  },

  computed: {
    isLoggedIn() {
      return Session.isSignedIn();
    }
  }
};
</script>

<template lang="pug">
v-main
  v-container.contact-page
    v-card.contact-form(:title="$t('contact_message_form.title')").max-width-800
      v-card-item.text-body-medium
        p(v-t="'contact_message_form.respond_asap'")
        p(v-t="'contact_message_form.happy_to_help_with'")

      v-card-item
        div(v-if='!isLoggedIn')
          v-text-field(:label="$t('contact_message_form.name_label')" :placeholder="$t('contact_message_form.name_placeholder')" v-model='message.name')
          validation-errors(:subject='message', field='name')
        div(v-if='!isLoggedIn')
          v-text-field(:label="$t('contact_message_form.email_label')" :placeholder="$t('contact_message_form.email_placeholder')", v-model='message.email')
          validation-errors(:subject='message', field='email')

        v-text-field(:label="$t('contact_message_form.subject_label')" :placeholder="$t('contact_message_form.subject_placeholder')", v-model='message.subject')
        validation-errors(:subject='message', field='subject')

        v-textarea(:label="$t('contact_message_form.message_label')" v-model='message.message', :placeholder="$t('contact_message_form.message_placeholder')")
        v-alert(type="info" v-if="needMessage")
          span(v-t="'contact_message_form.need_message'")
        validation-errors(:subject='message', field='message')

        v-file-input.mt-2(
          :model-value="selectedFiles"
          @update:model-value="onFilesChanged"
          :label="$t('common.attachments')"
          accept="image/png,image/jpeg,image/webp,image/gif"
          multiple
          chips
          show-size
          clearable
          prepend-icon=""
          prepend-inner-icon="$paperclip"
          :error-messages="attachmentError ? [attachmentError] : []"
          hint="PNG, JPEG, WebP, or GIF (max 3 images, 5 MB each)"
          persistent-hint
        )
        validation-errors(:subject='message', field='attachments')

        p.text-medium-emphasis.mt-4(v-html="$t('contact_message_form.contact_us_email', { email: contactEmail })")
      v-card-actions
        v-spacer
        v-btn(color="primary" @click='submit' variant="elevated" :loading="submitting || readingAttachments" :disabled="submitting || readingAttachments || Boolean(attachmentError)")
          span(v-t="'contact_message_form.send_message'")
</template>
