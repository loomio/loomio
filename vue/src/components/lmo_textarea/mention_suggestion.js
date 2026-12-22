import { onMounted, reactive, unref } from 'vue';
import { uniqBy } from 'lodash-es';
import { VueRenderer } from '@tiptap/vue-3';
import MentionSuggestionList from './mention_suggestion_list.vue';
import { canMentionFor, fetchMentionItems } from './composables/useMentioning';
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
  let itemsInitialPromise = null;

  const mergeItems = rows => {
    const merged = uniqBy(itemsCached.concat(rows), mentionItemKey);
    itemsCached.splice(0, itemsCached.length, ...merged);
  };

  const canMention = () => Boolean(unref(allowMentions) && canMentionFor(model.value));

  const loadItems = async query => {
    if (!canMention()) { return []; }
    const rows = await fetchMentionItems(model.value, query);
    mergeItems(rows);
    return mentionItemsMatching(itemsCached, query);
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

  onMounted(() => {
    if (canMention()) { loadInitialItems(); }
  });

  const listProps = props => ({
    command: props.command,
    editor: props.editor,
    items: mentionItemsMatching(itemsCached, props.query),
    loading: props.loading,
    query: props.query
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
      items: ({ query }) => query ? loadItems(query.toLowerCase()) : loadInitialItems(),
      render: () => {
        let component = null;
        let unmount = null;

        return {
          onStart: props => {
            component = new VueRenderer(MentionSuggestionList, {
              editor: props.editor,
              props: listProps(props)
            });
            if (component.element) {
              unmount = props.mount(component.element);
            }
          },

          onBeforeUpdate: props => {
            component?.updateProps(listProps(props));
          },

          onUpdate: props => {
            component?.updateProps(listProps(props));
          },

          onKeyDown: props => component?.ref?.onKeyDown(props) || false,

          onExit: () => {
            unmount?.();
            component?.destroy();
            unmount = null;
            component = null;
          }
        };
      }
    }
  };
}
