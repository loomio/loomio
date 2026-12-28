require 'test_helper'
require 'base64'

class ContactMessageAttachmentTest < ActiveSupport::TestCase
  TINY_PNG = Base64.strict_encode64(
    "\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00\x1f\x15\xc4\x89\x00\x00\x00\nIDATx\x9cc\x00\x01\x00\x00\x05\x00\x01\r\n-\xb4\x00\x00\x00\x00IEND\xaeB`\x82".b
  )

  test 'accepts valid image attachments and attaches them to ContactMailer email' do
    msg = ContactMessage.new(
      name: 'Rob',
      email: 'rob@example.com',
      subject: 'Bug report',
      message: 'See screenshot',
      attachments: [
        { filename: 'screen.png', content_type: 'image/png', data: TINY_PNG }
      ]
    )
    assert msg.valid?, msg.errors.full_messages.join(', ')

    mail = ContactMailer.contact_message(
      msg.name, msg.email, msg.subject, msg.message, {}, msg.sanitized_attachments
    )
    assert_equal 1, mail.attachments.length
    assert_equal 'screen.png', mail.attachments.first.filename
    assert_equal 'image/png', mail.attachments.first.mime_type
  end

  test 'rejects disallowed mime types and more than 3 attachments' do
    bad_type = ContactMessage.new(
      email: 'rob@example.com',
      message: 'test',
      attachments: [{ filename: 'evil.html', content_type: 'text/html', data: TINY_PNG }]
    )
    refute bad_type.valid?
    assert_includes bad_type.errors[:attachments].join, 'PNG, JPEG, WebP, or GIF'

    too_many = ContactMessage.new(
      email: 'rob@example.com',
      message: 'test',
      attachments: 4.times.map { |i| { filename: "s#{i}.png", content_type: 'image/png', data: TINY_PNG } }
    )
    refute too_many.valid?
    assert_includes too_many.errors[:attachments].join, 'maximum 3'
  end
end
