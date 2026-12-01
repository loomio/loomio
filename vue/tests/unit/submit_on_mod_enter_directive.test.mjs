import assert from 'node:assert/strict';
import test from 'node:test';
import directive, {isModEnter, isPlainEnter} from '../../src/submit_on_mod_enter_directive.js';

test('recognizes exact Ctrl+Enter and Command+Enter shortcuts', () => {
  assert.equal(isModEnter({key: 'Enter', ctrlKey: true, metaKey: false, altKey: false, shiftKey: false}), true);
  assert.equal(isModEnter({key: 'Enter', ctrlKey: false, metaKey: true, altKey: false, shiftKey: false}), true);
  assert.equal(isModEnter({key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: false}), false);
  assert.equal(isModEnter({key: 'Enter', ctrlKey: true, metaKey: false, altKey: false, shiftKey: true}), false);
  assert.equal(isModEnter({key: 'Enter', ctrlKey: true, metaKey: true, altKey: false, shiftKey: false}), false);
  assert.equal(isModEnter({key: 'Enter', ctrlKey: true, metaKey: false, altKey: false, shiftKey: false, isComposing: true}), false);
  assert.equal(isModEnter({key: 'Enter', ctrlKey: true, metaKey: false, altKey: false, shiftKey: false, keyCode: 229}), false);
});

test('prevents editor input and submits once for a non-repeating shortcut', () => {
  const listeners = {};
  const element = {
    addEventListener(name, listener, options) { listeners[name] = {listener, options}; },
    removeEventListener(name, listener, options) { assert.deepEqual(listeners[name], {listener, options}); }
  };
  let submissions = 0;
  directive.beforeMount(element, {value: () => submissions += 1});

  const event = {
    key: 'Enter', ctrlKey: true, metaKey: false, altKey: false, shiftKey: false, repeat: false,
    preventDefault() { this.wasPrevented = true; },
    stopPropagation() { this.wasStopped = true; }
  };
  listeners.keydown.listener(event);

  assert.equal(submissions, 1);
  assert.equal(event.wasPrevented, true);
  assert.equal(event.wasStopped, true);
  assert.deepEqual(listeners.keydown.options, {capture: true});

  event.repeat = true;
  listeners.keydown.listener(event);
  assert.equal(submissions, 1);

  directive.unmounted(element);
});

test('supports plain Enter with the .enter modifier while ignoring IME composition and interactive controls', () => {
  assert.equal(isPlainEnter({key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: false}), true);
  assert.equal(isPlainEnter({key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: true}), false);
  assert.equal(isPlainEnter({key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: false, isComposing: true}), false);
  assert.equal(isPlainEnter({key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: false, keyCode: 229}), false);
  assert.equal(isPlainEnter({
    key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: false,
    target: {closest: () => ({})}
  }), false);

  const listeners = {};
  const element = {
    addEventListener(name, listener, options) { listeners[name] = {listener, options}; },
    removeEventListener() {}
  };
  let submissions = 0;
  directive.beforeMount(element, {value: () => submissions += 1, modifiers: {enter: true}});

  const event = {
    key: 'Enter', ctrlKey: false, metaKey: false, altKey: false, shiftKey: false, repeat: false,
    preventDefault() { this.wasPrevented = true; },
    stopPropagation() { this.wasStopped = true; }
  };
  listeners.keydown.listener(event);
  assert.equal(submissions, 1);
  assert.equal(event.wasPrevented, true);

  directive.unmounted(element);
});
