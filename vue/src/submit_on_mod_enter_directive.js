const states = new WeakMap();
const INTERACTIVE_ENTER_SELECTOR = 'button, a, textarea, select, [role="button"]';

function isComposing(event) {
  return Boolean(event.isComposing || event.keyCode === 229);
}

export function isModEnter(event) {
  return !isComposing(event) &&
    event.key === 'Enter' &&
    event.ctrlKey !== event.metaKey &&
    !event.altKey &&
    !event.shiftKey;
}

export function isPlainEnter(event) {
  return !isComposing(event) &&
    event.key === 'Enter' &&
    !event.ctrlKey &&
    !event.metaKey &&
    !event.altKey &&
    !event.shiftKey &&
    !event.target?.closest?.(INTERACTIVE_ENTER_SELECTOR);
}

function beforeMount(element, binding) {
  const state = {
    submit: binding.value,
    allowPlainEnter: Boolean(binding.modifiers?.enter)
  };
  state.onKeydown = (event) => {
    const matched = isModEnter(event) || (state.allowPlainEnter && isPlainEnter(event));
    if (!matched) return;

    event.preventDefault();
    event.stopPropagation();
    if (!event.repeat) state.submit(event);
  };

  states.set(element, state);
  element.addEventListener('keydown', state.onKeydown, {capture: true});
}

function updated(element, binding) {
  const state = states.get(element);
  state.submit = binding.value;
  state.allowPlainEnter = Boolean(binding.modifiers?.enter);
}

function unmounted(element) {
  const state = states.get(element);
  element.removeEventListener('keydown', state.onKeydown, {capture: true});
  states.delete(element);
}

export default {beforeMount, updated, unmounted};
