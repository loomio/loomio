import { renderMarkdown } from '@/shared/helpers/marked';

const render = function(el, binding) {
  el.innerHTML = renderMarkdown(binding.value);
};

export default {
  updated: render,
  beforeMount: render
};
