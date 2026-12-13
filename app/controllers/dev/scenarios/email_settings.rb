module Dev::Scenarios::EmailSettings
  def email_settings_as_logged_in_user
    Group.find_by(handle: 'shoes') || create_group
    sign_in patrick
    redirect_to email_preferences_path
  end

  def view_email_catch_up_settings
    recipient = patrick
    redirect_to email_actions_catch_up_path(unsubscribe_token: recipient.unsubscribe_token)
  end

  def view_thread_email_settings
    group = Group.find_by(handle: 'shoes') || create_group
    discussion = Discussion.joins(:topic).find_by(title: 'What star sign are you?', topics: {group_id: group.id}) ||
      DiscussionService.create(params: {group_id: group.id, title: 'What star sign are you?'}, actor: patrick)
    raise ActiveRecord::RecordInvalid, discussion unless discussion.persisted?

    redirect_to email_actions_unsubscribe_path(topic_id: discussion.topic.id, unsubscribe_token: patrick.unsubscribe_token)
  end

  def setup_unopened_thread_unsubscribe
    group = create_group
    membership = group.add_member!(jennifer)
    membership.set_volume!(email: :loud, push: :quiet)
    jennifer.update!(email_catch_up_day: 7)
    discussion = DiscussionService.create(params: {group_id: group.id, title: 'What star sign are you?'}, actor: patrick)
    raise ActiveRecord::RecordInvalid, discussion unless discussion.persisted?

    redirect_to email_actions_unsubscribe_path(topic_id: discussion.topic.id, unsubscribe_token: jennifer.unsubscribe_token)
  end

  def setup_email_catch_up_unsubscribe
    patrick.update!(email_catch_up_day: 7)
    redirect_to email_actions_catch_up_path(unsubscribe_token: patrick.unsubscribe_token)
  end
end
