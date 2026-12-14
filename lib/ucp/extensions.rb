# frozen_string_literal: true

require "uri"
require "digest"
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

    FIELDS = { "cart_id" => "dev.ucp.shopping.cart", "discounts" => "dev.ucp.shopping.discount",
               "fulfillment" => "dev.ucp.shopping.fulfillment", "ap2" => "dev.ucp.common.payment.ap2_mandate",
               "loyalty" => "dev.ucp.common.loyalty" }.freeze

    def self.check_fields!(payload, entries)
      return unless payload.is_a?(Hash)

      FIELDS.each do |field, name|
        next unless payload.key?(field)
        raise UnsupportedCapabilityError unless entries.dig(name, "version") == SPEC_VERSION
      end
    end

    class Registry
      def initialize
        @schemas = {}
        @lock = Mutex.new
      end

      def register_from(name:, url:, sha256:, http: HTTP.new)
        Extensions.authorize!(name, url)
        raise ConfigurationError unless /\A[0-9a-f]{64}\z/.match?(sha256)

        response = http.call(method: "GET", url: url)
        raise ConfigurationError unless response.status == 200 && Digest::SHA256.hexdigest(response.body) == sha256

        schema = JSON.parse(response.body, allow_comments: false, allow_duplicate_key: false)
        register(name: name, schema: schema)
      rescue JSON::ParserError
        raise ConfigurationError, "Invalid extension document"
      end

      def register(name:, schema:)
        Validation.validate!(name, schema: "ReverseDomainName")
        document = Wire.copy(schema)
        raise ConfigurationError unless document.is_a?(Hash)

        raise ConfigurationError if document.key?("name") && document["name"] != name

        check_refs(document)
        roots = document.fetch("$defs", {}).select { |key, _| key.include?(".") }
        roots = { nil => document } if roots.empty?
        validator = roots.transform_values do |overlay|
          JSONSchemer.schema(overlay, ref_resolver: ->(_) { raise ConfigurationError }, regexp_resolver: "ecma")
        end
        @lock.synchronize { @schemas[name] = [document.fetch("requires", {}), validator] }
        self
      end

      def requirements
        @lock.synchronize { Wire.copy(@schemas.transform_values(&:first)) }
      end

      def validate!(payload, capabilities:, root: nil)
        data = Wire.copy(payload)

        schemas = @lock.synchronize { @schemas.dup }
        capabilities.each_key do |name|
          raise UnsupportedCapabilityError unless name.start_with?("dev.ucp.") || schemas.key?(name)
        end
        schemas.each do |name, (_, validators)|
          next unless capabilities.key?(name) || (data.is_a?(Hash) && data.key?(name))

          raise UnsupportedCapabilityError unless capabilities.key?(name)

          validator = validators[root] || validators[nil]
          raise UnsupportedCapabilityError unless validator

          validate_overlay!(validator, data) if data.is_a?(Hash)
        end
      end

      private

      def validate_overlay!(validator, data)
        return if validator.valid?(data)

        failure = Validation::Failure.new("", "", "extension", "Extension validation failed")
        raise ValidationError, [failure]
      end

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
