<script lang="js">
import htmlDiff from "@/shared/helpers/html_diff";
import { sanitizeHtml } from "@/shared/helpers/sanitize_html";

export default {
  props: {
    before: String,
    after: String,
    isText: Boolean
  },
  methods: {
    diff() { return sanitizeHtml(htmlDiff(this.before || '', this.after || '', {isText: this.isText})); }
  }
}

</script>
<template lang="pug">
.html-diff(v-html='diff()')
</template>

<style>
.html-diff ins {
  background: rgba(128, 255, 128, 0.2);
  margin: 2px;
  padding: 0 4px;
  text-decoration: none;
}
.html-diff del {
  background: rgba(255, 102, 102, 0.2);
  margin: 2px;
  padding: 0 4px;
  text-decoration: none;
}
.html-diff td.diff-ins {
  background: rgba(128, 255, 128, 0.2);
}
.html-diff td.diff-del {
  background: rgba(255, 102, 102, 0.2);
}
</style>
