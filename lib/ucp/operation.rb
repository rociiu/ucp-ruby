# frozen_string_literal: true

require "uri"

module UCP
  class Operation
    DOCUMENT = JSON.parse(File.read("#{Specification::ROOT}/schemas/openapi.json"), freeze: true)
    INDEX = Specification.manifest.fetch("operations")
    COMMON = { "ask_business" => "ask", "search_locations" => "location.search",
               "lookup_locations" => "location.lookup" }.freeze
    CATALOG = { "get_product" => "catalog.lookup", "lookup_catalog" => "catalog.lookup",
                "search_catalog" => "catalog.search" }.freeze

    attr_reader :name, :method, :service, :capability, :path

    def initialize(name)
      @name = name.to_s.dup.freeze
      section, @path, verb = INDEX.fetch(@name) { raise UnsupportedCapabilityError }
      raise UnsupportedCapabilityError unless section == "paths"

      @method = verb.upcase
      @operation = DOCUMENT.dig(section, path, verb)
      @service = COMMON.key?(@name) ? "dev.ucp.common" : "dev.ucp.shopping"
      @capability = "#{service}.#{COMMON[@name] || CATALOG[@name] || @name.split('_').last}"
    end

    def url(endpoint, id)
      uri = URI.parse(endpoint)
      raise ConfigurationError if uri.query || uri.fragment || uri.userinfo || !uri.host
      raise ConfigurationError unless path.include?("{id}") == !id.nil?
      raise ConfigurationError unless id.nil? || (id.is_a?(String) && !["", ".", ".."].include?(id))

      escaped = URI.encode_www_form_component(id.to_s).gsub("+", "%20")
      uri.path = uri.path.delete_suffix("/") + path.sub("{id}", escaped)
      uri.to_s
    rescue URI::Error
      raise ConfigurationError
    end

    def idempotent_key?
      @operation.fetch("parameters").any? { |p| p["$ref"].end_with?("/idempotency_key") }
    end

    def request_schema
      @operation.dig("requestBody", "content", "application/json", "schema", "$ref")&.split("/")&.last
    end

    def response_schema(status)
      schema = @operation.dig("responses", status.to_s, "content", "application/json", "schema")
      return unless schema

      (schema["$ref"] || schema.dig("oneOf", 0, "$ref")).split("/").last
    end
  end
end
