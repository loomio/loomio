class AddBillingServiceVersionToSubscriptions < ActiveRecord::Migration[7.2]
  def change
    add_column :subscriptions, :billing_service_version, :bigint
  end
end
