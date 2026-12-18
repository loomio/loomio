<script setup lang="js">
import { ref, computed, watch, nextTick, defineAsyncComponent, onMounted, onBeforeUnmount, toRef } from 'vue';
import { useDisplay } from 'vuetify';
import Records from '@/shared/services/records';
import Session from '@/shared/services/session';
import FilesList from './files_list.vue';
import EventBus from '@/shared/services/event_bus';
import { I18n } from '@/i18n';
import { convertToMd } from '@/shared/services/format_converter';
import { contentExtensions } from './content_extensions';
import { collabSeed, SEED_FIELD } from './collab_seed';
import { IsoDatePicker, applyIsoDateToEditor, parseLocalIsoDate, formatLocalIsoDate } from './extension_iso_date';
import { Placeholder, Dropcursor, Gapcursor, CharacterCount } from '@tiptap/extensions';

import { Editor, EditorContent } from '@tiptap/vue-3';

import { getEmbedLink } from '@/shared/helpers/embed_link';
import { linkPreviewTopicId } from '@/shared/helpers/link_preview_topic_id';
import { registerBeforeSaveCallback } from '@/shared/helpers/before_save_callback.mjs';

import MentionNotificationsCount from '@/components/common/mention_notifications_count.vue';
import { uniq, reject, uniqBy } from 'lodash-es';
import TextHighlightBtn from './text_highlight_btn';
import TextAlignBtn from './text_align_btn';

import Collaboration from '@tiptap/extension-collaboration';
import CollaborationCaret from '@tiptap/extension-collaboration-caret'
import { HocuspocusProvider } from '@hocuspocus/provider';
import { IndexeddbPersistence } from 'y-indexeddb';

import { useMentionSuggestion } from './mention_suggestion';
import { useAttaching } from './composables/useAttaching';
import * as Y from 'yjs'

const IsoDatePickerMenu = defineAsyncComponent(() => import('./iso_date_picker_menu.vue'));

const isValidHttpUrl = function(string) {
  let url = undefined;
  try {
    url = new URL(string);
  } catch (_) {
    return false;
  }
  return (url.protocol === 'http:') || (url.protocol === 'https:');
};

const props = defineProps({
  focusId: String,
  model: Object,
  field: String,
  label: String,
  placeholder: String,
  maxLength: Number,
  allowMentions: {
    type: Boolean,
    default: true
  },
  autofocus: Boolean
});

const emit = defineEmits(['is-uploading', 'draft-text']);

// Refs
// Whether the collaboration server holds this browser's copy of the document.
const serverSynced = ref(false);
const socket = ref(null);
const count = ref(0);
const editor = ref(null);
const editorContentRef = ref(null);
const focused = ref(false);
const expanded = ref(false);
const converting = ref(false);
const linkUrl = ref("");
const iframeUrl = ref("");
const linkDialogIsOpen = ref(false);
const iframeDialogIsOpen = ref(false);
const datePickerOpen = ref(false);
const datePickerTarget = ref(null);
const datePickerRange = ref(null);
const datePickerInsertPos = ref(null);
const datePickerModel = ref(null);
const datePickerTitle = ref(null);
const fetchedUrls = ref([]);
const filesField = ref(null);
const imagesField = ref(null);
const mentionHandles = ref([]);
const editorEmpty = ref(true);
let ydoc = null;
let hocusProvider = null;
let localProvider = null;
let seedHtml = '';
let unregisterBeforeSave = () => {};

const btnProps = ref({
  size: 'small',
  density: 'comfortable',
  icon: true,
  variant: 'text'
});
const iconProps = ref({
  size: 'small'
});

// Composables
const { smAndDown } = useDisplay();
const modelRef = toRef(props, 'model');

const mentionOptions = useMentionSuggestion(modelRef, toRef(props, 'allowMentions'));

const {
  canAttachFiles,
  files,
  imageFiles,
  resetFiles,
  updateFiles,
  removeFile,
  attachFile,
  attachImageFile,
  fileSelected: fileSelectedBase,
  mediaRecorded: mediaRecordedBase,
  imageSelected: imageSelectedBase
} = useAttaching(modelRef, emit);

// Computed
const format = computed(() => {
  return props.model[`${props.field}Format`];
});


const draftContentMatchesModel = () => {
  if (!editor.value) return false;

  if (editor.value.storage.characterCount.characters() == 0 && props.model.attributeIsBlank(props.field)) {
    return true;
  }

  return (editor.value.getHTML() || '') === (props.model[props.field] || '');
};

const undoAvailable = () => {
  return editor.value.can().undo?.() || false;
};

const shouldPromptDiscardDraft = () => {
  return !props.model.isNew() &&
         !draftContentMatchesModel() &&
         !undoAvailable();
};

const handleUndoKeyDown = (event) => {
  const isUndoShortcut = (event.metaKey || event.ctrlKey) && !event.shiftKey && (event.key || '').toLowerCase() === 'z';
  if (!isUndoShortcut || !shouldPromptDiscardDraft()) return false;

  event.preventDefault();
  if (confirm(I18n.global.t('formatting.confirm_discard'))) {
    resetDraft(props.model[props.field]);
  }
  return true;
};

const resetDraft = (content) => {
  if (!editor.value) return;
  editor.value.commands.setContent(content);
};

// Discarding a draft returns the document to the content it was seeded from:
// empty for a new record, the saved content otherwise. The document name is
// fixed by that seed, so the next visit attaches to this same document.
const deleteDraft = () => {
  if (!editor.value) return;
  resetDraft(seedHtml);
  resetFiles();
};

watch(() => props.model, (newModel, oldModel) => {
  if (newModel !== oldModel) {
    // Clear editor content when model changes (after successful post)
    if (editor.value && oldModel) {
      deleteDraft();
    }

    unregisterBeforeSave();
    unregisterBeforeSave = registerBeforeSaveCallback(newModel, updateModel);
  }
});

// Methods
const reasonTooLong = () => {
  return charCount() >= props.maxLength;
};

const charCount = () => {
  return editor.value?.storage?.characterCount?.characters() || 0;
};

const openRecordVideoModal = () => {
  EventBus.$emit('openModal', {
    component: 'RecordVideoModal',
    props: {
      saveFn: mediaRecorded
    }
  });
};

const openRecordAudioModal = () => {
  EventBus.$emit('openModal', {
    component: 'RecordAudioModal',
    props: {
      saveFn: mediaRecorded
    }
  });
};

const mediaRecorded = (blob) => {
  mediaRecordedBase(blob, editor);
};

const checkLength = () => {
  if (!editor.value) return;
  props.model.saveDisabled = charCount() > props.maxLength;
};

const setCount = (newCount) => {
  count.value = newCount;
};

const selectedText = () => {
  if (!editor.value) return '';
  const { state } = editor.value;
  const { selection } = editor.value.state;
  const { from, to } = selection;
  return state.doc.textBetween(from, to, ' ');
};

const convertToMdHandler = async () => {
  if (converting.value || !confirm(I18n.global.t('formatting.markdown_confirm'))) return;
  converting.value = true;
  try {
    updateFiles();
    await convertToMd(props.model, props.field, editor.value);
    Records.users.saveExperience('html-editor.uses-markdown');
  } finally {
    converting.value = false;
  }
};

const toggleExpanded = () => {
  expanded.value = !expanded.value;
  if (!smAndDown.value) Records.users.saveExperience('html-editor.expanded', expanded.value);
};

const setLinkUrl = () => {
  if (linkUrl.value) {
    if (!linkUrl.value.includes("://")) {
      linkUrl.value = "https://".concat(linkUrl.value);
    }
    editor.value.chain().setLink({href: linkUrl.value}).focus().run();
    fetchLinkPreviews([linkUrl.value]);
    linkUrl.value = null;
  }
  linkDialogIsOpen.value = false;
};

const setIframeUrl = () => {
  if (!isValidHttpUrl(iframeUrl.value)) { return; }
  editor.value.chain().setIframe({src: getEmbedLink(iframeUrl.value)}).focus().run();
  iframeUrl.value = null;
  iframeDialogIsOpen.value = false;
};

const openDatePicker = ({ date, from, to, target }) => {
  const parsed = parseLocalIsoDate(date);
  if (!parsed) return;

  const reopen = datePickerOpen.value;
  datePickerOpen.value = false;
  datePickerRange.value = { date, from, to };
  datePickerInsertPos.value = null;
  datePickerModel.value = parsed;
  datePickerTarget.value = target;
  datePickerTitle.value = editor.value?.isActive('taskList') ? I18n.global.t('tasks.set_reminder') : null;

  if (reopen) {
    nextTick(() => { datePickerOpen.value = true; });
  } else {
    datePickerOpen.value = true;
  }
};

const openInsertDatePicker = (event, pos = null) => {
  const reopen = datePickerOpen.value;
  datePickerOpen.value = false;
  datePickerRange.value = null;
  datePickerInsertPos.value = Number.isInteger(pos) ? pos : null;
  datePickerModel.value = new Date();
  datePickerTarget.value = event?.currentTarget || event;
  datePickerTitle.value = I18n.global.t('tasks.set_reminder');

  if (reopen) {
    nextTick(() => { datePickerOpen.value = true; });
  } else {
    datePickerOpen.value = true;
  }
};

const onDatePicked = (value) => {
  const nextDate = formatLocalIsoDate(value);
  const range = datePickerRange.value;
  const insertPos = datePickerInsertPos.value;
  datePickerOpen.value = false;
  applyIsoDateToEditor(editor.value, nextDate, range, insertPos);
};

const emojiPicked = (shortcode, unicode) => {
  editor.value.chain()
      .insertContent(unicode)
      .focus()
      .run();
};

const updateModel = () => {
  if (!editor.value || editor.value.isDestroyed || format.value !== 'html') return;
  props.model[props.field] = editor.value.getHTML();
  updateFiles();
};

// Takes the instance from Tiptap's callbacks: a seeded document renders while
// the Editor is being constructed, before editor.value is assigned.
const updateMentionState = (instance) => {
  const handles = [];
  const visit = node => {
    if (node.type === 'mention' && node.attrs.id) {
      handles.push(String(node.attrs.id).toLowerCase());
    }
    Array.from(node.content || []).forEach(visit);
  };
  visit(instance.getJSON());
  mentionHandles.value = Array.from(new Set(handles));
  editorEmpty.value = instance.isEmpty;
};

const removeLinkPreview = (url) => {
  props.model.linkPreviews = reject(props.model.linkPreviews, p => p.url === url);
};

const fetchLinkPreviews = (urls) => {
  if (urls.length) {
    fetchedUrls.value = uniq(fetchedUrls.value.concat(urls));
    Records.remote.post('link_previews', {
      urls,
      topic_id: linkPreviewTopicId(props.model)
    }).then(data => {
      props.model.linkPreviews = uniqBy(
        props.model.linkPreviews.concat(data.previews),
        'url'
      );
    });
  }
};

const fileSelected = () => {
  fileSelectedBase(filesField);
};

const onFieldClick = (event) => {
  if (!editor.value) return;
  if (event.target?.closest?.('[contenteditable="false"], button, input, a, video, audio')) return;
  if (!editor.value.isFocused) {
    editor.value.commands.focus();
  }
};

const imageSelected = () => {
  imageSelectedBase(imagesField, editor);
};

// Lifecycle
onMounted(() => {
  // Seed the document deterministically before the editor and providers
  // start (see collab_seed.js). Copies of the seed from the server, IndexedDB
  // or other tabs merge idempotently, so there is nothing to wait for: the
  // editor is safe to type in immediately, and an unreachable server only
  // means no live collaboration. Converted Markdown is already in the model,
  // so it becomes the seed of its own document.
  const extensions = contentExtensions({ attachFile, attachImageFile, mentionOptions, canAttachFiles: () => canAttachFiles.value });
  seedHtml = props.model[props.field] || '';
  const seed = collabSeed(seedHtml, extensions);
  const docname = [props.model.collabKey(props.field, Session.userId), seed.hash].join('-');
  ydoc = new Y.Doc();
  Y.applyUpdate(ydoc, seed.update);

  hocusProvider = new HocuspocusProvider({
    // Served by Rails (lib/collab_server), which identifies the user by session cookie.
    url: `${window.location.protocol === 'https:' ? 'wss' : 'ws'}://${window.location.host}/collab_server`,
    name: docname,
    document: ydoc,
    onSynced: () => { serverSynced.value = true; },
    onClose: () => { serverSynced.value = false; },
  });

  localProvider = new IndexeddbPersistence(docname, ydoc);
  localProvider._db.catch(() => { /* IndexedDB unavailable (e.g. iOS Private Browsing) — collab still works via server */ });

  if (!smAndDown.value) expanded.value = Boolean(Session.user().experiences['html-editor.expanded']);

  unregisterBeforeSave = registerBeforeSaveCallback(props.model, updateModel);

  editor.value = new Editor({
    editorProps: {
      scrollThreshold: 100,
      scrollMargin: 100,
      handleKeyDown: (_view, event) => handleUndoKeyDown(event)
    },
    autofocus: props.autofocus,
    extensions: [
      ...extensions,
      CharacterCount.configure({limit: props.maxLength}),
      Collaboration.configure({
        document: ydoc,
        field: SEED_FIELD,
      }),
      CollaborationCaret.configure({
        provider: hocusProvider,
        user: {
          name: Session.user().name,
          color: '#f783ac',
          thumbUrl: Session.user().thumbUrl,
        },
        render: user => {
          const cursor = document.createElement('span');

          cursor.classList.add('collaboration-cursor__caret');

          const label = document.createElement('div');
          label.classList.add('collaboration-cursor__label');

          if (user.thumbUrl) {
            label.classList.add('collaboration-cursor__label-with-avatar');
            const avatarDiv = document.createElement('div');
            avatarDiv.classList.add('collaboration-cursor__avatar-div');
            const avatar = document.createElement('img');
            avatar.setAttribute('src', user.thumbUrl);
            avatar.classList.add('collaboration-cursor__avatar');
            avatarDiv.insertBefore(avatar, null);
            label.insertBefore(avatarDiv, null);
          }

          label.insertBefore(document.createTextNode(user.name), null);
          cursor.insertBefore(label, null);

          return cursor;
        }
      }),
      Dropcursor,
      Gapcursor,
      IsoDatePicker.configure({
        onDateClick: openDatePicker,
        onInsertDate: ({ pos, target }) => openInsertDatePicker(target, pos),
        reminderTooltip: () => I18n.global.t('tasks.reminder_date_tooltip'),
      }),
      Placeholder.configure({placeholder: () => props.placeholder}),
    ],
    onUpdate: ({ editor: instance }) => {
      datePickerOpen.value = false;
      if (props.maxLength) { checkLength(); }
      updateMentionState(instance);
      emit('draft-text', instance.getText({blockSeparator: ''}));
    },
    onFocus: () => {
      focused.value = true;
    },
    onBlur: () => {
      focused.value = false;
    },
    onCreate: ({ editor: instance }) => {
      if (props.maxLength) { checkLength(); }
      updateMentionState(instance);
      emit('draft-text', instance.getText({blockSeparator: ''}));
      if (props.model.isNew() && (charCount() > 0) && props.autofocus) {
        editor.value.commands.focus('end');
      }
    }
  });

  EventBus.$on('focusEditor', focusId => {
    if (props.focusId === focusId) {
      return editor.value.commands.focus();
    }
  });

  EventBus.$on('resetDraft', (type, id, field, content) => {
    if (type == props.model.constructor.singular &&
        id == props.model.id &&
        field == props.field) {
      resetDraft(content);
    }
  });

  EventBus.$on('deleteDraft', (type, id, field) => {
    if (type == props.model.constructor.singular &&
        id == props.model.id &&
        field == props.field) {
      deleteDraft();
    }
  });
});

onBeforeUnmount(() => {
  unregisterBeforeSave();
  EventBus.$off('focusEditor');
  EventBus.$off('resetDraft');
  EventBus.$off('deleteDraft');
  if (hocusProvider) { hocusProvider.destroy(); }
  if (localProvider) { localProvider.destroy(); }
  if (editor.value) { editor.value.destroy(); }
});

defineExpose({
  editor,
  updateModel,
  charCount,
});
</script>

<template lang="pug">
div.mb-2.collab-editor(:class="{'collab-editor--server-synced': serverSynced}")
  .v-input--density-default.editor(v-if="editor")
    .v-input__control
      v-field(
        active
        :dirty="charCount() > 0"
        :focused="focused"
        :label="label"
        variant="outlined"
        @click="onFieldClick"
      )
        template(v-slot:default="{ props: fieldProps }")
          editor-content.html-editor__textarea.lmo-markdown-wrapper(
            v-bind="fieldProps"
            ref="editorContentRef"
            :editor="editor"
          )
          mention-notifications-count(v-if="allowMentions" :model="model" :handles="mentionHandles" :empty="editorEmpty")
    v-sheet.menubar.position-sticky.bottom-0
      .d-flex.align-center.pt-2(v-if="editor.isActive('table')")
        v-btn(v-bind="btnProps" @click="editor.chain().deleteTable().focus().run()" :title="$t('formatting.remove_table')")
          common-icon(v-bind="iconProps" name="mdi-table-remove")
        v-btn(v-bind="btnProps" @click="editor.chain().addColumnBefore().focus().run()" :title="$t('formatting.add_column_before')")
          common-icon(v-bind="iconProps" name="mdi-table-column-plus-before")
        v-btn(v-bind="btnProps" @click="editor.chain().addColumnAfter().focus().run()" :title="$t('formatting.add_column_after')")
          common-icon(v-bind="iconProps" name="mdi-table-column-plus-after")
        v-btn(v-bind="btnProps" @click="editor.chain().deleteColumn().focus().run()" :title="$t('formatting.remove_column')")
          common-icon(v-bind="iconProps" name="mdi-table-column-remove")
        v-btn(v-bind="btnProps" @click="editor.chain().addRowBefore().focus().run()" :title="$t('formatting.add_row_before')")
          common-icon(v-bind="iconProps" name="mdi-table-row-plus-before")
        v-btn(v-bind="btnProps" @click="editor.chain().addRowAfter().focus().run()" :title="$t('formatting.add_row_after')")
          common-icon(v-bind="iconProps" name="mdi-table-row-plus-after")
        v-btn(v-bind="btnProps" @click="editor.chain().deleteRow().focus().run()" :title="$t('formatting.remove_row')")
          common-icon(v-bind="iconProps" name="mdi-table-row-remove")
        v-btn(v-bind="btnProps" @click="editor.chain().mergeOrSplit().focus().run()" :title="$t('formatting.merge_selected')")
          common-icon(v-bind="iconProps" name="mdi-table-merge-cells")

      .d-flex.py-2.justify-space-between.flex-wrap.align-center(align-center)
        section.d-flex.flex-wrap.formatting-tools(:aria-label="$t('formatting.formatting_tools')")
          v-btn.emoji-picker__toggle(v-bind="btnProps" :title="$t('formatting.insert_emoji')")
            common-icon(v-bind="iconProps" name="mdi-emoticon-outline")
            v-menu(activator="parent")
              emoji-picker(:insert="emojiPicked")

          v-btn.text-editor__attach(v-if="canAttachFiles" v-bind="btnProps" @click='filesField.click()' :title="$t('formatting.attach')")
            common-icon(v-bind="iconProps" name="mdi-paperclip")

          v-btn.text-editor__insert-image(v-if="canAttachFiles" v-bind="btnProps" @click='imagesField.click()' :title="$t('formatting.insert_image')")
            common-icon(v-bind="iconProps" name="mdi-image")

          //- link
          template(v-if="editor.isActive('link')")
            v-btn.text-editor__link(v-bind="btnProps" variant="tonal" @click="editor.chain().toggleLink().focus().run()" :title="$t('formatting.link')")
              common-icon(v-bind="iconProps" name="mdi-link-variant")

          template(v-else)
            v-btn.text-editor__link(v-bind="btnProps" :title="$t('formatting.link')")
              common-icon(v-bind="iconProps" name="mdi-link-variant")
              v-menu(activator="parent" :close-on-content-click="!selectedText()" v-model="linkDialogIsOpen")
                template(v-if="selectedText()")
                  v-card(:min-width="320" :title="$t('text_editor.insert_link')")
                    v-card-text
                      v-text-field(variant="solo-filled" hide-details type="url" placeholder="https://www.example.com" v-model="linkUrl" autofocus ref="focus" v-on:keyup.enter="setLinkUrl()")
                    v-card-actions
                      v-spacer
                      v-btn(variant="tonal"  color="primary" @click="setLinkUrl()")
                        span(v-t="'common.action.apply'")
                template(v-else)
                  v-card(:title="$t('text_editor.select_text_to_link')")

          template(v-if="expanded")
            v-btn(v-if="canAttachFiles" v-bind="btnProps" @click='openRecordAudioModal' :title="$t('record_modal.record_audio')")
              common-icon(v-bind="iconProps" name="mdi-microphone")

            //v-btn(v-bind="btnProps" @click='openRecordVideoModal' :title="$t('record_modal.record_video')")
            //  common-icon(name="mdi-video")

            template(v-for="i in [1,2,3]")
              v-btn(v-bind="btnProps" :class="'text-editor__heading' + i" :variant="editor.isActive('heading', { level: i }) ? 'tonal' :'text' " @click='editor.chain().focus().toggleHeading({ level: i }).run()' :title="$t('formatting.heading'+i)")
                common-icon(v-bind="iconProps" :name="'mdi-format-header-'+i")

            v-btn.text-editor__bold(v-bind="btnProps" :variant="editor.isActive('bold') ? 'tonal' : 'text'" @click='editor.chain().toggleBold().focus().run()' :title="$t('formatting.bold')")
              common-icon(v-bind="iconProps" name="mdi-format-bold")

            v-btn(v-bind="btnProps" :variant="editor.isActive('italic') ? 'tonal' : 'text'" @click='editor.chain().toggleItalic().focus().run()' :title="$t('formatting.italicize')")
              common-icon(v-bind="iconProps" name="mdi-format-italic")

            v-btn(v-bind="btnProps" :variant="editor.isActive('strike') ? 'tonal' : 'text'" @click='editor.chain().toggleStrike().focus().run()' :title="$t('formatting.strikethrough')")
              common-icon(v-bind="iconProps" name="mdi-format-strikethrough")

            //- v-btn(icon variant="text" @click='editor.chain().toggleUnderline().focus().run()' :outlined="editor.isActive('underline')",  :title="$t('formatting.underline')")
            //-   common-icon(name="mdi-format-underline")
            v-btn.text-editor__bullet-list(v-bind="btnProps" :variant="editor.isActive('bulletList') ? 'tonal' : 'text'" @click='editor.chain().toggleBulletList().focus().run()' :title="$t('formatting.bullet_list')")
              common-icon(v-bind="iconProps" name="mdi-format-list-bulleted")

            v-btn.text-editor__number-list(v-bind="btnProps" :variant="editor.isActive('orderedList') ? 'tonal' : 'text'" @click='editor.chain().toggleOrderedList().focus().run()' :title="$t('formatting.number_list')")
              common-icon(v-bind="iconProps" name="mdi-format-list-numbered")

            v-btn.text-editor__task-list(v-bind="btnProps" :variant="editor.isActive('taskList') ? 'tonal' : 'text'" @click='editor.chain().toggleTaskList().focus().run()' :title="$t('formatting.task_list')")
              common-icon(v-bind="iconProps" name="mdi-checkbox-marked-outline")

            text-highlight-btn(:editor="editor" :btnProps="btnProps" :iconProps="iconProps")
            text-align-btn(:editor="editor" :btnProps="btnProps" :iconProps="iconProps")

            //- strikethrough
            v-btn.text-editor__embed(v-bind="btnProps" :title="$t('formatting.embed')")
              common-icon(v-bind="iconProps" name="mdi-youtube")
              v-menu(activator="parent" :close-on-content-click="false" v-model="iframeDialogIsOpen" min-width="320px")
                template(v-slot:activator="{ props }")
                v-card(style="min-width: 365px")
                  v-card-title(v-t="'text_editor.insert_embedded_url'")
                  v-card-text
                    v-text-field(type="url" label="e.g. https://www.youtube.com/watch?v=Zlzuqsunpxc" v-model="iframeUrl" ref="focus" autofocus v-on:keyup.enter="setIframeUrl()")
                  v-card-actions
                    v-spacer
                    v-btn(color="primary" @click="setIframeUrl()" v-t="'common.action.apply'")

            //- blockquote
            v-btn.text-editor__blockquote(v-bind="btnProps" :variant="editor.isActive('blockquote') ? 'tonal' : 'text'" @click='editor.chain().toggleBlockquote().focus().run()' :title="$t('formatting.blockquote')")
              common-icon(v-bind="iconProps" name="mdi-format-quote-close")
            //- //- code block
            v-btn.text-editor__code-block(v-bind="btnProps" :variant="editor.isActive('codeBlock') ? 'tonal' : 'text'" @click='editor.chain().toggleCodeBlock().focus().run()' :title="$t('formatting.code_block')")
              common-icon(v-bind="iconProps" name="mdi-code-braces")
            //- embded
            v-btn.text-editor__divider(v-bind="btnProps" @click='editor.chain().setHorizontalRule().focus().run()' :title="$t('formatting.divider')")
              common-icon(v-bind="iconProps" name="mdi-minus")
            //- table
            v-btn.text-editor__add-table(v-bind="btnProps" :variant="editor.isActive('table') ? 'tonal' : 'text'" @click='editor.chain().insertTable({rows: 3, cols: 3, withHeaderRow: false }).focus().run()' :title="$t('formatting.add_table')")
              common-icon(v-bind="iconProps" name="mdi-table")
            //- markdown (save experience)
            v-btn.e2e-markdown-btn(v-bind="btnProps" :loading="converting" @click="convertToMdHandler" :title="$t('formatting.edit_markdown')")
              common-icon(v-bind="iconProps" name="mdi-language-markdown-outline")

            v-btn.html-editor__expand(v-bind="btnProps" @click="toggleExpanded" :title="$t('formatting.collapse')")
              common-icon(v-bind="iconProps" name="mdi-chevron-left")

          v-btn.html-editor__expand(v-if="!expanded" v-bind="btnProps" @click="toggleExpanded" :title="$t('formatting.expand')")
            common-icon(v-bind="iconProps" name="mdi-chevron-right")


        v-spacer
        slot(v-if="!expanded" name="actions")
        v-chip.text-right(
          :color="reasonTooLong() ? 'error' : null"
          density="compact"
          variant="tonal"
          v-if="maxLength"
        ) {{charCount()}} / {{maxLength}}

    div.d-flex(v-if="expanded" name="actions")
      v-spacer
      slot(name="actions")

  link-previews(:model="model" :remove="removeLinkPreview")
  files-list(:files="files", v-on:removeFile="removeFile")

  iso-date-picker-menu(
    v-if="datePickerOpen"
    :open="datePickerOpen"
    :target="datePickerTarget"
    :model-value="datePickerModel"
    :title="datePickerTitle"
    @update:open="datePickerOpen = $event"
    @pick="onDatePicked"
  )

  form(style="display: block" @change="fileSelected")
    input.collab-editor__files-input.d-none(ref="filesField" type="file" name="files" multiple=true)

  form(style="display: block", @change="imageSelected")
    input.collab-editor__images-input.d-none(ref="imagesField", type="file", name="files", multiple=true)
</template>
<style>
@charset "UTF-8";
.collaboration-cursor__avatar-div {
  width: 18px;
  height: 18px;
  margin-right: 4px;
}

img.collaboration-cursor__avatar {
  height: 100%;
  width: 100%;
  object-fit: cover;
  border-radius: 100%;
}

.collaboration-cursor__caret {
  border-left: 1px solid #333;
  margin-left: -1px;
  margin-right: -1px;
  pointer-events: none;
  position: relative !important;
  word-break: normal;
  z-index: 100;
}

.v-theme--dark .collaboration-cursor__caret {
  border-left: 1px solid #ddd;
}
.v-theme--dark .collaboration-cursor__label {
  color: #fff;
  background-color: rgba(51, 51, 51, 0.5333333333);
  border-color: #eee;
}

.collaboration-cursor__label {
  opacity: 0.75;
  display: flex;
  align-items: center;
  border-radius: 16px;
  border: 0px solid #333;
  background-color: rgba(221, 221, 221, 0.5333333333);
  color: #000;
  font-size: 12px;
  font-style: normal;
  font-weight: 400;
  left: -1px;
  line-height: normal;
  padding: 2px 6px;
  position: absolute;
  top: -1.4em;
  user-select: none;
  white-space: nowrap;
}

.collaboration-cursor__label-with-avatar {
  padding: 0 4px 0 0 !important;
}

.ProseMirror-widget {
  position: absolute;
  width: 0.1px;
  /*border-style: solid;*/
}

.bv-row {
  padding-top: 20px;
}

.ProseMirror [contenteditable=false] {
  white-space: normal;
}

.ProseMirror [contenteditable=true] {
  white-space: pre-wrap;
}

/* Placeholder (at the top) */
.ProseMirror p.is-editor-empty:first-child::before {
  content: attr(data-placeholder);
  float: left;
  color: rgba(0, 0, 0, 0.25);
  pointer-events: none;
  height: 0;
}

.v-theme--dark .ProseMirror p.is-editor-empty:first-child::before {
  color: rgba(255, 255, 255, 0.333);
}

.ProseMirror {
  outline: none;
  min-height: 64px;
}

.ProseMirror .lmo-iso-date {
  cursor: pointer;
  color: rgb(var(--v-theme-anchor));
  text-decoration: underline;
  text-decoration-style: dotted;
  text-decoration-thickness: 1.5px;
  text-underline-offset: 3px;
  border-radius: 2px;
  transition: background-color 0.15s ease;
}

.ProseMirror .lmo-iso-date:hover {
  background-color: rgba(var(--v-theme-anchor), 0.12);
}

progress {
  background-color: rgb(var(--v-theme-background)) !important;
  border: 1px solid rgba(var(--v-border-color), var(--v-disabled-opacity)) !important;
  width: 100% !important;
  height: 16px;
}

progress::-moz-progress-bar {
  border: 0;
  background-color: rgb(var(--v-theme-primary)) !important;
}

progress::-webkit-progress-bar {
  background-color: rgb(var(--v-theme-background)) !important;
}

progress::-webkit-progress-value {
  background-color: rgb(var(--v-theme-primary)) !important;
}

.menubar {
  position: sticky;
  bottom: 0;
}

.html-editor__textarea .ProseMirror {
  cursor: text;
  width: 100%;
  padding: 2px 0 4px;
  margin: 0;
  outline: none;
  overflow-y: scroll;
  overflow: visible;
}

.html-editor__textarea.v-field__input {
  opacity: 1;
}

ul[data-type=todo_list] {
  padding-left: 0;
}

li[data-type=todo_item] {
  display: flex;
  flex-direction: row;
}

.todo-checkbox {
  border: 1px solid #999;
  height: 1.3em;
  width: 1.3em;
  box-sizing: border-box;
  margin-right: 8px;
  margin-top: 0px;
  user-select: none;
  border-radius: 0.2em;
  background-color: transparent;
}
.todo-checkbox:hover {
  border: 1px solid rgb(var(--v-theme-primary));
}

.lmo-textarea .todo-checkbox {
  cursor: pointer;
}

.todo-content {
  flex: 1;
}
.todo-content > p:last-of-type {
  margin-bottom: 0;
}
.todo-content > ul[data-type=todo_list] {
  margin: 0.5rem 0;
}
.todo-content p {
  margin: 0;
}

li[data-done=true] > .todo-content > p {
  text-decoration: line-through;
}
li[data-done=true] > .todo-checkbox::before {
  position: relative;
  top: -6px;
  color: rgb(var(--v-theme-primary));
  font-size: 1.5rem;
  content: "✓";
}

li[data-done=false] {
  text-decoration: none;
}

input[type=file] {
  display: none;
}

.lmo-markdown-wrapper video {
  position: relative;
  width: 100%;
  height: auto;
}
.lmo-markdown-wrapper div[data-iframe-container], .lmo-markdown-wrapper .iframe-container {
  position: relative;
  padding-bottom: 56.25%;
  height: 0;
  overflow: hidden;
  width: 100%;
  height: auto;
  margin: 0 auto;
}
.lmo-markdown-wrapper div[data-iframe-container].ProseMirror-selectednode, .lmo-markdown-wrapper .iframe-container.ProseMirror-selectednode {
  outline: 3px solid #68CEF8;
}
.lmo-markdown-wrapper div[data-iframe-container] iframe, .lmo-markdown-wrapper .iframe-container iframe {
  border: 0;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  outline: 2px solid #68CEF8;
}

@media screen and (min-width: 960px) {
  div[data-iframe-container], .iframe-container {
    padding-bottom: 432px !important;
    max-width: 768px;
  }
}
</style>
