import { onMounted, reactive, unref } from 'vue';
import { uniqBy } from 'lodash-es';
import { VueRenderer } from '@tiptap/vue-3';
import MentionSuggestionList from './mention_suggestion_list.vue';
import { canMentionFor, canSearchAllGroupsFor, fetchMentionItems } from './composables/useMentioning';
import {
  isLinkableMention,
  isValidMentionQuery,
  mentionItemKey,
  mentionItemsMatching
} from '@/shared/helpers/mention_suggestions.mjs';

export function insertMentionSelection({ editor, range, props }) {
  const nodeAfter = editor.view.state.selection.$to.nodeAfter;
  if (nodeAfter?.text?.startsWith(' ')) {
    range.to += 1;
  }

  const content = isLinkableMention(props)
    ? [
        {
          type: 'text',
          text: props.label,
          marks: [{ type: 'link', attrs: { href: props.url } }]
        },
        {
          type: 'text',
          text: ' '
        }
      ]
    : [
        {
          type: 'mention',
          attrs: {
            id: props.id,
            label: props.label
          }
        },
        {
          type: 'text',
          text: ' '
        }
      ];

  editor.chain().focus().insertContentAt(range, content).run();
  const selection = editor.view.dom.ownerDocument.defaultView?.getSelection();
  if (selection?.rangeCount) { selection.collapseToEnd(); }
}

export function useMentionSuggestion(model, allowMentions = true) {
  // Prefetch the server's curated results once, filter that cache immediately
  // as the user types, then merge in debounced query results. Tiptap owns the
  // async lifecycle and popup positioning; Loomio owns ordering and matching.
  // Keep the array identity stable: Tiptap holds it as initialItems so the
  // curated list can be prefetched before the first "@" is typed.
  const itemsCached = reactive([]);
  const allGroupsCached = reactive([]);
  let allGroupsActive = false;
  let allGroupsLoading = false;
  let activeComponent = null;
  let latestProps = null;
  let itemsInitialPromise = null;

  const mergeInto = (target, rows) => {
    const merged = uniqBy(target.concat(rows), mentionItemKey);
    target.splice(0, target.length, ...merged);
  };

  const canMention = () => Boolean(unref(allowMentions) && canMentionFor(model.value));

  const activeCache = () => (allGroupsActive ? allGroupsCached : itemsCached);

  const loadItems = async query => {
    if (!canMention()) { return []; }
    const scope = allGroupsActive ? 'all_groups' : undefined;
    const rows = await fetchMentionItems(model.value, query, { scope });
    mergeInto(activeCache(), rows);
    return mentionItemsMatching(activeCache(), query);
  };

  const loadInitialItems = () => {
    if (!canMention()) { return Promise.resolve([]); }
    if (itemsCached.length) { return Promise.resolve(itemsCached); }
    if (itemsInitialPromise) { return itemsInitialPromise; }

    itemsInitialPromise = loadItems('').finally(() => {
      itemsInitialPromise = null;
    });
    return itemsInitialPromise;
  };

  const listProps = props => ({
    command: props.command,
    editor: props.editor,
    items: mentionItemsMatching(activeCache(), props.query),
    loading: Boolean(props.loading || allGroupsLoading),
    query: props.query,
    canSearchAllGroups: Boolean(!allGroupsActive && props.query && canSearchAllGroupsFor(model.value)),
    onSearchAllGroups: searchAllGroups
  });

  const searchAllGroups = async () => {
    if (!canMention() || allGroupsActive || !latestProps) { return; }

    allGroupsActive = true;
    allGroupsLoading = true;
    allGroupsCached.splice(0, allGroupsCached.length, ...itemsCached);
    activeComponent?.updateProps(listProps(latestProps));
    latestProps.editor?.commands?.focus();

    try {
      const query = (latestProps.query || '').toLowerCase();
      const rows = await fetchMentionItems(model.value, query, { scope: 'all_groups' });
      if (allGroupsActive) {
        mergeInto(allGroupsCached, rows);
      }
    } finally {
      allGroupsLoading = false;
      if (activeComponent && latestProps) {
        activeComponent.updateProps(listProps(latestProps));
      }
    }
  };

  onMounted(() => {
    if (canMention()) { loadInitialItems(); }
  });

  return {
    HTMLAttributes: {
      class: 'mention'
    },
    suggestion: {
      allowSpaces: true,
      shouldShow: ({ query }) => canMention() && isValidMentionQuery(query),
      command: insertMentionSelection,
      debounce: 500,
      initialItems: itemsCached,
      items: ({ query }) => query ? loadItems(query.toLowerCase()) : (allGroupsActive ? loadItems('') : loadInitialItems()),
      render: () => {
        let component = null;
        let unmount = null;

        return {
          onStart: props => {
            latestProps = props;
            component = new VueRenderer(MentionSuggestionList, {
              editor: props.editor,
              props: listProps(props)
            });
            activeComponent = component;
            if (component.element) {
              unmount = props.mount(component.element);
            }
          },

          onBeforeUpdate: props => {
            latestProps = props;
            component?.updateProps(listProps(props));
          },

          onUpdate: props => {
            latestProps = props;
            component?.updateProps(listProps(props));
          },

          onKeyDown: props => component?.ref?.onKeyDown(props) || false,

          onExit: () => {
            unmount?.();
            component?.destroy();
            if (activeComponent === component) { activeComponent = null; }
            latestProps = null;
            allGroupsActive = false;
            allGroupsLoading = false;
            allGroupsCached.splice(0);
            unmount = null;
            component = null;
          }
        };
      }
    }
  };
}
