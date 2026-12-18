# frozen_string_literal: true

require "active_support"
require "active_support/core_ext/class/attribute"
require "active_support/core_ext/string/inflections"
require "active_model"

require_relative "active_model_serializers/association"
require_relative "active_model_serializers/serializer"
require_relative "active_model_serializers/array_serializer"

module ActiveModel::SerializerSupport
  extend ActiveSupport::Concern

  module ClassMethods
    def active_model_serializer
      "#{name}Serializer".safe_constantize
    end
  end

  def active_model_serializer
    self.class.active_model_serializer
  end

  alias :read_attribute_for_serialization :send
end

ActiveSupport.on_load(:active_record) do
  include ActiveModel::SerializerSupport
end
