# frozen_string_literal: true

require "json_schemer"

module UCP
  module Validation
    Failure = Data.define(:instance_pointer, :schema_pointer, :constraint, :message)
    Result = Data.define(:errors) do
      def valid?
        errors.empty?
      end
    end

    DOCUMENT = JSON.parse(File.read("#{Specification::ROOT}/schemas/openapi.json"))
    OPENAPI = JSONSchemer.openapi(DOCUMENT, ref_resolver: lambda { |_|
      raise UnknownSchemaError
    }, format: true, regexp_resolver: "ecma")
    SCHEMAS = DOCUMENT.fetch("components").fetch("schemas")
                      .keys.to_h { |name| [name, OPENAPI.schema(name)] }.freeze
    private_constant :DOCUMENT, :OPENAPI, :SCHEMAS

    def self.validate(payload, schema:)
      validator = SCHEMAS.fetch(schema) { raise UnknownSchemaError }
      errors = validator.validate(Wire.copy(payload)).map do |error|
        constraint = error.fetch("type")
        Failure.new(error.fetch("data_pointer"), error.fetch("schema_pointer"), constraint,
                    "Value failed #{constraint} validation")
      end
      Result.new(errors.freeze)
    end

    def self.validate!(payload, schema:)
      result = validate(payload, schema: schema)
      raise ValidationError, result.errors unless result.valid?

      result
    end
  end
end
