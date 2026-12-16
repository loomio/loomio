class AccountCompletionProof < ApplicationRecord
  belongs_to :user

  validates :expires_at, presence: true

  def active?
    expires_at.future? && user.active?
  end
end
