import { Editor } from '@tiptap/core';
import { describe, expect, it } from 'vitest';
import { contentExtensions } from '@/components/lmo_textarea/content_extensions';
import { insertImage } from '@/components/lmo_textarea/extension_image';

describe('extension_image upload placeholder', () => {
  function createEditor() {
    const element = document.createElement('div');
    document.body.appendChild(element);
    const editor = new Editor({
      element,
      extensions: contentExtensions(),
      content: '<p>Draft text</p>'
    });
    return { editor, element };
  }

  it('updates upload progress while mounted and ignores missing progress elements', () => {
    const { editor, element } = createEditor();
    let callbacks;

    try {
      insertImage(
        new File(['img'], 'photo.png', { type: 'image/png' }),
        editor.view,
        null,
        opts => { callbacks = opts; }
      );

      const progress = element.querySelector('progress');
      expect(progress).not.toBeNull();

      callbacks.onProgress({ loaded: 50, total: 100 });
      expect(progress.getAttribute('value')).toBe('50');

      // Zero total should not write NaN
      callbacks.onProgress({ loaded: 0, total: 0 });
      expect(progress.getAttribute('value')).toBe('50');

      // Removing the placeholder element (e.g. deleted or unmounted) must not throw
      progress.remove();
      expect(() => callbacks.onProgress({ loaded: 75, total: 100 })).not.toThrow();
    } finally {
      editor.destroy();
      element.remove();
    }
  });

  it('cleans up placeholder after concurrent edits on upload failure and ignores destroyed editors', () => {
    const { editor, element } = createEditor();
    let callbacks;

    try {
      insertImage(
        new File(['img'], 'photo.png', { type: 'image/png' }),
        editor.view,
        null,
        opts => { callbacks = opts; }
      );

      expect(element.querySelector('progress')).not.toBeNull();

      // Advance editor state before upload fails so the original transaction is stale
      editor.commands.insertContent(' more text');
      expect(() => callbacks.onFailure()).not.toThrow();
      expect(element.querySelector('progress')).toBeNull();

      // Callbacks firing after the editor is destroyed must not throw
      editor.destroy();
      expect(() => callbacks.onProgress({ loaded: 100, total: 100 })).not.toThrow();
      expect(() => callbacks.onFailure()).not.toThrow();
      expect(() => callbacks.onComplete({ preview_url: '/img.png' })).not.toThrow();
    } finally {
      if (!editor.isDestroyed) { editor.destroy(); }
      element.remove();
    }
  });
});
