# frozen_string_literal: true

module PollHelper
  def option_name(name, format, zone, date_time_pref)
    case format
    when 'i18n'
      t(name, default: name.to_s.humanize)
    when 'iso8601'
      format_iso8601_for_humans(name, zone, date_time_pref)
    else
      name
    end
  end

  def ordered_stance_choices(poll, stance)
    choices = stance.stance_choices.to_a
    if poll.poll_type == 'stv'
      choices.sort_by { |c| [c.score.to_i, c.id.to_i] }
    else
      choices.sort_by { |c| [-c.score.to_i, c.id.to_i] }
    end
  end

  def format_stance_choice_label(poll, stance_choice, recipient)
    poll_option = stance_choice.poll_option
    name = option_name(poll_option.name, poll.poll_option_name_format, recipient.time_zone, recipient.date_time_pref)

    case poll.poll_type
    when 'dot_vote', 'score'
      "#{stance_choice.score} · #{name}"
    when 'ranked_choice'
      rank = poll.choice_count_min.to_i - stance_choice.score.to_i + 1
      "##{rank} #{name}"
    when 'stv'
      "##{stance_choice.score} #{name}"
    when 'meeting'
      status = stance_choice.score == 2 ? 'Yes' : (stance_choice.score == 1 ? 'If needed' : 'No')
      "#{name} (#{status})"
    else
      name.to_s
    end
  end

  def dot_vote_stance_choice_percentage_for(stance, stance_choice)
    max = stance.poll.points_per_voter.to_i
    if max > 0
      (100 * stance_choice.score.to_f / max).to_i
    else
      0
    end
  end

  def score_stance_choice_percentage_for(stance, stance_choice)
    max = stance.poll.score_max.to_i
    if max > 0
      (100 * stance_choice.score.to_f / max).to_i
    else
      0
    end
  end
end
