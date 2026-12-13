# frozen_string_literal: true

require "json"

module UCP
  module Wire
    module_function

    def copy(value, depth = 0)
      raise JSON::NestingError if depth > 100

      case value
      when Hash
        value.each_with_object({}) do |(key, item), result|
          raise TypeError unless key.is_a?(String) || key.is_a?(Symbol)
          raise ArgumentError, "Duplicate wire key" if result.key?(key.to_s)

          result[key.to_s] = copy(item, depth + 1)
        end
      when Array then value.map { |item| copy(item, depth + 1) }
      when Value then copy(value.value, depth)
      when String then value.dup
      when Integer, true, false, nil then value
      when Float
        raise TypeError unless value.finite?

        value
      else raise TypeError, "Expected JSON data"
      end
    end
  end

  class Value
    def self.from_json(json)
      new(JSON.parse(json, create_additions: false, max_nesting: 100, allow_comments: false,
                           allow_duplicate_key: false))
    end

    def initialize(value)
      @value = Wire.copy(value)
      freeze
    end

    def value
      Wire.copy(@value)
    end

    def to_json(*)
      @value.to_json(*)
    end

    def ==(other)
      other.instance_of?(self.class) && @value == other.value
    end

    def inspect
      "#<#{self.class} [REDACTED]>"
    end
  end

  class Model < Value
    def self.resolve(data)
      from_h(data)
    end

    def self.from_h(data)
      new(data)
    end

    def initialize(data = {}, **keywords)
      raise ArgumentError unless data == {} || keywords.empty?

      unless keywords.empty?
        data = keywords.each_with_object({}) do |(key, item), hash|
          name = self.class::FIELDS.fetch(key.to_s, key.to_s)
          raise ArgumentError, "Duplicate keyword" if hash.key?(name)

          hash[name] = item
        end
      end
      raise TypeError unless data.is_a?(Hash)

      super(data)
    end

    alias to_h value

    def extra_properties
      to_h.except(*self.class::FIELDS.values)
    end

    private

    def read(key, target, array)
      raw = @value[key]
      return Wire.copy(raw) unless target

      convert = ->(item) { item.is_a?(Hash) ? target.resolve(item) : Wire.copy(item) }
      array && raw.is_a?(Array) ? raw.map(&convert) : convert.call(raw)
    end
  end
end
