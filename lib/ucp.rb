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
end
