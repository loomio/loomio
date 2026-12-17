class Task < ApplicationRecord
  include Discard::Model

  belongs_to :record, polymorphic: true
  belongs_to :topic, optional: true

  scope :not_done, -> { where(done_at: nil) }
  scope :active, -> { where(dismissed_at: nil) }

  def done?
    done_at.present?
  end

  def dismissed?
    dismissed_at.present?
  end

  has_many :tasks_users, dependent: :destroy
  has_many :users, through: :tasks_users
end
