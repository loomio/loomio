require "test_helper"

class PollTemplateServiceTest < ActiveSupport::TestCase
  test "built-in templates use their intended reason requirement" do
    templates = PollTemplateService.default_templates + PollTemplateService.example_templates
    reason_requirements = {
      "consent" => "required_for_disagree_or_block",
      "consensus" => "required_for_block",
      "question" => "required"
    }

    templates.each do |template|
      assert_equal reason_requirements.fetch(template.key, "optional"), template.stance_reason_required, template.key
    end
  end

  test "group discovery retains stored templates and applies built-in visibility positions and example state" do
    group = groups(:group)
    group.hidden_poll_templates = ['proposal']
    group.poll_template_positions['proposal'] = 42
    stored = PollTemplate.create!(group: group, author: users(:admin), poll_type: 'proposal',
      process_name: 'Stored process', process_subtitle: 'Group process', default_duration_in_days: 3)

    templates = PollTemplateService.group_templates(group: group)

    assert_includes templates.map(&:id).compact, stored.id
    proposal = templates.find { |template| template.key == 'proposal' }
    assert_equal group.id, proposal.group_id
    assert_equal 42, proposal.position
    assert_predicate proposal, :hidden?
    assert_not templates.find { |template| template.key == 'poll' }.hidden?
    %w[check consent consensus majority dot_vote score ranked_choice stv event practice_proposal].each do |key|
      example = templates.find { |template| template.key == key }
      assert_equal group.id, example.group_id
      assert_predicate example, :example?, "#{key} should be a gallery template"
    end
    assert_not templates.any? { |template| template.key == 'question' }
  end

  test "default templates are proposal, multiple choice, and time poll, with Abstain excluded from votes cast on proposal and majority" do
    assert_equal %w[proposal poll meeting], PollTemplateService.default_templates.map(&:key)

    group_defaults = PollTemplateService.group_templates(group: groups(:group))
      .reject(&:example?)
      .select { |t| t.key.present? }
      .sort_by(&:position)
    assert_equal %w[proposal poll meeting], group_defaults.map(&:key)

    null_group_defaults = PollTemplateService.group_templates(group: NullGroup.new)
      .reject(&:example?)
      .select { |t| t.key.present? }
      .sort_by(&:position)
    assert_equal %w[proposal poll meeting], null_group_defaults.map(&:key)

    proposal = PollTemplateService.default_templates.find { |t| t.key == 'proposal' }
    assert_equal %w[agree abstain disagree], proposal.poll_options.map { |o| o['key'] }
    assert_equal true, proposal.poll_options.find { |o| o['key'] == 'abstain' }['exclude_from_votes_cast']

    majority = PollTemplateService.example_templates.find { |t| t.key == 'majority' }
    assert_equal %w[yes abstain no], majority.poll_options.map { |o| o['key'] }
    assert_equal true, majority.poll_options.find { |o| o['key'] == 'abstain' }['exclude_from_votes_cast']

    assert_equal 'proposal', Poll.new(poll_template_key: 'proposal').poll_template.key
    assert_equal 'consensus', Poll.new(poll_template_key: 'consensus').poll_template.key
    assert_equal 'majority', Poll.new(poll_template_key: 'majority').poll_template.key
    assert_equal 'event', Poll.new(poll_template_key: 'event').poll_template.key
  end

  test "curated gallery includes core proposal templates and poll voting methods only" do
    expected_gallery_keys = %w[
      proposal check consent consensus majority
      poll meeting ranked_choice score dot_vote stv event
    ]
    assert_equal expected_gallery_keys, PollTemplateService.gallery_templates.map(&:key)

    %w[advice gradients_of_agreement practice_proposal try_loomio question count].each do |unlisted_key|
      refute_includes PollTemplateService.gallery_templates.map(&:key), unlisted_key
      assert PollTemplateService.built_in_templates.any? { |t| t.key == unlisted_key }
    end
  end

  test "grandfathered groups preserve the previous built-in defaults and ordering while leaving proposal in the gallery" do
    group = groups(:group)
    group.legacy_default_poll_templates = true
    group.hidden_poll_templates = ['check']

    templates = PollTemplateService.group_templates(group: group)
    defaults = templates.reject(&:example?).select { |t| t.key.present? }.sort_by(&:position)

    assert_equal %w[check consent consensus majority poll meeting event dot_vote score ranked_choice stv], defaults.map(&:key)
    assert_predicate defaults.find { |t| t.key == 'check' }, :hidden?
    assert_not defaults.find { |t| t.key == 'consensus' }.hidden?

    proposal = templates.find { |t| t.key == 'proposal' }
    assert_predicate proposal, :example?
  end

  test "built-in templates translate option text and tag arrays while retaining option settings" do
    I18n.with_locale(:en) do
      templates = PollTemplateService.example_templates
      practice = templates.find { |template| template.key == 'practice_proposal' }
      assert_equal I18n.t('poll_templates.practice_proposal.process_name'), practice.process_name
      assert_equal I18n.t('poll_proposal_options.agree'), practice.poll_options.first.fetch('name')
      assert_equal I18n.t('poll_templates.practice_proposal.agree_meaning'), practice.poll_options.first.fetch('meaning')
      assert_equal I18n.t('poll_templates.practice_proposal.agree_prompt'), practice.poll_options.first.fetch('prompt')
      assert_equal 'agree', practice.poll_options.first.fetch('icon')
      question = templates.find { |template| template.key == 'question' }
      assert_equal [I18n.t('poll_common.question_round')], question.tags
    end
  end

  test "saving a customized built-in template creates an authored copy without the built-in key" do
    group = groups(:group)
    group.hidden_poll_templates = []
    template = PollTemplateService.default_templates.find { |item| item.key == 'proposal' }
    template.group = group
    template.process_name = 'Our proposal process'

    result = PollTemplateService.create(poll_template: template, actor: users(:admin))

    assert_same template, result
    assert_predicate result, :persisted?
    assert_nil result.reload.key
    assert_equal users(:admin), result.author
  end

  test "invalid creation and update return the template without saving changes" do
    template = PollTemplate.new(group: groups(:group), poll_type: 'proposal',
      process_name: '', process_subtitle: 'Invalid process', default_duration_in_days: 3)
    assert_no_difference 'PollTemplate.count' do
      assert_same template, PollTemplateService.create(poll_template: template, actor: users(:admin))
    end
    assert_predicate template, :invalid?
    template.process_name = 'Saved process'
    template.save!

    result = PollTemplateService.update(poll_template: template, actor: users(:admin), params: {process_name: ''})

    assert_same template, result
    assert_predicate result, :invalid?
    assert_equal 'Saved process', template.reload.process_name
  end
end
