import { describe, expect, it } from 'vitest';
import { checklistProgress, recordChecklistProgress } from '@/shared/helpers/checklist_progress.mjs';

describe('checklistProgress', () => {
  it('counts open and done HTML checklist items and excludes dismissed items from total', () => {
    const html = [
      '<ul data-type="taskList">',
      '<li data-type="taskItem" data-checked="true"><p>Done</p></li>',
      '<li data-type="taskItem" data-checked="false"><p>Open</p></li>',
      '<li data-type="taskItem" data-checked="false" data-dismissed="true"><p>Dismissed</p></li>',
      '</ul>'
    ].join('');

    expect(checklistProgress(html, 'html')).toEqual({ done: 1, total: 2, dismissed: 1 });
  });

  it('counts Markdown checklist items and ignores fenced code blocks', () => {
    const md = [
      '- [x] Done item',
      '- [X] Uppercase done',
      '- [ ] Open item',
      '- [-] Dismissed dash',
      '- [~] Dismissed tilde',
      '```markdown',
      '- [ ] Not a real checklist item',
      '```'
    ].join('\n');

    expect(checklistProgress(md, 'md')).toEqual({ done: 2, total: 3, dismissed: 2 });
  });

  it('returns zeroes when content has no checklist items', () => {
    expect(checklistProgress('<p>Just text</p>', 'html')).toEqual({ done: 0, total: 0, dismissed: 0 });
    expect(checklistProgress('Just text', 'md')).toEqual({ done: 0, total: 0, dismissed: 0 });
  });

  it('resolves rich text fields across comment, discussion, poll, and outcome records', () => {
    expect(recordChecklistProgress({
      body: '<ul data-type="taskList"><li data-type="taskItem" data-checked="true"><p>A</p></li></ul>',
      bodyFormat: 'html'
    })).toEqual({ done: 1, total: 1, dismissed: 0 });

    expect(recordChecklistProgress({
      description: '- [ ] One\n- [x] Two',
      descriptionFormat: 'md'
    })).toEqual({ done: 1, total: 2, dismissed: 0 });

    expect(recordChecklistProgress({
      details: '<ul data-type="taskList"><li data-type="taskItem" data-checked="false" data-dismissed="true"><p>Skipped</p></li></ul>',
      detailsFormat: 'html'
    })).toEqual({ done: 0, total: 0, dismissed: 1 });

    expect(recordChecklistProgress({
      statement: '- [x] Outcome action',
      statementFormat: 'md'
    })).toEqual({ done: 1, total: 1, dismissed: 0 });
  });
});
