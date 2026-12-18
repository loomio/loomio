import { Editor } from '@tiptap/core';
import { describe, expect, it, vi } from 'vitest';
import { contentExtensions } from '@/components/lmo_textarea/content_extensions';
import {
  IsoDatePicker,
  applyIsoDateToEditor,
  findIsoDateMatches,
  findIsoDatesInDoc,
  formatLocalIsoDate,
  isValidIsoDate,
  parseLocalIsoDate,
} from '@/components/lmo_textarea/extension_iso_date';

describe('extension_iso_date', () => {
  it('validates, parses, and formats YYYY-MM-DD dates in local time', () => {
    expect(isValidIsoDate('2026-12-18')).toBe(true);
    expect(isValidIsoDate('2028-02-29')).toBe(true);
    expect(isValidIsoDate('2026-02-29')).toBe(false);
    expect(isValidIsoDate('2026-02-31')).toBe(false);
    expect(isValidIsoDate('Dec 18')).toBe(false);

    const parsed = parseLocalIsoDate('2026-12-18');
    expect(parsed.getFullYear()).toBe(2026);
    expect(parsed.getMonth()).toBe(11);
    expect(parsed.getDate()).toBe(18);
    expect(formatLocalIsoDate(parsed)).toBe('2026-12-18');
    expect(formatLocalIsoDate('2027-01-06')).toBe('2027-01-06');
  });

  it('finds all valid YYYY-MM-DD dates in plain text', () => {
    expect(findIsoDateMatches('Due 2026-12-31 (reminder 2026-12-24), ignore 2026-02-31')).toEqual([
      { date: '2026-12-31', start: 4, end: 14 },
      { date: '2026-12-24', start: 25, end: 35 },
    ]);
  });

  it('decorates valid YYYY-MM-DD dates outside code and links, and invokes onDateClick when clicked', () => {
    const onDateClick = vi.fn();
    const element = document.createElement('div');
    document.body.appendChild(element);

    const editor = new Editor({
      element,
      extensions: [
        ...contentExtensions(),
        IsoDatePicker.configure({ onDateClick }),
      ],
      content: `
        <p>Submit report 2026-12-24 and 2026-12-31, not 2026-02-31</p>
        <p><code>2026-12-25</code> <a href="https://example.com/2026-12-26">2026-12-26</a></p>
        <pre><code>2026-12-27</code></pre>
      `,
    });

    try {
      const dates = findIsoDatesInDoc(editor.state.doc);
      expect(dates.map(d => d.date)).toEqual(['2026-12-24', '2026-12-31']);

      const spans = element.querySelectorAll('.lmo-iso-date');
      expect(spans).toHaveLength(2);
      expect(spans[0].textContent).toBe('2026-12-24');
      expect(spans[1].textContent).toBe('2026-12-31');

      // Simulate ProseMirror handleClick on the first decorated span
      const first = dates[0];
      const plugin = editor.view.state.plugins.find(p => p.key.startsWith('isoDatePicker'));
      plugin.props.handleClick(editor.view, first.from + 2, { target: spans[0] });

      expect(onDateClick).toHaveBeenCalledTimes(1);
      expect(onDateClick).toHaveBeenCalledWith({
        date: '2026-12-24',
        from: first.from,
        to: first.to,
        target: spans[0],
      });

      // Replacing the range updates the date cleanly in place without altering markup
      expect(applyIsoDateToEditor(editor, '2027-01-05', first)).toBe(true);

      expect(editor.getHTML()).toContain('Submit report 2027-01-05 and 2026-12-31');
      expect(editor.getHTML()).not.toContain('lmo-iso-date');
    } finally {
      editor.destroy();
      element.remove();
    }
  });

  it('inserts a picked YYYY-MM-DD date at the cursor with smart leading spacing', () => {
    const element = document.createElement('div');
    document.body.appendChild(element);

    const editor = new Editor({
      element,
      extensions: [
        ...contentExtensions(),
        IsoDatePicker,
      ],
      content: '<p>Renew permit</p>',
    });

    try {
      editor.commands.setTextSelection(13);
      expect(applyIsoDateToEditor(editor, '2027-01-06', null)).toBe(true);
      expect(editor.getHTML()).toBe('<p>Renew permit 2027-01-06</p>');

      // Inserting at the start of an empty paragraph adds no leading space
      editor.commands.setContent('<p></p>');
      editor.commands.setTextSelection(1);
      expect(applyIsoDateToEditor(editor, '2027-01-07', null)).toBe(true);
      expect(editor.getHTML()).toBe('<p>2027-01-07</p>');
    } finally {
      editor.destroy();
      element.remove();
    }
  });

  it('adds reminder tooltip on ISO dates typed inside open checklist items only', () => {
    const tooltip = 'A reminder will be sent on this date to everyone assigned';
    const element = document.createElement('div');
    document.body.appendChild(element);

    const editor = new Editor({
      element,
      extensions: [
        ...contentExtensions(),
        IsoDatePicker.configure({ reminderTooltip: () => tooltip }),
      ],
      content: `
        <p>Meeting on 2026-12-20</p>
        <ul data-type="taskList">
          <li data-type="taskItem" data-checked="false"><p>Follow up 2026-12-21</p></li>
          <li data-type="taskItem" data-checked="true"><p>Done 2026-12-22</p></li>
        </ul>
      `,
    });

    try {
      const spans = [...element.querySelectorAll('.lmo-iso-date')];
      expect(spans.map(s => s.textContent)).toEqual(['2026-12-20', '2026-12-21', '2026-12-22']);
      expect(spans[0].getAttribute('title')).toBeNull();
      expect(spans[1].getAttribute('title')).toBe(tooltip);
      expect(spans[2].getAttribute('title')).toBeNull();
    } finally {
      editor.destroy();
      element.remove();
    }
  });
});
