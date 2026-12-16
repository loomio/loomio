<script lang="js">
import AppConfig      from '@/shared/services/app_config';
import LmoUrlService from '@/shared/services/lmo_url_service';
import Records  from '@/shared/services/records';
import Flash   from '@/shared/services/flash';
import EventBus   from '@/shared/services/event_bus';
import { groupPrivacy, groupPrivacyOptions, groupPrivacyStatement, groupMembershipGrantedUpon } from '@/shared/helpers/helptext';
import { isEmpty, debounce } from 'lodash-es';
import { useI18n } from 'vue-i18n';

export default
{
  props: {
    group: Object
  },

  setup() {
    const { t } = useI18n();
    return { t };
  },

  data() {
    return {
      groupUrl: (AppConfig.root_url + LmoUrlService.group(this.group)),
      tab: 'profile',
      isDisabled: false,
      uploading: false,
      progress: 0,
      hostname: AppConfig.theme.canonical_host,
      realGroup: Records.groups.find(this.group.id)
    };
  },

  mounted() {
    this.suggestHandle();
  },

  created() {
    this.suggestHandle = debounce(function() {
      // if group is new, suggest handle whenever name changes
      // if group is old, suggest handle only if handle is empty
      if (this.group.isNew() || isEmpty(this.group.handle)) {
        const parentHandle = this.group.parentId ?
          this.group.parent().handle
        :
          null;
        return Records.groups.getHandle({name: this.group.name, parentHandle}).then(data => {
          return this.group.handle = data.handle;
        });
      }
    }
    , 500);
  },

  methods: {
    groupMembershipGrantedUpon,
    validate(field) {
      return [ () => this.group.errors[field] === undefined || this.group.errors[field][0] ];
    },

    submit() {
      if (this.group.groupPrivacy == 'open') {
        this.group.discussionPrivacyOptions = 'public_only';
      } else {
        this.group.discussionPrivacyOptions = 'private_only';
      }

      this.group.parentMembersCanSeeDiscussions = (() => { switch (this.group.groupPrivacy) {
        case 'open':   return true;
        case 'closed': return this.group.parentMembersCanSeeDiscussions;
        case 'parent_members': return this.group.parentMembersCanSeeDiscussions;
        case 'secret': return false;
      } })();

      this.group.save().then(data => {
        this.isExpanded = false;
        const groupKey = data.groups[0].key;
        Flash.success(`group_form.messages.group_${this.actionName}`);
        EventBus.$emit('closeModal');
        this.$router.push(`/g/${groupKey}`);
      }).catch(error => {
        this.$refs.form.validate();
        Flash.serverError(error, ['name', 'handle', 'groupPrivacy', 'requestToJoinPrompt']);
      })
    },

    copyText(text) {
      navigator.clipboard.writeText(text).then(() => Flash.success('common.copied')
      , () => Flash.error('invitation_form.error'));
    },


    expandForm() {
      this.isExpanded = true;
    },

    privacyStringFor(privacy) {
      return this.$t(groupPrivacy(this.group, privacy),
        {parent: this.group.parentName()});
    },

    selectCoverPhoto() {
      return this.$refs.coverPhotoInput.click();
    },

    selectLogo() {
      return this.$refs.logoInput.click();
    },

    uploadCoverPhoto() {
      this.uploading = true;
      Records.groups.remote.onUploadSuccess = response => {
        Records.importJSON(response);
        this.uploading = false;
      };
      Records.groups.remote.upload(`${this.group.id}/upload_photo/cover_photo`, this.$refs.coverPhotoInput.files[0], {}, args => { return this.progress = (args.loaded / args.total) * 100; });
    },

    uploadLogo() {
      this.uploading = true;
      Records.groups.remote.onUploadSuccess = response => {
        Records.importJSON(response);
        this.uploading = false;
      };
      Records.groups.remote.upload(`${this.group.id}/upload_photo/logo`, this.$refs.logoInput.files[0], {}, args => { return this.progress = (args.loaded / args.total) * 100; });
    },

    removeCoverPhoto() {
      Records.groups.remote.destroy(`${this.group.id}/remove_photo/cover_photo`).then(response => {
        Records.importJSON(response);
        this.realGroup = Records.groups.find(this.group.id);
        Flash.success('group_form.messages.cover_photo_removed');
      });
    },

    removeLogo() {
      Records.groups.remote.destroy(`${this.group.id}/remove_photo/logo`).then(response => {
        Records.importJSON(response);
        this.realGroup = Records.groups.find(this.group.id);
        Flash.success('group_form.messages.logo_removed');
      });
    }
  },

  watch: {
    'group.groupPrivacy'() {
      if (this.group.membershipGrantedUpon == 'request' &&
          (this.group.groupPrivacy == 'secret' || (!this.group.parentId && this.group.groupPrivacy != 'open'))) {
        this.group.membershipGrantedUpon = 'approval';
      }
    }
  },

  computed: {
    addMembersRole: {
      get() {
        if (this.group.membersCanAddMembers) { return 'members'; }
        if (this.group.moderatorsCanAddMembers) { return 'moderators'; }
        return 'admins';
      },
      set(role) {
        this.group.membersCanAddMembers = role === 'members';
        this.group.moderatorsCanAddMembers = role === 'members' || role === 'moderators';
      }
    },

    guidePath() {
      return `user_manual/groups/settings/${this.tab}`;
    },

    cardTitle() {
      return this.group.parentId ? 'group_form.subgroup_settings' : 'group_form.group_settings'
    },

    membershipGrantedUponOptions() {
      if (AppConfig.features.app.create_user && !this.group.parentId) {
        return ['approval', 'invitation'];
      } else {
        return ['request', 'approval', 'invitation'];
      }
    },

    actionName() {
      if (this.group.isNew()) { return 'created'; } else { return 'updated'; }
    },

    titleLabel() {
      if (this.group.isParent()) {
        return "group_form.group_name";
      } else {
        return "group_form.subgroup_name";
      }
    },

    privacyOptions() {
      return groupPrivacyOptions(this.group);
    },

    privacyStatement() {
      return this.$t(groupPrivacyStatement(this.group),
        {parent: this.group.parentName()});
    },

    groupNamePlaceholder() {
      if (this.group.parentId) {
        return 'group_form.group_name_placeholder';
      } else {
        return 'group_form.organization_name_placeholder';
      }
    },

    groupNameLabel() {
      if (this.group.parentId) {
        return 'group_form.group_name';
      } else {
        return 'group_form.organization_name';
      }
    }
  }
};
</script>

<template lang="pug">
v-form(ref="form" @submit.prevent="submit")
  v-card.group-form(:title="$t(cardTitle)")
    template(v-slot:append)
      dismiss-modal-button(:model="group")

    v-card-subtitle
      v-tabs(v-model="tab")
        v-tab(value="profile")
          span(v-t="'group_form.profile'")
        v-tab.group-form__privacy-tab(value="privacy")
          span(v-t="'group_form.privacy'")
        v-tab.group-form__permissions-tab(value="permissions")
          span(v-t="'group_form.permissions'")

    v-tabs-window(style="overflow-y: auto" v-model="tab")
      v-tabs-window-item(value="profile")
        v-overlay(v-model="uploading")
          .d-flex.justify-center.align-center
            v-progress-circular(:size="64" :value="progress")
        .pt-8.px-4
          v-img.group_form__file-select.rounded(cover :aspect-ratio="4/1" :src="realGroup.coverUrl" @click="selectCoverPhoto()")
          group-avatar.group_form__file-select.group_form__logo(:group="realGroup", :size="64" @click="selectLogo()")
          .v-input
            label.v-label.v-label--active.lmo-font-12px
              a(v-t="'group_form.upload_background'" @click="selectCoverPhoto()")
              space
              | (2048x512 px)
              space
              a.group-form__remove-cover-photo(v-if="realGroup.coverUrl" v-t="'group_form.remove_background'" @click="removeCoverPhoto()")
              space
              span(v-t="'common.or'")
              space
              a(v-t="'group_form.upload_logo'" @click="selectLogo()")
              space
              | (256x256 px)
              space
              a.group-form__remove-logo(v-if="realGroup.logoUrl" v-t="'group_form.remove_logo'" @click="removeLogo()")
              space
          v-text-field.group-form__name#group-name.mt-4(v-model='group.name', :placeholder="$t(groupNamePlaceholder)", :rules='validate("name")' maxlength='255', :label="$t(groupNameLabel)")
          div(v-if="!group.parentId || (group.parentId && group.parent().handle)")
            v-text-field.group-form__handle#group-handle(
              v-model='group.handle'
              :hint="realGroup && realGroup.handle && group.handle !== realGroup.handle ? $t('group_form.handle_changed_hint') : $t('group_form.group_handle_hint_new', {host: hostname, handle: group.handle})"
              :rules='validate("handle")'
              maxlength='100'
              :label="$t('group_form.handle')"
            )
          v-spacer

          input.d-none.change-picture-form__file-input(type="file" ref="coverPhotoInput" @change='uploadCoverPhoto' accept="image/png, image/jpeg, image/webp")
          input.d-none.change-picture-form__file-input(type="file" ref="logoInput" @change='uploadLogo' accept="image/png, image/jpeg, image/webp")

          lmo-textarea.group-form__group-description(:model='group' field="description", :placeholder="$t('group_form.description_placeholder')", :label="$t('group_form.description')")

      v-tabs-window-item(value="privacy")
        .mt-8.px-4
          .group-form__section.group-form__privacy
            v-list-subheader(v-t="'group_form.privacy'")
            p.text-medium-emphasis.text-body-small.mb-4 {{ privacyStatement }}
            v-radio-group(v-model='group.groupPrivacy' :rules='validate("groupPrivacy")')
              v-radio(
                v-for='privacy in privacyOptions'
                :key="privacy"
                :class="'group-form__privacy-' + privacy"
                :value='privacy'
                :aria-label='privacy'
              )
                template(v-slot:label)
                  .group-form__privacy-title
                    strong {{ t('common.privacy.' + privacy) }}
                    mid-dot
                    span {{ privacyStringFor(privacy) }}

          .group-form__section.group-form__explore-listing(v-if='!group.parentId && group.groupPrivacy != "secret"')
            v-list-subheader(v-t="'group_form.list_in_the_groups_directory'")
            v-radio-group(v-model='group.listedInExplore')
              v-radio(:value='true')
                template(v-slot:label)
                  span(v-t="'group_form.list_in_directory_yes'")
              v-radio(:value='false')
                template(v-slot:label)
                  span(v-t="'group_form.list_in_directory_no'")

          .group-form__section.group-form__joining.lmo-form-group(v-if='group.groupPrivacy != "secret"')
            v-list-subheader(v-t="'group_form.how_do_people_join'")
            v-radio-group(v-model='group.membershipGrantedUpon')
              v-radio(
                v-for="granted in membershipGrantedUponOptions"
                :key="granted"
                :class="'group-form__membership-granted-upon-' + granted"
                :value='granted'
              )
                template(v-slot:label)
                  span {{ t(groupMembershipGrantedUpon(granted)) }}
          v-text-field(
            v-if="group.groupPrivacy != 'secret' && group.membershipGrantedUpon != 'invitation'"
            read-only
            :label="$t('group_form.share_this_url_with_people_who_want_to_join')"
            v-model="groupUrl"
          )
            template(v-slot:append-inner)
              v-tooltip(location="bottom")
                template(v-slot:activator="{ props }")
                  v-btn.shareable-link-modal__copy(v-bind="props" icon variant="tonal" color="info" :title="$t('common.copy')" @click='copyText(groupUrl)' )
                    common-icon(name="mdi-content-copy")
                span(v-t="'invitation_form.copy_to_clipboard'")

          template(v-if="group.groupPrivacy != 'secret' && group.membershipGrantedUpon == 'approval'")
            v-textarea(
              :label="$t('group_form.request_to_join_prompt')"
              :rules='validate("requestToJoinPrompt")'
              counter
              v-model="group.requestToJoinPrompt"
              :placeholder="$t('group_form.default_request_to_join_prompt')")


      v-tabs-window-item(value="permissions")
        .mt-8.px-4.group-form__section.group-form__permissions
          p.text-body-medium.pb-4.group-form__privacy-statement.text-medium-emphasis
            span {{ t('group_form.permissions_explanation_roles') }}
            help-link.ml-1(path="user_manual/groups/settings/permissions")
          v-checkbox.group-form__parent-members-can-see-discussions(hide-details v-model='group.parentMembersCanSeeDiscussions' v-if='group.parentId && (group.privacyIsClosed() || group.privacyIsParentMembers())')
            template(v-slot:label)
              div
                span {{ t('group_form.parent_group_members_can_see_private_threads') }}
                br
                span.text-body-small {{ t('group_form.parent_group_members_can_see_private_threads_help', {parent: group.parent().name}) }}
          .group-form__add-members-role.my-3
            .text-body-medium.font-weight-medium {{ t('group_form.who_can_add_members') }}
            .text-body-small.text-medium-emphasis.mb-2 {{ t('group_form.who_can_add_members_help') }}
            v-radio-group(v-model="addMembersRole" hide-details)
              v-radio.group-form__add-members-role--members(value="members" :label="t('group_form.role_option_members')")
              v-radio.group-form__add-members-role--moderators(value="moderators" :label="t('group_form.role_option_moderators')")
              v-radio.group-form__add-members-role--admins(value="admins" :label="t('group_form.role_option_admins')")
          v-checkbox.group-form__members-can-add-guests(hide-details v-model='group.membersCanAddGuests')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_add_guests'")
                br
                span.text-body-small(v-t="'group_form.members_can_add_guests_help'")
          v-checkbox.group-form__members-can-announce(
            :label="$t('group_form.members_can_announce')"
            v-model='group.membersCanAnnounce'
            hide-details
          )
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_announce'")
                br
                span.text-body-small(v-t="'group_form.members_can_announce_help'")
          v-checkbox.group-form__members-can-create-subgroups(hide-details v-model='group.membersCanCreateSubgroups' v-if='group.isParent()')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_create_subgroups'")
                br
                span.text-body-small(v-t="'group_form.members_can_create_subgroups_help'")
          v-checkbox.group-form__members-can-start-discussions(hide-details v-model='group.membersCanStartDiscussions')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_start_discussions_v2'")
                br
                span.text-body-small(v-t="'group_form.members_can_start_discussions_help_v2'")
          v-checkbox.group-form__non-members-can-start-discussions(
            v-if="!group.privacyIsSecret()"
            hide-details
            v-model="group.nonMembersCanStartDiscussions"
          )
            template(v-slot:label)
              div
                span {{ $t('group_form.non_members_can_start_discussions') }}
                br
                span.text-body-small {{ $t('group_form.non_members_can_start_discussions_help') }}
          v-checkbox.group-form__members-can-edit-discussions(hide-details v-model='group.membersCanEditDiscussions')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_edit_discussions_v2'")
                br
                span.text-body-small(v-t="'group_form.members_can_edit_discussions_help_v2'")
          v-checkbox.group-form__members-can-create-tags(hide-details v-model='group.membersCanCreateTags')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_create_tags'")
                br
                span.text-body-small(v-t="'group_form.members_can_create_tags_help'")
          v-checkbox.group-form__members-can-edit-comments(hide-details v-model='group.membersCanEditComments')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_edit_comments'")
                br
                span.text-body-small(v-t="'group_form.members_can_edit_comments_help'")
          v-checkbox.group-form__members-can-delete-comments(hide-details v-model='group.membersCanDeleteComments')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_delete_comments'")
                br
                span.text-body-small(v-t="'group_form.members_can_delete_comments_help'")
          v-checkbox.group-form__members-can-raise-motions(hide-details v-model='group.membersCanRaiseMotions')
            template(v-slot:label)
              div
                span(v-t="'group_form.members_can_raise_motions'")
                br
                span.text-body-small(v-t="'group_form.members_can_raise_motions_help'")
          v-checkbox.group-form__members-can-create-templates(hide-details v-model='group.membersCanCreateTemplates')
            template(v-slot:label)
              div
                span {{ $t('group_form.members_can_create_templates') }}
                br
                span.text-body-small {{ $t('group_form.members_can_create_discussion_and_poll_templates_help') }}
          v-checkbox.group-form__admins-can-edit-user-content(hide-details v-model='group.adminsCanEditUserContent')
            template(v-slot:label)
              div
                span(v-t="'group_form.admins_can_edit_user_content'")
                br
                span.text-body-small(v-t="'group_form.admins_can_edit_user_content_help'")

    v-card-actions
      help-btn.group-form__guide-link(:path="guidePath")
      v-spacer
      v-btn.group-form__submit-button(color="primary" variant="elevated" type="submit")
        span(v-if='group.isNew() && group.isParent()' v-t="'group_form.submit_start_group'")
        span(v-if='group.isNew() && !group.isParent()' v-t="'group_form.submit_start_subgroup'")
        span(v-if='!group.isNew()' v-t="'common.action.save_changes'")
</template>

<style>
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
