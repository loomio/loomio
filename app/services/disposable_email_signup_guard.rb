# frozen_string_literal: true

module DisposableEmailSignupGuard
  def blocked?(value, target:, action:)
    return true if super
    return false unless AppConfig.disposable_email_guard_enabled?

    target == :email &&
      action.to_s == "signup" &&
      DisposableEmailDomains.blocked?(value)
  end
end
