# frozen_string_literal: true

require "ucp"
require "digest"
require_relative "store"

module Demo
  class App
    VERSION = UCP::SPEC_VERSION
    SHOP = "dev.ucp.shopping"
    CAPS = %w[checkout cart order fulfillment catalog.search catalog.lookup].to_h do |name|
      ["#{SHOP}.#{name}", [{ version: VERSION,
                             schema: "https://ucp.dev/#{VERSION}/schemas/shopping/#{name.tr('.', '_')}.json",
                             spec: "https://ucp.dev/#{VERSION}/specification/shopping/#{name.tr('.', '/')}/" }]]
    end.freeze

    CAPS.fetch("#{SHOP}.fulfillment").first[:extends] = "#{SHOP}.checkout"

    def self.profile(endpoint)
      service = { version: VERSION, transport: "rest", endpoint: endpoint,
                  spec: "https://ucp.dev/#{VERSION}/specification/overview/",
                  schema: "https://ucp.dev/#{VERSION}/services/shopping/rest.openapi.json" }
      { ucp: { version: VERSION, services: { SHOP => [service] }, capabilities: CAPS, payment_handlers: {} } }
    end

    def initialize(endpoint:, platform:, store: Store.new)
      @business = self.class.profile(endpoint)
      @platform = platform
      @store = store
      @mutex = Mutex.new
      @history = {}
    end

    def call(env)
      path = env.fetch("PATH_INFO")
      return reply(200, @business) if env["REQUEST_METHOD"] == "GET" && path == "/.well-known/ucp"

      operation, id = route(env["REQUEST_METHOD"], path)
      return reply(404, code: "not_found") unless operation

      agent = env.fetch("HTTP_UCP_AGENT")
      negotiated = UCP::Negotiation.resolve(platform: @platform.call(agent), business: @business)
      return reply(422, code: "capabilities_incompatible") unless negotiated.capabilities.key?(operation.capability)

      bytes = env.fetch("rack.input").read(1_048_577).to_s
      return reply(413, code: "too_large") if bytes.bytesize > 1_048_576

      key = env.fetch("HTTP_IDEMPOTENCY_KEY") if operation.idempotent_key?
      process([agent, operation.name, key], operation, id, bytes)
    rescue UCP::UnsupportedVersionError
      reply(422, code: "version_unsupported", content: "Unsupported platform version")
    rescue BatchLimit
      reply(400, code: "request_too_large")
    rescue Closed
      reply(409, code: "invalid_state", content: "Session is closed")
    rescue UCP::DiscoveryError, UCP::ValidationError, KeyError, Failure, JSON::ParserError
      reply(400, code: "invalid_request")
    end

    private

    def route(method, path)
      UCP::Operation::INDEX.each do |name, (section, pattern, verb)|
        next unless section == "paths" && verb.upcase == method

        match = /\A#{pattern.sub('{id}', '([^/]+)')}\z/.match(path)
        return [UCP::Operation.new(name), match[1]] if match
      end
      nil
    end

    def process(key, operation, id, bytes)
      digest = Digest::SHA256.hexdigest(JSON.generate([id, bytes]))
      @mutex.synchronize do
        if key.last && @history.key?(key)
          prior, result = @history.fetch(key)
          return prior == digest ? result : reply(409, code: "idempotency_conflict")
        end
        return reply(503, code: "capacity") if key.last && @history.size >= 1000

        result = execute(operation, id, bytes)
        @history[key] = [digest, result] if key.last
        result
      end
    end

    def execute(operation, id, bytes)
      data = bytes.empty? ? {} : JSON.parse(bytes, allow_duplicate_key: false, allow_comments: false)
      raise Failure unless data.is_a?(Hash)

      data = @store.hydrate(data) if operation.name == "create_checkout" && data["cart_id"]
      UCP::Validation.validate!(data, schema: operation.request_schema) if operation.request_schema
      result = @store.execute(operation.name, id, data)
      envelope = { version: VERSION, capabilities: { operation.capability => [{ version: VERSION }] },
                   payment_handlers: {} }
      payload = result.merge(ucp: envelope)
      status = operation.response_schema(201) ? 201 : 200
      UCP::Validation.validate!(payload, schema: operation.response_schema(status))
      reply(status, payload)
    end

    def reply(status, data)
      [status, { "content-type" => "application/json" }, [JSON.generate(data)]]
    end
  end
end
