class AddModeratorRole < ActiveRecord::Migration[8.0]
  disable_ddl_transaction!

  def up
    add_column :memberships, :moderator, :boolean, default: false, null: false, if_not_exists: true
    add_column :groups, :moderators_can_add_members, :boolean, default: false, null: false, if_not_exists: true

    add_check_constraint :memberships,
                         "NOT (admin AND moderator)",
                         name: "memberships_single_role",
                         validate: false,
                         if_not_exists: true
    validate_check_constraint :memberships, name: "memberships_single_role"

    add_index :memberships,
              :group_id,
              where: "moderator = TRUE AND revoked_at IS NULL",
              name: "index_memberships_on_group_id_active_moderator",
              algorithm: :concurrently,
              if_not_exists: true
  end

  def down
    remove_index :memberships,
                 name: "index_memberships_on_group_id_active_moderator",
                 algorithm: :concurrently,
                 if_exists: true
    remove_check_constraint :memberships, name: "memberships_single_role", if_exists: true
    remove_column :groups, :moderators_can_add_members, if_exists: true
    remove_column :memberships, :moderator, if_exists: true
  end
end
