require 'test_helper'

class MarkdownServiceChecklistTest < ActiveSupport::TestCase
  test "render_rich_text renders inline Unicode checkboxes for HTML and Markdown including dismissed" do
    html = '<ul data-type="taskList"><li data-type="taskItem" data-checked="true"><p>Done</p></li><li data-type="taskItem" data-checked="false"><p>Open</p></li><li data-type="taskItem" data-checked="false" data-dismissed="true"><p>Skipped</p></li></ul>'
    rendered_html = MarkdownService.render_rich_text(html, 'html')
    assert_includes rendered_html, '<span class="email-checkbox">☑ </span>'
    assert_includes rendered_html, '<span class="email-checkbox">☐ </span>'
    assert_includes rendered_html, '<span class="email-checkbox">⊘ </span>'

    md = "- [x] Done\n- [ ] Open\n- [-] Skipped\n"
    rendered_md = MarkdownService.render_rich_text(md, 'md')
    assert_includes rendered_md, '<span class="email-checkbox">☑ </span>'
    assert_includes rendered_md, '<span class="email-checkbox">☐ </span>'
    assert_includes rendered_md, '<span class="email-checkbox">⊘ </span>'
  end

  test "render_markdown exports HTML checklists as GFM checkboxes including dismissed" do
    html = '<ul data-type="taskList"><li data-type="taskItem" data-checked="true"><p>Done</p></li><li data-type="taskItem" data-checked="false"><p>Open</p></li><li data-type="taskItem" data-checked="false" data-dismissed="true"><p>Skipped</p></li></ul>'
    markdown = MarkdownService.render_markdown(html, 'html')

    assert_includes markdown, '- [x] Done'
    assert_includes markdown, '- [ ] Open'
    assert_includes markdown, '- [-] Skipped'
  end
end
