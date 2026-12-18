import TaskList from '@tiptap/extension-task-list'
import { parseIndentedBlocks } from '@tiptap/core'

const TASK_ITEM_PATTERN = /^(\s*)([-+*])\s+\[([ xX\-~])\]\s+(.*)$/

function extractItemData(match) {
  const marker = match[3]
  const dismissed = marker === '-' || marker === '~'
  return {
    indentLevel: match[1].length,
    mainContent: match[4],
    checked: !dismissed && marker.toLowerCase() === 'x',
    dismissed,
  }
}

export const CustomTaskList = TaskList.extend({
  parseHTML() {
    return [
      {
        tag: 'ul[data-type="taskList"]',
        priority: 51,
      },
      {
        tag: 'ul[data-type="todo_list"]',
        priority: 51,
      },
    ]
  },

  markdownTokenizer: {
    name: 'taskList',
    level: 'block',
    start(src) {
      const match = src.match(/^\s*[-+*]\s+\[([ xX\-~])\]\s+/)
      return match ? match.index : -1
    },
    tokenize(src, _tokens, lexer) {
      const createToken = (data, nestedTokens) => ({
        type: 'taskItem',
        raw: '',
        mainContent: data.mainContent,
        indentLevel: data.indentLevel,
        checked: data.checked,
        dismissed: data.dismissed,
        text: data.mainContent,
        tokens: lexer.inlineTokens(data.mainContent),
        nestedTokens,
      })

      const parseTaskListContent = (content) => {
        const nestedResult = parseIndentedBlocks(content, {
          itemPattern: TASK_ITEM_PATTERN,
          extractItemData,
          createToken,
          customNestedParser: parseTaskListContent,
        }, lexer)

        if (nestedResult) {
          const taskListToken = {
            type: 'taskList',
            raw: nestedResult.raw,
            items: nestedResult.items,
          }
          const remainder = content.slice(nestedResult.raw.length)
          if (remainder.trim()) {
            return [taskListToken, ...lexer.blockTokens(remainder)]
          }
          return [taskListToken]
        }

        return lexer.blockTokens(content)
      }

      const result = parseIndentedBlocks(src, {
        itemPattern: TASK_ITEM_PATTERN,
        extractItemData,
        createToken,
        customNestedParser: parseTaskListContent,
      }, lexer)

      if (!result) { return undefined }

      return {
        type: 'taskList',
        raw: result.raw,
        items: result.items,
      }
    },
  },
})
