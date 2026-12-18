import { Extension } from '@tiptap/core';
import { Plugin, PluginKey } from '@tiptap/pm/state';
import { Decoration, DecorationSet } from '@tiptap/pm/view';

const ISO_DATE_REGEX = /\b(\d{4}-\d{2}-\d{2})\b/g;
const ISO_DATE_EXACT_REGEX = /^(\d{4})-(\d{2})-(\d{2})$/;
const PLUGIN_KEY = new PluginKey('isoDatePicker');

export function parseLocalIsoDate(str) {
  const match = ISO_DATE_EXACT_REGEX.exec(String(str || ''));
  if (!match) return null;

  const year = Number(match[1]);
  const month = Number(match[2]);
  const day = Number(match[3]);
  const date = new Date(year, month - 1, day);

  if (
    date.getFullYear() !== year ||
    date.getMonth() !== month - 1 ||
    date.getDate() !== day
  ) {
    return null;
  }
  return date;
}

export function isValidIsoDate(str) {
  return parseLocalIsoDate(str) !== null;
}

export function formatLocalIsoDate(value) {
  if (!value) return null;
  if (typeof value === 'string') {
    const trimmed = value.trim().slice(0, 10);
    return isValidIsoDate(trimmed) ? trimmed : null;
  }
  if (!(value instanceof Date) || Number.isNaN(value.getTime())) return null;

  const year = String(value.getFullYear()).padStart(4, '0');
  const month = String(value.getMonth() + 1).padStart(2, '0');
  const day = String(value.getDate()).padStart(2, '0');
  return `${year}-${month}-${day}`;
}

export function findIsoDateMatches(text) {
  const matches = [];
  if (!text) return matches;

  ISO_DATE_REGEX.lastIndex = 0;
  let match;
  while ((match = ISO_DATE_REGEX.exec(text)) !== null) {
    const date = match[1];
    if (isValidIsoDate(date)) {
      matches.push({
        date,
        start: match.index,
        end: match.index + date.length,
      });
    }
  }
  return matches;
}

function skipTextNode(node) {
  return node.marks?.some(mark => mark.type.name === 'code' || mark.type.name === 'link');
}

export function findIsoDatesInDoc(doc) {
  const ranges = [];

  function walk(node, pos, inOpenTask) {
    if (node.type.name === 'codeBlock') return;

    const nextInOpenTask = node.type.name === 'taskItem'
      ? !node.attrs?.checked && !node.attrs?.dismissed
      : inOpenTask;

    if (node.isText) {
      if (!node.text || skipTextNode(node)) return;
      for (const { date, start, end } of findIsoDateMatches(node.text)) {
        ranges.push({
          date,
          from: pos + start,
          to: pos + end,
          inOpenTask: nextInOpenTask,
        });
      }
      return;
    }

    let childPos = pos + (node === doc ? 0 : 1);
    node.forEach(child => {
      walk(child, childPos, nextInOpenTask);
      childPos += child.nodeSize;
    });
  }

  walk(doc, 0, false);
  return ranges;
}

function buildDecorations(doc, reminderTooltip) {
  const tooltip = typeof reminderTooltip === 'function' ? reminderTooltip() : reminderTooltip;
  const decorations = findIsoDatesInDoc(doc).map(({ date, from, to, inOpenTask }) => {
    const attrs = {
      class: inOpenTask ? 'lmo-iso-date lmo-iso-date--reminder' : 'lmo-iso-date',
      'data-iso-date': date,
    };
    if (inOpenTask && tooltip) {
      attrs.title = tooltip;
    }
    return Decoration.inline(from, to, attrs);
  });
  return DecorationSet.create(doc, decorations);
}

export function applyIsoDateToEditor(editor, nextDate, range = null, insertPos = null) {
  if (!nextDate || !editor || editor.isDestroyed) return false;
  if (range && nextDate === range.date) return false;

  return editor.chain().focus().command(({ tr, state }) => {
    if (range) {
      if (state.doc.textBetween(range.from, range.to) !== range.date) return false;
      tr.insertText(nextDate, range.from, range.to);
      return true;
    }

    const from = Number.isInteger(insertPos) ? Math.min(Math.max(insertPos, 0), state.doc.content.size) : state.selection.from;
    const to = Number.isInteger(insertPos) ? from : state.selection.to;
    const prevChar = from > 1 ? state.doc.textBetween(from - 1, from, '\n', '\n') : '';
    const prefix = prevChar && !/\s/.test(prevChar) ? ' ' : '';
    tr.insertText(`${prefix}${nextDate}`, from, to);
    return true;
  }).run();
}

export const IsoDatePicker = Extension.create({
  name: 'isoDatePicker',

  addOptions() {
    return {
      onDateClick: null,
      onInsertDate: null,
      reminderTooltip: null,
    };
  },

  addStorage() {
    return {
      openInsertAt: (pos, target) => {
        this.options.onInsertDate?.({ pos, target });
      },
    };
  },

  addProseMirrorPlugins() {
    const onDateClick = this.options.onDateClick;
    const reminderTooltip = this.options.reminderTooltip;

    return [
      new Plugin({
        key: PLUGIN_KEY,
        state: {
          init: (_, state) => buildDecorations(state.doc, reminderTooltip),
          apply: (tr, old) => (tr.docChanged ? buildDecorations(tr.doc, reminderTooltip) : old),
        },
        props: {
          decorations(state) {
            return this.getState(state);
          },
          handleClick(view, pos, event) {
            if (!view.editable || !onDateClick) return false;
            const target = event.target?.closest?.('.lmo-iso-date');
            if (!target) return false;

            const hit = findIsoDatesInDoc(view.state.doc).find(
              range => pos >= range.from && pos <= range.to
            );
            if (!hit) return false;

            onDateClick({ date: hit.date, from: hit.from, to: hit.to, target });
            return false;
          },
        },
      }),
    ];
  },
});
