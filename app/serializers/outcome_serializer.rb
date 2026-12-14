class OutcomeSerializer < ApplicationSerializer
  attributes :id,
             :statement,
             :statement_format,
             :content_locale,
             :latest,
             :created_at,
             :event_summary,
             :event_location,
             :attachments,
             :link_previews,
             :event_summary,
             :review_on,
             :event_location,
             :poll_id,
             :poll_option_id,
             :group_id,
             :author_id,
             :versions_count,
             :translation_id

  has_one :author, serializer: AuthorSerializer, root: :users
  has_one :poll, serializer: PollSerializer, root: :polls
  has_one :translation, serializer: TranslationSerializer, root: :translations
  has_many :reactions, serializer: ReactionSerializer, root: :reactions

  def group_id
    (cache_fetch(:polls_by_id, poll_id) { object.poll }).group_id
  end
end
