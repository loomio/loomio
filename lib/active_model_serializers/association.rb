# frozen_string_literal: true

module ActiveModel
  class Serializer
    # Precomputed metadata for a has_one or has_many declaration.
    # Avoids creating anonymous Class.new subclasses and per-record wrapper
    # objects during serialization.
    class Association
      POLYMORPHIC_ROOT_CACHE = {}
      POLYMORPHIC_KEY_CACHE = {}

      def self.polymorphic_root_for(record)
        class_name = record.class.name
        POLYMORPHIC_ROOT_CACHE[class_name] ||= class_name.pluralize.demodulize.underscore.to_sym
      end

      def self.polymorphic_key_for(record)
        class_name = record.class.name
        POLYMORPHIC_KEY_CACHE[class_name] ||= class_name.demodulize.underscore.to_sym
      end

      attr_reader :kind, :name, :polymorphic, :serializer_option, :include_method, :static_root

      def initialize(kind, name, options = {})
        @kind = kind
        @name = name.to_sym
        @polymorphic = !!options[:polymorphic]
        @serializer_option = options[:serializer]
        @embed_option = options[:embed]
        @include_option = options[:include]
        @key_option = options[:key]
        @root_option = options[:root]
        @include_method = :"include_#{@name}?"

        @static_root =
          if @root_option
            @root_option.to_sym
          elsif !@polymorphic
            @kind == :has_one ? @name.to_s.pluralize.to_sym : @name
          end

        @ids_key =
          if @key_option
            @key_option
          elsif @kind == :has_many
            :"#{@name.to_s.singularize}_ids"
          elsif !@polymorphic
            :"#{@name}_id"
          else
            @name
          end

        @objects_key = @key_option || @name
      end

      def embed_mode(serializer_class)
        @embed_option || serializer_class._embed
      end

      def embed_ids?(serializer_class)
        mode = embed_mode(serializer_class)
        mode == :ids || mode == :id
      end

      def embed_objects?(serializer_class)
        mode = embed_mode(serializer_class)
        mode == :objects || mode == :object
      end

      def embed_in_root?(serializer_class)
        @include_option.nil? ? serializer_class._root_embed : !!@include_option
      end

      def key_for(serializer_class)
        embed_ids?(serializer_class) ? @ids_key : @objects_key
      end

      def target_serializer
        if @serializer_option.is_a?(String)
          @serializer_option.constantize
        else
          @serializer_option
        end
      end

      def serializer_for(record)
        if (klass = target_serializer)
          klass
        elsif record.respond_to?(:active_model_serializer)
          record.active_model_serializer
        end
      end
    end
  end
end
