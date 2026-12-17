import TaskItem from '@tiptap/extension-task-item'
import { renderNestedMarkdownContent } from '@tiptap/core'
import { VueNodeViewRenderer } from '@tiptap/vue-3'
import TaskItemComponent from './task_item_component.vue'

export const CustomTaskItem = TaskItem.extend({
  addAttributes() {
    return {
      checked: {
        default: false,
        parseHTML: element => (
          element.getAttribute('data-dismissed') !== 'true' &&
          (element.getAttribute('data-checked') || element.getAttribute('data-done')) === 'true'
        ),
        renderHTML: attributes => ({
          'data-checked': attributes.dismissed ? false : Boolean(attributes.checked),
        }),
        keepOnSplit: false,
      },

      dismissed: {
        default: false,
        parseHTML: element => element.getAttribute('data-dismissed') === 'true',
        renderHTML: attributes => (attributes.dismissed ? { 'data-dismissed': 'true' } : {}),
        keepOnSplit: false,
      },
    }
  },

  parseHTML() {
    return [
      {
        tag: 'li[data-type="taskItem"]',
        priority: 51,
      },
      {
        tag: 'li[data-type="todo_item"]',
        priority: 51,
      },
    ]
  },

  parseMarkdown(token, helpers) {
    const node = this.parent(token, helpers)
    node.attrs.dismissed = Boolean(token.dismissed)
    if (node.attrs.dismissed) {
      node.attrs.checked = false
    }
    return node
  },

  renderMarkdown(node, helpers) {
    const prefix = node.attrs?.dismissed
      ? '- [-] '
      : (node.attrs?.checked ? '- [x] ' : '- [ ] ')
    return renderNestedMarkdownContent(node, helpers, prefix, undefined, { indentMainContent: true })
  },

  addNodeView() {
    return VueNodeViewRenderer(TaskItemComponent)
  },
})
