<script setup lang="js">
import { computed, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import { debounce, isEmpty } from 'lodash-es';
import AppConfig from '@/shared/services/app_config';
import Records from '@/shared/services/records';
import Flash from '@/shared/services/flash';
import EventBus from '@/shared/services/event_bus';
import GroupAbility from '@/shared/abilities/group_ability';

const route = useRoute();
const router = useRouter();
const { t } = useI18n();

const realGroup = computed(() => Records.groups.fuzzyFind(route.params.key));
const canUpdate = computed(() => Boolean(realGroup.value && GroupAbility.canUpdate(realGroup.value)));

const formRef = ref(null);
const coverPhotoInput = ref(null);
const logoInput = ref(null);
const draft = ref(null);
const saving = ref(false);
const uploading = ref(false);
const progress = ref(0);
const hostname = AppConfig.theme.canonical_host;

const groupNameLabel = computed(() => (draft.value?.parentId ? 'group_form.group_name' : 'group_form.organization_name'));
const groupNamePlaceholder = computed(() => (draft.value?.parentId ? 'group_form.group_name_placeholder' : 'group_form.organization_name_placeholder'));

const suggestHandle = debounce(() => {
  if (!draft.value || !isEmpty(draft.value.handle)) { return; }
  const parentHandle = draft.value.parentId ? draft.value.parent()?.handle : null;
  Records.groups.getHandle({ name: draft.value.name, parentHandle }).then(data => {
    if (draft.value && isEmpty(draft.value.handle)) { draft.value.handle = data.handle; }
  });
}, 500);

watch(() => realGroup.value?.id, () => {
  if (!realGroup.value) { return; }
  draft.value = realGroup.value.clone();
  suggestHandle();
  EventBus.$emit('currentComponent', {
    page: 'groupPage',
    title: realGroup.value.name,
    group: realGroup.value
  });
}, { immediate: true });

function validate(field) {
  return [() => !draft.value?.errors?.[field] || draft.value.errors[field][0]];
}

async function submit() {
  if (!draft.value || saving.value) { return; }
  saving.value = true;
  try {
    const oldHandle = realGroup.value?.handle;
    const data = await draft.value.save();
    Flash.success('group_form.messages.group_updated');
    const saved = data?.groups?.[0];
    if (saved?.handle && saved.handle !== oldHandle) {
      router.replace(`/${saved.handle}/settings/profile`);
    }
  } catch (error) {
    formRef.value?.validate();
    Flash.serverError(error, ['name', 'handle']);
  } finally {
    saving.value = false;
  }
}

function selectCoverPhoto() {
  coverPhotoInput.value?.click();
}

function selectLogo() {
  logoInput.value?.click();
}

function uploadCoverPhoto() {
  const file = coverPhotoInput.value?.files?.[0];
  if (!file || !realGroup.value) { return; }
  uploading.value = true;
  Records.groups.remote.onUploadSuccess = response => {
    Records.importJSON(response);
    uploading.value = false;
  };
  Records.groups.remote.upload(`${realGroup.value.id}/upload_photo/cover_photo`, file, {}, args => {
    progress.value = (args.loaded / args.total) * 100;
  });
}

function uploadLogo() {
  const file = logoInput.value?.files?.[0];
  if (!file || !realGroup.value) { return; }
  uploading.value = true;
  Records.groups.remote.onUploadSuccess = response => {
    Records.importJSON(response);
    uploading.value = false;
  };
  Records.groups.remote.upload(`${realGroup.value.id}/upload_photo/logo`, file, {}, args => {
    progress.value = (args.loaded / args.total) * 100;
  });
}

function removeCoverPhoto() {
  if (!realGroup.value) { return; }
  Records.groups.remote.destroy(`${realGroup.value.id}/remove_photo/cover_photo`).then(response => {
    Records.importJSON(response);
    Flash.success('group_form.messages.cover_photo_removed');
  });
}

function removeLogo() {
  if (!realGroup.value) { return; }
  Records.groups.remote.destroy(`${realGroup.value.id}/remove_photo/logo`).then(response => {
    Records.importJSON(response);
    Flash.success('group_form.messages.logo_removed');
  });
}
</script>

<template lang="pug">
.group-settings-profile.pt-4
  loading(v-if="!realGroup")
  v-alert(v-else-if="!canUpdate" type="error" variant="tonal") {{ t('error_page.forbidden') }}
  v-form(v-else-if="draft" ref="formRef" @submit.prevent="submit")
    v-card.group-form(variant="flat")
      v-card-title.px-5.pt-4 {{ t('group_form.profile') }}
      v-card-text.px-5
        v-overlay(v-model="uploading")
          .d-flex.justify-center.align-center
            v-progress-circular(:size="64" :model-value="progress")
        v-img.group_form__file-select.rounded(cover :aspect-ratio="4/1" :src="realGroup.coverUrl" @click="selectCoverPhoto")
        group-avatar.group_form__file-select.group_form__logo(:group="realGroup" :size="64" @click="selectLogo")
        .v-input
          label.v-label.v-label--active.lmo-font-12px
            a(@click="selectCoverPhoto") {{ t('group_form.upload_background') }}
            space
            | (2048x512 px)
            space
            a.group-form__remove-cover-photo(v-if="realGroup.coverUrl" @click="removeCoverPhoto") {{ t('group_form.remove_background') }}
            space
            span {{ t('common.or') }}
            space
            a(@click="selectLogo") {{ t('group_form.upload_logo') }}
            space
            | (256x256 px)
            space
            a.group-form__remove-logo(v-if="realGroup.logoUrl" @click="removeLogo") {{ t('group_form.remove_logo') }}
        v-text-field.group-form__name#group-name.mt-4(
          v-model="draft.name"
          :placeholder="t(groupNamePlaceholder)"
          :rules="validate('name')"
          maxlength="255"
          :label="t(groupNameLabel)"
        )
        div(v-if="!draft.parentId || (draft.parentId && draft.parent()?.handle)")
          v-text-field.group-form__handle#group-handle(
            v-model="draft.handle"
            :hint="realGroup.handle && draft.handle !== realGroup.handle ? t('group_form.handle_changed_hint') : t('group_form.group_handle_hint_new', { host: hostname, handle: draft.handle })"
            :rules="validate('handle')"
            maxlength="100"
            :label="t('group_form.handle')"
          )
        input.d-none.change-picture-form__file-input(type="file" ref="coverPhotoInput" @change="uploadCoverPhoto" accept="image/png, image/jpeg, image/webp")
        input.d-none.change-picture-form__file-input(type="file" ref="logoInput" @change="uploadLogo" accept="image/png, image/jpeg, image/webp")
        lmo-textarea.group-form__group-description(
          :model="draft"
          field="description"
          :placeholder="t('group_form.description_placeholder')"
          :label="t('group_form.description')"
        )
      v-card-actions.px-5.pb-4
        help-btn.group-form__guide-link(path="user_manual/groups/settings/profile")
        v-spacer
        v-btn.group-form__submit-button(color="primary" variant="elevated" type="submit" :loading="saving") {{ t('common.action.save_changes') }}
</template>

<style scoped>
.lmo-font-12px {
  font-size: 12px;
}
.group_form__file-select {
  cursor: pointer;
}
.group_form__logo {
  margin-left: 8px;
  margin-top: -104px;
  border-radius: 8px;
}
</style>
