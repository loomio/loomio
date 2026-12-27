require_relative "lib/push_relay"
RubyVM::ZJIT.enable if defined?(RubyVM::ZJIT.enable)
run PushRelay.build
