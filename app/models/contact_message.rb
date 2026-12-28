require "base64"

class ContactMessage
  include ActiveModel::Model
  include ActiveModel::Validations

  MAX_ATTACHMENTS = 3
  MAX_ATTACHMENT_BYTES = 5.megabytes
  ALLOWED_IMAGE_TYPES = %w[image/png image/jpeg image/webp image/gif].freeze

  alias :read_attribute_for_serialization :send
  attr_accessor :name, :email, :user_id, :subject, :message, :attachments

  validates :email, presence: true, email: true
  validate :validate_attachments

  def sanitized_attachments
    return [] if attachments.blank?

    Array(attachments).filter_map do |raw|
      hash = raw.respond_to?(:to_unsafe_h) ? raw.to_unsafe_h : raw.to_h
      hash = hash.transform_keys(&:to_s)
      data = hash["data"].to_s.sub(/\Adata:[^;]+;base64,/, "")
      next if data.blank?

      {
        "filename" => File.basename(hash["filename"].to_s.presence || "screenshot.png").slice(0, 120),
        "content_type" => hash["content_type"].to_s,
        "data" => data
      }
    end
  end

  private

  def validate_attachments
    return if attachments.blank?

    list = sanitized_attachments
    if list.length > MAX_ATTACHMENTS
      errors.add(:attachments, "too many attachments (maximum #{MAX_ATTACHMENTS})")
      return
    end

    list.each do |att|
      unless ALLOWED_IMAGE_TYPES.include?(att["content_type"])
        errors.add(:attachments, "must be a PNG, JPEG, WebP, or GIF image")
        next
      end

      begin
        decoded = Base64.strict_decode64(att["data"])
        if decoded.bytesize > MAX_ATTACHMENT_BYTES
          errors.add(:attachments, "each image must be smaller than 5 MB")
        end
      rescue ArgumentError
        errors.add(:attachments, "invalid image data")
      end
    end
  end
end
