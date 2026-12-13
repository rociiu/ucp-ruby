# frozen_string_literal: true

require "uri"
require "json_schemer"

module UCP
  module Extensions
    def self.authorize!(name, url)
      uri = URI.parse(url)
      host = uri.hostname.to_s.downcase.delete_suffix(".")
      labels = host.split(".")
      prefix = labels.reverse.join(".")
      valid = uri.is_a?(URI::HTTPS) && !uri.userinfo && labels.size >= 2 &&
              /[a-z]/.match?(labels.last) && (name == prefix || name.start_with?("#{prefix}."))
      raise UnsupportedCapabilityError unless valid
    rescue URI::Error
      raise UnsupportedCapabilityError
    end

    class Registry
      def initialize
        @schemas = {}
        @lock = Mutex.new
      end

      def register(name:, schema:)
        Validation.validate!(name, schema: "ReverseDomainName")
        document = Wire.copy(schema)
        raise ConfigurationError unless document.is_a?(Hash)

        check_refs(document)
        validator = JSONSchemer.schema(document, ref_resolver: ->(_) { raise ConfigurationError },
                                                 regexp_resolver: "ecma")
        @lock.synchronize { @schemas[name] = [document.fetch("requires", {}), validator] }
        self
      end

      def requirements
        @lock.synchronize { Wire.copy(@schemas.transform_values(&:first)) }
      end

      def validate!(payload, capabilities:)
        data = Wire.copy(payload)
        return unless data.is_a?(Hash)

        @lock.synchronize { @schemas.dup }.each do |name, (_, validator)|
          next unless data.key?(name) || capabilities.key?(name)

          raise UnsupportedCapabilityError unless capabilities.key?(name)
          next if validator.valid?(data)

          failure = Validation::Failure.new("", "", "extension", "Extension validation failed")
          raise ValidationError, [failure]
        end
      end

      private

      # Registration accepts trusted, self-contained JSON Schema overlays only.
      def check_refs(node)
        case node
        when Hash
          raise ConfigurationError if node.keys.intersect?(%w[$ref $dynamicRef $recursiveRef])

          node.each_value { |child| check_refs(child) }
        when Array then node.each { |child| check_refs(child) }
        end
      end
    end
  end
end
