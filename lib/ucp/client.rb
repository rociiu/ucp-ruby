# frozen_string_literal: true

module UCP
  class Client
    class Sessions
      def initialize(client, resource)
        @client = client
        @resource = resource
      end

      def create(payload, idempotency_key: nil)
        @client.call("create_#{@resource}", payload: payload, idempotency_key: idempotency_key)
      end

      def get(id)
        @client.call("get_#{@resource}", id: id)
      end

      def update(id, payload, idempotency_key: nil)
        @client.call("update_#{@resource}", id: id, payload: payload, idempotency_key: idempotency_key)
      end

      def cancel(id, idempotency_key: nil)
        @client.call("cancel_#{@resource}", id: id, idempotency_key: idempotency_key)
      end
    end

    class Checkout < Sessions
      def complete(id, payload, idempotency_key: nil)
        @client.call(:complete_checkout, id: id, payload: payload, idempotency_key: idempotency_key)
      end
    end

    attr_reader :checkout, :cart

    def initialize(business_url:, platform_profile_url:, platform: nil, http: HTTP.new, **options)
      @business_url = business_url.dup.freeze
      @platform_url = platform_profile_url.dup.freeze
      @platform = Wire.copy(platform) if platform
      Validation.validate!(@platform, schema: "ProfilePlatformSchema") if @platform
      @extensions = options.delete(:extensions) || Extensions::Registry.new
      @discovery = options.delete(:discovery) || Discovery.new(http: http)
      @logger = options.delete(:logger)
      @transport = Transports::REST.new(profile_url: @platform_url, http: http, **options)
      @checkout = Checkout.new(self, "checkout")
      @cart = Sessions.new(self, "cart")
    end

    def inspect
      "#<UCP::Client>"
    end

    def discover
      @discovery.fetch(@business_url)
    end

    def negotiate
      platform = @platform || @discovery.platform(@platform_url)
      result = Negotiation.resolve(platform: platform, business: discover, requirements: @extensions.requirements)
      result.capabilities.each { |name, entry| Extensions.authorize!(name, entry.fetch("schema")) }
      result
    end

    def capabilities
      negotiate.capabilities
    end

    def call(name, id: nil, payload: nil, idempotency_key: nil)
      operation = Operation.new(name)
      log(operation, "started")
      result = perform(operation, id, payload, idempotency_key)
      log(operation, "succeeded")
      result
    rescue Error => e
      log(operation, "failed", e.class.name) if operation
      raise
    end

    private

    def log(operation, outcome, error = nil)
      @logger&.info({ operation: operation.name, outcome: outcome, error: error }.compact.freeze)
    end

    def perform(operation, id, payload, idempotency_key)
      result = negotiate
      raise UnsupportedCapabilityError unless result.capabilities.dig(operation.capability, "version") == SPEC_VERSION

      active = scoped(result.capabilities, operation.capability)
      data = Wire.copy(payload)
      Extensions.check_fields!(data, result.capabilities)
      @extensions.validate!(data, capabilities: active, root: operation.capability)
      response = @transport.call(operation, endpoint: endpoint(result, operation), id: id, payload: data,
                                            idempotency_key: idempotency_key)
      active = confirmed(active, response, operation.capability)
      @extensions.validate!(response, capabilities: active, root: operation.capability)
      response
    end

    def endpoint(result, operation)
      services = result.services.fetch(operation.service, [])
      service = services.find { |entry| entry["transport"] == "rest" && entry["version"] == SPEC_VERSION }
      raise UnsupportedCapabilityError unless service

      service.fetch("endpoint")
    end

    def confirmed(active, response, root)
      advertised = response.to_h.dig("ucp", "capabilities")
      return active unless advertised

      selected = active.select do |name, entry|
        advertised.fetch(name, []).any? { |cap| cap["version"] == entry["version"] }
      end
      raise UnsupportedCapabilityError unless selected.key?(root)

      scoped(selected, root)
    end

    def scoped(entries, root)
      selected = entries.slice(root)
      loop do
        count = selected.size
        entries.each do |name, entry|
          selected[name] = entry if Array(entry["extends"]).intersect?(selected.keys)
        end
        return selected if count == selected.size
      end
    end
  end
end
