module GroupExportRelations
  extend ActiveSupport::Concern

  included do
    #tags
    has_many :tags

    # polls
    has_many :exportable_polls, -> { where("anonymous = false OR polls.closed_at is not null") }, through: :topics, source: :polls

    has_many :exportable_poll_options,          through: :exportable_polls, source: :poll_options
    has_many :exportable_anonymous_ballots,     through: :exportable_polls, source: :anonymous_ballots
    has_many :exportable_anonymous_ballot_choices, through: :exportable_anonymous_ballots, source: :anonymous_ballot_choices
    has_many :exportable_anonymous_option_tallies, through: :exportable_polls, source: :anonymous_option_tallies
    has_many :exportable_anonymous_poll_voters, through: :exportable_polls, source: :anonymous_poll_voters
    has_many :exportable_legacy_anonymous_vote_reasons, through: :exportable_anonymous_ballots, source: :legacy_anonymous_vote_reason
    has_many :exportable_outcomes,              through: :exportable_polls, source: :outcomes
    has_many :exportable_stances,               through: :exportable_polls, source: :stances
    has_many :exportable_stance_choices,        through: :exportable_stances, source: :stance_choices

    # attachments
    has_many :comment_files,          through: :comments,            source: :files_attachments
    has_many :comment_image_files,    through: :comments,            source: :image_files_attachments
    has_many :discussion_files,       through: :discussions,         source: :files_attachments
    has_many :discussion_image_files, through: :discussions,         source: :image_files_attachments
    has_many :poll_files,             through: :exportable_polls,    source: :files_attachments
    has_many :poll_image_files,       through: :exportable_polls,    source: :image_files_attachments
    has_many :outcome_files,          through: :exportable_outcomes, source: :files_attachments
    has_many :outcome_image_files,    through: :exportable_outcomes, source: :image_files_attachments
    has_many :subgroup_files,         through: :subgroups,           source: :files_attachments
    has_many :subgroup_image_files,   through: :subgroups,           source: :image_files_attachments
    has_many :subgroup_cover_photos,  through: :subgroups,           source: :cover_photo_attachment
    has_many :subgroup_logos,         through: :subgroups,           source: :logo_attachment

    # reactions
    has_many :discussion_reactions,         -> { joins(:user) }, through: :discussions,         source: :reactions
    has_many :exportable_poll_reactions,    -> { joins(:user) }, through: :exportable_polls,    source: :reactions
    has_many :exportable_stance_reactions,  -> { joins(:user) }, through: :exportable_stances,  source: :reactions
    has_many :comment_reactions,            -> { joins(:user) }, through: :comments,            source: :reactions
    has_many :exportable_outcome_reactions, -> { joins(:user) }, through: :exportable_outcomes, source: :reactions

    # topics and readers
    has_many :topic_readers, through: :topics

    # users
    has_many :discussion_authors,         through: :discussions,                    source: :author
    has_many :comment_authors,            through: :comments,                       source: :user
    has_many :exportable_poll_authors,    through: :exportable_polls,               source: :author
    has_many :exportable_outcome_authors, through: :exportable_outcomes,            source: :author
    has_many :exportable_stance_authors,  through: :exportable_stances,             source: :participant
    has_many :exportable_anonymous_voters, through: :exportable_anonymous_poll_voters, source: :voter
    has_many :exportable_anonymous_voter_inviters, through: :exportable_anonymous_poll_voters, source: :inviter
    has_many :exportable_anonymous_voter_revokers, through: :exportable_anonymous_poll_voters, source: :revoker
    has_many :reader_users,               through: :topic_readers,                  source: :user

    # topic_items
    has_many :discussion_topic_items,         through: :discussions,         source: :topic_items
    has_many :comment_topic_items,            through: :comments,            source: :topic_items
    has_many :exportable_poll_topic_items,    through: :exportable_polls,    source: :topic_items
    has_many :exportable_outcome_topic_items, through: :exportable_outcomes, source: :topic_items
    has_many :exportable_stance_topic_items,  through: :exportable_stances,  source: :topic_items
  end

  def all_users
    Queries::UnionQuery.for(:users, [
      self.members,
      self.discussion_authors,
      self.comment_authors,
      self.exportable_poll_authors,
      self.exportable_outcome_authors,
      self.exportable_stance_authors,
      self.exportable_anonymous_voters,
      self.exportable_anonymous_voter_inviters,
      self.exportable_anonymous_voter_revokers,
      self.reaction_users,
      self.reader_users
    ])
  end

  # def related_attachments
  #   Queries::UnionQuery.for(:attachments, [
  #     self.comment_files,
  #     self.comment_image_files,
  #     self.discussion_files,
  #     self.discussion_image_files,
  #     self.poll_files,
  #     self.poll_image_files,
  #     self.outcome_files,
  #     self.outcome_image_files,
  #     self.subgroup_files,
  #     self.subgroup_image_files,
  #     self.subgroup_cover_photos,
  #     self.subgroup_logos,
  #   ])
  # end

  def all_tags
    Tag.where(group_id: id_and_subgroup_ids)
  end

  def all_groups
    Group.where(id: id_and_subgroup_ids)
  end


  def all_topic_items
    Queries::UnionQuery.for(:topic_items, [
      self.discussion_topic_items,
      self.comment_topic_items,
      self.exportable_poll_topic_items,
      self.exportable_outcome_topic_items,
      self.exportable_stance_topic_items
    ])
  end

  def all_notifications
    scope = Notification.where(
      subject_type: "TopicItem",
      subject_id: all_topic_items.select(:id)
    )
    {
      "Comment" => comments.select(:id),
      "Discussion" => discussions.select(:id),
      "Group" => Group.where(id: id_and_subgroup_ids).select(:id),
      "Membership" => Membership.where(group_id: id_and_subgroup_ids).select(:id),
      "Outcome" => exportable_outcomes.select(:id),
      "Poll" => exportable_polls.select(:id),
      "Reaction" => all_reactions.select(:id),
      "Stance" => exportable_stances.select(:id)
    }.each_pair do |subject_type, subject_ids|
      scope = scope.or(Notification.where(subject_type: subject_type, subject_id: subject_ids))
    end
    scope
  end

  def all_notification_deliveries
    NotificationDelivery.where(
      notification_id: all_notifications.select(:id),
      recipient_type: "User"
    )
  end

  def all_reactions
    Queries::UnionQuery.for(:reactions, [
      self.discussion_reactions,
      self.exportable_poll_reactions,
      self.exportable_stance_reactions,
      self.comment_reactions,
      self.exportable_outcome_reactions
    ])
  end

  def reaction_users
    User.where(id: all_reactions.pluck(:user_id))
  end
end
