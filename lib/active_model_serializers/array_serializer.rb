# frozen_string_literal: true

module ActiveModel
  # Serializes an array or ActiveRecord::Relation using a shared root hash and
  # deduplication table across all elements and their sideloaded associations.
  class ArraySerializer
    attr_reader :object, :options

    def initialize(object, options = nil)
      @object = object
      @options = options || {}
    end

    def as_json(_options = nil)
      items = @object.to_a
      if (root = @options[:root])
        root_key = root.to_sym
        hash = {}
        unique_values = {}
        top_seen = (unique_values[root_key] = {})
        items.each { |item| top_seen[item] = true }

        child_options = @options.merge(hash: hash, unique_values: unique_values)
        serialized = _serializable_array(items, child_options)
        # Keep the top-level root strictly equal to the requested collection so
        # transitive associations pointing back to the same root never expand a
        # paginated page (e.g. Stance -> Poll -> my_stance under :stances).
        hash[root_key] = serialized
        hash[:meta] = @options[:meta] if @options.key?(:meta)
        hash
      else
        _serializable_array(items, @options)
      end
    end

    def serializable_array
      _serializable_array(@object.to_a, @options)
    end

    private

    def _serializable_array(items, child_options)
      if (each_serializer = @options[:each_serializer])
        items.map { |item| each_serializer.new(item, child_options).serializable_hash }
      else
        items.map do |item|
          if item.respond_to?(:active_model_serializer) && (serializer = item.active_model_serializer)
            serializer.new(item, child_options).serializable_hash
          else
            item.as_json(child_options.merge(root: false))
          end
        end
      end
    end
  end
end
