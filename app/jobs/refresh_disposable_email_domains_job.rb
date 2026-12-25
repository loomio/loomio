# frozen_string_literal: true

class RefreshDisposableEmailDomainsJob < ApplicationJob
  queue_as :low

  def perform
    return unless AppConfig.disposable_email_guard_enabled?

    DisposableEmailDomains.refresh!
  end
end
