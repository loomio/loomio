class PollOptionSerializer < ApplicationSerializer
  attributes :id,
             :poll_id,
             :name,
             :priority,
             :color,
             :icon,
             :meaning,
             :prompt,
             :test_operator,
             :test_percent,
             :test_against,
             :translation_id

  has_one :translation, serializer: TranslationSerializer, root: :translations
end
