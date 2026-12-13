# frozen_string_literal: true

module UnionGeneration
  private

  def discriminator(model)
    field = model.dig("properties", "type")
    field if model["type"] == "object" && field && field["type"] == "string"
  end

  def variants(schema)
    branches = schema["anyOf"] || schema["oneOf"]
    return unless branches

    mapping = {}
    branches.each do |branch|
      return nil unless branch.key?("$ref")

      name = branch.fetch("$ref").delete_prefix("#/components/schemas/")
      field = discriminator(@schemas.fetch(name))
      return nil unless field

      tag = field["const"]
      return nil unless tag.is_a?(String) || field.dig("not", "enum")
      raise "Ambiguous type discriminator" if mapping.key?(tag)

      mapping[tag] = name
    end
    mapping if mapping.keys.compact.any?
  end

  def union(name, ruby, types)
    mapping = @unions.fetch(name)
    ruby << "      def self.resolve(data)\n        case data.fetch('type') { data[:type] }\n"
    mapping.each do |tag, model|
      next unless tag

      ruby << "        when #{tag.dump} then #{model}.from_h(data)\n"
    end
    ruby << "        when ::String then #{mapping[nil]}.from_h(data)\n" if mapping[nil]
    ruby << "        else new(data)\n        end\n      end\n"
    ruby << "      def variant\n        @value.is_a?(::Hash) ? self.class.resolve(@value) : self\n      end\n"
    types << "      def self.resolve: (::Hash[::String, untyped]) -> (#{union_type(name)})\n"
    types << "      def variant: () -> (#{union_type(name)})\n"
  end

  def union_type(name)
    (@unions.fetch(name).values + [name]).join(" | ")
  end
end
