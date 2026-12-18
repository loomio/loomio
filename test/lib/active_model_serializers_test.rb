# frozen_string_literal: true

require "test_helper"

class ActiveModelSerializersTest < ActiveSupport::TestCase
  Record = Struct.new(:id, :name, :secret, :active?, :parent, :children, :item, keyword_init: true) do
    alias_method :read_attribute_for_serialization, :send
  end

  test "normalizes string and symbol roots and prevents duplicate top-level keys on cyclic graphs" do
    topic = topics(:discussion_topic)
    cache = RecordCache.for_collection([ topic ], users(:user).id, [])
    scope = { cache: cache, current_user_id: users(:user).id, exclude_types: [] }

    payload = ActiveModel::ArraySerializer.new(
      [ topic ],
      each_serializer: TopicSerializer,
      root: "topics",
      scope: scope,
      meta: { root: "topics", total: 1 }
    ).as_json

    assert_equal [ :topics ], payload.keys.select { |key| key.to_s == "topics" }
    assert_equal [ topic.id ], payload.fetch(:topics).map { |row| row[:id] }

    warnings = []
    original_warn = Warning.method(:warn)
    Warning.define_singleton_method(:warn) do |message, **kwargs|
      warnings << message
      original_warn.call(message, **kwargs)
    end
    begin
      json = ActiveSupport::JSON.encode(payload)
      assert_equal 1, json.scan(/"topics":/).length
      assert_empty warnings.grep(/duplicate key/)
    ensure
      Warning.define_singleton_method(:warn, original_warn)
    end
  end

  test "array serializer prevents cyclic re-serialization and keeps the top-level root bounded to the requested collection" do
    serialize_calls = Hash.new(0)

    node_serializer = Class.new(ActiveModel::Serializer) do
      embed :ids, include: true
      attributes :id, :name
      has_one :parent, root: :nodes

      define_method(:name) do
        serialize_calls[object.id] += 1
        object.name
      end

      define_method(:parent) { object.parent }
    end
    node_serializer.has_one :parent, serializer: node_serializer, root: :nodes

    other = Record.new(id: 2, name: "Other")
    root_node = Record.new(id: 1, name: "Root", parent: other)
    other.parent = root_node # cycle back to root_node

    # Root -> Other -> Root (cycle): root_node is pre-seeded so it is only
    # serialized once, and the top-level :nodes array remains strictly the
    # requested page ([1]) rather than growing with transitive same-root records.
    payload = ActiveModel::ArraySerializer.new(
      [ root_node ],
      each_serializer: node_serializer,
      root: :nodes
    ).as_json

    assert_equal [ 1 ], payload.fetch(:nodes).map { |n| n[:id] }
    assert_equal 1, serialize_calls[1]
  end

  test "evaluates each association once per record and skips instantiating child serializers for seen records" do
    author_fetches = 0
    author_inits = 0

    author_serializer = Class.new(ActiveModel::Serializer) do
      attributes :id, :name
      define_method(:initialize) do |obj, opts = nil|
        author_inits += 1
        super(obj, opts)
      end
    end

    post_serializer = Class.new(ActiveModel::Serializer) do
      embed :ids, include: true
      attributes :id
      has_one :parent, serializer: author_serializer, root: :authors

      define_method(:parent) do
        author_fetches += 1
        object.parent
      end
    end

    shared_author = Record.new(id: 10, name: "Shared")
    posts = 5.times.map { |i| Record.new(id: i + 1, parent: shared_author) }

    payload = ActiveModel::ArraySerializer.new(
      posts,
      each_serializer: post_serializer,
      root: :posts
    ).as_json

    assert_equal 5, author_fetches
    assert_equal 1, author_inits
    assert_equal [ 10 ], payload.fetch(:authors).map { |a| a[:id] }
    assert_equal [ 10 ] * 5, payload.fetch(:posts).map { |p| p[:parent_id] }
  end

  test "compiles subclasses independently regardless of compile order and preserves private include predicates and super" do
    base = Class.new(ActiveModel::Serializer) do
      attributes :id, :name, :secret

      def include_secret?
        scope&.dig(:allow_secret) == true
      end
    end

    # Compile base before defining subclass.
    first = Record.new(id: 1, name: "Base", secret: "shh")
    assert_equal({ id: 1, name: "Base" }, base.new(first, root: false).as_json)

    child = Class.new(base) do
      attributes :secret, :active?

      private

      def include_secret?
        super && scope&.dig(:extra_check) == true
      end
    end

    # Re-declaring :secret on child must not shadow base's include_secret?,
    # and child's private override calling super must take effect.
    record = Record.new(id: 2, name: "Child", secret: "top-secret", active?: true)
    assert_equal({ id: 2, name: "Child", active: true }, child.new(record, root: false, scope: { allow_secret: true }).as_json)
    assert_equal({ id: 2, name: "Child", secret: "top-secret", active: true },
      child.new(record, root: false, scope: { allow_secret: true, extra_check: true }).as_json)
  end

  test "supports polymorphic has_one, custom keys, empty sideload buckets, nil objects, and IncludeError" do
    discussion = discussions(:discussion)
    topic_item = discussion.created_topic_item
    cache = RecordCache.for_collection([ topic_item ], users(:user).id, [])

    payload = ActiveModel::ArraySerializer.new(
      [ topic_item ],
      each_serializer: TopicItemSerializer,
      root: :topic_items,
      scope: { cache: cache, current_user_id: users(:user).id, exclude_types: [] }
    ).as_json

    row = payload.fetch(:topic_items).first
    assert_equal({ type: :discussion, id: discussion.id }, row.fetch(:itemable))
    assert_includes payload.fetch(:discussions).map { |d| d[:id] }, discussion.id

    # Non-polymorphic nil has_one still initializes an empty bucket for wire compatibility.
    nil_has_one = Class.new(ActiveModel::Serializer) do
      embed :ids, include: true
      attributes :id
      has_one :parent, root: :parents
    end
    nil_payload = nil_has_one.new(Record.new(id: 1, parent: nil), root: :item).as_json
    assert_equal({ parents: [], item: { id: 1, parent_id: nil } }, nil_payload)

    # root: false with included embed-in-root association raises IncludeError.
    assert_raises(ActiveModel::Serializer::IncludeError) do
      nil_has_one.new(Record.new(id: 1, parent: nil), root: false).as_json
    end

    # nil object with root: false returns nil (PendingActionsHelper contract).
    assert_nil Pending::TokenSerializer.new(nil, root: false).as_json
  end

  test "supports custom attribute keys, embed :objects, embed :ids without sideloading, and does not allocate singleton methods" do
    child_serializer = Class.new(ActiveModel::Serializer) do
      attribute :name, key: :"@name"
    end

    embedded_objects = Class.new(ActiveModel::Serializer) do
      embed :objects
      attributes :id
      has_one :parent, serializer: child_serializer
      has_many :children, serializer: child_serializer
    end

    embedded_ids_only = Class.new(ActiveModel::Serializer) do
      embed :ids
      attributes :id
      has_many :children, serializer: child_serializer
    end

    parent = Record.new(id: 10, name: "Parent")
    c1 = Record.new(id: 11, name: "One")
    c2 = Record.new(id: 12, name: "Two")
    item = Record.new(id: 1, parent: parent, children: [ c1, c2 ])

    obj_serializer = embedded_objects.new(item, root: false)
    assert_empty obj_serializer.singleton_methods
    assert_equal(
      { id: 1, parent: { "@name": "Parent" }, children: [ { "@name": "One" }, { "@name": "Two" } ] },
      obj_serializer.as_json
    )

    assert_equal(
      { id: 1, child_ids: [ 11, 12 ] },
      embedded_ids_only.new(item, root: false).as_json
    )
  end
end
