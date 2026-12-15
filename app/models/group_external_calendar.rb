class GroupExternalCalendar < ApplicationRecord
  MAX_PER_GROUP = 10
  ALLOWED_COLORS = %w[teal purple orange pink indigo cyan].freeze

  belongs_to :group
  belongs_to :creator, class_name: 'User', optional: true

  normalizes :name, with: ->(value) { value.to_s.strip }
  normalizes :url, with: ->(value) { normalize_url(value) }

  validates :name, presence: true, length: { maximum: 100 }
  validates :url, presence: true, length: { maximum: 2000 }
  validates :color, inclusion: { in: ALLOWED_COLORS }
  validate :validate_url_format
  validate :validate_group_limit, on: :create

  scope :stale, ->(threshold = 30.minutes.ago) {
    where('last_synced_at IS NULL OR last_synced_at < ?', threshold)
  }

  def self.normalize_url(value)
    cleaned = value.to_s.strip
    cleaned.sub(/\Awebcal:\/\//i, 'https://')
  end

  private

  def validate_url_format
    return if url.blank?

    uri = URI.parse(url)
    unless uri.scheme == 'https' && uri.host.present? && uri.userinfo.blank?
      errors.add(:url, :invalid)
      return
    end

    canonical_host = ENV['CANONICAL_HOST'].to_s.downcase
    if canonical_host.present? && uri.host.downcase == canonical_host && uri.path.to_s.start_with?('/calendar/')
      errors.add(:url, :invalid)
    end
  rescue URI::InvalidURIError
    errors.add(:url, :invalid)
  end

  def validate_group_limit
    return unless group_id

    if self.class.where(group_id: group_id).count >= MAX_PER_GROUP
      errors.add(:base, :too_many)
    end
  end
end
