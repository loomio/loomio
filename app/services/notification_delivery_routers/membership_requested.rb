module NotificationDeliveryRouters
  class MembershipRequested < NotificationDeliveryRouter
    handles :membership_requested

    def translation_values
      {
        name: subject_model.requestor&.name.presence ||
              subject_model.name.presence ||
              subject_model.requestor&.email ||
              subject_model.email,
        title: subject_model.group.full_name
      }
    end

    def recipients_by_channel
      membership_request = subject_model
      group = membership_request.group
      reviewers = if group.moderators_can_add_members? || group.members_can_add_members?
                    group.members.where("memberships.admin = TRUE OR memberships.moderator = TRUE")
                  else
                    membership_request.admins.active
                  end
      recipients(reviewers, volume: group)
    end
  end
end
