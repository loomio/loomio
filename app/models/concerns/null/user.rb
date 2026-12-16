module Null::User
  # include HasAvatar
  include Null::Object
  def can?(*args)
    ability.can?(*args)
  end

  def ability
    @ability ||= Ability::Base.new(self)
  end

  def nil_methods
    [:id, :key, :username, :short_bio, :city, :region, :country, :selected_locale, :deactivated_at,
     :volume_email_default, :volume_push_default, :unsubscribe_token, :location, :email_catch_up_day,
     :password_digest, :update_attribute, :last_seen_at, :legal_accepted_at, :api_key]
  end

  def false_methods
    [:active?, :deactivated?, :auto_translate, :is_logged_in?, :is_member_of?, :is_admin_of?, :is_moderator_of?, :is_admin?, :is_admin, :api_key_changed?,
     :has_password, :bot, :bot?, :is_paying?, :is_paying, :email_invitations_allowed?,
     :email_verified, :email_verified?, :email_newsletter, :marked_for_destruction?]
  end

  def empty_methods
    [:group_ids, :adminable_group_ids, :group_ids, :attachments, :guest_topic_ids]
  end

  def hash_methods
    [:experiences]
  end

  def none_methods
    {
      notifications: :notification,
      login_tokens: :login_token,
      memberships: :membership,
      admin_memberships: :membership,
      participated_polls: :poll,
      group_polls: :poll,
      polls: :poll,
      stances: :stance,
      bookmarks: :bookmark,
      group_follows: :group_follow,
      groups: :group,
      adminable_groups: :group
    }
  end

  def avatar_initials_url(size = 256)
    params = {
      name: "AU".split('').join('+'),
      background: AppConfig.theme[:brand_colors][:yellow425].gsub('#',''),
      color: '000000',
      rounded: true,
      format: :png,
      size: size
    }
    "https://ui-avatars.com/api/?#{params.to_a.map{|p| p.join('=')}.join('&')}"
  end

  def default_format
    "html"
  end

  def email_delivery_blocked?
    false
  end

  def short_bio_format
    "html"
  end

  def identities
    Identity.none
  end

  def is_admin?
    false
  end

  def sign_in_count
    0
  end
end
