class Subscription < ApplicationRecord
  class MaxMembersExceeded < StandardError; end
  class MaxThreadsExceeded < StandardError; end
  class NotActive < StandardError; end
  include SubscriptionConcern if Object.const_defined?('SubscriptionConcern')

  PAYMENT_METHODS = %w[barter none chargify loomio_subscriptions manual paypal].freeze
  STATES = %w[active on_hold pending past_due canceled].freeze
  ACTIVE_STATES = %w[active pending].freeze

  scope :active, -> { where(state: ACTIVE_STATES).where("expires_at is null OR expires_at > ?", Time.current) }
  scope :expired, -> { where(state: ACTIVE_STATES).where("expires_at < ?", Time.current) }
  scope :canceled, -> { where(state: :canceled) }

  has_many :groups
  belongs_to :owner, class_name: 'User'

  attr_accessor :chargify_product_id

  has_paper_trail

  def self.for(group)
    parent = group.parent_or_self
    parent.subscription || begin
      parent.subscription = Subscription.new
      parent.save
      parent.subscription
    end
  end

  # One billing system owns each subscription row. A native row keeps any
  # Chargify reference for history after an individual cutover.
  BILLING_OWNERS = %w[none chargify native].freeze

  def billing_owner
    if payment_method == "loomio_subscriptions"
      "native"
    elsif chargify_subscription_id.present? || payment_method == "chargify"
      "chargify"
    else
      "none"
    end
  end

  def billing_owner_native?
    billing_owner == "native"
  end

  def billing_owner_chargify?
    billing_owner == "chargify"
  end

  # Native product codes are not Chargify plans, so they have no plan config.
  def level
    config&.fetch(:level, nil)
  end

  def config
    return if plan.blank? || !Object.const_defined?(:SubscriptionService)

    SubscriptionService::PLANS[plan]
  end

  def is_active?
    ACTIVE_STATES.include?(state) && (self.expires_at.nil? || self.expires_at > Time.current)
  end

  def management_link
    (self.info || {})['chargify_management_link']
  end

end
