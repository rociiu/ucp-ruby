# frozen_string_literal: true

require "json"
require_relative "../lib/ucp/model"
require_relative "union_generation"

class Generator
  include UnionGeneration

  RESERVED = (%w[alias and begin break case class def defined do else elsif end ensure false for if in module
                 next nil not or redo rescue retry return self super then true undef unless until when while yield] +
              UCP::Model.instance_methods.map(&:to_s) + UCP::Model.private_instance_methods.map(&:to_s)).freeze

  def initialize(document, version)
    @document = document
    @version = version
    @schemas = document.fetch("components").fetch("schemas")
    @unions = @schemas.transform_values { |schema| variants(schema) }.compact
  end

  def files
    header = "# Generated from schemas/openapi.json (UCP #{@version}). Do not edit.\n"
    ruby = "# frozen_string_literal: true\n\n#{header}module UCP\n  module Models\n"
    types = "#{header}module UCP\n  module Models\n"
    @schemas.sort.each { |name, schema| component(name, schema, ruby, types) }
    manifest = { "version" => @version, "schemas" => @schemas.keys.sort, "operations" => operations }
    {
      "lib/ucp/models.rb" => "#{ruby}  end\nend\n",
      "sig/models.rbs" => "#{types}  end\nend\n",
      "schemas/manifest.json" => JSON.pretty_generate(manifest) << "\n"
    }
  end

  private

  def component(name, schema, ruby, types)
    raise "Unsafe component #{name}" unless /\A[A-Z][A-Za-z0-9]*\z/.match?(name)

    object = schema["type"] == "object"
    parent = object ? "Model" : "Value"
    start = "    # #/components/schemas/#{name}\n    class #{name} < UCP::#{parent}\n"
    ruby << start
    types << start
    fields = schema.fetch("properties", {})
    raise "Unexpected properties" unless object || fields.empty?

    readers(name, fields, ruby, types) if object
    union(name, ruby, types) if @unions.key?(name)
    ruby << "    end\n"
    types << "    end\n"
  end

  def readers(name, fields, ruby, types)
    aliases = {}
    parameters = []
    fields.sort.each do |key, prop|
      method = identifier(key)
      raise "Collision in #{name}" if aliases.key?(method)

      aliases[method] = key
      type, target, array = projection(prop)
      ruby << "      def #{method}\n        read(#{key.dump}, #{target || 'nil'}, #{array})\n      end\n"
      parameters << "?#{method}: (#{type})?"
      types << "      def #{method}: () -> (#{type})?\n"
    end
    mapping = aliases.map { |key, value| "#{key.dump} => #{value.dump}" }.join(", ")
    ruby << "      FIELDS = {#{mapping}}.freeze\n"
    return if parameters.empty?

    types << "      def initialize: (::Hash[untyped, untyped]) -> void\n                    " \
             "| (#{parameters.join(', ')}, **untyped) -> void\n"
  end

  def identifier(key)
    name = key.gsub(/([a-z0-9])([A-Z])/, '\1_\2').downcase.tr(".-", "_")
    name = "field_#{name}" if RESERVED.include?(name)
    raise "Unsafe field #{key}" unless /\A[a-z][a-z0-9_]*\z/.match?(name)

    name
  end

  def projection(prop)
    array = prop["type"] == "array"
    item = array ? prop.fetch("items", {}) : prop
    target = nil
    if item["$ref"]
      name = item["$ref"].delete_prefix("#/components/schemas/")
      item = @schemas.fetch(name)
      target = name if item["type"] == "object" || @unions.key?(name)
    end
    type = @unions.key?(target) ? union_type(target) : target || primitive(item)
    [array ? "::Array[#{type}]" : type, target, array]
  end

  def primitive(item)
    values = item["enum"]
    return values.map(&:dump).join(" | ") if values&.all?(String)

    { "integer" => "::Integer", "string" => "::String", "number" => "::Numeric", "boolean" => "bool",
      "object" => "::Hash[::String, untyped]", "array" => "::Array[untyped]" }.fetch(item["type"], "untyped")
  end

  def operations
    result = {}
    %w[paths webhooks].each do |section|
      @document.fetch(section, {}).each do |path, entries|
        entries.each do |method, op|
          next unless %w[get post put delete patch head options trace].include?(method)

          id = op.fetch("operationId")
          raise "Duplicate operation" if result.key?(id)

          result[id] = [section, path, method]
        end
      end
    end
    result.sort.to_h
  end
end
