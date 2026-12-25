class PollTemplateService
  LEGACY_DEFAULT_KEYS = %w[
    check
    consent
    consensus
    majority
    poll
    meeting
    event
    dot_vote
    score
    ranked_choice
    stv
  ].freeze

  def self.group_templates(group:)
    defaults = default_templates(group: group)
    default_keys = defaults.map(&:key)
    extras = built_in_templates.reject { |template| template.key == 'question' || default_keys.include?(template.key) }

    group.poll_templates.kept.to_a.concat(
      defaults.each_with_index.map do |template, index|
        template.position = group.poll_template_positions.fetch(template.key, index)
        template.group_id = group.id
        template.hidden_at = Time.current if group.hidden_poll_templates.include?(template.key)
        template.example = false
        template
      end
    ).concat(
      extras.map do |template|
        template.group_id = group.id
        template.example = true
        template
      end
    )
  end

  def self.default_templates(group: nil)
    config = if group&.legacy_default_poll_templates?
      AppConfig.poll_templates.select { |key, _| LEGACY_DEFAULT_KEYS.include?(key) }
    else
      AppConfig.poll_templates.reject { |_key, attrs| attrs['example'] }
    end

    build_templates_from(config).each { |template| template.example = false }
  end

  def self.example_templates
    build_templates_from(AppConfig.poll_templates.select { |_key, attrs| attrs['example'] })
  end

  def self.built_in_templates
    build_templates_from(AppConfig.poll_templates)
  end

  def self.gallery_templates
    build_templates_from(AppConfig.poll_templates.reject { |_key, attrs| attrs['gallery'] == false })
  end

  def self.public_example_templates
    example_templates.reject { |template| template.key == 'question' }
  end

  private

  def self.build_templates_from(config)
    config.map do |key, raw_attrs|
      raw_attrs[:key] = key
      attrs = {}

      AppConfig.poll_types[raw_attrs['poll_type']]['defaults'].each_pair do |key, value|
        if key.match /_i18n$/
          attrs[key.gsub(/_i18n$/, '')] = value.is_a?(Array) ? value.map {|v| I18n.t(v)} : I18n.t(value)
        else
          attrs[key] = value
        end
      end

      raw_attrs.each_pair do |key, value|
        next if key == 'gallery'
        if key.match /_i18n$/
          attrs[key.gsub(/_i18n$/, '')] = value.is_a?(Array) ? value.map {|v| I18n.t(v)} : I18n.t(value)
        else
          attrs[key] = value
        end
      end

      attrs['poll_options'] = raw_attrs.fetch('poll_options', []).map do |raw_option|
        option = {}
        raw_option.each_pair do |key, value|
          if key.match /_i18n$/
            option[key.gsub(/_i18n$/, '')] = I18n.t(value)
          else
            option[key] = value
          end
        end
        option
      end

      PollTemplate.new attrs
    end
  end

  def self.create(poll_template:, actor:)
    actor.ability.authorize! :create, poll_template

    poll_template.assign_attributes(author: actor)

    return poll_template unless poll_template.valid?

    # Customizing a built-in template replaces it, so hide the original for
    # the group in the same transaction.
    PollTemplate.transaction do
      if poll_template.key
        group = poll_template.group
        group.hidden_poll_templates |= [poll_template.key]
        group.save!
        poll_template.key = nil
      end

      poll_template.save!
    end
    poll_template
  end

  def self.update(poll_template:, params:, actor:)
    actor.ability.authorize! :update, poll_template

    poll_template.assign_attributes_and_files(params.except(:group_id))
    return poll_template unless poll_template.valid?
    poll_template.save!

    poll_template
  end
end
