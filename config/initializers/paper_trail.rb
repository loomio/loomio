# kick specified messages to the version's item
ActiveSupport.on_load(:active_record) do
  PaperTrail::Version.delegate :mailer, :poll, :group, to: :item
end
