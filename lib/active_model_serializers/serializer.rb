# frozen_string_literal: true

module ActiveModel
  # Loomio's streamlined AMS 0.8-compatible serializer.
  #
  # Keeps the declarative DSL (`attributes`, `attribute`, `has_one`, `has_many`,
  # `embed :ids, include: true`, `root`, `include_<name>?`, `scope`) while
  # compiling attribute and association loops directly onto each serializer
  # class, memoizing associated objects per record, normalizing root keys to
  # symbols, and deduplicating before instantiating child serializers.
  class Serializer
    class IncludeError < StandardError
      attr_reader :source, :association

      def initialize(source, association)
        @source = source
        @association = association
      end

      def to_s
        "Cannot serialize #{association} when #{source} does not have a root!"
      end
    end

    # Marker subclass so the compiler can distinguish generated default
    # accessors and `include_*?` predicates from user-defined overrides.
    class GeneratedMethods < Module; end

    VALID_IDENTIFIER = /\A[a-zA-Z_][a-zA-Z0-9_]*[?!]?\z/
    RUBY_KEYWORDS = %w[
      __ENCODING__ __LINE__ __FILE__ BEGIN END alias and begin break case class
      def defined? do else elsif end ensure false for if in module next nil not
      or redo rescue retry return self super then true undef unless until when
      while yield
    ].to_set.freeze
    COMPILE_MUTEX = Mutex.new

    class_attribute :_attributes, default: {}
    class_attribute :_associations, default: {}
    class_attribute :_root
    class_attribute :_embed, default: :objects
    class_attribute :_root_embed, default: false

    class << self
      def inherited(subclass)
        super
        # Install per-class compilation stubs so a subclass never inherits a
        # superclass's already-compiled methods regardless of load/compile order.
        subclass.send(:_install_compile_stubs!)
      end

      def method_added(name)
        super
        return if name == :_fast_attributes || name == :_fast_associations
        _invalidate_compiled_methods! if instance_variable_defined?(:@_compiled_serializer)
      end

      def attributes(*attrs)
        attrs.each do |attr|
          if attr.is_a?(Hash)
            attr.each { |attr_real, key| attribute(attr_real, key: key) }
          else
            attribute(attr)
          end
        end
      end

      def attribute(attr, options = {})
        if attr.is_a?(Hash)
          attr.each { |attr_real, key| attribute(attr_real, key: key) }
          return
        end

        attr_sym = attr.to_sym
        key_sym = (options[:key] || attr_sym.to_s.delete_suffix("?")).to_sym
        self._attributes = _attributes.merge(attr_sym => key_sym)

        gen = _generated_methods
        unless method_defined?(attr_sym) || private_method_defined?(attr_sym)
          gen.define_method(attr_sym) do
            object.read_attribute_for_serialization(attr_sym)
          end
        end

        define_include_method(attr_sym)
        _invalidate_compiled_methods! if instance_variable_defined?(:@_compiled_serializer)
      end

      def has_many(*attrs)
        associate(:has_many, attrs)
      end

      def has_one(*attrs)
        associate(:has_one, attrs)
      end

      def embed(type, options = {})
        self._embed = type
        self._root_embed = !!options[:include]
        _invalidate_compiled_methods! if instance_variable_defined?(:@_compiled_serializer)
      end

      def root(name)
        self._root = name
        remove_instance_variable(:@_default_root_name) if instance_variable_defined?(:@_default_root_name)
      end
      alias_method :root=, :root

      def _default_root_name
        return @_default_root_name if instance_variable_defined?(:@_default_root_name)

        @_default_root_name =
          if _root == false
            false
          else
            class_name = name.demodulize.underscore.delete_suffix("_serializer").to_sym unless name.blank?
            _root == true ? class_name : (_root || class_name)
          end
      end

      def _compile_serializer!
        COMPILE_MUTEX.synchronize do
          return if instance_variable_defined?(:@_compiled_serializer)

          class_eval(_build_fast_attributes_source, __FILE__, __LINE__)
          class_eval(_build_fast_associations_source, __FILE__, __LINE__)
          @_compiled_serializer = true
        end
      end

      private

      def _generated_methods
        @_generated_methods ||= begin
          mod = GeneratedMethods.new
          include(mod)
          mod
        end
      end

      def associate(kind, attrs)
        options = attrs.last.is_a?(Hash) ? attrs.pop : {}
        updated = _associations.dup
        gen = _generated_methods

        attrs.each do |attr|
          attr_sym = attr.to_sym
          unless method_defined?(attr_sym) || private_method_defined?(attr_sym)
            gen.define_method(attr_sym) do
              object.send(attr_sym)
            end
          end

          define_include_method(attr_sym)
          updated[attr_sym] = Association.new(kind, attr_sym, options)
        end

        self._associations = updated
        _invalidate_compiled_methods! if instance_variable_defined?(:@_compiled_serializer)
      end

      def define_include_method(name)
        method_name = :"include_#{name}?"
        return if method_defined?(method_name) || private_method_defined?(method_name)

        _generated_methods.define_method(method_name) { true }
      end

      def _install_compile_stubs!
        define_method(:_fast_attributes) do
          self.class._compile_serializer!
          _fast_attributes
        end

        define_method(:_fast_associations) do
          self.class._compile_serializer!
          _fast_associations
        end
        private :_fast_attributes, :_fast_associations
      end

      def _invalidate_compiled_methods!
        COMPILE_MUTEX.synchronize do
          remove_instance_variable(:@_compiled_serializer) if instance_variable_defined?(:@_compiled_serializer)
          _install_compile_stubs!
        end
      end

      def _method_generated?(method_name)
        instance_method(method_name).owner.is_a?(GeneratedMethods)
      end

      def _self_call_expr(name)
        str = name.to_s
        if VALID_IDENTIFIER.match?(str) && !RUBY_KEYWORDS.include?(str)
          str
        else
          "send(#{name.inspect})"
        end
      end

      def _object_call_expr(obj_var, name)
        str = name.to_s
        if VALID_IDENTIFIER.match?(str)
          "#{obj_var}.#{str}"
        else
          "#{obj_var}.read_attribute_for_serialization(#{name.inspect})"
        end
      end

      def _build_fast_attributes_source
        lines = [ +"def _fast_attributes", +"  __h__ = {}" ]
        needs_obj = _attributes.any? { |name, _| _method_generated?(name) }
        lines << "  __obj__ = object" if needs_obj

        _attributes.each do |name, key|
          include_method = :"include_#{name}?"
          value_expr = _method_generated?(name) ? _object_call_expr("__obj__", name) : _self_call_expr(name)
          assign = "__h__[#{key.inspect}] = #{value_expr}"

          if _method_generated?(include_method)
            lines << "  #{assign}"
          else
            lines << "  #{assign} if #{_self_call_expr(include_method)}"
          end
        end

        lines << "  __h__"
        lines << "end"
        lines.join("\n")
      end

      def _build_fast_associations_source
        if _associations.empty?
          return "def _fast_associations; end"
        end

        lines = [
          +"def _fast_associations",
          +"  __node__ = @node",
          +"  __hash__ = @options[:hash]",
          +"  __unique__ = (@options[:unique_values] ||= {})"
        ]
        needs_obj = _associations.any? { |name, _| _method_generated?(name) }
        lines << "  __obj__ = object" if needs_obj

        _associations.each do |name, assoc|
          include_method = assoc.include_method
          check_include = !_method_generated?(include_method)
          indent = check_include ? "    " : "  "

          lines << "  if #{_self_call_expr(include_method)}" if check_include

          value_expr = _method_generated?(name) ? _object_call_expr("__obj__", name) : _self_call_expr(name)
          key_lit = assoc.key_for(self).inspect
          embed_ids = assoc.embed_ids?(self)
          embed_objects = assoc.embed_objects?(self)
          embed_in_root = assoc.embed_in_root?(self)

          if assoc.kind == :has_one
            lines << "#{indent}__val__ = #{value_expr}"
            if embed_ids
              if assoc.polymorphic
                lines << "#{indent}__node__[#{key_lit}] = __val__ ? { type: ActiveModel::Serializer::Association.polymorphic_key_for(__val__), id: __val__.id } : nil"
                if embed_in_root
                  lines << "#{indent}raise ActiveModel::Serializer::IncludeError.new(self.class, #{name.inspect}) if __hash__.nil?"
                  lines << "#{indent}if __val__"
                  lines << "#{indent}  __rk__ = ActiveModel::Serializer::Association.polymorphic_root_for(__val__)"
                  lines << "#{indent}  __bucket__ = (__hash__[__rk__] ||= [])"
                  lines << "#{indent}  __seen__ = (__unique__[__rk__] ||= {})"
                  lines << "#{indent}  unless __seen__.key?(__val__)"
                  lines << "#{indent}    __seen__[__val__] = true"
                  lines << "#{indent}    #{_child_serialize_expr(assoc, '__val__', '__bucket__')}"
                  lines << "#{indent}  end"
                  lines << "#{indent}end"
                end
              else
                lines << "#{indent}__node__[#{key_lit}] = __val__ ? __val__.id : nil"
                if embed_in_root
                  root_lit = assoc.static_root.inspect
                  lines << "#{indent}raise ActiveModel::Serializer::IncludeError.new(self.class, #{name.inspect}) if __hash__.nil?"
                  lines << "#{indent}__bucket__ = (__hash__[#{root_lit}] ||= [])"
                  lines << "#{indent}if __val__"
                  lines << "#{indent}  __seen__ = (__unique__[#{root_lit}] ||= {})"
                  lines << "#{indent}  unless __seen__.key?(__val__)"
                  lines << "#{indent}    __seen__[__val__] = true"
                  lines << "#{indent}    #{_child_serialize_expr(assoc, '__val__', '__bucket__')}"
                  lines << "#{indent}  end"
                  lines << "#{indent}end"
                end
              end
            elsif embed_objects
              if assoc.polymorphic
                lines << "#{indent}if __val__"
                lines << "#{indent}  __pk__ = ActiveModel::Serializer::Association.polymorphic_key_for(__val__)"
                lines << "#{indent}  __node__[#{key_lit}] = { type: __pk__, __pk__ => #{_child_hash_expr(assoc, '__val__')} }"
                lines << "#{indent}else"
                lines << "#{indent}  __node__[#{key_lit}] = nil"
                lines << "#{indent}end"
              else
                lines << "#{indent}__node__[#{key_lit}] = __val__ ? #{_child_hash_expr(assoc, '__val__')} : nil"
              end
            end
          else # :has_many
            lines << "#{indent}__vals__ = #{value_expr}"
            if embed_ids
              if embed_in_root
                root_lit = assoc.static_root.inspect
                lines << "#{indent}__ids__ = []"
                lines << "#{indent}__node__[#{key_lit}] = __ids__"
                lines << "#{indent}raise ActiveModel::Serializer::IncludeError.new(self.class, #{name.inspect}) if __hash__.nil?"
                lines << "#{indent}if __vals__"
                lines << "#{indent}  __bucket__ = (__hash__[#{root_lit}] ||= [])"
                lines << "#{indent}  __seen__ = (__unique__[#{root_lit}] ||= {})"
                lines << "#{indent}  __vals__.each do |__val__|"
                lines << "#{indent}    __ids__ << __val__.id"
                lines << "#{indent}    unless __seen__.key?(__val__)"
                lines << "#{indent}      __seen__[__val__] = true"
                lines << "#{indent}      #{_child_serialize_expr(assoc, '__val__', '__bucket__')}"
                lines << "#{indent}    end"
                lines << "#{indent}  end"
                lines << "#{indent}end"
              else
                lines << "#{indent}__node__[#{key_lit}] = __vals__ ? __vals__.map(&:id) : []"
              end
            elsif embed_objects
              lines << "#{indent}__node__[#{key_lit}] = __vals__ ? __vals__.map { |__val__| #{_child_hash_expr(assoc, '__val__')} } : []"
            end
          end

          lines << "  end" if check_include
        end

        lines << "end"
        lines.join("\n")
      end

      def _named_serializer_const(assoc)
        opt = assoc.serializer_option
        opt.is_a?(Class) && opt.name ? "::#{opt.name}" : nil
      end

      def _child_serialize_expr(assoc, val_var, bucket_var)
        if (const = _named_serializer_const(assoc))
          "#{bucket_var} << #{const}.new(#{val_var}, @options).serializable_hash"
        else
          "__s__ = _associations[#{assoc.name.inspect}].serializer_for(#{val_var}); #{bucket_var} << (__s__ ? __s__.new(#{val_var}, @options).serializable_hash : #{val_var}.serializable_hash)"
        end
      end

      def _child_hash_expr(assoc, val_var)
        if (const = _named_serializer_const(assoc))
          "#{const}.new(#{val_var}, @options).serializable_hash"
        else
          "((__s__ = _associations[#{assoc.name.inspect}].serializer_for(#{val_var})) ? __s__.new(#{val_var}, @options).serializable_hash : #{val_var}.serializable_hash)"
        end
      end
    end

    attr_reader :object, :options

    def initialize(object, options = nil)
      @object = object
      @options = options || {}
    end

    def scope
      @options[:scope]
    end

    def root_name
      self.class._default_root_name
    end

    def as_json(options = nil)
      root = if options && options.key?(:root)
        options[:root]
      else
        @options.fetch(:root, root_name)
      end

      if root
        root_key = root.to_sym
        hash = {}
        unique_values = {}
        unique_values[root_key] = { @object => true } unless @object.nil?
        @options[:hash] = hash
        @options[:unique_values] = unique_values

        serialized = serializable_hash
        hash[root_key] = serialized
        hash[:meta] = @options[:meta] if @options.key?(:meta)
        hash
      else
        serializable_hash
      end
    end

    def serializable_hash
      return nil if @object.nil?

      @node = attributes
      include_associations! if @object.present? && _embed
      @node
    end

    def attributes
      _fast_attributes
    end

    def include_associations!
      _fast_associations
    end

    def include?(name)
      send(:"include_#{name}?")
    end

    alias :read_attribute_for_serialization :send

    private

    def _fast_attributes
      self.class._compile_serializer!
      _fast_attributes
    end

    def _fast_associations
      self.class._compile_serializer!
      _fast_associations
    end
  end
end
