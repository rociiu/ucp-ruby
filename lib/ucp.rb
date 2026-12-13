# frozen_string_literal: true

require_relative "ucp/version"
require_relative "ucp/model"

module UCP
  class Error < StandardError; end
  class UnsupportedVersionError < Error; end
  class UnknownSchemaError < Error; end

  class ValidationError < Error
    attr_reader :errors

    def initialize(errors)
      @errors = errors
      super("Schema validation failed")
    end
  end

  autoload :Models, "ucp/models"
  autoload :Validation, "ucp/validation"

  module Specification
    ROOT = File.expand_path("..", __dir__).freeze

    def self.metadata
      JSON.parse(File.read("#{ROOT}/ucp-lock.json"), freeze: true)
    end

    def self.manifest
      JSON.parse(File.read("#{ROOT}/schemas/manifest.json"), freeze: true)
    end

    def self.check!(version)
      raise UnsupportedVersionError unless version == SPEC_VERSION

      true
    end
  end

  class ConfigurationError < Error; end
  class DiscoveryError < Error; end
  class UnsupportedCapabilityError < Error; end
  class TransportError < Error; end
  class AuthenticationError < Error; end
  class SignatureError < AuthenticationError; end

  class ProtocolError < Error
    attr_reader :status, :code, :request_id

    def initialize(status, code, request_id = nil)
      @status = status
      @code = code
      @request_id = request_id
      super("UCP request failed (HTTP #{status})")
    end
  end

  autoload :HTTP, "ucp/http"
  autoload :Discovery, "ucp/discovery"
  autoload :Negotiation, "ucp/negotiation"
  autoload :Operation, "ucp/operation"
  autoload :Transports, "ucp/transports"
  autoload :Extensions, "ucp/extensions"
  autoload :Client, "ucp/client"
  autoload :Bearer, "ucp/bearer"
  autoload :Signatures, "ucp/signatures"
  autoload :Webhooks, "ucp/webhooks"
end
